/**
 * Unwraps a read, throwing if it failed. On a cached page, treating a failed
 * read as "no rows" would store an empty page (or a 404) for an hour; throwing
 * makes Next keep serving the last good copy. CI builds with no database, so
 * it sets ALLOW_EMPTY_BUILD to prerender empty pages instead.
 */
export function must<R extends { data: unknown; error: { message: string } | null }>(result: R): R['data'] {
    if (result.error && process.env.ALLOW_EMPTY_BUILD !== '1') {
        throw new Error(`Supabase read failed: ${result.error.message}`);
    }
    return result.data;
}
