'use client';

import { useEffect, useState } from 'react';
import { CheckCircle2, X } from 'lucide-react';

/**
 * A success message pinned to the bottom of the screen. It goes after
 * 6 seconds, or on close. It also drops ?notice= from the address bar, so a
 * reload or a shared link doesn't show it again.
 */
export function Toast({ message }: { message: string }) {
    const [open, setOpen] = useState(true);
    useEffect(() => {
        setOpen(true);
        const t = setTimeout(() => setOpen(false), 6000);
        // replaceState, not router.replace: a router navigation re-renders the
        // server page without ?notice=, which would unmount this toast at once.
        const url = new URL(window.location.href);
        if (url.searchParams.has('notice')) {
            url.searchParams.delete('notice');
            window.history.replaceState(window.history.state, '', url.pathname + url.search + url.hash);
        }
        return () => clearTimeout(t);
    }, [message]);

    if (!open) return null;
    return (
        <div className="pointer-events-none fixed inset-x-0 bottom-4 z-50 flex justify-center px-4 sm:justify-end sm:px-6">
            <div
                role="status"
                className="cfo-ui pointer-events-auto flex max-w-md items-start gap-3 rounded-[3px] border border-gold/60 bg-mat px-4 py-3 text-on-mat shadow-lg"
            >
                <CheckCircle2 size={18} className="mt-0.5 shrink-0 text-gold-bright" aria-hidden="true" />
                <p className="min-w-0 flex-1">{message}</p>
                <button
                    type="button"
                    onClick={() => setOpen(false)}
                    className="-m-1 shrink-0 rounded-[3px] p-1 text-on-mat-soft hover:text-on-mat"
                    aria-label="Dismiss"
                >
                    <X size={16} aria-hidden="true" />
                </button>
            </div>
        </div>
    );
}
