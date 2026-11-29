import { timingSafeEqual } from 'node:crypto';

/** Authorization: Bearer $AGENT_INGEST_SECRET, compared in constant time. */
export function isAgentRequest(header: string | null): boolean {
    const secret = process.env.AGENT_INGEST_SECRET;
    if (!secret || secret.length < 32 || !header?.startsWith('Bearer ')) return false;
    const given = Buffer.from(header.slice(7));
    const want = Buffer.from(secret);
    return given.length === want.length && timingSafeEqual(given, want);
}
