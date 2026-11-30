-- ============================================================================
-- 0030_audit_triggers.sql
--
-- Phase 7: the audit log (`/admin/audit`). Until now only publishing an agent
-- draft wrote to audit_log. These triggers record the changes worth looking
-- back on: archive content, news posts, recap reviews, admin grants, agent
-- sources, game systems, and deleted groups and game days.
--
-- Each row: action = '<table>.<insert|update|delete>', actor_id = auth.uid()
-- (null for migrations and the service role), and metadata:
--   label    the row's title or name at the time
--   slug     when the table has one (for links)
--   changed  for updates, the columns that changed
--   status   for updates that change `status`, {from, to}
--
-- Noise is filtered out: vote counts, score and hot_score on news_posts,
-- last_run_at on agent_sources, and anything on profiles except is_admin.
-- ============================================================================

create or replace function public.audit_change()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
    label_col text := tg_argv[0];
    o jsonb;
    n jsonb;
    r jsonb;
    changed text[];
    meta jsonb;
begin
    if tg_op <> 'INSERT' then o := to_jsonb(old); end if;
    if tg_op <> 'DELETE' then n := to_jsonb(new); end if;
    r := coalesce(n, o);

    if tg_op = 'UPDATE' then
        select array_agg(key order by key) into changed
          from jsonb_object_keys(n) as key
         where n -> key is distinct from o -> key
           and key not in ('updated_at', 'upvotes', 'downvotes', 'hot_score', 'score', 'last_run_at');
        if changed is null then
            return new;
        end if;
    end if;

    meta := jsonb_strip_nulls(jsonb_build_object(
        'label', r ->> label_col,
        'slug', r ->> 'slug',
        'changed', to_jsonb(changed),
        'status', case when tg_op = 'UPDATE' and 'status' = any(changed)
                       then jsonb_build_object('from', o ->> 'status', 'to', n ->> 'status') end
    ));

    -- clock_timestamp(), not now(), so rows from one transaction still sort (and page) in order.
    insert into public.audit_log (actor_id, action, target_table, target_id, metadata, created_at)
    values (auth.uid(), tg_table_name || '.' || lower(tg_op), tg_table_name, (r ->> 'id')::uuid, meta, clock_timestamp());

    return coalesce(new, old);
end;
$$;

-- Archive content: every insert, edit and delete.
create trigger audit_seasons after insert or update or delete on public.seasons
    for each row execute function public.audit_change('name');
create trigger audit_archive_events after insert or update or delete on public.archive_events
    for each row execute function public.audit_change('name');
create trigger audit_archive_pages after insert or update or delete on public.archive_pages
    for each row execute function public.audit_change('title');
-- Recaps are inserted by the approval trigger, which recap_submissions already logs.
create trigger audit_recaps after update or delete on public.recaps
    for each row execute function public.audit_change('title');

-- Recap reviews.
create trigger audit_recap_submissions after update of status on public.recap_submissions
    for each row when (old.status is distinct from new.status)
    execute function public.audit_change('title');

-- News posts (votes only touch the count columns, which are ignored).
create trigger audit_news_posts after insert or update or delete on public.news_posts
    for each row execute function public.audit_change('title');

-- Admin grants and removals.
create trigger audit_profiles_admin after update of is_admin on public.profiles
    for each row when (old.is_admin is distinct from new.is_admin)
    execute function public.audit_change('username');

-- Agent sources.
create trigger audit_agent_sources after insert or update or delete on public.agent_sources
    for each row execute function public.audit_change('name');

-- Game systems and editions.
create trigger audit_game_systems after insert or update or delete on public.game_systems
    for each row execute function public.audit_change('name');
create trigger audit_game_editions after insert or update or delete on public.game_editions
    for each row execute function public.audit_change('name');

-- Deleted groups and game days.
create trigger audit_groups_delete after delete on public.groups
    for each row execute function public.audit_change('name');
create trigger audit_events_delete after delete on public.events
    for each row execute function public.audit_change('title');

-- Newest-first paging over the whole log.
create index if not exists audit_log_created_idx on public.audit_log (created_at desc);
