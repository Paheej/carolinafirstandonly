import { updateSupabaseSession } from '@cfo/database/middleware';
import type { NextRequest } from 'next/server';

export async function middleware(request: NextRequest) {
    return updateSupabaseSession(request);
}

/**
 * Only routes that read the session on the server. Public pages are cached and
 * learn who's signed in from the browser (SessionProvider), so running this on
 * them would spend CPU on every crawler hit. A new route that calls
 * getCurrentUser() or createServerSupabase() has to be covered here.
 *
 * Prefetches are skipped: they only fetch the loading screen. Next reads this
 * object at build time, so it has to be written out in full.
 */
export const config = {
    matcher: [
        {
            source: '/(auth|admin|profile|events|groups)/:path*',
            missing: [
                { type: 'header', key: 'next-router-prefetch' },
                { type: 'header', key: 'purpose', value: 'prefetch' },
            ],
        },
        {
            source: '/news/admin/:path*',
            missing: [
                { type: 'header', key: 'next-router-prefetch' },
                { type: 'header', key: 'purpose', value: 'prefetch' },
            ],
        },
        {
            source: '/archive/(submit|pending)/:path*',
            missing: [
                { type: 'header', key: 'next-router-prefetch' },
                { type: 'header', key: 'purpose', value: 'prefetch' },
            ],
        },
        {
            source: '/archive/(seasons|events)/new',
            missing: [
                { type: 'header', key: 'next-router-prefetch' },
                { type: 'header', key: 'purpose', value: 'prefetch' },
            ],
        },
        {
            source: '/archive/(seasons|events)/:slug/edit',
            missing: [
                { type: 'header', key: 'next-router-prefetch' },
                { type: 'header', key: 'purpose', value: 'prefetch' },
            ],
        },
        // Session APIs. Not here on purpose: votes (anonymous), auth/persist,
        // agent, cron and calendar feeds (tokens).
        '/api/auth/signout',
        '/api/availability',
        '/api/imagekit/:path*',
        '/api/calendar-connect/:path*',
    ],
};
