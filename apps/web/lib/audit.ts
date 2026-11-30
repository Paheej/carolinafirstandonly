import { cookies } from 'next/headers';
import { createServerSupabase } from '@cfo/database/server';

export const AUDIT_PAGE_SIZE = 50;

export type AuditMeta = {
    label?: string;
    slug?: string;
    changed?: string[];
    status?: { from: string | null; to: string | null };
    draft_id?: string;
    source_url?: string;
};

export type AuditEntry = {
    id: string;
    created_at: string;
    action: string;
    target_table: string | null;
    target_id: string | null;
    metadata: AuditMeta;
    actor: { username: string; display_name: string | null } | null;
};

/** The filter chips on /admin/audit, each covering one or more tables. */
export const AUDIT_AREAS = {
    archive: { label: 'Archive', tables: ['seasons', 'archive_events', 'archive_pages', 'recaps', 'recap_submissions'] },
    news: { label: 'News', tables: ['news_posts', 'agent_sources'] },
    people: { label: 'Admins', tables: ['profiles'] },
    games: { label: 'Game systems', tables: ['game_systems', 'game_editions'] },
    deleted: { label: 'Groups and game days', tables: ['groups', 'events'] },
} as const;
export type AuditArea = keyof typeof AUDIT_AREAS;

export function parseArea(v: string | undefined): AuditArea | null {
    return v && v in AUDIT_AREAS ? (v as AuditArea) : null;
}

/** Newest first. `before` is the created_at of the last row on the previous page. */
export async function listAudit(opts: { area: AuditArea | null; before?: string }): Promise<{ rows: AuditEntry[]; next: string | null }> {
    const supabase = createServerSupabase(await cookies());
    let query = supabase
        .from('audit_log')
        .select('id, created_at, action, target_table, target_id, metadata, actor:profiles!audit_log_actor_id_fkey(username, display_name)')
        .order('created_at', { ascending: false })
        .order('id', { ascending: false })
        .limit(AUDIT_PAGE_SIZE + 1);
    if (opts.area) query = query.in('target_table', [...AUDIT_AREAS[opts.area].tables]);
    if (opts.before && !Number.isNaN(Date.parse(opts.before))) query = query.lt('created_at', opts.before);
    const { data } = await query;
    const rows = (data ?? []) as unknown as AuditEntry[];
    const more = rows.length > AUDIT_PAGE_SIZE;
    const page = more ? rows.slice(0, AUDIT_PAGE_SIZE) : rows;
    return { rows: page, next: more ? page[page.length - 1]!.created_at : null };
}

const THING: Record<string, string> = {
    seasons: 'campaign',
    archive_events: 'event',
    archive_pages: 'reference page',
    recaps: 'recap',
    recap_submissions: 'recap submission',
    news_posts: 'news post',
    agent_sources: 'agent source',
    game_systems: 'game system',
    game_editions: 'edition',
    groups: 'group',
    events: 'game day',
    profiles: 'member',
};

const COLUMN: Record<string, string> = {
    name: 'name',
    title: 'title',
    slug: 'address',
    description_md: 'description',
    body_md: 'text',
    excerpt: 'summary',
    hero_image_url: 'hero image',
    photos: 'photos',
    status: 'status',
    games: 'games',
    game_system: 'game',
    game_edition: 'edition',
    starts_on: 'start date',
    ends_on: 'end date',
    event_date: 'date',
    display_order: 'order',
    category_id: 'category',
    tags: 'tags',
    published_at: 'publish date',
    enabled: 'on/off',
    icon: 'icon',
    is_admin: 'admin',
};

const STATUS: Record<string, string> = {
    approved: 'approved',
    rejected: 'rejected',
    published: 'published',
    archived: 'archived',
    draft: 'moved back to draft',
    completed: 'marked completed',
    active: 'marked running',
};

/** The verb phrase for one audit row, read after the actor: "Paul Street published news post …". */
export function describe(e: AuditEntry): { verb: string; detail: string | null } {
    const table = e.target_table ?? '';
    const thing = THING[table] ?? table.replace(/_/g, ' ');
    const [, op] = e.action.split('.');
    const m = e.metadata ?? {};

    if (e.action === 'agent_draft_published') return { verb: 'published an agent draft', detail: m.source_url ?? null };
    if (op === 'insert') return { verb: `added ${thing}`, detail: null };
    if (op === 'delete') return { verb: `deleted ${thing}`, detail: null };
    if (op === 'update') {
        if (table === 'profiles' && m.changed?.includes('is_admin')) return { verb: 'changed admin access for', detail: null };
        if (table === 'agent_sources' && m.changed?.length === 1 && m.changed[0] === 'enabled') return { verb: 'switched on or off the agent source', detail: null };
        if (m.status?.to) {
            const s = STATUS[m.status.to] ?? `set to ${m.status.to}`;
            return { verb: `${s} ${thing}`, detail: otherChanges(m.changed, 'status') };
        }
        return { verb: `edited ${thing}`, detail: otherChanges(m.changed) };
    }
    return { verb: e.action, detail: null };
}

function otherChanges(changed: string[] | undefined, skip?: string): string | null {
    const cols = (changed ?? []).filter((c) => c !== skip && c !== 'reviewed_at' && c !== 'reviewed_by' && c !== 'review_notes');
    if (!cols.length) return null;
    const names = [...new Set(cols.map((c) => COLUMN[c] ?? c.replace(/_/g, ' ')))];
    return `Changed: ${names.join(', ')}`;
}

/** Where the row's thing lives now, when it still has a public page. */
export function hrefFor(e: AuditEntry): string | null {
    if (e.action.endsWith('.delete')) return null;
    if (e.target_table === 'profiles' && e.metadata?.label) return `/profile/${e.metadata.label}`;
    const slug = e.metadata?.slug;
    if (!slug) return null;
    switch (e.target_table) {
        case 'seasons': return `/archive/seasons/${slug}`;
        case 'archive_events': return `/archive/events/${slug}`;
        case 'archive_pages': return `/archive/pages/${slug}`;
        case 'recaps': return `/archive/recaps/${slug}`;
        case 'news_posts': return `/news/${slug}`;
        default: return null;
    }
}
