-- ============================================================================
-- 0025_more_agent_sources.sql — sources the owner added on 2026-11-28
--
-- * Warhammer Community blocks automated readers, so its news comes from the
--   official Warhammer YouTube channel (@officialwarhammer) plus the sites that
--   re-report it (Goonhammer, Bell of Lost Souls, Spikey Bits).
-- * Crown of Command (1990s Games Workshop, YouTube and podcast) and The
--   Independent Characters (40K podcast).
-- * D&D (2nd and 5th edition): D&D Beyond, EN World, Grognardia, Sly
--   Flourish, Dungeon Craft.
-- * ICv2 for hobby-games industry news (market reports, top-games lists).
-- * The Miniatures Page is switched off: it's mostly other publishers' and
--   historical releases, outside the club's games.
-- All feeds were checked on 2026-11-28; YouTube IDs came from the Data API.
-- ============================================================================

insert into public.agent_sources (name, source_type, url, channel_id, enabled, default_category_id, default_tags, config, notes)
select s.name, s.source_type, s.url, s.channel_id, true,
       (select id from public.news_categories c where c.slug = s.category),
       s.tags, s.config::jsonb, s.notes
from (values
    ('Warhammer (official YouTube)', 'youtube', 'https://www.youtube.com/@officialwarhammer', 'UCwdh3MTrFq3sXlB4ct8B-Fg', 'official_news', '{}'::text[], '{}',
        'Games Workshop''s own channel. Stands in for Warhammer Community, which blocks automated readers.'),
    ('Crown of Command Games', 'youtube', 'https://www.youtube.com/@thecrownofcommand5830', 'UC504rUqQda8H0uXRZajBL3g', 'community', '{oldhammer}'::text[], '{}', null),
    ('The Crown of Command Podcast', 'rss', 'https://anchor.fm/s/1f71c180/podcast/rss', null, 'community', '{oldhammer,podcast}'::text[], '{"max_items": 3, "item_hosts": ["podcasters.spotify.com", "creators.spotify.com", "anchor.fm"]}', null),
    ('The Independent Characters', 'rss', 'https://rss.libsyn.com/shows/49425/destinations/171273.xml', null, 'community', '{40k,podcast}'::text[], '{"max_items": 3, "item_hosts": ["theindependentcharacters.libsyn.com", "libsyn.com"]}', null),
    ('D&D Beyond', 'rss', 'https://www.dndbeyond.com/posts.rss', null, 'official_news', '{dnd}'::text[], '{}', null),
    ('EN World', 'rss', 'https://www.enworld.org/ewr-porta/index.rss', null, 'industry', '{dnd}'::text[], '{"max_items": 4}', null),
    ('Grognardia', 'rss', 'https://grognardia.blogspot.com/feeds/posts/default', null, 'lore', '{dnd,old school}'::text[], '{"max_items": 3}', null),
    ('Sly Flourish', 'rss', 'https://slyflourish.com/index.xml', null, 'community', '{dnd,5e}'::text[], '{"max_items": 3}', null),
    ('ICv2', 'rss', 'https://icv2.com/rss', null, 'industry', '{}'::text[], '{"exclude_pattern": "/articles/previews/", "max_items": 5}',
        'Hobby-games business news, including the quarterly top miniatures games lists. Comic previews are skipped.'),
    ('Dungeon Craft', 'youtube', 'https://www.youtube.com/@DungeonCraft1', 'UCD6ERRdXrF2IZ0R888G8PQg', 'community', '{dnd}'::text[], '{}', null)
) as s(name, source_type, url, channel_id, category, tags, config, notes);

update public.agent_sources
set notes = 'Off: the site answers automated requests with 403 Forbidden. Its news comes in through the official Warhammer YouTube channel and the sites that re-report it.'
where name = 'Warhammer Community';

update public.agent_sources
set enabled = false, notes = 'Off (owner, 2026-11-28): mostly other publishers'' and historical releases, outside the club''s games.'
where name = 'The Miniatures Page';
