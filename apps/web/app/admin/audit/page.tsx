import Link from 'next/link';
import { notFound } from 'next/navigation';
import type { Metadata } from 'next';
import { EmptyState, PageHead, buttonClasses } from '@cfo/ui';
import { getCurrentUser } from '@/lib/auth';
import { AUDIT_AREAS, describe, hrefFor, listAudit, parseArea, type AuditArea } from '@/lib/audit';
import { first } from '@/app/groups/_components/Notice';

export const metadata: Metadata = { title: 'Audit log' };

function fmt(iso: string) {
    return new Date(iso).toLocaleString('en-US', {
        month: 'short', day: 'numeric', year: 'numeric', hour: 'numeric', minute: '2-digit', timeZone: 'America/New_York',
    });
}

function areaHref(area: AuditArea | null, before?: string) {
    const p = new URLSearchParams();
    if (area) p.set('area', area);
    if (before) p.set('before', before);
    const s = p.toString();
    return s ? `/admin/audit?${s}` : '/admin/audit';
}

export default async function AuditPage({ searchParams }: { searchParams: Promise<Record<string, string | string[] | undefined>> }) {
    const user = await getCurrentUser();
    if (!user?.profile?.is_admin) notFound();
    const sp = await searchParams;
    const area = parseArea(first(sp.area));
    const before = first(sp.before);
    const { rows, next } = await listAudit({ area, before });

    return (
        <>
            <PageHead
                kicker={<Link href="/admin" className="no-underline hover:underline">Admin</Link>}
                title="Audit log"
                lede="Who changed what, newest first: archive content, news posts, recap reviews, admin access, agent sources, game systems, and deleted groups and game days. Changes made by migrations or the site itself show as “The site”. Times are Eastern."
            />

            <div className="py-10">
                <nav aria-label="Filter the log" className="cfo-ui mb-4 flex flex-wrap gap-1 text-sm">
                    {[null, ...(Object.keys(AUDIT_AREAS) as AuditArea[])].map((a) => (
                        <Link
                            key={a ?? 'all'}
                            href={areaHref(a)}
                            aria-current={area === a ? 'page' : undefined}
                            className={`rounded-[3px] px-3 py-1.5 no-underline ${area === a ? 'bg-mat text-on-mat' : 'text-graphite-soft hover:text-graphite'}`}
                        >
                            {a ? AUDIT_AREAS[a].label : 'Everything'}
                        </Link>
                    ))}
                </nav>

                {rows.length === 0 ? (
                    <EmptyState
                        title={before ? 'No older changes' : 'Nothing logged yet'}
                        body={before ? 'You’ve reached the start of the log.' : 'Changes show up here as admins make them. Logging started with Phase 7 (November 2026).'}
                    />
                ) : (
                    <ul className="border-t border-graphite/15">
                        {rows.map((e) => {
                            const { verb, detail } = describe(e);
                            const href = hrefFor(e);
                            const who = e.actor ? (e.actor.display_name ?? e.actor.username) : 'The site';
                            const label = e.metadata?.label;
                            return (
                                <li key={e.id} className="grid gap-x-6 gap-y-1 border-b border-graphite/15 py-3 sm:grid-cols-[11rem_1fr]">
                                    <time dateTime={e.created_at} className="cfo-ui cfo-num text-sm text-graphite-soft sm:pt-0.5">{fmt(e.created_at)}</time>
                                    <div className="min-w-0">
                                        <p className="text-graphite">
                                            {e.actor ? (
                                                <Link href={`/profile/${e.actor.username}`} className="font-semibold">{who}</Link>
                                            ) : (
                                                <span className="font-semibold">{who}</span>
                                            )}{' '}
                                            {verb}
                                            {label ? (
                                                <>
                                                    {' '}
                                                    {href ? <Link href={href}>{label}</Link> : <span className="italic">{label}</span>}
                                                </>
                                            ) : null}
                                        </p>
                                        {detail ? <p className="cfo-ui mt-0.5 break-words text-sm text-graphite-soft">{detail}</p> : null}
                                    </div>
                                </li>
                            );
                        })}
                    </ul>
                )}

                <div className="mt-6 flex gap-2">
                    {before ? <Link href={areaHref(area)} className={buttonClasses('ghost', 'sm')}>Newest</Link> : null}
                    {next ? <Link href={areaHref(area, next)} className={buttonClasses('outline', 'sm')}>Older changes</Link> : null}
                </div>
            </div>
        </>
    );
}
