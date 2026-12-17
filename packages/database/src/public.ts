import { createClient } from '@supabase/supabase-js';
import type { Database } from './types';

/**
 * Anon-key client with no cookies and no session: RLS shows it exactly what a
 * signed-out visitor sees. Cached public pages read through this, so nothing
 * private can end up in them, and reading cookies can't make them dynamic.
 */
export function createPublicSupabase() {
    return createClient<Database>(process.env.NEXT_PUBLIC_SUPABASE_URL!, process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!, {
        auth: { persistSession: false, autoRefreshToken: false, detectSessionInUrl: false },
    });
}
