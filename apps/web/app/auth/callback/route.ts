import { cookies } from 'next/headers';
import { NextResponse, type NextRequest } from 'next/server';
import { createServerSupabase } from '@cfo/database/server';

export async function GET(request: NextRequest) {
    const url = new URL(request.url);
    const code = url.searchParams.get('code');
    const next = safeNext(url.searchParams.get('next'));

    // Provider or Supabase errors come back as ?error=&error_description= with no
    // code (for example, linking an Apple login that already has its own account).
    const providerError = url.searchParams.get('error_description') ?? url.searchParams.get('error');
    if (!code && providerError) {
        const target = new URL(next === '/' ? '/auth/login' : next, request.url);
        target.searchParams.set('error', providerError);
        return NextResponse.redirect(target);
    }

    if (code) {
        const supabase = createServerSupabase(await cookies());
        const { error } = await supabase.auth.exchangeCodeForSession(code);
        if (error) {
            const target = new URL('/auth/login', request.url);
            target.searchParams.set('error', error.message);
            return NextResponse.redirect(target);
        }
    }

    return NextResponse.redirect(new URL(next, request.url));
}

/** Only same-site paths, so ?next= can't bounce people to another site. */
function safeNext(v: string | null): string {
    return v && /^\/(?![/\\])/.test(v) ? v : '/';
}
