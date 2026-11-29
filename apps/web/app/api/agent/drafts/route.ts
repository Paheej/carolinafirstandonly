import { NextResponse, type NextRequest } from 'next/server';
import { revalidatePath } from 'next/cache';
import { isAgentRequest } from '@/lib/agent/auth';
import { ingestDrafts } from '@/lib/agent/pipeline';

export const maxDuration = 60;
export const dynamic = 'force-dynamic';

/** Step 3 of the news agent: the routine's drafts go into the review queue. Nothing is published here. */
export async function POST(request: NextRequest) {
    if (!isAgentRequest(request.headers.get('authorization'))) {
        return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }
    let body: unknown;
    try {
        body = await request.json();
    } catch {
        return NextResponse.json({ error: 'Send JSON: { run_id, drafts: [...], skipped: [...] }' }, { status: 400 });
    }
    if (!body || typeof body !== 'object') return NextResponse.json({ error: 'Send a JSON object.' }, { status: 400 });
    const result = await ingestDrafts(body as Parameters<typeof ingestDrafts>[0]);
    revalidatePath('/news/admin/drafts');
    return NextResponse.json(result);
}
