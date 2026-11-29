import { ImageResponse } from 'next/og';
import { SITE_NAME, SITE_TAGLINE } from '@cfo/shared';

export const alt = `${SITE_NAME}: ${SITE_TAGLINE}`;
export const size = { width: 1200, height: 630 };
export const contentType = 'image/png';

/** The default share card: black game mat, old-gold rules and objective markers. */
export default function OpenGraphImage() {
    const gold = '#cfab52';
    const marker = (n: number, left: number, top: number) => (
        <div
            key={n}
            style={{
                position: 'absolute', left, top, width: 64, height: 64, borderRadius: 32,
                background: gold, color: '#0d0d0c', fontSize: 34, fontWeight: 800,
                display: 'flex', alignItems: 'center', justifyContent: 'center',
                boxShadow: '0 0 0 6px rgba(207,171,82,0.25)',
            }}
        >
            {n}
        </div>
    );
    return new ImageResponse(
        (
            <div style={{ width: '100%', height: '100%', display: 'flex', position: 'relative', background: '#0d0d0c', color: '#ecebe6' }}>
                {/* deployment zones */}
                <div style={{ position: 'absolute', left: 0, top: 0, bottom: 0, width: 170, background: 'rgba(158,126,56,0.10)', borderRight: '2px dashed rgba(158,126,56,0.45)' }} />
                <div style={{ position: 'absolute', right: 0, top: 0, bottom: 0, width: 170, background: 'rgba(158,126,56,0.10)', borderLeft: '2px dashed rgba(158,126,56,0.45)' }} />
                {/* ruler */}
                <div style={{ position: 'absolute', left: 0, right: 0, bottom: 0, height: 14, background: '#9e7e38' }} />
                {marker(1, 1083, 80)}
                {marker(2, 1083, 440)}
                {marker(3, 53, 480)}
                <div style={{ position: 'absolute', left: 230, top: 140, right: 230, display: 'flex', flexDirection: 'column' }}>
                    <div style={{ fontSize: 30, color: gold, fontWeight: 600, letterSpacing: 1 }}>Charlotte, North Carolina</div>
                    <div style={{ fontSize: 84, fontWeight: 800, lineHeight: 1.02, marginTop: 18 }}>{SITE_NAME}</div>
                    <div style={{ width: 160, height: 6, background: gold, marginTop: 30 }} />
                    <div style={{ fontSize: 34, color: '#a3a198', marginTop: 28 }}>{SITE_TAGLINE}</div>
                </div>
            </div>
        ),
        size,
    );
}
