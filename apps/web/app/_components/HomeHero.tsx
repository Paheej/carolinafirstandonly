'use client';

import { useEffect, useState, type ReactNode } from 'react';
import Link from 'next/link';
import { buttonClasses } from '@cfo/ui';
import { queryNextGameDay, type NextGameDay } from '@/lib/event-list';
import { fmtDay, fmtTimeRange } from '@/lib/time';
import { CampaignHero, type HeroSlide } from './CampaignHero';
import { browserDb, useSessionUser } from './SessionProvider';

/**
 * The home page is cached, so it arrives with the next *public* game day. A
 * member's own (group or invite-only ones, and their RSVP) is fetched in the
 * browser and swapped in.
 */
function useNextGameDay(publicNext: NextGameDay | null): NextGameDay | null {
    const userId = useSessionUser().user?.id ?? null;
    const [own, setOwn] = useState<{ userId: string; next: NextGameDay | null } | null>(null);
    useEffect(() => {
        if (!userId) return;
        let live = true;
        browserDb()
            .then((db) => queryNextGameDay(db, userId))
            .then((next) => live && setOwn({ userId, next }))
            .catch(() => {
                /* keep showing the public one */
            });
        return () => {
            live = false;
        };
    }, [userId]);
    return own && own.userId === userId ? own.next : publicNext;
}

export function HomeHero({
    publicNext,
    campaigns,
    footer,
    empty,
}: {
    publicNext: NextGameDay | null;
    campaigns: HeroSlide[];
    footer: ReactNode;
    /** Shown when there's no game day and no running campaign. */
    empty: ReactNode;
}) {
    const next = useNextGameDay(publicNext);
    const slides: HeroSlide[] = [
        ...(next
            ? [{ id: `event-${next.id}`, tab: 'Next game day', gameSystem: next.system, content: <GameDaySlide next={next} /> }]
            : []),
        ...campaigns,
    ];
    return slides.length > 0 ? <CampaignHero slides={slides} footer={footer} /> : empty;
}

function GameDaySlide({ next }: { next: NextGameDay }) {
    return (
        <div className="grid gap-3">
            <h2 className="text-[clamp(2.25rem,5vw,3.5rem)] font-[850] leading-[0.95] text-on-mat">{next.title}</h2>
            <dl className="cfo-num grid grid-cols-[auto_1fr] gap-x-4 gap-y-1.5 text-base">
                <dt className="cfo-ui text-on-mat-soft">When</dt>
                <dd>
                    {fmtDay(next.starts_at)}, {fmtTimeRange(next.starts_at, next.ends_at)}
                </dd>
                {next.location ? (
                    <>
                        <dt className="cfo-ui text-on-mat-soft">Where</dt>
                        <dd>{next.location}</dd>
                    </>
                ) : null}
                <dt className="cfo-ui text-on-mat-soft">Going</dt>
                <dd>
                    {next.going}
                    {next.capacity ? ` of ${next.capacity}` : ''}
                    {next.my_status === 'yes' ? ', including you' : ''}
                </dd>
            </dl>
            <div className="flex flex-wrap gap-3 pt-1">
                <Link href={`/events/${next.slug}`} className={buttonClasses('primary', 'lg')}>
                    {next.my_status ? 'See who’s coming' : 'RSVP'}
                </Link>
                <Link href="/events" className={buttonClasses('outline', 'lg')}>
                    All game days
                </Link>
            </div>
        </div>
    );
}
