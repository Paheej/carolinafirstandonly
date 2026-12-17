import './globals.css';
import type { Metadata } from 'next';
import { Archivo, Source_Serif_4 } from 'next/font/google';
import { NavBar, Footer } from '@cfo/ui';
import { SITE_NAME, SITE_TAGLINE } from '@cfo/shared';
import { SessionProvider } from './_components/SessionProvider';
import { UserMenu } from './_components/UserMenu';
import { MobileNav } from './_components/MobileNav';

const archivo = Archivo({
    subsets: ['latin'],
    axes: ['wdth'],
    variable: '--font-archivo',
    display: 'swap',
});

const sourceSerif = Source_Serif_4({
    subsets: ['latin'],
    style: ['normal', 'italic'],
    // No 'opsz' axis: it added about 30% to each Source Serif file, and the
    // optical sizes barely differ at body-text sizes.
    variable: '--font-source-serif',
    display: 'swap',
});

export const metadata: Metadata = {
    title: { default: SITE_NAME, template: `%s · ${SITE_NAME}` },
    description: SITE_TAGLINE,
    metadataBase: new URL(process.env.NEXT_PUBLIC_SITE_URL ?? 'http://localhost:3000'),
    applicationName: SITE_NAME,
    openGraph: {
        type: 'website',
        siteName: SITE_NAME,
        locale: 'en_US',
        title: { default: SITE_NAME, template: `%s · ${SITE_NAME}` },
        description: SITE_TAGLINE,
    },
    twitter: { card: 'summary_large_image' },
};

// Never read cookies() or the session here: it would make every page dynamic.
// The header learns who's signed in from SessionProvider, in the browser.
export default function RootLayout({ children }: { children: React.ReactNode }) {
    const links = [
        { href: '/archive', label: 'Archive' },
        { href: '/events', label: 'Game days' },
        { href: '/groups', label: 'Groups' },
        { href: '/news', label: 'News' },
        { href: '/guide', label: 'Guide' },
    ];

    return (
        <html lang="en" className={`${archivo.variable} ${sourceSerif.variable}`}>
            <body>
                <SessionProvider>
                    <NavBar
                        siteName={SITE_NAME}
                        links={links}
                        rightSlot={<UserMenu />}
                        mobileMenu={<MobileNav links={links} />}
                    />
                    <main className="cfo-main mx-auto max-w-6xl px-4 py-8 md:px-6 min-h-[calc(100dvh-12rem)]">
                        {children}
                    </main>
                    <Footer siteName={SITE_NAME} />
                </SessionProvider>
            </body>
        </html>
    );
}
