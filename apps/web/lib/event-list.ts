import { must } from '@cfo/database/must';
import type { createPublicSupabase } from '@cfo/database/public';
import type { EventRsvp, GameDay, Group } from '@cfo/database/types';

/**
 * Game-day list queries that take their Supabase client, so the same code runs
 * on the server and, for a member's own next game day, in the browser. RLS
 * decides what each client can see. Keep next/headers out of this file.
 */
type Db = ReturnType<typeof createPublicSupabase>;

export interface EventListItem extends GameDay {
    group: Pick<Group, 'id' | 'slug' | 'name' | 'systems'> | null;
    going: number;
    my_status: EventRsvp['status'] | null;
}

export interface ListEventsOptions {
    groupId?: string;
    past?: boolean;
    limit?: number;
    range?: { from: string; to: string };
}

export async function queryEvents(supabase: Db, viewerId: string | null, opts: ListEventsOptions = {}): Promise<EventListItem[]> {
    const now = new Date().toISOString();
    let q = supabase.from('events').select('*');
    if (opts.range) q = q.lt('starts_at', opts.range.to).gt('ends_at', opts.range.from).order('starts_at');
    else q = opts.past ? q.lt('ends_at', now).order('starts_at', { ascending: false }) : q.gte('ends_at', now).order('starts_at');
    if (opts.groupId) q = q.eq('group_id', opts.groupId);
    if (opts.limit) q = q.limit(opts.limit);
    const events = must(await q);
    if (!events?.length) return [];

    const ids = events.map((e) => e.id);
    const groupIds = [...new Set(events.flatMap((e) => (e.group_id ? [e.group_id] : [])))];
    const [rsvps, groups] = await Promise.all([
        supabase.from('event_rsvps').select('event_id, user_id, status').in('event_id', ids).then(must),
        groupIds.length
            ? supabase.from('groups').select('id, slug, name, systems').in('id', groupIds).then(must)
            : Promise.resolve([] as Pick<Group, 'id' | 'slug' | 'name' | 'systems'>[]),
    ]);
    const groupMap = new Map((groups ?? []).map((g) => [g.id, g]));
    return events.map((e) => {
        const mine = (rsvps ?? []).filter((r) => r.event_id === e.id);
        return {
            ...e,
            group: e.group_id ? groupMap.get(e.group_id) ?? null : null,
            going: mine.filter((r) => r.status === 'yes').length,
            my_status: mine.find((r) => r.user_id === viewerId)?.status ?? null,
        };
    });
}

/** What the home page shows of a game day, and nothing more: it's sent to the browser. */
export type NextGameDay = Pick<
    EventListItem,
    'id' | 'slug' | 'title' | 'starts_at' | 'ends_at' | 'location' | 'capacity' | 'going' | 'my_status'
> & { system: string | null };

/** The next game day this client can see that isn't cancelled. */
export async function queryNextGameDay(supabase: Db, viewerId: string | null): Promise<NextGameDay | null> {
    const e = (await queryEvents(supabase, viewerId, { limit: 6 })).find((x) => !x.cancelled_at);
    if (!e) return null;
    const { id, slug, title, starts_at, ends_at, location, capacity, going, my_status } = e;
    return { id, slug, title, starts_at, ends_at, location, capacity, going, my_status, system: e.group?.systems?.[0] ?? null };
}
