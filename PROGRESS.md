# Build Progress

> Current state and next steps: `docs/HANDOFF.md`. How-to: `docs/RUNBOOK.md`.

A running log of what's been shipped, where things live, and the gotchas
that bit us. Read this **after** `CLAUDE.md` (which is the source-of-truth
spec) before starting a new phase.

---

## Active CPU: cached public pages (2026-12-16)

Vercel Hobby allows 4 CPU-hours per 30 days, and going over pauses the whole team. Every request used to render on the server because the root layout read `cookies()`.

- **Cached for an hour (ISR):** `/`, `/archive`, recaps, seasons, special events, reference pages, news articles, `/guide` and `/privacy`. `[slug]` pages render on their first visit. `/news`, `/events`, `/groups` and everything signed-in stay dynamic.
- **Reads:** `createPublicSupabase()` (anon key, no cookies), so RLS gives a cached page only what a signed-out visitor sees. `must()` throws on a failed read, so Next keeps the last good page instead of caching an empty one. CI has no database and sets `ALLOW_EMPTY_BUILD=1`; never set that on Vercel.
- **Who's signed in** comes from `SessionProvider` in the browser: `useSessionUser()`, `<AdminOnly>`, `<SignedIn>`. Signed-out visitors never download the Supabase client. Members' own next game day is swapped into the home hero the same way (`HomeHero`).
- **Votes:** `GET /api/votes?posts=` returns the visitor's own votes. A vote revalidates its article. The home page's order can lag by up to an hour.
- **Edits show right away** through `revalidateArchive()` and `revalidateNews(slug)` in `lib/revalidate.ts`.
- **Middleware** runs only on routes that read the session on the server, and skips prefetches.
- **`/api/auth/persist`:** Safari keeps cookies written by JavaScript for 7 days. When the browser refreshes a session, this route has the server write the cookies again, so members aren't signed out weekly.
- Drafts and archived posts have no `/news/<slug>` page any more, even for admins. Open them from `/news/admin`.

**Gotchas**

- **Never read `cookies()` or the session in the root layout or on a public page.** It makes the route dynamic again (in the root layout, every route). Check the build's route table: those pages must show ○ or ●, not ƒ.
- A new route that calls `getCurrentUser()` or `createServerSupabase()` must be added to the matcher in `middleware.ts`.
- Don't call `revalidatePath('/', 'layout')` for per-user changes: it drops every cached page.
- Content changed outside the site (a migration, the Supabase dashboard) takes up to an hour to show. Saving any season in the admin drops the home page and the whole archive at once; a redeploy drops everything.

## Phase 7, part 2: Lighthouse pass (PR #31)

Lighthouse 12, mobile, on `/`, `/archive`, a recap, `/news`, `/events` and `/guide`:

| | Performance | Accessibility | Best practices | SEO |
|---|---|---|---|---|
| Before (production) | 46–86 | 98–100 | 96 | 91–92 |
| After (local production build) | 69–90 | 98–100 | 100 | 100 |

- **Metadata in `<head>`:** Next 15 streams `<title>` and meta tags into the body for most user agents, Googlebot included, so Lighthouse counted the description as missing. `htmlLimitedBots: /.*/` in `next.config.mjs` puts them in `<head>` for everyone.
- **FingerprintJS** cost 3.5 s of main thread on `/news` (mobile CPU). It now starts on hover, focus or touch of the vote buttons, not on page load (`VoteControl.tsx`).
- **Images:** markdown images are lazy, decode async and use ImageKit `tr=w-1400` (`MarkdownRender`). Recap photos use `w-900`.
- **Fonts:** Source Serif 4 dropped the `opsz` axis. Preloaded fonts went from 342 KB to 193 KB.
- **Favicon:** `app/icon.svg` (gold shield on black). The missing `/favicon.ico` was the console error.
- **What's left:** LCP is about 4 s on simulated slow 4G. It's text (the page title or the nav's site name) waiting on CSS, fonts and JS, not an image. Further gains would mean dropping a web font or inlining CSS. Not worth it for now.

## Phase 7, part 1 — polish (0029–0030, PRs #29–#30)

- **0029:** Gun Club (`Target` icon) and Tecmo Super Bowl (`Trophy` icon) added to the game systems. Neither has editions.
- **Audit log (0030):** `audit_change()` triggers write to `audit_log` for archive content (seasons, events, reference pages, recap edits and deletes), recap reviews, news posts, admin grants, agent sources, game systems and editions, and deleted groups and game days. `action` is `<table>.<op>`, `actor_id` is `auth.uid()` (null = migration or service role), and `metadata` holds `label`, `slug`, `changed` (column names) and `status` {from, to}.
  - Updates that change nothing, or only `updated_at`, vote counts, `score`, `hot_score` or `last_run_at`, aren't logged. On profiles, only `is_admin` changes are logged.
  - Rows use `clock_timestamp()`, so a bulk change still pages in order.
  - Tests: `tools/sql-tests/tests/12-audit.mjs`.
- `/admin/audit` (`lib/audit.ts`): newest first, 50 a page (`?before=`), filters by area (`?area=archive|news|people|games|deleted`). It's linked from the admin dashboard.
- **Loading:** `<PageSkeleton>` (`packages/ui`) in `loading.tsx` files for the root and the main segments. Archive and news detail pages use `variant="detail" tone="light"`. The band must stay the first child of `<main>`, or it loses its full-bleed top margin.
- **Errors:** `app/error.tsx` ("Failed the roll", Try again) and `app/global-error.tsx`.
- **Toasts:** `<Notice>` shows `?notice=` as a toast (`app/_components/Toast.tsx`, 6 s, no animation), and errors stay inline. The toast strips `?notice=` with `history.replaceState`. Don't use `router.replace` here: it re-renders the server page without the notice and the toast disappears at once.
- **SEO:** `app/sitemap.ts` (public pages read with the anon key, so RLS decides what's listed), `app/robots.ts`, `app/opengraph-image.tsx` (the default share card), and `shareMeta()` in `lib/seo.ts` for titles, canonical URLs and OG/Twitter tags. A page that sets `openGraph` replaces the root's file-based card, so `shareMeta` names `/opengraph-image` itself when the page has no photo.
  - Robots patterns use `$` (`/*/new$`), or `/*/new` would block news slugs that start with "new".

## Apple sign-in, sign-in linking, member guide, mobile nav (0028, PR #26)

- Sign in with Apple is live. Members can link Google, Apple and Discord to one account (Settings → Ways to sign in).
- 0028 builds usernames from members' names, never from Apple relay addresses.
- `/guide` is the member guide.
- The phone menu now opens over the page, and the header sticks again.
- See `docs/HANDOFF.md` → Recent changes for the details and gotchas.

## Archive cleanup before Phase 7 (0027)

**2026-11-29**, branch `old-world-returns`. `0027_old_world_returns.sql` is generated from the live text (bodies set in full), so re-dump and regenerate it if anyone edits archive text in the admin first.
- New campaign **Old World Returns!** (2024, Feb–Dec): PJ's 2024 Old World games. The nine battle reports moved there from the Old World Campaign, and the "PJ's 2024 Old World Games" page became its overview (every game listed in one format, with the 2024 stats).
- The Old World Campaign's status page is now **Final Standings**: a table and per-army territories from the last update (July 20, 2025) of the campaign's Google Slides deck.
- Finished campaigns open with a `**Winner(s):**` line. Season I none, Season II Chaos (Mike Holstein, Justin Nolan, Paul Street, William Baucom), Season III Tyranids (Justin Nolan, Pat Morton), Old World Andrew Denson's Chaos Daemons (3 wins, 0 losses, 1 draw). The 40K winners come from the old site's home page.
- Proofreading pass over every season, page, recap and event: typos, "Daemon VP" pasted into non-Daemon reports, a duplicated paragraph, a Season II page that opened with "Season 3 Campaign", Phase Two's reinforcements naming the wrong faction, dead Google Sites `#h.` anchors and `carolinafirstandonly.com/...` links, and the stray "2024." footer.
- `tools/sql-tests/tests/10-old-world-returns.mjs` checks all of it.

## Phase 6 — AI news agent ✅ (live; PRs #22–#24)

**Built 2026-11-28** on branch `phase-6-news-agent` (PR #22). Migration 0024 is applied.

**No paid Claude API.** The owner didn't want to pay for API calls on top of the Claude subscription. So the site does the fetching, and a **Claude Code routine** (cloud, on the subscription) writes the drafts:
1. The routine, daily at 6 am ET, calls `GET /api/agent/candidates`. The site reads every enabled source, drops URLs already drafted or in `agent_seen_urls`, keeps at most `config.max_items` per source and 30 in all (newest first), and returns each item's text (up to 12,000 characters). This opens an `agent_runs` row.
2. The routine drafts the items worth sharing (newsworthiness 2 or more, on topic) with the six category slugs.
3. It calls `POST /api/agent/drafts` with `{ run_id, drafts, skipped }`. The site checks each draft comes from a known source's host, stores up to 15 in `agent_drafts`, puts the skipped URLs in `agent_seen_urls`, closes the run and notifies the admins. Nothing is ever published by the routine.
- Both endpoints need `Authorization: Bearer $AGENT_INGEST_SECRET` (32 random bytes, hex; set in every Vercel environment and `.env.local`; also in the routine's prompt). The secret can only read source items and add drafts to the review queue.
- `0024_news_agent.sql`: `agent_sources` (13 seeded, 10 on), `agent_drafts`, `agent_seen_urls`, `agent_runs`. RPCs `publish_agent_draft` (admins), `notify_admins` and `agent_month_cost` (service role; the cost column is unused now that runs are free). SQL checks: `tools/sql-tests/tests/09-news-agent.mjs`.
- Routes: `/api/agent/candidates`, `/api/agent/drafts`, `/news/admin/drafts` (queue, recent runs, recently reviewed), `/news/admin/drafts/[id]` (editor with the source beside it), `/news/admin/sources`. The empty `apps/agent` scaffold was deleted.
- `0025_more_agent_sources.sql` (owner's additions): the official Warhammer YouTube channel (stands in for Warhammer Community), Crown of Command (YouTube and podcast), The Independent Characters, D&D sources (D&D Beyond, EN World, Grognardia, Sly Flourish, Dungeon Craft) and ICv2 (industry). The Miniatures Page switched off (outside the club's games). 19 of 23 sources on. The routine's prompt limits drafts to the club's games: 40K, AoS, The Old World, Warhammer Fantasy 4th–8th, Warhammer Renaissance, Epic 40K/NetEpic/Net Epic Armageddon, Battlefleet Gothic (newest fan rules), D&D 2e and 5e.
- Each candidate carries `source_id`, and the routine echoes it back. A draft's URL must be on that source's host, in its `config.item_hosts` (podcast episodes live on Spotify or libsyn), or on YouTube for a YouTube source.
- `scripts/resolve-youtube-channels.mjs` resolves handles to channel IDs. `YOUTUBE_API_KEY` ("CFO news agent (YouTube)", restricted to the YouTube Data API) is set everywhere.

Gotchas:
- Warhammer Community 403s automated clients and DakkaDakka is behind a Cloudflare challenge: seeded off. Don't try to get around either.
- Bell of Lost Souls articles are behind Cloudflare, but its feed isn't, so its items carry the feed summary.
- The Miniatures Page is http only and ISO-8859-1. `fetchText` decodes by the declared charset. Its items are undated, so they sort last.
- YouTube's public `feeds/videos.xml` returns 503 now and then. With `YOUTUBE_API_KEY` set, the Data API goes first.
- The Vercel CLI is linked at the repo root, not `apps/web`.
- A first build of this called the Claude API from a Vercel cron. That was removed before merge, along with `@anthropic-ai/sdk`.

---

## Phase 5 — News + voting ✅

**Shipped 2026-11-28** (PR #19). Migration 0022 applied. Tested live in Chrome on localhost: wrote and published a post, voted up, switched to down, cleared, reloaded (your vote is remembered), filtered by tag and category, archived it (the post 404s publicly).

- `0022_news.sql`: `news_categories` (six; no `battle_report`, owner decision), `news_posts` (generated `score` column, `hot_score`), `news_votes`, `news_vote_log` (rate limit). The trigger keeps the counts and `hot_score` current; a direct update can't set the counts (`pg_trigger_depth()` guard). RPCs `cast_news_vote` and `my_news_votes` are service role only.
- Hot score is Reddit's formula, not the HN-style one sketched in `CLAUDE.md`, so it never needs recomputing over time.
- Voting is anonymous (owner decision). `/api/votes` takes a FingerprintJS v5 visitor ID (MIT, `monitoring: false`) on the first vote, then uses the httpOnly `cfo_vid` cookie. The visitor ID and the IP are HMAC'd with `FINGERPRINT_HMAC_SECRET`. The rate limit is 30 votes per IP per 10 minutes, kept in the database so it works across serverless instances. Cross-site POSTs are refused.
- Routes: `/news` (`?sort=top|new`, `?category=`, `?tag=`, `?cursor=`), `/news/[slug]`, `/news/admin`, `/news/admin/new`, `/news/admin/[id]/edit`. The admin dashboard has a News card with the draft count. Code: `apps/web/lib/news.ts`, `app/news/_components/VoteControl.tsx`.

Gotchas:
- PostgREST sends float8 values back rounded, so a cursor on `hot_score` can't use `eq`. `listNews` matches within 1e-6 instead.
- SQL checks: 26 in `tools/sql-tests/tests/07-news.mjs` (116 in all).

---

## Phase 3 — Game days + RSVPs ✅

**Shipped 2026-11-27** (PR #10, #11). Migration 0013 applied. Tested live in Chrome: plan, RSVP with role and note, .ics, Google/Outlook links, private feed without a session, edit (SEQUENCE bump), cancel and restore, and that a hidden game day doesn't leak to signed-out visitors.

- `0013_events.sql`: events, event_roles, event_rsvps, event_invites, user_calendar_feeds. RPCs: `rsvp` (locks the event row; capacity + per-role limits; waitlist with stable positions), `invite_to_event`, `uninvite_from_event`, `cancel_event`, `restore_event`, `rotate_calendar_feed`, `delete_calendar_feed`, `calendar_feed_events`. Waitlist promotion runs when a 'yes' leaves, capacity grows, or a role's limit changes. `ics_sequence` bumps on time/place/title/cancel changes so calendar apps take the update.
- Notifications: new group game day (group members), RSVP yes (organizer), promoted off waitlist, invited, time/place changed, cancelled, back on.
- Routes: `/events`, `/events?when=past`, `/events/new` (`?group=<slug>` preselects), `/events/[slug]`, `/events/[slug]/edit`, `/events/[slug]/ics`, `/api/calendar/<token>.ics` (personal subscription feed, no session needed).
- Add to calendar: Google + Outlook template links, .ics download for Apple; subscribe-all feed in `/profile/settings#calendar` (webcal:// for Apple, Google `cid=` and Outlook `addfromweb` links).
- Group pages list upcoming game days; group admins set default roles (group_role_templates) that prefill new game days.
- Home hero features the next visible game day; running campaigns sit under it.
- All times are entered and shown in Eastern (`lib/time.ts`, DST-safe two-pass offset); ICS uses UTC.

Gotchas:
- A query string after a `#fragment` is part of the fragment. Redirects to `/profile/settings#calendar` put `?notice=` before the hash.
- Escaping in ICS: `,` `;` `\` and newlines in TEXT values; lines fold at 75 octets.
- SQL exercised in PGlite: 43 checks (role and capacity waitlists, promotion order, re-RSVP keeps position, hidden-event invites, uninvite drops RSVP, cancel blocks RSVP, feed token isolation).

---

## Phase 2 — Groups + Profiles ✅

**Shipped 2026-11-27** (PR #7, #8). Migrations 0010–0012 applied.

- `0010_current_campaigns.sql`: `seasons.status` (`active`/`completed`) + `external_url`; seeds Campaign of the Burning Star (campaign-chronicle.app) and Curse of Strahd as active. Home hero features active campaigns; sidebar splits Campaigns and Events.
- `0011_groups.sql`: groups, group_members, group_join_requests, group_invites (direct + link), group_pinned_posts, group_role_templates. Membership changes only via RPCs: `join_group`, `cancel_join_request`, `decide_join_request`, `invite_member`, `decline_invite`, `create_invite_link`, `revoke_invite`, `redeem_invite_link`, `invite_link_preview`, `leave_group`, `set_member_role`, `remove_member`. Each notifies the people involved.
- `0012_profile_guard.sql`: **security fix**. `profiles_update_own` let users set their own `is_admin`; a trigger now pins `is_admin`/`banned_until` for non-admins. Unique index on `lower(username)`.
- Routes: `/groups`, `/groups/new`, `/groups/[slug]`, `/groups/[slug]/manage` (requests, invites, links, members/roles, pinned posts, settings, delete), `/groups/invite/[token]`, `/profile/[username]`, `/profile/settings`, `/profile/notifications`. Nav has a bell with the unread count.
- Auth honours a same-site `?next=` through email, OAuth and the callback (open redirects blocked).
- Mutations are plain form actions that redirect back with `?notice=`/`?error=`; Postgres `raise exception` text is written to be shown to people.

Gotchas:
- RLS `select` policies that look the row up through a helper function fail on `INSERT ... RETURNING`: the new row isn't in the helper's snapshot. `groups_read` checks `visibility`/`created_by` on the row first.
- SQL was exercised in PGlite with stubbed `auth.uid()` (no Docker here): 40 checks across join/request/invite/link/role/remove/leave and RLS denial cases.

---

## Redesign — "war table" ✅

**Shipped 2026-11-26** on branch `redesign-war-table`. Prototype: https://claude.ai/artifact/Ern83beTk54LiViYAJJ1CE

- New tokens + fonts (Archivo / Source Serif 4 via `next/font`), see `CLAUDE.md` → Design System.
- New `@cfo/ui` pieces: `MatBand`, `PageHead`, `EmptyState`, `WarTable`, `Select`, `buttonClasses()`; `Button` gained `outline`.
- Every page moved off the parchment palette (mechanical class rename), and the public pages were rebuilt: home (war table hero + battle reports + campaign timeline), archive index, season, event, recap, reference page, 404.
- `lib/markdown.ts`: `firstImageUrl`, `excerpt`, `sizedImage` (ImageKit `tr=w-`), `stripLeadingTitle` (seeded bodies repeat their title as `# H1`).
- `lib/archive.ts`: `getLatestRecaps`, `getCampaignTimeline`, `campaignHref`.
- Nav now lists Events / Calendar / Groups / News; those routes 404 until their phases ship.

Gotchas:
- `.cfo-band` breaks out with `margin-inline: calc(50% - 50vw)` and `body { overflow-x: clip }`. Do **not** also pad it — the inner wrapper supplies the max-width + gutter, or bands indent 24px past the nav.
- Migrated recaps have `author_id = null` and `published_at` = migration date, so the recap page only shows the published date when there's an author.

---

## Phase 1 content migration ⏳

**Merged** (PR #5). Migrations 0001–0009 are all applied on the hosted project (verified 2026-11-26).

### What it ships

| Area | State |
|---|---|
| `0005_archive_pages.sql` — `archive_pages` table for unstructured reference docs (campaign rules, player hubs, faction guides). Public read, admin write. | ✅ in repo |
| `0006_seed_archive_content.sql` — UPDATEs seasons 1/2/3 with real names + descriptions, renames `special-event-1/2/3` → `showdown-at-snyders` / `old-alliances` / `drafted`, INSERTs 11 S2 recap rows + 6 S2 reference pages. 1412 lines, generated. | ✅ in repo |
| `apps/web/app/archive/pages/[slug]/page.tsx` — renders an `archive_pages` row via `MarkdownRender`. Archive index gains a Reference section listing pages. | ✅ in repo |
| `archive_pages` row in `packages/database/src/types.ts` (with `Relationships: []`). | ✅ in repo |
| `tools/migrate-google-site/src/takeout.ts` — reads Google Sites Takeout HTML pages from disk, uploads images to ImageKit with positional naming, emits a manifest mapping each slug to its cleaned markdown + image URLs. | ✅ in repo |
| `tools/migrate-google-site/src/rewrite-links.ts` — rewrites `[text](Page Name.html)` style takeout links to live `/archive/...` routes. | ✅ in repo |
| `tools/migrate-google-site/src/build-migration.ts` — emits `0006_seed_archive_content.sql` from the takeout output + the hand-curated Showdown markdown. | ✅ in repo |
| Migrations pushed to Supabase | ✅ |

### How to push the migrations

```bash
SUPABASE_DB_PASSWORD=<pwd> supabase db push --workdir packages/database
```

That applies 0005 then 0006 in order. Existing row IDs survive the slug
renames (UPDATE in place), so FKs in `recap_submissions` or future
submissions stay linked.

### Gotchas surfaced this phase

- **Google Sites Takeout `<img>` tags carry no `alt` text.** The extractor leaves images as plain `![](url)` and figcaptions need to be added manually after the fact. Showdown was done by hand for that reason.
- **The "real" page heading isn't always the first or last `<h1>` in a takeout page.** Several Season 2 / S2 pages had a "Season 3 Campaign" callout at the top with its own `<h1>`. Cutting at the *element wrapping `role="main"`* turned out to be the reliable anchor — the first attempt (`lastIndexOf('<h1')`) sliced off most of the body.
- **Several pages in the takeout are genuine stubs.** Bills's Dark Angels, Mike's Death Guard, Colby's Orks, all Player Hub / Player Faction pages — these were placeholder rows on the original Google Sites with no body content. The migration writes them with a placeholder note rather than dropping the rows (other migrated pages link to them).
- **`tsconfig` in `tools/migrate-google-site` has `noUncheckedIndexedAccess` on**, so every `obj[key]` and `arr[i]` widens to `T | undefined`. Defensive `if (!x) continue` checks or non-null assertions are required.

---

## Phase 1 — Archive ✅

**Shipped 2026-05-23.** Builds + typechecks clean. Public archive renders
with seeded shells; the recap submission and admin review queue are wired
end-to-end but pending real content/photos to exercise.

### What's actually in the repo

| Area | State |
|---|---|
| `packages/database` migrations `0003_archive.sql` (seasons, archive_events, recaps, recap_submissions + RLS + slugify/unique_recap_slug helpers + `publish_recap_on_approval` + `notify_admins_on_recap_submission` + `notify_submitter_on_recap_review` + `touch_updated_at`), `0004_seed_archive_shells.sql` (3 season + 3 event shells with placeholder markdown) | ✅ |
| `packages/database/src/types.ts` extended with seasons/archive_events/recaps/recap_submissions and `RecapPhoto`. **Important:** every table now carries `Relationships: []` — without it, postgrest-js v2.106 silently degrades query types to `never` | ✅ |
| `packages/ui` — `MarkdownRender` (react-markdown + remark-gfm + rehype-raw + rehype-sanitize w/ figure/figcaption/img whitelist) + `MarkdownEditor` (`@uiw/react-md-editor` via `next/dynamic`, ssr: false) + parchment `.cfo-prose` styles + editor theme | ✅ |
| `apps/web` routes — `/archive`, `/archive/seasons/[slug]`, `/archive/events/[slug]`, `/archive/recaps/[slug]`, `/archive/submit` (+`/thanks`), `/archive/pending`, `/admin` (small dashboard) | ✅ |
| `apps/web/lib/archive.ts` — server-side query helpers (`getSeasons`, `getArchiveEventBySlug`, `getRecapBySlug`, `getRecapTargets`, etc.) | ✅ |
| Submission server action `apps/web/app/archive/submit/actions.ts` + client form `SubmitRecapForm.tsx` | ✅ |
| Admin review actions `apps/web/app/archive/pending/actions.ts` (approve / reject / edit) + client card `PendingSubmissionCard.tsx` | ✅ |
| ImageKit integration — `/api/imagekit/auth` mints HMAC-SHA1 signed upload tokens; `_components/PhotoUploader.tsx` POSTs directly to `upload.imagekit.io/api/v1/files/upload`. No SDK. Auth-gated. | ✅ |
| Google Sites scraper at `tools/migrate-google-site/` (Playwright + turndown + turndown-plugin-gfm) — produces a single reviewable JSON file. Workspace package; see its README. | ✅ |

### Decisions locked in Phase 1

- **Photo host: ImageKit.io.** Cloudinary's free tier was already used for another project. Picked ImageKit over Vercel Blob (no transforms) and Supabase Storage (in-stack but felt better to isolate user uploads from the database). Free tier covers 20GB storage + 20GB bandwidth. Three env vars: `NEXT_PUBLIC_IMAGEKIT_PUBLIC_KEY`, `NEXT_PUBLIC_IMAGEKIT_URL_ENDPOINT`, `IMAGEKIT_PRIVATE_KEY`.
- **Content migration: Playwright scrape → JSON for manual review.** Reviewed JSON gets folded into a later `0005_seed_archive_content.sql` migration that UPDATEs the shells from `0004_seed_archive_shells.sql`.
- **`@supabase/ssr` upgraded 0.5.2 → 0.10.3** and `@supabase/supabase-js` pinned to `^2.106.1`. The newer `supabase-js` added generic args to `SupabaseClient<...>` that the old `ssr@0.5.2` mis-passes — net effect was every `from()` returning `never`. The bump is the fix.

### Routes that exist now (Phase 1 additions)
```
/archive
/archive/seasons/[slug]
/archive/events/[slug]
/archive/recaps/[slug]
/archive/submit            (auth required)
/archive/submit/thanks
/archive/pending           (admin only)
/admin                     (admin only — index card list)
/api/imagekit/auth         (auth required)
```

### Gotchas surfaced this phase

- **`Relationships: []` is load-bearing.** `postgrest-js` v2.106's `GenericTable` constraint requires it; missing the property makes the table fail constraint matching and the schema generic resolves to `any/never`. Every table type in `types.ts` now has it.
- **`@supabase/ssr@0.5.2` is incompatible with the v2.106+ `SupabaseClient` generic shape.** Bump ssr to 0.10.x.
- **`@uiw/react-md-editor` blows up under SSR** (reads `navigator` at module load). Use `next/dynamic({ ssr: false })`. That's why `@cfo/ui` now lists `next` as a peer dep — alongside `@cfo/database`'s prior peer.
- **The Google Sites scraper does NOT migrate image binaries.** `images[]` in the output JSON contains the Google-hosted URLs. Re-uploading them to ImageKit is a manual step (do it via the `PhotoUploader` once a recap exists, or via ImageKit's web UI when seeding directly from the JSON).
- **Tailwind v4 `@source` path:** `apps/web/app/globals.css` still has `@source "../../../packages/ui";` — pulling in `@uiw/react-md-editor`'s injected utilities did NOT require another `@source` entry because its CSS is imported directly inside `MarkdownEditor.tsx`. If we later switch to tree-shaking its CSS via Tailwind utilities, that'll change.

---

## Phase 0 — Foundation ✅

**Shipped 2026-05-22.** Smoke-tested end-to-end: signup → profile auto-create
→ admin allowlist match → admin chip rendered.

### What's actually in the repo

| Area | State |
|---|---|
| pnpm workspaces (`apps/{web,agent}` + `packages/{database,ui,shared}`) | ✅ |
| `apps/web` Next.js 15 shell — layout, home, `/auth/{login,signup,callback}`, `/api/auth/signout`, `/profile`, `not-found` | ✅ |
| `apps/agent` placeholder — `/api/cron/run`, `/api/trigger` both return 501 | ✅ |
| `packages/database` — `0001_init.sql` (profiles, notifications, audit_log + RLS + ensure_profile_on_auth trigger), `0002_admin_allowlist.sql` (function-embedded allowlist) | ✅ |
| `packages/database` Supabase SSR clients — `browser.ts`, `server.ts`, `middleware.ts`, plus `createServiceSupabase()` for service-role calls | ✅ |
| `packages/ui` design system — `Button`, `Card+sub`, `Input/Textarea/Label`, `NavBar`, `Footer`, `Container`, `Badge`, `Skeleton`, tokens, `styles.css` | ✅ |
| `packages/shared` — `cn`, `SITE_NAME`, `GAME_SYSTEMS`, `NEWS_CATEGORIES`, `adminEmails()`, `isAdminEmail()` | ✅ |
| Mobile-friendly nav with hamburger drawer | ✅ |
| `.github/workflows/ci.yml` — typecheck + build both apps | ✅ |

### Routes that exist
```
/                       home (hero + 3 pillars + 2 campaign cards + Phase 0 banner)
/auth/login
/auth/signup
/auth/callback          PKCE code exchange
/api/auth/signout
/profile                placeholder, requires auth
/_not-found
```

Stubs for Phase 6:
```
agent/api/cron/run      → 501 not_implemented
agent/api/trigger       → 501 not_implemented
```

---

## Environment & infrastructure decisions

### Supabase — hosted, not local
- **No Docker / Colima / OrbStack on this machine.** Chose the hosted
  Supabase project over installing a container runtime.
- Project ref: `ffzmongphrwovudnrhwv` (region us-east). Postgres 17.
- Linked via `supabase link --project-ref ffzmongphrwovudnrhwv` from
  `packages/database`. Push migrations with:
  ```bash
  SUPABASE_DB_PASSWORD=<pwd> supabase db push --workdir packages/database
  ```
- `pnpm db:start/stop/reset` scripts in `package.json` assume local — they
  won't work in this environment. Use `db push` instead.
- Types are regenerated with:
  ```bash
  supabase gen types typescript --project-id ffzmongphrwovudnrhwv --schema public \
    > packages/database/src/types.generated.ts
  ```
  This works without `supabase login`. Hand-written `types.ts` is kept as
  the canonical import path — swap it for `types.generated.ts` once we
  trust the generator's shape (not yet wired).

### Where env vars live
- **`.env.local` is in `apps/web/`, NOT at the workspace root.** Next.js
  only reads env files from the app directory. The first attempt put it
  at the root and middleware errored with "Your project's URL and Key are
  required to create a Supabase client".
- The `agent` app would need its own `apps/agent/.env.local` when Phase 6
  comes online.

### Auth providers
- Email/password works (with confirmations toggled OFF in the Supabase
  dashboard during the Phase 0 smoke test).
- Google / Discord buttons are rendered in the auth form but the
  corresponding providers are **not yet enabled in the Supabase dashboard**.
- Apple Sign-In requires an Apple Developer account ($99/yr) — deferred.
  Button is shown as disabled "(coming soon)".

### Admin allowlist
- The spec says "promote via `NEXT_PUBLIC_ADMIN_EMAILS` env var" but
  hosted Supabase **blocks `alter database ... set` even for the postgres
  role**, so the GUC-based pattern in `0001_init.sql` is dead on arrival.
- Migration `0002_admin_allowlist.sql` hardcodes the allowlist inside
  `handle_new_auth_user()`:
  ```sql
  admin_emails constant text[] := array['strepj@gmail.com'];
  ```
  To add/remove admins, write a new migration that recreates the function.
- The env var `NEXT_PUBLIC_ADMIN_EMAILS` is still set in `.env.local` and
  read by `isAdminEmail()` in `@cfo/shared`, but it's no longer the source
  of truth for the trigger — the function is.

---

## Deployment — Vercel

- Hosted at https://carolinafirstandonly.vercel.app (production)
- Project: `paheejs-projects/carolinafirstandonly` (org ID `team_fej3dRHVSy48d1vL7S03zKkK`, project ID `prj_tqn3WbPGORzDJr92srj3UAScsUWe`)
- Linked to the GitHub repo — pushes to `main` auto-deploy via Vercel's Git integration
- Root Directory: `apps/web`. Framework auto-detected as Next.js. No `vercel.json` — Vercel handles the pnpm workspace install at the repo root + builds at `apps/web` automatically.
- Env vars: synced for **Production** and **Development**. **Preview** environment is unset; preview deployments from feature branches won't have Supabase config until you add them per-branch (see Gotcha 6 below).

To redeploy via CLI: `cd <repo root> && vercel deploy --prod`. Don't run from `apps/web` — the CLI will treat it as a non-monorepo project and fail.

## Gotchas to not relearn

### 1. Tailwind v4 `@source` path is relative to the CSS file
`apps/web/app/globals.css` needs **three** `../` to reach the workspace
root and find `packages/ui`:
```css
@source "../../../packages/ui";
```
Two `../` resolves to `apps/packages/ui` (nonexistent). Tailwind silently
finds nothing and any utility class used inside `packages/ui` (e.g.
`md:flex`, `sticky`, `h-7`, `text-[11px]`) is missing from the generated
CSS. Symptom: things look unstyled even though `@layer components`
classes (defined in CSS) still work.

### 2. Tailwind v4 arbitrary `shadow-[]` with commas inside `rgba()` breaks
Tailwind's parser splits on commas without respecting parens. So this:
```tsx
className="shadow-[0_2px_0_0_var(--color-forest-dark),0_4px_10px_-2px_rgba(31,51,32,0.35)]"
```
gets dropped silently. Hover/active states never apply.

**Fix:** define button styles as real CSS in `@layer components`
(see `.cfo-btn--primary` et al. in `packages/ui/src/styles.css`) and
have `Button.tsx` apply the class. Same goes for any other multi-shadow
declarations.

### 3. Hosted Supabase strips superuser privileges
Migrations that work locally but fail on hosted:
- `alter database ... set <guc>` — blocked, raises `insufficient_privilege`
- Likely also: `create extension` for non-allowlisted extensions, `alter
  system`, anything touching `pg_*` system catalogs

If a migration needs config, embed it in a function body or write to a
table. The `0001_init.sql` migration catches the alter-database failure
with a `raise notice` so it doesn't abort the rest.

### 4. SSR cookie API: use `getAll`/`setAll`, not `get`/`set`/`remove`
`@supabase/ssr@0.5.x` accepts both the deprecated three-method API and
the new `getAll`/`setAll` API as a discriminated union. TypeScript can't
infer which one you're implementing from inline callbacks → implicit-any
errors on the parameter. Either type them explicitly or use the new
API (we chose the new one — see `packages/database/src/server.ts`).

### 5. Next.js auto-edits `tsconfig.json` and `next-env.d.ts` on first build
Don't be alarmed when `allowJs: true` and a `<reference path>` line appear
after the first `next build`. Those are Next-added; leave them in.

### 6. Vercel monorepo: `vercel link` from the app dir is a trap
Linking from `apps/web` creates a project whose Root Directory is
unspecified (= repo root in Vercel's eyes), and CLI deploys from there
only upload that subdirectory — so workspace deps don't resolve and the
build tries `npm install`. Fix:

1. `vercel link` from the repo root (so `.vercel/project.json` lives at the root).
2. Set Root Directory to `apps/web` server-side. The CLI doesn't expose a command
   for this — PATCH the project via the API:
   ```bash
   TOKEN=$(jq -r .token < "$HOME/Library/Application Support/com.vercel.cli/auth.json")
   curl -X PATCH "https://api.vercel.com/v9/projects/<projectId>?teamId=<teamId>" \
     -H "Authorization: Bearer $TOKEN" \
     -H "Content-Type: application/json" \
     -d '{"rootDirectory":"apps/web"}'
   ```
3. **Do not** ship a `vercel.json` with `buildCommand`/`installCommand` overrides
   for a pnpm workspace; let Vercel's framework auto-detection handle it.
4. Deploy from the repo root with `vercel deploy --prod` (not from `apps/web`).

### 7. Vercel CLI's `env add NAME preview` won't default to "all branches"
Despite the CLI help saying "omit branch for all Preview branches," omitting
errors. Workaround: add env vars for `production` and `development` only;
add `preview` per-branch when you start using preview deployments
(`vercel env add NAME preview <branch>`).

---

## What's NOT done (deferred to later phases)

These are intentional — they're either Phase-2+ work or unblocked-but-not-needed:

- Schema for `groups`, `events`, `news_*`, `agent_*`, `calendar_*` —
  **Phase 2+**.
- Generated DB types haven't replaced the hand-written `types.ts` yet
  (no schema churn justifies the swap yet — note the `Relationships: []`
  fix would need to be preserved or the generator would emit them too).
- OAuth providers (Google, Discord) not enabled in Supabase dashboard.
- ImageKit env vars not yet set in Vercel — uploads will 500 until
  `NEXT_PUBLIC_IMAGEKIT_PUBLIC_KEY`, `NEXT_PUBLIC_IMAGEKIT_URL_ENDPOINT`,
  and `IMAGEKIT_PRIVATE_KEY` are added (Production + Development).
- Anthropic API not called (Phase 6 agent).
- Google Sites content not yet ingested — run `tools/migrate-google-site`
  when ready and write `0005_seed_archive_content.sql` to UPDATE the shells.

---

## Open items the next phase needs decided

From `CLAUDE.md`'s "Open Items the Builder Should Surface":

1. News categories → **decided Phase 5:** `official_news, tactics,
   painting, lore, community, industry` (no `battle_report`).
2. Cloudinary vs Supabase Storage → **decided Phase 1: ImageKit.io.**
3. Google Sites content extraction → **decided Phase 1: Playwright
   scrape into JSON for review.**

---

## How to start a new conversation for Phase 2

In the new session, this is what to load and in what order:

1. `CLAUDE.md` (auto-loaded — it's the source-of-truth spec)
2. `PROGRESS.md` (this file — current state + gotchas)
3. `README.md` (commands + setup)

Then look at:
- `packages/ui/src/index.ts` to see what primitives already exist
- `packages/database/supabase/migrations/` to see what's been applied
- `apps/web/lib/archive.ts` for the per-feature data-access pattern
  (mirror this when building groups/events lib helpers)
- `apps/web/app/archive/submit/` for the server-action + client-form
  pattern (mirror it for `/groups/new` and `/events/new`)

Phase 2 starting point:
- Add migration `0005_groups.sql` (groups, group_members,
  group_pinned_posts, group_role_templates per `CLAUDE.md`)
- Build `/profile/[username]` and `/profile/settings` (settings is a
  partial — Phase 4 fills in calendar connections)
- Build `/groups`, `/groups/new`, `/groups/[slug]` with pinned-posts CRUD
- Add `Avatar`, `Dialog`, `Select`, `Checkbox`, `Radio`, `Tabs` to
  `@cfo/ui` if needed (Modal is required for group settings invitations)
