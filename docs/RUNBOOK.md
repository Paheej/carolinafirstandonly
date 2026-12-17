# Runbook

How to get things done on this project without the owner doing it by hand. Read it with `docs/HANDOFF.md`.

## Working agreement (from the owner)

- **Do the setup work yourself.** Use the CLIs, and use the owner's Chrome (Claude in Chrome) for dashboards, instead of handing over click-by-click instructions. Only fall back to instructions when a step needs the owner personally (paying, a password, 2FA, an Apple/Google identity check).
- **Ask in chat first**, and act once the owner says yes, before you:
  - push a migration to the production database
  - merge a PR (merging deploys to production)
  - delete production data
  - approve an OAuth consent screen
  - submit anything to Google or Apple for review (the owner has declined Google verification of the calendar scopes for now)
- **Branches and PRs.** Branch off `main`, open a PR, wait for CI, then merge once approved.
- **Design rules** live in `CLAUDE.md` → Design System. Never use Carolina blue; the palette is Wake Forest black and old gold.

## Accounts and identifiers (none of these are secrets)

| Service | Identifier |
|---|---|
| GitHub | `Paheej/carolinafirstandonly`. The `gh` CLI is logged in. |
| Vercel | Team `paheejs-projects`, project `carolinafirstandonly`. The `vercel` CLI is logged in, and the repo root is linked (run `vercel env` commands from there). |
| Supabase | Project ref `ffzmongphrwovudnrhwv` (dashboard name "Carolina_1st"). The `supabase` CLI is logged in. |
| Cloudflare | DNS and email for `carolinafirstandonly.com`. Dashboard: `dash.cloudflare.com/09d17bfef0b0ec52087b37d2c4dd530e/carolinafirstandonly.com` |
| Google Cloud | Project `carolina-first-and-only`: one OAuth client ("CFO Website") for sign-in and Connect Google Calendar, the Google Calendar API (enabled), the calendar scopes under Data Access (sensitive, unverified on purpose), and the Google Auth Platform branding (verified and published). |
| Google Search Console | Domain property `carolinafirstandonly.com`, verified with a TXT record in Cloudflare. |
| Discord | Developer app for OAuth. Redirect: the Supabase callback below. |
| Apple | Team `SNSNF4D835` (individual). App ID `com.carolinafirstandonly.web`; Services ID `com.carolinafirstandonly.signin` (domain + return URL = the Supabase callback); key `C94D8ZRB9K`, .p8 at `~/.apple/` on the owner's Mac. Secret expires 2027-05-31. Private email relay not registered: the site sends no member email. |
| ImageKit | Photo storage and resizing (`?tr=w-400`). Keys are in env. |

- **OAuth callback for every provider:** `https://ffzmongphrwovudnrhwv.supabase.co/auth/v1/callback`
- **Supabase Site URL:** `https://carolinafirstandonly.vercel.app`
- **Supabase allowed redirects:** `https://carolinafirstandonly.vercel.app/**`, `http://localhost:3000/**`, `https://new.carolinafirstandonly.com/**`
- **Email:** `privacy@carolinafirstandonly.com` forwards to the owner's Gmail through Cloudflare Email Routing.

## DNS (Cloudflare)

| Record | Value | Note |
|---|---|---|
| `A carolinafirstandonly.com` | `76.76.21.21` | Vercel, **DNS only**. Switched from Google Sites (`198.49.23.145`) on 2026-11-29. |
| `CNAME www` | `cname.vercel-dns.com` | Vercel, **DNS only**. Vercel 308-redirects `www` to the bare domain. Was `ghs.googlehosted.com`. |
| `A new` | `76.76.21.21` | Vercel. **DNS only (grey cloud)**, because Vercel handles TLS. |
| `TXT @` | `google-site-verification=…` | Search Console. Keep. |
| `MX` x3 and the SPF/DKIM TXT records | Cloudflare Email Routing | Keep. |

**Cutover (done 2026-11-29):**

- Vercel: the project has `carolinafirstandonly.com`, `www` (308 to the bare domain), `new.` and `carolinafirstandonly.vercel.app`. The certificate is from Let's Encrypt and Vercel renews it.
- `NEXT_PUBLIC_SITE_URL` is a **Config** variable (not Secret, since `NEXT_PUBLIC_` values are public anyway): `https://carolinafirstandonly.com` in Production, `https://carolinafirstandonly.vercel.app` in Preview. Changing a Secret to Config means `vercel env rm` then `vercel env add … --type config`.
- Supabase: the Site URL is the bare domain. The redirect URLs are the bare domain, `new.`, `vercel.app` and localhost, each with `/**`.
- Google OAuth client: the bare domain's `/api/calendar-connect/google/callback` was added.
- **Not changed:** the Google Branding home page and privacy links still point at `new.carolinafirstandonly.com`, which still works. The owner chose to keep them (2026-11-29), because editing verified branding may send it back for review. Don't change them unless asked.
- Members' calendar feed links include the host. Old `vercel.app` and `new.` links keep working, and new ones use the bare domain.

## Everyday commands

```bash
pnpm dev                      # web app on localhost:3000, using the hosted Supabase project
pnpm typecheck                # all workspaces
pnpm --filter @cfo/web build  # production build (CI does this too)
pnpm test:sql                 # all migrations + RLS + RPC checks in PGlite (no Docker needed)
pnpm test:sql events          # only the suites whose file name matches
pnpm shots --base https://new.carolinafirstandonly.com / /events   # desktop and phone screenshots, plus an overflow check
```

- `tools/sql-tests/tests/*.mjs` is where database behaviour gets tested. Add a suite for every migration that adds RLS or RPCs. Supabase's `auth` schema is stubbed there, and `as(uid, sql)` runs a query as a given user.
- `tools/screenshots/shoot.mjs` covers signed-out pages only. For signed-in pages, use Claude in Chrome, since the owner's Chrome holds the session.

## Database migrations

Migrations are append-only: `packages/database/supabase/migrations/NNNN_name.sql`. After writing one:

1. Hand-edit `packages/database/src/types.ts` to match. Every table needs `Relationships: []`, or postgrest-js silently degrades its types.
2. Run `pnpm test:sql` and add checks for the new tables and RPCs.
3. **With the owner's OK**, push to production:

```bash
cd carolinafirstandonly
export SUPABASE_DB_PASSWORD=$(grep '^SUPABASE_DB_PASSWORD=' apps/web/.env.local | cut -d= -f2- | tr -d '"')
supabase migration list --workdir packages/database </dev/null   # see what's applied
supabase db push --workdir packages/database --yes </dev/null    # apply
```

- **Content changes take up to an hour to show**, because public pages are cached. To see them now, save any season in the admin (drops the home page and archive) or redeploy. See `PROGRESS.md` → Active CPU.
- **Always redirect stdin from `/dev/null`.** Otherwise the CLI waits on a password prompt and hangs. `timeout` doesn't exist on macOS.
- **Quick read-only checks** go through the REST API with the anon key. Load the env with `set -a; . apps/web/.env.local; set +a`, then:
  `curl "$NEXT_PUBLIC_SUPABASE_URL/rest/v1/seasons?select=slug" -H "apikey: $NEXT_PUBLIC_SUPABASE_ANON_KEY"`
- **Writes that bypass RLS** use the same pattern with `SUPABASE_SERVICE_ROLE_KEY` in both the `apikey` and `Authorization: Bearer` headers. Ask the owner first.
- **Enabled auth providers:** `curl "$NEXT_PUBLIC_SUPABASE_URL/auth/v1/settings" -H "apikey: $NEXT_PUBLIC_SUPABASE_ANON_KEY"`.

**Claude Code safety checks (seen 2026-11-28):**

- `supabase db push` for a migration that **changes the schema** or **deletes data** gets blocked by auto mode unless the owner has said yes to that specific change in chat. Ask first, naming what the migration does. A plain data update the owner explicitly asked for usually goes through.
- Foreground `sleep` is blocked. To wait for CI or a deploy, use an until-loop that ends on a condition: `until gh pr checks N | grep -q "^build.*pass"; do sleep 15; done`, or `until curl -s URL | grep -q TEXT; do sleep 10; done`.
- A Bash heredoc containing complex regexes can be refused as unreadable. Write the script with the Write tool, then run it.

**Content imports from the old Google Site:** run `takeout.ts` with a manifest. It uploads images to ImageKit using `IMAGEKIT_PRIVATE_KEY` from `.env.local`. Then a `build-*.mjs` script writes the migration. Rewrite internal `.html` links to `/archive/...` routes, including links wrapped around images (`[![](img)](x.html)`). The original `rewrite-links.ts` missed those.

**Patterns and pitfalls from Phases 2–3:**

- **Membership, RSVPs, invites:** these change only through `security definer` RPCs. The tables have no insert policies for users.
- **RLS on `INSERT ... RETURNING`:** a select policy that looks the row up through a helper function fails here, because the new row isn't visible to the helper yet. Check the row's own columns first (`visibility = 'public' or created_by = auth.uid() or helper(...)`).
- **Errors meant for people:** raise them from Postgres (`raise exception 'Only group admins can invite.'`). Server actions pass `error.message` straight through to `?error=`.

## Deploys

- **Production:** merging to `main` deploys it, after CI (typecheck, SQL tests, both builds) passes. PRs also get Vercel preview deployments.
- **Wait for a deploy:**
  `vercel ls carolinafirstandonly`, then `vercel inspect <deployment-url> --wait --timeout 6m`. The domain switches over a few seconds after "Ready".
- **Environment variables:** `vercel env ls` and `vercel env add NAME production`. The local copy lives in `apps/web/.env.local`, which git ignores.

## News agent (Phase 6)

- **How it runs:** a Claude Code routine ("CFO news agent", daily 6 am ET, on the owner's subscription, so no API bill) calls `GET /api/agent/candidates`, drafts the items, then `POST /api/agent/drafts`. See `PROGRESS.md` → Phase 6. Manage it at https://claude.ai/code/routines.
- **Env:** `AGENT_INGEST_SECRET` (the routine's bearer token, also written in the routine's prompt; if you rotate it, update both), `YOUTUBE_API_KEY` (key "CFO news agent (YouTube)" in Google Cloud, restricted to YouTube Data API v3).
- **Check the site side by hand:** `curl -H "Authorization: Bearer $AGENT_INGEST_SECRET" https://carolinafirstandonly.vercel.app/api/agent/candidates`. This opens a run; it's marked failed after an hour if no drafts come back.
- **What it did:** `/news/admin/drafts` → Recent runs. Each source's last error shows on `/news/admin/sources`. Routine logs: RemoteTrigger `list_runs` / `get_run_log`.
- **Avoiding repeats:** the routine's prompt (step 1b) checks `/news?sort=new` and the `recent_drafts` list from `candidates` (all pending drafts, plus those discarded in the last 30 days).
- **Add a source:** insert into `agent_sources`. For YouTube, get the ID with `node scripts/resolve-youtube-channels.mjs @handle`. `config` takes `link_pattern`, `exclude_pattern` (regexes on item URLs) and `max_items`.
- **Re-read a link it passed over:** delete its row from `agent_seen_urls` (service role).

## Secrets that must not be lost

- `TOKEN_ENCRYPTION_KEY` (32 bytes, base64) encrypts members' Google refresh tokens and iCloud links. It's the same value in every Vercel environment and in `apps/web/.env.local`, because preview and production share one database. If you change it, every stored connection becomes unreadable.
- `FINGERPRINT_HMAC_SECRET` (32 bytes, hex) hashes news voters' visitor IDs and IPs. It's the same value in every Vercel environment and in `.env.local`. If it changes, everyone's old votes stop counting as theirs, so people can vote again on old posts.
- `CRON_SECRET`: Vercel sends it as `Authorization: Bearer …` to `/api/cron/calendar-sync`. To run the sync by hand: `curl -H "Authorization: Bearer $CRON_SECRET" https://carolinafirstandonly.vercel.app/api/cron/calendar-sync`.

## Browser work (Claude in Chrome)

- The owner uses **Safari** day to day. **Google Chrome** was installed with Homebrew for this project, along with the **Claude in Chrome** extension.
- In this Chrome, the owner is signed in to Cloudflare, Supabase and Google Cloud. If an extension call fails, ask them to run `/chrome` in Claude Code.
- **Efficiency:** load the tools in one ToolSearch call, and batch actions with `browser_batch`.
- **Dashboard quirks:**
  - **Cloudflare:** dismiss the DNS "welcome" dialog first. In the Add record form, the IPv4 field moves after you type a name, so take a fresh screenshot before clicking.
  - **Google Cloud console:** pages load slowly, so wait about 5 seconds.
- **Reading responses:** the extension blocks returning response bodies that contain URLs or cookies. Return booleans instead, for example `[t.includes('SUMMARY:…'), …].join(',')`.

## Skills and tools used so far

| Tool | Used for |
|---|---|
| `frontend-design:frontend-design` skill | The war-table redesign. Load it before any new page or visual change. |
| `anthropic-skills:chrome-browser` skill and the Claude in Chrome extension | Cloudflare DNS and Email Routing, Supabase auth URLs, Google Branding verification, live end-to-end tests. |
| Artifact tool | Hosted the design prototype: https://claude.ai/artifact/Ern83beTk54LiViYAJJ1CE |
| `gh`, `vercel` (v59; v67 available: `npm i -g vercel@latest`), `supabase` (v2.98; v3.4 available) | PRs, merges, deploys, domains, certificates, migrations |
| Homebrew | Installed Google Chrome |
| Playwright `chromium-headless-shell` | Screenshots. First run on a new machine: `npx playwright install chromium-headless-shell` |
| PGlite (`@electric-sql/pglite`) | Database tests without Docker. No Docker or `psql` on this machine. |
| `tsx` (in `tools/migrate-google-site`) | Running the Takeout import scripts |

**Fewer permission prompts.** Claude can't loosen its own permissions. The owner can run `/fewer-permission-prompts` in Claude Code, or add allow rules in `.claude/settings.local.json` for the routine commands:

- `pnpm *`
- `gh pr *`
- `vercel ls/inspect/domains/certs/env ls`
- `supabase migration list`

Pushing to the production database and merging stay prompted on purpose.
