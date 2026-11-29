-- ============================================================================
-- 0028_username_from_name.sql
--
-- New members got their username from the part of their email before the @.
-- Sign in with Apple's "Hide My Email" gives a random relay address
-- (fw2sgwpvgh@privaterelay.appleid.com), so those members got a random
-- username. Now the username comes from the person's name when the provider
-- sends one (Google, Apple and Discord do): "Paul Street" -> paul_street.
-- Then the email's local part (never for Apple relay addresses), then
-- user_<id>. Members can still change it in profile settings.
--
-- Same admin allowlist as 0002. The duplicate check is now case-insensitive
-- to match profiles_username_lower_key (0012), and names are capped at 30
-- characters to match the app's 3-30 rule.
-- ============================================================================

create or replace function public.handle_new_auth_user()
returns trigger
language plpgsql
security definer
set search_path = public, auth
as $$
declare
    admin_emails constant text[] := array['strepj@gmail.com'];
    full_name text;
    base_username text := '';
    final_username text;
    suffix int := 0;
    is_allowed boolean := false;
begin
    full_name := nullif(trim(coalesce(
        new.raw_user_meta_data->>'full_name',
        new.raw_user_meta_data->>'name',
        ''
    )), '');

    -- 1. From the person's name: lowercase, spaces to underscores, a-z0-9_ only.
    if full_name is not null then
        base_username := regexp_replace(lower(full_name), '\s+', '_', 'g');
        base_username := regexp_replace(base_username, '[^a-z0-9_]', '', 'g');
        base_username := trim(both '_' from regexp_replace(base_username, '_+', '_', 'g'));
    end if;

    -- 2. From the email, unless it's an Apple relay address (random).
    if length(base_username) < 3
       and new.email is not null
       and lower(new.email) not like '%@privaterelay.appleid.com' then
        base_username := regexp_replace(lower(split_part(new.email, '@', 1)), '[^a-z0-9_]', '', 'g');
    end if;

    -- 3. Fallback.
    if length(base_username) < 3 then
        base_username := 'user_' || substr(new.id::text, 1, 8);
    end if;

    base_username := left(base_username, 27);  -- room for a numeric suffix
    final_username := base_username;
    while exists (select 1 from public.profiles where lower(username) = lower(final_username)) loop
        suffix := suffix + 1;
        final_username := base_username || suffix::text;
    end loop;

    if new.email is not null then
        is_allowed := lower(new.email) = any (
            select lower(unnest(admin_emails))
        );
    end if;

    insert into public.profiles (id, username, display_name, avatar_url, is_admin)
    values (
        new.id,
        final_username,
        coalesce(full_name, final_username),
        new.raw_user_meta_data->>'avatar_url',
        is_allowed
    )
    on conflict (id) do nothing;

    return new;
end;
$$;
