import Link from 'next/link';
import type { Metadata } from 'next';
import { shareMeta } from '@/lib/seo';
import { PageHead } from '@cfo/ui';

export const revalidate = 3600;

export const metadata: Metadata = shareMeta({
    title: 'Member guide',
    description: 'How to sign in, join groups, RSVP to game days, share your free time and post recaps on Carolina First and Only.',
    path: '/guide',
});

const SECTIONS = [
    { id: 'start', title: 'Getting started' },
    { id: 'groups', title: 'Groups' },
    { id: 'game-days', title: 'Game days' },
    { id: 'calendars', title: 'Calendars' },
    { id: 'archive', title: 'The archive and recaps' },
    { id: 'news', title: 'News' },
    { id: 'notifications', title: 'Notifications' },
    { id: 'help', title: 'Help and privacy' },
];

export default function GuidePage() {
    return (
        <>
            <PageHead
                kicker="Guide"
                title="How the site works"
                lede="Everything a member needs: signing in, groups, game days, calendars, recaps and news."
            />
            <div className="grid gap-10 py-12 lg:grid-cols-[14rem_1fr]">
                <nav aria-label="On this page" className="cfo-ui lg:sticky lg:top-24 lg:self-start">
                    <p className="mb-2 text-sm font-semibold text-graphite-soft">On this page</p>
                    <ol className="grid gap-1.5">
                        {SECTIONS.map((s) => (
                            <li key={s.id}>
                                <a href={`#${s.id}`} className="cfo-link font-semibold">
                                    {s.title}
                                </a>
                            </li>
                        ))}
                    </ol>
                </nav>

                <div className="cfo-prose">
                    <h2 id="start">Getting started</h2>
                    <p>
                        Anyone can read the <Link href="/archive">archive</Link> and the{' '}
                        <Link href="/news">news</Link>. To join groups, RSVP to game days or post recaps, you need an
                        account: press <strong>Join</strong> (or <strong>Sign in</strong>) at the top of any page.
                    </p>
                    <ul>
                        <li>
                            <strong>Sign in with Google, Apple or Discord</strong>, or use an email and password. If
                            Apple asks, &ldquo;Share My Email&rdquo; makes you easier to find; &ldquo;Hide My
                            Email&rdquo; works too.
                        </li>
                        <li>
                            <strong>Your username</strong> starts out as your name (Paul Street becomes{' '}
                            <code>paul_street</code>). Change it, your display name, bio and the games you play in{' '}
                            <Link href="/profile/settings">profile settings</Link>. People invite you to groups and
                            game days by username.
                        </li>
                        <li>
                            <strong>Use one account.</strong> Under <em>Ways to sign in</em> in{' '}
                            <Link href="/profile/settings#sign-in">profile settings</Link>, connect Google, Apple and
                            Discord to the account you already have. Then every button signs you in to the same
                            profile. If you made a second account by accident, ask an admin to remove it first.
                        </li>
                    </ul>

                    <h2 id="groups">Groups</h2>
                    <p>
                        Groups are the tables people play at: a 40K crew, a D&amp;D party, a painting night. Find them
                        under <Link href="/groups">Groups</Link>.
                    </p>
                    <ul>
                        <li>
                            <strong>Joining:</strong> an open group lets you in with <em>Join group</em>. Most groups
                            ask you to <em>Send request</em>, and an admin approves it. Invite-only groups are
                            joined from an invite or an invite link.
                        </li>
                        <li>
                            <strong>Starting one:</strong> anyone can <Link href="/groups/new">create a group</Link>.
                            You become its owner and can make other members admins.
                        </li>
                        <li>
                            <strong>Inside a group:</strong> pinned posts (house rules, army lists, the next
                            session&rsquo;s plan), the member list and the group&rsquo;s upcoming game days. Private
                            groups are visible only to their members.
                        </li>
                    </ul>

                    <h2 id="game-days">Game days</h2>
                    <p>
                        <Link href="/events">Game days</Link> lists what&rsquo;s coming up, as a list or a month
                        calendar. The home page always shows the next one you can go to.
                    </p>
                    <ul>
                        <li>
                            <strong>RSVP:</strong> open a game day and press <em>I&rsquo;m going</em>,{' '}
                            <em>Maybe</em> or <em>Can&rsquo;t go</em>. Add a note if it helps (&ldquo;Bringing
                            Necrons, 2000 pts&rdquo;). Some game days have roles, like GM or Player, so pick one.
                        </li>
                        <li>
                            <strong>Waitlist:</strong> if your role is full you join its waitlist. When someone drops
                            out, the first person waiting gets the spot and a notification.
                        </li>
                        <li>
                            <strong>Planning one:</strong> press <em>Plan a game day</em>. If you pick a group, the
                            form shows how many of its members are free at that time and over the next two weeks,
                            and fills in the group&rsquo;s usual roles.
                        </li>
                        <li>
                            <strong>Who can see it:</strong> public game days are open to everyone, group game days
                            to that group&rsquo;s members, and hidden ones only to the people the organizer invites.
                        </li>
                    </ul>

                    <h2 id="calendars">Calendars</h2>
                    <p>Both of these are in <Link href="/profile/settings#calendar">profile settings</Link>, and both are optional.</p>
                    <ul>
                        <li>
                            <strong>Game days in your calendar:</strong> make your personal calendar link and add it
                            to Google, Apple or Outlook. Every game day you&rsquo;re going to shows up there and stays
                            up to date. Each game day also has its own <em>Add to your calendar</em> buttons.
                        </li>
                        <li>
                            <strong>Your busy times, for planning:</strong> connect your Google Calendar, or paste an
                            iCloud share link under <em>Using an iPhone calendar?</em>. The site keeps only when
                            you&rsquo;re busy, never what the events are. Group members see a count (&ldquo;5 of 8
                            free&rdquo;), never your name or your calendar. It syncs daily, or press{' '}
                            <em>Sync now</em>.
                        </li>
                    </ul>

                    <h2 id="archive">The archive and recaps</h2>
                    <p>
                        The <Link href="/archive">archive</Link> holds the club&rsquo;s history: campaigns (running
                        and completed), special events, and the recaps from each.
                    </p>
                    <ul>
                        <li>
                            <strong>Post a recap:</strong> press <em>Submit a recap</em> on a campaign page (or go to{' '}
                            <Link href="/archive/submit">the submit page</Link>), pick the campaign or event, write it
                            up and add up to 10 photos with captions.
                        </li>
                        <li>
                            An admin reviews it before it goes up, and you get a notification when it&rsquo;s
                            published (or a note if it needs changes).
                        </li>
                    </ul>

                    <h2 id="news">News</h2>
                    <p>
                        <Link href="/news">News</Link> collects hobby news from around the web, picked and edited by
                        the club&rsquo;s admins. Sort it by <em>Hot</em>, <em>Top</em> or <em>New</em>, and vote
                        posts up or down. You don&rsquo;t need an account to vote.
                    </p>

                    <h2 id="notifications">Notifications</h2>
                    <p>
                        The bell at the top shows what&rsquo;s new for you: invites, approved join requests,
                        RSVPs to game days you organize, waitlist spots, and recap reviews. Open it from the bell
                        (or <em>Notifications</em> in the phone menu), and use <em>Mark all read</em> to clear it.
                        The site doesn&rsquo;t send email notifications.
                    </p>

                    <h2 id="help">Help and privacy</h2>
                    <p>
                        Something broken, or want your account deleted? Email{' '}
                        <a href="mailto:privacy@carolinafirstandonly.com">privacy@carolinafirstandonly.com</a>. The{' '}
                        <Link href="/privacy">privacy policy</Link> explains what the site stores and why.
                    </p>
                </div>
            </div>
        </>
    );
}
