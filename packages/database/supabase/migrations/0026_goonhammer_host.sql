-- ============================================================================
-- 0026_goonhammer_host.sql — Goonhammer's feed now links its articles on
-- tabletopbattles.com (seen 2026-11-29 on the news agent's first run), so the
-- site rejected those drafts as "not from a known source". Accept that host.
-- ============================================================================
update public.agent_sources
set name = 'Goonhammer (Tabletop Battles)',
    config = config || '{"item_hosts": ["tabletopbattles.com"]}'::jsonb
where name = 'Goonhammer';
