'use client';

import { useEffect, useState } from 'react';
import type { UserIdentity } from '@supabase/supabase-js';
import { Button } from '@cfo/ui';
import { createBrowserSupabase } from '@cfo/database/browser';

type Provider = 'google' | 'discord' | 'apple';

const PROVIDERS: { id: Provider; label: string }[] = [
    { id: 'google', label: 'Google' },
    { id: 'apple', label: 'Apple' },
    { id: 'discord', label: 'Discord' },
];

/**
 * Lets a member add more ways to sign in to the same account (Supabase
 * manual identity linking), so Google, Apple and Discord all land on one
 * profile. Linking fails if that Google/Apple/Discord login already has its
 * own account here; the callback shows Supabase's error.
 */
export function SignInMethods() {
    const [identities, setIdentities] = useState<UserIdentity[] | null>(null);
    const [busy, setBusy] = useState<string | null>(null);
    const [error, setError] = useState<string | null>(null);

    async function load() {
        const { data, error: err } = await createBrowserSupabase().auth.getUserIdentities();
        if (err) setError(err.message);
        setIdentities(data?.identities ?? []);
    }

    useEffect(() => {
        void load();
    }, []);

    async function link(provider: Provider) {
        setError(null);
        setBusy(provider);
        const next = encodeURIComponent('/profile/settings#sign-in');
        const { error: err } = await createBrowserSupabase().auth.linkIdentity({
            provider,
            options: { redirectTo: `${window.location.origin}/auth/callback?next=${next}` },
        });
        if (err) {
            setError(err.message);
            setBusy(null);
        }
    }

    async function unlink(identity: UserIdentity) {
        setError(null);
        setBusy(identity.provider);
        const { error: err } = await createBrowserSupabase().auth.unlinkIdentity(identity);
        if (err) setError(err.message);
        await load();
        setBusy(null);
    }

    const linked = new Map((identities ?? []).map((i) => [i.provider, i]));
    const canUnlink = (identities?.length ?? 0) > 1;

    return (
        <section id="sign-in" aria-labelledby="sign-in-h" className="grid max-w-2xl gap-4 border-t border-graphite/15 py-10">
            <h2 id="sign-in-h" className="text-[2rem] font-extrabold">Ways to sign in</h2>
            <p className="text-graphite-soft">
                Connect more than one so you always land on this same account, whichever button you press.
            </p>
            {identities === null ? (
                <p className="text-sm text-graphite-soft">Loading…</p>
            ) : (
                <ul className="divide-y divide-graphite/15 border-y border-graphite/15">
                    {linked.has('email') ? (
                        <li className="flex items-center justify-between gap-4 py-3">
                            <span className="cfo-ui font-semibold">Email and password</span>
                            <span className="text-sm text-graphite-soft">Connected</span>
                        </li>
                    ) : null}
                    {PROVIDERS.map(({ id, label }) => {
                        const identity = linked.get(id);
                        const account = identity?.identity_data?.email as string | undefined;
                        return (
                            <li key={id} className="flex flex-wrap items-center justify-between gap-x-4 gap-y-2 py-3">
                                <span>
                                    <span className="cfo-ui block font-semibold">{label}</span>
                                    {account ? <span className="block text-sm text-graphite-soft">{account}</span> : null}
                                </span>
                                {identity ? (
                                    <Button
                                        type="button"
                                        variant="ghost"
                                        size="sm"
                                        disabled={!canUnlink || busy !== null}
                                        title={canUnlink ? undefined : 'You need at least one way to sign in.'}
                                        onClick={() => unlink(identity)}
                                    >
                                        Disconnect
                                    </Button>
                                ) : (
                                    <Button
                                        type="button"
                                        variant="outline"
                                        size="sm"
                                        disabled={busy !== null}
                                        onClick={() => link(id)}
                                    >
                                        Connect {label}
                                    </Button>
                                )}
                            </li>
                        );
                    })}
                </ul>
            )}
            {error ? <p className="text-sm text-casualty">{error}</p> : null}
        </section>
    );
}
