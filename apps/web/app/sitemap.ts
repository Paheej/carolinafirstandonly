import type { MetadataRoute } from 'next';
import { publicEntries, siteUrl } from '@/lib/seo';

export const revalidate = 3600;

const STATIC = ['/', '/archive', '/news', '/events', '/groups', '/guide', '/privacy'];

export default async function sitemap(): Promise<MetadataRoute.Sitemap> {
    const base = siteUrl();
    const dynamic = await publicEntries().catch(() => []);
    return [
        ...STATIC.map((path) => ({ url: `${base}${path === '/' ? '' : path}`, changeFrequency: 'weekly' as const, priority: path === '/' ? 1 : 0.7 })),
        ...dynamic.map((e) => ({ url: `${base}${e.path}`, lastModified: e.lastModified })),
    ];
}
