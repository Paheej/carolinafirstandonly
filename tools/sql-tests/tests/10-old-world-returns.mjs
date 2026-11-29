export default async function ({ q, check }) {
    const s = (await q(`select s.name, s.status, s.year, s.games,
        (select count(*)::int from recaps r where r.season_id = s.id) recaps,
        (select count(*)::int from archive_pages p where p.season_id = s.id) pages
        from seasons s where s.slug = 'old-world-returns'`))[0];
    check('Old World Returns! exists, completed, 2024', s?.name === 'Old World Returns!' && s.status === 'completed' && s.year === 2024, s);
    check('it holds the nine 2024 battle reports', s?.recaps === 9, s?.recaps);
    check('it is an Old World campaign', s?.games?.[0]?.edition === 'Old World', s?.games);

    const gone = (await q(`select count(*)::int n from archive_pages where slug = 'ow-2024-battle-reports'`))[0].n;
    check("the old \"PJ's 2024 Old World Games\" page is gone", gone === 0, gone);
    const status = (await q(`select title, body_md from archive_pages where slug = 'ow-current-status'`))[0];
    check('the Old World status page is the final standings table', status?.title === 'Final Standings' && /\| Chaos Daemons \| Andrew Denson \| 6 \| 3 \| 0 \| 1 \|/.test(status.body_md), status?.title);

    const winners = await q(`select slug, description_md from seasons where slug in ('season-1','season-2','season-3','old-world-campaign')`);
    check('finished campaigns open with their winners', winners.length === 4 && winners.every((w) => /^\*\*Winners?:\*\*/.test(w.description_md)), winners.map((w) => w.slug));
    check('Old World winner is Andrew', /^\*\*Winner:\*\* Andrew Denson's Chaos Daemons/.test(winners.find((w) => w.slug === 'old-world-campaign')?.description_md ?? ''));

    const bodies = `select slug, body_md t from recaps union all select slug, body_md from archive_pages
                    union all select slug, description_md from seasons union all select slug, description_md from archive_events`;
    const footer = await q(`select slug from (${bodies}) b where t ~ '2024\\.\\s*$'`);
    check('no imported "2024." footers left', footer.length === 0, footer);
    const anchors = await q(`select slug from (${bodies}) b where t ~ '\\(#h\\.[a-z0-9]+\\)|carolinafirstandonly\\.com/'`);
    check('no dead Google Sites anchors or old-site links', anchors.length === 0, anchors);
    const addr = await q(`select slug from (${bodies}) b where t ~ 'Center Grove'`);
    check("the owner's family address is not published", addr.length === 0, addr);
    const wrongVp = await q(`select slug from recaps where body_md ~ 'Daemon VP' and slug not like 'ow-emp-vs-daemon%'`);
    check('only the Daemon games tally Daemon VP', wrongVp.length === 0, wrongVp);
}
