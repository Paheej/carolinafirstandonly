import { cookies } from 'next/headers';
import { createServerSupabase } from '@cfo/database/server';
import type { EventRole, EventRsvp, GameDay, Group, GroupRoleTemplate } from '@cfo/database/types';
import { queryEvents, type EventListItem, type ListEventsOptions } from './event-list';
import { getProfiles, type MemberProfile } from './groups';

export type { EventListItem } from './event-list';

/**
 * Server-side reads for game days. RLS decides what each viewer can see;
 * mutations live in app/events/actions.ts and go through RPCs.
 */

async function db() {
    return createServerSupabase(await cookies());
}

export async function listEvents(viewerId: string | null, opts: ListEventsOptions = {}): Promise<EventListItem[]> {
    return queryEvents(await db(), viewerId, opts);
}

export async function getEventBySlug(slug: string): Promise<GameDay | null> {
    const supabase = await db();
    const { data } = await supabase.from('events').select('*').eq('slug', slug).maybeSingle();
    return data;
}

export interface RsvpRow extends EventRsvp {
    profile: MemberProfile | null;
}

export async function getEventDetail(eventId: string, viewerId: string | null) {
    const supabase = await db();
    const [{ data: roles }, { data: rsvps }, manage] = await Promise.all([
        supabase.from('event_roles').select('*').eq('event_id', eventId).order('position'),
        supabase.from('event_rsvps').select('*').eq('event_id', eventId),
        viewerId
            ? supabase.rpc('can_manage_event', { eid: eventId, uid: viewerId })
            : Promise.resolve({ data: false }),
    ]);
    const profiles = await getProfiles((rsvps ?? []).map((r) => r.user_id));
    const rows: RsvpRow[] = (rsvps ?? []).map((r) => ({ ...r, profile: profiles.get(r.user_id) ?? null }));
    return {
        roles: (roles ?? []) as EventRole[],
        rsvps: rows,
        mine: rows.find((r) => r.user_id === viewerId) ?? null,
        canManage: !!manage.data,
    };
}

export async function getEventInvites(eventId: string) {
    const supabase = await db();
    const { data } = await supabase.from('event_invites').select('user_id, created_at').eq('event_id', eventId);
    const profiles = await getProfiles((data ?? []).map((i) => i.user_id));
    return (data ?? []).map((i) => ({ ...i, profile: profiles.get(i.user_id) ?? null }));
}

export interface PlannerGroup extends Pick<Group, 'id' | 'slug' | 'name'> {
    templates: Pick<GroupRoleTemplate, 'role_name' | 'default_max'>[];
}

/** Groups the viewer belongs to, with role templates, for the event form. */
export async function getPlannerGroups(viewerId: string): Promise<PlannerGroup[]> {
    const supabase = await db();
    const { data: memberships } = await supabase.from('group_members').select('group_id').eq('user_id', viewerId);
    const ids = (memberships ?? []).map((m) => m.group_id);
    if (ids.length === 0) return [];
    const [{ data: groups }, { data: templates }] = await Promise.all([
        supabase.from('groups').select('id, slug, name').in('id', ids).order('name'),
        supabase.from('group_role_templates').select('group_id, role_name, default_max, position').in('group_id', ids).order('position'),
    ]);
    return (groups ?? []).map((g) => ({
        ...g,
        templates: (templates ?? []).filter((t) => t.group_id === g.id).map(({ role_name, default_max }) => ({ role_name, default_max })),
    }));
}

export async function getRoleTemplates(groupId: string): Promise<GroupRoleTemplate[]> {
    const supabase = await db();
    const { data } = await supabase.from('group_role_templates').select('*').eq('group_id', groupId).order('position');
    return data ?? [];
}

export async function getMyFeedToken(viewerId: string): Promise<string | null> {
    const supabase = await db();
    const { data } = await supabase.from('user_calendar_feeds').select('token').eq('user_id', viewerId).maybeSingle();
    return data?.token ?? null;
}
