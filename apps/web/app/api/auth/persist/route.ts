import { NextResponse, type NextRequest } from 'next/server';
import { DEFAULT_COOKIE_OPTIONS } from '@supabase/ssr';

/**
 * POST /api/auth/persist: sends the caller's own session cookies back as
 * Set-Cookie. Safari keeps cookies written by JavaScript for only 7 days, and
 * on cached pages the browser is what refreshes the session (SessionProvider).
 */
export async function POST(request: NextRequest) {
    const res = new NextResponse(null, { status: 204 });
    for (const { name, value } of request.cookies.getAll()) {
        if (/^sb-.+-auth-token(\.\d+)?$/.test(name)) res.cookies.set(name, value, DEFAULT_COOKIE_OPTIONS);
    }
    return res;
}
