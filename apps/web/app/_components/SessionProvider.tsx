'use client';

import { createContext, useCallback, useContext, useEffect, useMemo, useRef, useState, type ReactNode } from 'react';
import { usePathname } from 'next/navigation';
import type { Profile } from '@cfo/database/types';

export interface SessionUser {
    id: string;
    email: string | null;
    profile: Pick<Profile, 'display_name' | 'username' | 'is_admin'> | null;
}

interface Session {
    user: SessionUser | null;
    unread: number;
}

const SIGNED_OUT: Session = { user: null, unread: 0 };
const SessionContext = createContext<Session & { refresh: () => void }>({ ...SIGNED_OUT, refresh: () => {} });

/** The browser Supabase client. It's loaded on demand, so signed-out visitors never download it. */
export async function browserDb() {
    return (await import('@cfo/database/browser')).createBrowserSupabase();
}

const hasAuthCookie = () => /(?:^|;\s*)sb-[^=;]+-auth-token(?:\.\d+)?=/.test(document.cookie);

/**
 * Who's signed in, read in the browser. Pages are cached and shared by
 * everyone, so the server never knows: the first paint is always the
 * signed-out one, and this fills in the member's parts after it.
 */
export function SessionProvider({ children }: { children: ReactNode }) {
    const [session, setSession] = useState<Session>(SIGNED_OUT);
    const pathname = usePathname();
    const run = useRef(0);
    /** Whose session is showing; undefined until the first load gets that far. */
    const loadedFor = useRef<string | null | undefined>(undefined);
    const listener = useRef<{ unsubscribe: () => void } | null>(null);

    const load = useCallback(async () => {
        const mine = ++run.current;
        const settle = (next: Session) => {
            if (mine === run.current) setSession(next);
        };
        if (!hasAuthCookie()) return settle(SIGNED_OUT);

        const db = await browserDb();
        listener.current ??= db.auth.onAuthStateChange((event, changed) => {
            if (event === 'TOKEN_REFRESHED') {
                // Safari drops cookies written by JavaScript after 7 days. Have the
                // server write the new ones, or members are signed out weekly.
                void fetch('/api/auth/persist', { method: 'POST' }).catch(() => {});
            } else if (event !== 'INITIAL_SESSION') {
                // Deferred: calling Supabase inside this callback deadlocks it.
                // SIGNED_IN also fires on every page load and tab focus; skip those repeats.
                setTimeout(() => {
                    const repeat = loadedFor.current === undefined || loadedFor.current === changed?.user.id;
                    if (event !== 'SIGNED_IN' || !repeat) void load();
                }, 0);
            }
        }).data.subscription;

        const user = (await db.auth.getSession()).data.session?.user;
        loadedFor.current = user?.id ?? null;
        if (!user) return settle(SIGNED_OUT);
        const [profile, unread] = await Promise.all([
            db.from('profiles').select('display_name, username, is_admin').eq('id', user.id).maybeSingle(),
            db.from('notifications').select('id', { count: 'exact', head: true }).eq('user_id', user.id).is('read_at', null),
        ]);
        settle({ user: { id: user.id, email: user.email ?? null, profile: profile.data }, unread: unread.count ?? 0 });
    }, []);
    const refresh = useCallback(() => void load(), [load]);

    // On load and after every navigation, which is also how a sign-in or a
    // notification being read shows up in the header.
    useEffect(() => {
        refresh();
    }, [pathname, refresh]);

    useEffect(
        () => () => {
            listener.current?.unsubscribe();
            listener.current = null;
        },
        [],
    );

    const value = useMemo(() => ({ ...session, refresh }), [session, refresh]);
    return <SessionContext.Provider value={value}>{children}</SessionContext.Provider>;
}

/** The signed-in member, or null (also null until the session has loaded). For display only: RLS and the server actions do the enforcing. */
export function useSessionUser() {
    return useContext(SessionContext);
}

/** Renders nothing. Reloads the header's name and badge on mount and when `when` changes, for actions that stay on the same page. */
export function RefreshSession({ when }: { when: string | number }) {
    const { refresh } = useContext(SessionContext);
    useEffect(() => refresh(), [when, refresh]);
    return null;
}

/** Links only admins should be shown. Hides them; it doesn't protect anything. */
export function AdminOnly({ children }: { children: ReactNode }) {
    return useSessionUser().user?.profile?.is_admin ? children : null;
}

export function SignedIn({ children, fallback = null }: { children: ReactNode; fallback?: ReactNode }) {
    return useSessionUser().user ? children : fallback;
}
