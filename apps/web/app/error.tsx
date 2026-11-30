'use client';

import { useEffect } from 'react';
import Link from 'next/link';
import { PageHead, buttonClasses } from '@cfo/ui';

/** Catches a page that throws while rendering. The nav and footer stay up. */
export default function ErrorPage({ error, reset }: { error: Error & { digest?: string }; reset: () => void }) {
    useEffect(() => {
        console.error(error);
    }, [error]);

    return (
        <>
            <PageHead
                kicker="Something went wrong"
                title="Failed the roll"
                lede="This page hit an error while loading. Trying again usually fixes it. If it keeps happening, tell an admin what you were doing."
            />
            <div className="flex flex-wrap items-center gap-3 py-12">
                <button type="button" onClick={reset} className={buttonClasses('primary')}>
                    Try again
                </button>
                <Link href="/" className={buttonClasses('secondary')}>
                    Back to the home page
                </Link>
                {error.digest ? <p className="cfo-ui w-full text-sm text-graphite-soft">Error reference: {error.digest}</p> : null}
            </div>
        </>
    );
}
