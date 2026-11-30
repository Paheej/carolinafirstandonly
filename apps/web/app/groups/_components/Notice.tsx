import { Toast } from '@/app/_components/Toast';

/**
 * Shows the ?notice= / ?error= message a form action redirected back with.
 * Errors stay inline where the form is; a notice (success) is a toast.
 */
export function Notice({ notice, error }: { notice?: string; error?: string }) {
    if (error) {
        return (
            <p role="alert" className="cfo-ui mt-6 rounded-[3px] border border-casualty/50 bg-casualty/10 px-4 py-3 text-casualty">
                {error}
            </p>
        );
    }
    if (notice) {
        return (
            <Toast message={notice} />
        );
    }
    return null;
}

export function first(v: string | string[] | undefined): string | undefined {
    return Array.isArray(v) ? v[0] : v;
}
