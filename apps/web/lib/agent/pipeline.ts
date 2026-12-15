import { createServiceSupabase } from '@cfo/database/server';
import type { AgentSource, Json } from '@cfo/database/types';
import { configOf, fetchSource, loadContent, type SourceItem } from './fetchers';

/**
 * The news agent is split in two so it never calls the paid Claude API:
 *   1. GET  /api/agent/candidates  — this site reads the sources, drops what it
 *      has seen, and returns the new items' text, plus the pending and recently
 *      discarded drafts so the routine doesn't repeat them (getCandidates).
 *   2. A Claude Code routine on the owner's subscription writes a draft for
 *      each item worth sharing, then
 *   3. POST /api/agent/drafts       — stores them for review (ingestDrafts).
 * Both endpoints need Authorization: Bearer $AGENT_INGEST_SECRET.
 */

export const MAX_DRAFTS_PER_RUN = 15;
/** Items handed to the routine per run. */
const MAX_CANDIDATES = 30;
const DEFAULT_ITEMS_PER_SOURCE = 5;
const FIRST_RUN_DAYS = 3;
const MAX_LOOKBACK_DAYS = 7;
/** Per item, about 3,000 tokens: plenty for a news summary, and keeps the routine's context small. */
const CANDIDATE_CHARS = 12_000;
const DAY = 86_400_000;
/** How far back discarded drafts are reported to the routine, so it doesn't write them again. */
const DISCARDED_LOOKBACK_DAYS = 30;
const MAX_RECENT_DRAFTS = 200;

export const CATEGORY_SLUGS = ['official_news', 'tactics', 'painting', 'lore', 'community', 'industry'] as const;

type Db = ReturnType<typeof createServiceSupabase>;
type Candidate = SourceItem & { source: AgentSource };

export interface CandidateOut {
    source_id: string;
    source_url: string;
    source_name: string;
    title: string;
    published_at: string | null;
    kind: 'article' | 'feed_summary' | 'video_description';
    default_category: string | null;
    content: string;
}

/** A draft that isn't on the public news page: still waiting for review, or turned down. */
export interface RecentDraftOut {
    title: string;
    excerpt: string | null;
    status: 'pending' | 'discarded';
    source_url: string;
    created_at: string;
}

/** Step 1: read the sources and open a run. */
export async function getCandidates(): Promise<{
    run_id: string;
    items: CandidateOut[];
    recent_drafts: RecentDraftOut[];
    problems: { source: string; message: string }[];
}> {
    const db = createServiceSupabase();
    // A run left open for over an hour never came back.
    await db
        .from('agent_runs')
        .update({ status: 'failed', finished_at: new Date().toISOString(), errors: [{ message: 'The routine never sent its drafts.' }] })
        .eq('status', 'running')
        .lt('started_at', new Date(Date.now() - 3_600_000).toISOString());

    const problems: { source: string; message: string }[] = [];
    const candidates = (await collect(db, problems)).slice(0, MAX_CANDIDATES);
    const { data: cats } = await db.from('news_categories').select('id, slug');
    const slugOf = new Map((cats ?? []).map((c) => [c.id, c.slug]));

    const items: CandidateOut[] = [];
    for (const c of candidates) {
        try {
            const item = await loadContent(c);
            items.push({
                source_id: c.source.id,
                source_url: c.url,
                source_name: c.source.name,
                title: item.title,
                published_at: item.publishedAt,
                kind: item.contentFrom === 'feed' ? 'feed_summary' : item.contentFrom,
                default_category: c.source.default_category_id ? slugOf.get(c.source.default_category_id) ?? null : null,
                content: item.content.slice(0, CANDIDATE_CHARS),
            });
        } catch (err) {
            problems.push({ source: c.source.name, message: `${c.url}: ${errMessage(err)}` });
        }
    }

    const recent_drafts = await recentDrafts(db, problems);

    const { data: run, error } = await db
        .from('agent_runs')
        .insert({ trigger: 'cron', model: 'claude-code-routine', items_found: items.length, errors: problems as unknown as Json })
        .select('id')
        .single();
    if (error || !run) throw new Error(error?.message ?? 'Could not start a run.');
    return { run_id: run.id, items, recent_drafts, problems };
}

/** Every pending draft, plus those discarded lately. A failure here is reported but doesn't stop the run. */
async function recentDrafts(db: Db, problems: { source: string; message: string }[]): Promise<RecentDraftOut[]> {
    const since = new Date(Date.now() - DISCARDED_LOOKBACK_DAYS * DAY).toISOString();
    const { data, error } = await db
        .from('agent_drafts')
        .select('draft_title, draft_excerpt, status, source_url, created_at')
        .or(`status.eq.draft,and(status.eq.discarded,created_at.gte.${since})`)
        .order('created_at', { ascending: false })
        .limit(MAX_RECENT_DRAFTS);
    if (error) {
        problems.push({ source: 'Recent drafts', message: error.message.slice(0, 300) });
        return [];
    }
    return data.map((d) => ({
        title: d.draft_title,
        excerpt: d.draft_excerpt,
        status: d.status === 'discarded' ? 'discarded' : 'pending',
        source_url: d.source_url,
        created_at: d.created_at,
    }));
}

export interface IncomingDraft {
    source_id?: string;
    source_url: string;
    source_title?: string | null;
    source_published_at?: string | null;
    title: string;
    body_md: string;
    excerpt?: string | null;
    category: string;
    tags?: string[];
    newsworthiness: number;
}

export interface IncomingSkip {
    source_id?: string;
    source_url: string;
    reason?: string;
}

/** Step 3: store the routine's drafts, mark the rest as seen, close the run, tell the admins. */
export async function ingestDrafts(body: { run_id?: string; drafts?: IncomingDraft[]; skipped?: IncomingSkip[] }) {
    const db = createServiceSupabase();
    const { data: sources } = await db.from('agent_sources').select('*');
    const { data: cats } = await db.from('news_categories').select('id, slug');
    const catId = new Map((cats ?? []).map((c) => [c.slug, c.id]));
    const rejected: { source_url: string; reason: string }[] = [];
    let created = 0;

    for (const d of (body.drafts ?? []).slice(0, 40)) {
        const source = sourceFor(sources ?? [], d?.source_url, d?.source_id);
        const problem = !source ? 'not from a known source' : checkDraft(d);
        if (problem || !source) {
            rejected.push({ source_url: String(d?.source_url ?? ''), reason: problem ?? 'invalid' });
            continue;
        }
        if (created >= MAX_DRAFTS_PER_RUN) {
            rejected.push({ source_url: d.source_url, reason: `over the ${MAX_DRAFTS_PER_RUN}-draft limit` });
            continue;
        }
        const tags = [...new Set([...source.default_tags, ...(d.tags ?? []).map((t) => String(t).trim().toLowerCase().replace(/^#/, ''))].filter(Boolean))].slice(0, 8);
        const { error } = await db.from('agent_drafts').insert({
            source_id: source.id,
            source_url: d.source_url,
            source_title: d.source_title?.slice(0, 300) || null,
            source_published_at: validDate(d.source_published_at),
            draft_title: d.title.trim().slice(0, 160),
            draft_body_md: d.body_md.trim().slice(0, 8000),
            draft_excerpt: d.excerpt?.trim().slice(0, 400) || null,
            suggested_category_id: catId.get(d.category) ?? source.default_category_id,
            suggested_tags: tags,
            newsworthiness: Math.round(d.newsworthiness),
        });
        if (error) rejected.push({ source_url: d.source_url, reason: /duplicate key/.test(error.message) ? 'already drafted' : error.message });
        else created++;
    }

    let skipped = 0;
    for (const s of (body.skipped ?? []).slice(0, 60)) {
        const source = sourceFor(sources ?? [], s?.source_url, s?.source_id);
        if (!source) continue;
        await db.from('agent_seen_urls').upsert(
            { url: s.source_url, source_id: source.id, reason: String(s.reason ?? 'passed over').slice(0, 200) },
            { onConflict: 'url' },
        );
        skipped++;
    }

    if (body.run_id && /^[0-9a-f-]{36}$/.test(body.run_id)) {
        const { data: run } = await db.from('agent_runs').select('errors').eq('id', body.run_id).maybeSingle();
        const errors = [...((Array.isArray(run?.errors) ? run?.errors : []) as Json[]), ...rejected.map((r) => ({ url: r.source_url, message: `Draft not stored: ${r.reason}` }))];
        await db
            .from('agent_runs')
            .update({
                status: errors.length ? 'partial' : 'ok',
                finished_at: new Date().toISOString(),
                drafts_created: created,
                items_skipped: skipped,
                errors: errors.slice(0, 50) as unknown as Json,
            })
            .eq('id', body.run_id)
            .eq('status', 'running');
    }
    await db.from('audit_log').insert({
        action: 'agent_run',
        target_table: 'agent_runs',
        target_id: body.run_id && /^[0-9a-f-]{36}$/.test(body.run_id) ? body.run_id : null,
        metadata: { via: 'claude-code-routine', drafts: created, skipped, rejected: rejected.length },
    });
    if (created > 0) {
        await db.rpc('notify_admins', {
            p_kind: 'agent_drafts',
            p_title: `${created} new news ${created === 1 ? 'draft' : 'drafts'} to review`,
            p_body: 'The news agent drafted these from the sources it follows.',
            p_link: '/news/admin/drafts',
        });
    }
    return { created, skipped, rejected };
}

function checkDraft(d: IncomingDraft): string | null {
    if (!d || typeof d !== 'object') return 'not an object';
    if (typeof d.title !== 'string' || d.title.trim().length < 2) return 'missing title';
    if (typeof d.body_md !== 'string' || !d.body_md.trim()) return 'missing body_md';
    if (!CATEGORY_SLUGS.includes(d.category as (typeof CATEGORY_SLUGS)[number])) return `unknown category "${d.category}"`;
    if (typeof d.newsworthiness !== 'number' || d.newsworthiness < 2 || d.newsworthiness > 5) return 'newsworthiness must be 2 to 5';
    if (d.tags !== undefined && !Array.isArray(d.tags)) return 'tags must be a list';
    return null;
}

/**
 * The source a returned item belongs to. The routine echoes each item's source_id;
 * the URL must be on that source's host, a host in its config.item_hosts (podcast
 * feeds link episodes on other hosts), or YouTube for a YouTube source.
 */
function sourceFor(sources: AgentSource[], url: unknown, sourceId: unknown): AgentSource | null {
    if (typeof url !== 'string' || !/^https?:\/\/\S+$/.test(url)) return null;
    const host = hostOf(url);
    if (!host) return null;
    const fits = (s: AgentSource) => {
        if (s.source_type === 'youtube') return host === 'youtube.com' || host === 'youtu.be';
        const extra = (configOf(s) as { item_hosts?: string[] }).item_hosts ?? [];
        return host === hostOf(s.url) || extra.includes(host);
    };
    if (typeof sourceId === 'string') {
        const s = sources.find((x) => x.id === sourceId);
        return s && fits(s) ? s : null;
    }
    // Older payloads without source_id: match by host (not YouTube, which is ambiguous).
    return sources.find((s) => s.source_type !== 'youtube' && fits(s)) ?? null;
}

function hostOf(url: string): string | null {
    try {
        return new URL(url).hostname.replace(/^www\./, '');
    } catch {
        return null;
    }
}

function validDate(v: unknown): string | null {
    if (typeof v !== 'string') return null;
    const t = Date.parse(v);
    return Number.isFinite(t) ? new Date(t).toISOString() : null;
}

/** New items from every enabled source, newest first, already deduped. */
async function collect(db: Db, problems: { source: string; message: string }[]): Promise<Candidate[]> {
    const { data: sources } = await db.from('agent_sources').select('*').eq('enabled', true).order('name');
    const now = Date.now();
    const perSource = await Promise.all(
        (sources ?? []).map(async (source) => {
            const since = source.last_run_at
                ? Math.max(new Date(source.last_run_at).getTime() - DAY, now - MAX_LOOKBACK_DAYS * DAY)
                : now - FIRST_RUN_DAYS * DAY;
            try {
                const items = await fetchSource(source);
                const recent = items.filter((i) => !i.publishedAt || new Date(i.publishedAt).getTime() >= since);
                const fresh = await unseen(db, recent.map((i) => i.url));
                const max = configOf(source).max_items ?? DEFAULT_ITEMS_PER_SOURCE;
                const picked = recent.filter((i) => fresh.has(i.url)).slice(0, max);
                await db.from('agent_sources').update({ last_run_at: new Date().toISOString(), last_error: null, last_item_count: picked.length }).eq('id', source.id);
                return picked.map((i) => ({ ...i, source }));
            } catch (err) {
                const message = errMessage(err);
                problems.push({ source: source.name, message });
                await db.from('agent_sources').update({ last_error: message.slice(0, 500) }).eq('id', source.id);
                return [];
            }
        }),
    );
    return perSource.flat().sort((a, b) => (b.publishedAt ?? '').localeCompare(a.publishedAt ?? ''));
}

async function unseen(db: Db, urls: string[]): Promise<Set<string>> {
    const unique = [...new Set(urls)];
    if (!unique.length) return new Set();
    const [drafts, seen] = await Promise.all([
        db.from('agent_drafts').select('source_url').in('source_url', unique),
        db.from('agent_seen_urls').select('url').in('url', unique),
    ]);
    const known = new Set([...(drafts.data ?? []).map((r) => r.source_url), ...(seen.data ?? []).map((r) => r.url)]);
    return new Set(unique.filter((u) => !known.has(u)));
}

function errMessage(err: unknown): string {
    return (err instanceof Error ? err.message : String(err)).slice(0, 300);
}
