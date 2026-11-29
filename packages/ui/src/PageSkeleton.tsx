import * as React from 'react';
import { MatBand } from './MatBand';
import { Skeleton } from './Skeleton';

export interface PageSkeletonProps {
    /** 'list' = ruled rows (indexes, queues); 'detail' = a prose page (recaps, posts). */
    variant?: 'list' | 'detail';
    /** Match the page's head: black mat band, or the primer band archive detail pages use. */
    tone?: 'mat' | 'light';
    rows?: number;
}

/** Placeholder for a page while its server data loads (used by loading.tsx files). */
export function PageSkeleton({ variant = 'list', tone = 'mat', rows = 6 }: PageSkeletonProps) {
    const onMat = tone === 'mat';
    const bar = onMat ? '!bg-on-mat/10' : '';
    const head = (
        <div className="space-y-4">
            <Skeleton className={`h-4 w-28 ${bar}`} />
            <Skeleton className={`h-12 w-3/4 max-w-xl md:h-16 ${bar}`} />
            <Skeleton className={`h-4 w-full max-w-2xl ${bar}`} />
            <Skeleton className={`h-4 w-2/3 max-w-lg ${bar}`} />
        </div>
    );
    return (
        <>
            {/* The band must stay the first child of <main> for its full-bleed margin rule. */}
            {onMat ? (
                <MatBand as="div" innerClassName="py-10 md:py-12">{head}</MatBand>
            ) : (
                <div className="cfo-band-light">
                    <div className="mx-auto w-full max-w-6xl px-4 py-10 md:px-6 md:py-12">{head}</div>
                </div>
            )}
            <span role="status" className="sr-only">Loading…</span>
            {variant === 'list' ? (
                <ul className="mt-10 border-t border-graphite/15" aria-hidden="true">
                    {Array.from({ length: rows }, (_, i) => (
                        <li key={i} className="space-y-2 border-b border-graphite/15 py-4">
                            <Skeleton className="h-6" style={{ width: `${55 + ((i * 17) % 35)}%` }} />
                            <Skeleton className="h-4 w-1/3" />
                        </li>
                    ))}
                </ul>
            ) : (
                <div className="mt-10 max-w-[70ch] space-y-3" aria-hidden="true">
                    {Array.from({ length: rows * 2 }, (_, i) => (
                        <Skeleton key={i} className={`h-4 ${i % 5 === 4 ? 'mb-6 w-2/3' : 'w-full'}`} />
                    ))}
                </div>
            )}
        </>
    );
}
