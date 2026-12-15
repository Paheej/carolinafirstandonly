import * as React from 'react';
import ReactMarkdown, { type Components } from 'react-markdown';
import remarkGfm from 'remark-gfm';
import rehypeRaw from 'rehype-raw';
import rehypeSanitize, { defaultSchema } from 'rehype-sanitize';
import { cn } from '@cfo/shared';

export interface MarkdownRenderProps {
    /** Markdown source. */
    source: string;
    className?: string;
}

// Extend the default sanitize schema to allow <figure>/<figcaption>, a small
// set of safe <img> attributes, and plain <video>/<source> clips (no autoplay;
// src and poster must be http(s) or relative). Anything else (script, iframe,
// on*, javascript: urls) is still stripped by rehype-sanitize.
const schema = {
    ...defaultSchema,
    tagNames: [...(defaultSchema.tagNames ?? []), 'figure', 'figcaption', 'video', 'source'],
    attributes: {
        ...defaultSchema.attributes,
        img: [
            ...(defaultSchema.attributes?.img ?? []),
            'loading',
            'decoding',
            'width',
            'height',
        ],
        video: [
            'src',
            'poster',
            'controls',
            'playsInline',
            'preload',
            'muted',
            'loop',
            'width',
            'height',
        ],
        source: ['src', 'type'],
    },
    protocols: {
        ...defaultSchema.protocols,
        poster: ['http', 'https'],
    },
};

/**
 * Markdown renderer that supports a small whitelist of raw HTML (figure,
 * figcaption, img, video, source) so seeded content can include captioned
 * images and clips.
 * User-submitted content still goes through rehype-sanitize, so scripts,
 * iframes, on* handlers, and javascript: URLs are stripped.
 *
 * Prose styling is hand-rolled in CSS rather than via @tailwindcss/typography
 * so the parchment palette and EB Garamond headings carry through cleanly.
 */
/** ImageKit images are resized to the prose column (about 70ch) at 2x. */
function proseImageSrc(src: string): string {
    if (!src.includes('ik.imagekit.io') || /[?&]tr=/.test(src)) return src;
    return `${src}${src.includes('?') ? '&' : '?'}tr=w-1400`;
}

const components: Components = {
    img: ({ node: _node, src, alt, loading, ...rest }) => (
        <img
            {...rest}
            src={typeof src === 'string' ? proseImageSrc(src) : src}
            alt={alt ?? ''}
            loading={loading ?? 'lazy'}
            decoding="async"
        />
    ),
};

export function MarkdownRender({ source, className }: MarkdownRenderProps) {
    return (
        <div className={cn('cfo-prose', className)}>
            <ReactMarkdown
                remarkPlugins={[remarkGfm]}
                rehypePlugins={[rehypeRaw, [rehypeSanitize, schema]]}
                components={components}
            >
                {source}
            </ReactMarkdown>
        </div>
    );
}
