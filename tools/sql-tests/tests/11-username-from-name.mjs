// 0028: usernames come from the person's name, never from an Apple relay address.
export default async function ({ q, check }) {
    const add = async (id, email, meta) => {
        await q(`insert into auth.users (id, email, raw_user_meta_data) values ($1, $2, $3)`, [id, email, meta]);
        return (await q(`select username, display_name from profiles where id = $1`, [id]))[0];
    };

    const a = await add('00000000-0000-4000-8000-0000000000a1', 'fw2sgwpvgh@privaterelay.appleid.com', { full_name: 'Paul Street' });
    check('name becomes first_last (0028)', a.username === 'paul_street' && a.display_name === 'Paul Street', a);

    const b = await add('00000000-0000-4000-8000-0000000000a2', 'someone@gmail.com', { name: 'Paul  Street' });
    check('duplicate names get a number (0028)', b.username === 'paul_street1', b);

    const c = await add('00000000-0000-4000-8000-0000000000a3', 'zzq123@privaterelay.appleid.com', {});
    check('no name + Apple relay falls back to user_<id> (0028)', c.username === 'user_00000000', c);

    const d = await add('00000000-0000-4000-8000-0000000000a4', 'jo.ann@example.com', { full_name: 'Zoë O\'Brien-Smith' });
    check('punctuation is stripped (0028)', d.username === 'zo_obriensmith', d);

    const e = await add('00000000-0000-4000-8000-0000000000a5', 'jo.ann@example.com', {});
    check('no name uses the email (0028)', e.username === 'joann', e);
}
