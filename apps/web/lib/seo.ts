import { createClient } from '@supabase/supabase-js';
import type { Metadata } from 'next';
import type { Database } from '@cfo/database/types';
import { SITE_NAME } from '@cfo/shared';
import { sizedImage } from '@/lib/markdown';

/** The canonical origin (the bare domain once it's cut over). */
export function siteUrl(): string {
    return (process.env.NEXT_PUBLIC_SITE_URL ?? 'http://localhost:3000').replace(/\/$/, '');
}

type Entry = { path: string; lastModified?: string };

/**
 * Every public page, read as a signed-out visitor (anon key, no cookies), so
 * RLS decides what's listed: nothing private or unpublished can leak in.
 */
export async function publicEntries(): Promise<Entry[]> {
    const db = createClient<Database>(process.env.NEXT_PUBLIC_SUPABASE_URL!, process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!, {
        auth: { persistSession: false },
    });
    const [seasons, events, pages, recaps, news, gameDays] = await Promise.all([
        db.from('seasons').select('slug, updated_at'),
        db.from('archive_events').select('slug, updated_at'),
        db.from('archive_pages').select('slug, updated_at'),
        db.from('recaps').select('slug, updated_at').not('published_at', 'is', null),
        db.from('news_posts').select('slug, updated_at').eq('status', 'published'),
        db.from('events').select('slug, updated_at').eq('visibility', 'public'),
    ]);
    const rows = (prefix: string, r: { data: { slug: string; updated_at: string }[] | null }) =>
        (r.data ?? []).map((x) => ({ path: `${prefix}/${x.slug}`, lastModified: x.updated_at }));
    return [
        ...rows('/archive/seasons', seasons),
        ...rows('/archive/events', events),
        ...rows('/archive/pages', pages),
        ...rows('/archive/recaps', recaps),
        ...rows('/news', news),
        ...rows('/events', gameDays),
    ];
}

/**
 * Page metadata plus matching OpenGraph/Twitter tags. Child pages that set
 * `openGraph` replace the root's, so this repeats the site-wide fields. With no
 * image, it uses the root share card (app/opengraph-image.tsx).
 */
export function shareMeta(m: {
    title: string;
    description?: string | null;
    path: string;
    image?: string | null;
    type?: 'website' | 'article';
    publishedTime?: string | null;
}): Metadata {
    const description = m.description?.trim() || undefined;
    const image = m.image ? sizedImage(m.image, 1200) : null;
    // A child's openGraph replaces the root's, file-based card included, so name it.
    const card = { url: '/opengraph-image', width: 1200, height: 630, alt: SITE_NAME };
    return {
        title: m.title,
        description,
        alternates: { canonical: m.path },
        openGraph: {
            title: m.title,
            description,
            url: m.path,
            siteName: SITE_NAME,
            locale: 'en_US',
            type: m.type ?? 'website',
            ...(m.publishedTime && m.type === 'article' ? { publishedTime: m.publishedTime } : {}),
            images: image ? [{ url: image }] : [card],
        },
        twitter: { card: 'summary_large_image', title: m.title, description, images: [image ?? card.url] },
    };
}
