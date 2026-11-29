-- ============================================================================
-- 0029_gun_club_tecmo.sql
--
-- Owner's request: add Gun Club and Tecmo Super Bowl to the game systems
-- (the picker on seasons, events, groups and profiles). Neither has editions.
-- Both go after the existing systems.
-- ============================================================================

insert into public.game_systems (slug, name, icon, display_order)
select v.slug, v.name, v.icon, v.ord
  from (values
      ('gun-club',         'Gun Club',         'Target', 8),
      ('tecmo-super-bowl', 'Tecmo Super Bowl', 'Trophy', 9)
  ) as v(slug, name, icon, ord)
 where not exists (select 1 from public.game_systems g where g.slug = v.slug);
