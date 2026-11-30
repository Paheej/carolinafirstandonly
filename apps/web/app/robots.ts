import type { MetadataRoute } from 'next';
import { siteUrl } from '@/lib/seo';

export default function robots(): MetadataRoute.Robots {
    return {
        rules: {
            userAgent: '*',
            allow: '/',
            disallow: ['/admin', '/news/admin', '/archive/pending', '/archive/submit', '/profile/settings', '/profile/notifications', '/auth', '/api', '/groups/invite', '/*/edit$', '/*/new$', '/*/manage$'],
        },
        sitemap: `${siteUrl()}/sitemap.xml`,
    };
}
