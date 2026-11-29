import { NextResponse, type NextRequest } from 'next/server';
import { isAgentRequest } from '@/lib/agent/auth';
import { getCandidates } from '@/lib/agent/pipeline';

export const maxDuration = 120;
export const dynamic = 'force-dynamic';

/** Step 1 of the news agent: the new items from every enabled source, for the Claude Code routine to draft. */
export async function GET(request: NextRequest) {
    if (!isAgentRequest(request.headers.get('authorization'))) {
        return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }
    try {
        return NextResponse.json(await getCandidates());
    } catch (err) {
        return NextResponse.json({ error: err instanceof Error ? err.message : 'Failed' }, { status: 500 });
    }
}
