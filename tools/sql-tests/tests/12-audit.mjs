export default async function ({ as, q, check, U }) {
    await q(`update profiles set is_admin = true where id = $1`, [U.owner]);
    await q(`delete from audit_log`);
    const log = async () => q(`select actor_id, action, target_table, metadata from audit_log order by created_at, id`);
    const last = async () => (await q(`select actor_id, action, target_table, metadata from audit_log order by created_at desc, id desc limit 1`))[0];

    // Archive edits by an admin are logged with the admin as actor.
    await as(U.owner, `insert into seasons (slug, name) values ('audit-s', 'Audit Season')`);
    let e = await last();
    check('season insert logged with actor', e?.action === 'seasons.insert' && e.actor_id === U.owner && e.metadata.label === 'Audit Season' && e.metadata.slug === 'audit-s', e);
    await as(U.owner, `update seasons set description_md = 'x' where slug = 'audit-s'`);
    e = await last();
    check('season update lists changed columns (not updated_at)', e?.action === 'seasons.update' && JSON.stringify(e.metadata.changed) === '["description_md"]', e);
    const before = (await log()).length;
    await as(U.owner, `update seasons set description_md = 'x' where slug = 'audit-s'`);
    check('a no-op update is not logged', (await log()).length === before);

    // News: status change recorded; votes are not.
    const cat = (await q(`select id from news_categories limit 1`))[0].id;
    await as(U.owner, `insert into news_posts (slug, title, body_md, category_id, status) values ('audit-n', 'Audit News', 'b', $1, 'draft')`, [cat]);
    await as(U.owner, `update news_posts set status = 'published', published_at = now() where slug = 'audit-n'`);
    e = await last();
    check('news publish records status from/to', e?.action === 'news_posts.update' && e.metadata.status?.from === 'draft' && e.metadata.status?.to === 'published', e);
    const n = (await log()).length;
    const pid = (await q(`select id from news_posts where slug = 'audit-n'`))[0].id;
    await q(`insert into news_votes (post_id, fingerprint_hash, vote) values ($1, 'fp1', 1)`, [pid]);
    check('votes do not write audit rows', (await log()).length === n, (await log()).slice(n));

    // Admin grants.
    await q(`update profiles set bio = 'hi' where id = $1`, [U.bob]);
    check('ordinary profile edits are not logged', (await log()).length === n);
    await as(U.owner, `update profiles set is_admin = true where id = $1`, [U.bob]);
    e = await last();
    check('admin grant logged', e?.action === 'profiles.update' && JSON.stringify(e.metadata.changed) === '["is_admin"]', e);

    // Agent sources: toggling logged, run bookkeeping not.
    const m = (await log()).length;
    await q(`update agent_sources set last_run_at = now() where name like 'Goonhammer%'`);
    check('last_run_at alone is not logged', (await log()).length === m);
    await as(U.owner, `update agent_sources set enabled = false where name like 'Goonhammer%'`);
    e = await last();
    check('source switch-off logged', e?.action === 'agent_sources.update' && e.metadata.changed?.includes('enabled'), e);

    // Deletes keep the label.
    await as(U.owner, `delete from seasons where slug = 'audit-s'`);
    e = await last();
    check('season delete keeps its name', e?.action === 'seasons.delete' && e.metadata.label === 'Audit Season', e);

    // Service-role / migration changes have no actor.
    await q(`select set_config('test.uid', '', false)`);
    await q(`insert into game_systems (slug, name, icon, display_order) values ('audit-g', 'Audit Game', 'Dices', 99)`);
    e = await last();
    check('system changes have a null actor', e?.action === 'game_systems.insert' && e.actor_id === null, e);

    // Only admins read the log, and nobody writes it directly.
    check('members cannot read the log', (await as(U.cat, `select 1 from audit_log`)).length === 0);
    check('admins read the log', (await as(U.owner, `select 1 from audit_log`)).length > 0);
    const forged = await as(U.cat, `insert into audit_log (action) values ('forged') returning 1`);
    check('members cannot write the log', !Array.isArray(forged) || forged.length === 0, forged);
}
