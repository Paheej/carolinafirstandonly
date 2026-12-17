import { revalidatePath } from 'next/cache';

/*
 * Public pages are cached for an hour, so every edit has to drop the pages it
 * shows up on. Call these from the server action that made the change.
 */

/**
 * After any archive change. Seasons, events, recaps and reference pages show
 * each other's names and lists, and the home page shows them too, so this
 * drops the home page and everything under /archive. They re-render once each.
 */
export function revalidateArchive() {
    revalidatePath('/');
    revalidatePath('/archive', 'layout');
}

/** After a news post is created, edited, published or archived. */
export function revalidateNews(slug: string) {
    revalidatePath('/');
    revalidatePath('/news');
    revalidatePath(`/news/${slug}`);
}
