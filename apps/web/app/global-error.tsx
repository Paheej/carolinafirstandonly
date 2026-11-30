'use client';

import './globals.css';

/**
 * Last resort: the root layout itself failed (for example the nav couldn't load
 * the signed-in user). It replaces the whole document, so it can't use the nav.
 */
export default function GlobalError({ error, reset }: { error: Error & { digest?: string }; reset: () => void }) {
    return (
        <html lang="en">
            <body>
                <main className="mx-auto max-w-2xl px-4 py-20">
                    <p className="cfo-kicker !text-gold-deep">Carolina First and Only</p>
                    <h1 className="mt-3 text-5xl font-[850] text-graphite">The site hit an error</h1>
                    <p className="mt-4 text-graphite-soft">
                        Something went wrong before the page could load. Try again in a moment. If it keeps happening, tell an admin.
                    </p>
                    <div className="mt-8 flex flex-wrap gap-3">
                        <button
                            type="button"
                            onClick={reset}
                            className="cfo-ui rounded-[3px] bg-gold-bright px-5 py-2.5 font-semibold text-graphite"
                        >
                            Try again
                        </button>
                        <a href="/" className="cfo-ui rounded-[3px] bg-mat px-5 py-2.5 font-semibold text-on-mat no-underline">
                            Home page
                        </a>
                    </div>
                    {error.digest ? <p className="cfo-ui mt-6 text-sm text-graphite-soft">Error reference: {error.digest}</p> : null}
                </main>
            </body>
        </html>
    );
}
