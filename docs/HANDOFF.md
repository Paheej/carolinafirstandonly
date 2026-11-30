# Handoff: where things stand

Read this first in a new session, then `docs/RUNBOOK.md` (how to do things) and `PROGRESS.md` (what each phase shipped, plus gotchas). `CLAUDE.md` is the original spec.

_Last updated 2026-11-29 (Phase 7 done, site launched on the bare domain)._

## Start here (next session)

**Phases 0–7 are live.** Phase 7 (polish and launch, `CLAUDE.md` → Build Order):

1. ✅ Audit log UI (`/admin/audit`, triggers in 0030).
2. ✅ Skeleton loading states.
3. ✅ Error boundaries and toast notifications.
4. ✅ Sitemap, robots.txt and OpenGraph metadata, `/guide` and `/privacy` included. Items 1–4 shipped in PR #30 (see `PROGRESS.md` → Phase 7, part 1).
5. ✅ Lighthouse pass (PR #31): accessibility 98–100, best practices and SEO 100, performance 69–90. See `PROGRESS.md` → Phase 7, part 2.
6. ✅ **DNS cutover (2026-11-29).** `carolinafirstandonly.com` serves the new site, and `www` redirects to it. Details are in `RUNBOOK.md` → DNS. Google sign-in was checked live on the bare domain.

**Phase 7 is done.** Left for the owner to decide:
- Whether to switch the Google Branding home page and privacy links to the bare domain. That may trigger a branding re-review.
- Whether to delete the old Google Site. Nothing on the new site depends on it: all 196 images are on ImageKit. Some archive pages link to Google Docs, Sheets, Slides and Drive files, which live in Drive, not on the site.

The owner sends "nits" in batches between phases. Do each batch on one branch and one PR, check it in Chrome, then ask before merging. They usually say yes.

## State

| Area | State |
|---|---|
| Phases 0–6 | Shipped and live: archive, war-table redesign, groups and profiles, game days (RSVPs, waitlists, calendar feeds), calendar busy-time sync with "Who's free", news and voting, and the AI news agent. The "CFO news agent" routine (`trig_013uA7AGZFDrmFXRB17M3Y1V`) runs daily at 6 am ET, and drafts show up at `/news/admin/drafts`. |
| Migrations | **0001–0030 applied** on the hosted Supabase project. The next one is `0031`. |
| Production | `main` auto-deploys to **https://carolinafirstandonly.com** (also `www`, `new.` and `carolinafirstandonly.vercel.app`) |
| Bare domain | Live on Vercel since 2026-11-29. The old Google Site is no longer served there. |
| Sign-in | **Google, Discord, Apple and email/password all work** (verified 2026-11-29). Members can link several sign-in methods to one account under Settings → Ways to sign in. That uses Supabase manual linking, which is on. The owner's account (Paheej) has all four linked. |
| Tests | `pnpm test:sql` (183 database checks, also run in CI), `pnpm typecheck`, `pnpm --filter @cfo/web build`, `pnpm shots --base <url> <paths>`. |
| Old Google Site | **Fully migrated.** Only the index pages (Home, 40k Seasons, Events) were skipped. |

## Recent changes (2026-11-29, PRs #25–#27)

- **Archive (0027):** Old World Returns!, Old World final standings, campaign winners, and a proofreading pass.
- **Sign in with Apple:**
  - It's live. The Apple IDs and the location of the key file are in `RUNBOOK.md` → Accounts.
  - **The client secret expires 2027-05-31.** A reminder is in the owner's Google Calendar for 2027-05-24. To regenerate it, run `node scripts/apple-client-secret.mjs --team SNSNF4D835 --key-id C94D8ZRB9K --client-id com.carolinafirstandonly.signin --p8 ~/.apple/AuthKey_C94D8ZRB9K.p8`, copy it with `pbcopy`, and have the owner paste it into Supabase → Authentication → Providers → Apple → Secret Key. Claude may not type secrets into forms.
  - Apple's private email relay isn't registered, because the site sends members no email. Register `carolinafirstandonly.com` in the Apple portal if email notifications are ever added.
- **Ways to sign in** (`apps/web/app/profile/settings/SignInMethods.tsx`) uses `linkIdentity`/`unlinkIdentity`, and the last method can't be removed. Linking fails if that login already owns another account: delete the stray account first (ask the owner). `/auth/callback` now passes provider errors through as `?error=`.
- **Usernames (0028):** they're built from the member's name ("Paul Street" → `paul_street`), then from the email's local part (never an `@privaterelay.appleid.com` address), then `user_<id>`. They're capped at 27 characters plus a number for duplicates, and the duplicate check ignores case. Accents are stripped rather than transliterated ("Zoë" → `zo`). Tests: `tools/sql-tests/tests/11-username-from-name.mjs`.
- **Member guide** at `/guide` (`apps/web/app/guide/page.tsx`), linked as "Guide" in the nav and "Member guide" in the footer. **Update it whenever a feature changes.** It quotes real button labels.
- **Mobile nav fix:**
  - A global rule in `packages/ui/src/styles.css` gave `header` `position: relative; z-index: 1`. That drew the phone menu under `<main>` and stopped the header sticking. `header` is now out of that rule.
  - The desktop nav starts at `lg` (it was `md`), because five links and the user cluster overflowed at about 780 px.
- **Testing phone widths:** resizing Chrome doesn't work through Claude in Chrome. Instead, load the page in a 390 px-wide same-origin `<iframe>` with `javascript_tool` and zoom the screenshot.

## Owner decisions to remember

- No paid Claude API. Anything that needs Claude runs as a Claude Code routine on the subscription.
- Never use Carolina blue. The palette is Wake Forest black and old gold.
- Outlook calendar sync is out of scope. The Google calendar scopes stay **unverified on purpose**, since the owner accepted the warning screen and the 100-user cap.
- The owner doesn't want "paste a link" as a main path: iCloud is the only link-based connection.
- Keep numbered 40K editions.
- Old World Campaign: the status "completed" and its placement were assumptions, and the winner is unknown. Ask if the owner wants it changed.

## Waiting on the owner

0. **Phase 6:** a link to "Tabletop Gaming - The Australia Channel" if they want it (couldn't find it).

1. **Curse of Strahd details** (start date, DM, write-up). The season row `curse-of-strahd` has only a one-line description.

## Not yet verified

- The waitlist and notifications with two real accounts. The logic passes `pnpm test:sql`, but nobody has tried it live with a second person. Suggested test: sign in with Discord in a private window as a second user.
- The phone menu on a real iPhone in Safari. The fix was checked at 390 px in Chrome.

## Phase 4: calendar busy-time sync and availability (shipped)

- **Google:** a "Connect Google Calendar" button (OAuth), separate from sign-in, reusing the same OAuth client.
  - Scopes: `calendar.freebusy` and `calendar.calendarlist.readonly`, so the site never sees event details.
  - Sync reads the calendars the member shows in Google Calendar, skipping Google's built-in holiday and birthday calendars, and asks freeBusy for 30 days at a time.
  - Routes: `/api/calendar-connect/google/start` and `/callback`, using PKCE and a state cookie checked against the signed-in user. Code: `apps/web/lib/calendar-oauth.ts`.
  - Callback URLs registered on the OAuth client: `https://carolinafirstandonly.vercel.app`, `https://new.carolinafirstandonly.com` and `http://localhost:3000`, each followed by `/api/calendar-connect/google/callback`. **Add the bare domain's URL at the Phase 7 cutover.**
  - The Google Calendar API is enabled, and both scopes are saved under Data Access.
  - **These are sensitive scopes, unverified on purpose.** The owner accepted the "Google hasn't verified this app" screen (Advanced → continue) and the 100-user cap. Don't submit for verification unless they ask.
- **iCloud:** Apple has no calendar OAuth, so members paste the share link under "Using an iPhone calendar?".
  - The fetch only allows icloud.com hosts, re-checks the host on every redirect, caps responses at 5 MB and times out after 15 s.
  - `apps/web/lib/ics-busy.ts` expands recurrences, skips cancelled and "free" events, reads all-day events as Eastern days, and merges overlaps.
- **Outlook/Microsoft: out of scope** (owner decision, 2026-11-27).
  - The DB constraint still allows `provider = 'outlook'`, because 0014 was already applied, but nothing uses it.
  - The Phase 3 outbound "Add to Outlook" links for game days are a different feature and stay.
- **Migration 0014:**
  - `calendar_connections` stores one `encrypted_secret` (AES-256-GCM, `TOKEN_ENCRYPTION_KEY`), with at most 5 connections per member.
  - `user_busy_blocks` stores times only.
  - `replace_busy_blocks()` can only be called with the service role.
  - `group_availability()` returns counts only, to group members, with days stepped in Eastern time.
  - Tests: `tools/sql-tests/tests/04-calendar.mjs`.
- **Sync:** Vercel Cron runs `/api/cron/calendar-sync` daily at 07:00 UTC (`apps/web/vercel.json`, `CRON_SECRET`), plus "Sync now" and a sync on connect.
- **UI:** Profile settings → "Your busy times, for planning" (`#busy`). The event form shows the "Who's free" strip once the planner has a group.
- **Verified live (2026-11-27):** the owner connected Google on localhost. One busy block was stored (times only), and the token is encrypted.
- **Env:** `TOKEN_ENCRYPTION_KEY`, `CRON_SECRET`, `GOOGLE_CLIENT_ID` and `GOOGLE_CLIENT_SECRET` are set in every Vercel environment and in `.env.local`. **If the key is lost, every connection has to be made again.**
- **Groups:** "Curse of Strahd" (`/groups/curse-of-strahd`): invite only, listed in the directory, D&D, owned by the owner. "Who's free" was verified live with it (Jan 19 showed 0 of 1, matching the owner's busy block).

## Phase 5: news and voting (shipped)

See `PROGRESS.md` → Phase 5. In short:
- Categories: Official News, Tactics, Painting, Lore, Community, Industry.
- Anyone can vote. Votes are tied to a FingerprintJS visitor ID kept in a cookie and HMAC'd with `FINGERPRINT_HMAC_SECRET`, and each IP gets 30 votes per 10 minutes.
- Admins write at `/news/admin/new`.
- The home page shows the 3 hottest posts above Recaps.

## Later phases

7 polish and the DNS cutover (next). See `CLAUDE.md` → Build Order.
