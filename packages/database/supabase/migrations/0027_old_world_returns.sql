-- ============================================================================
-- 0027_old_world_returns.sql — archive cleanup before the cutover
--
-- 1. PJ's 2024 Old World games become their own campaign, "Old World Returns!"
--    (Feb–Dec 2024). The nine battle reports move there from the Old World
--    Campaign, whose "PJ's 2024 Old World Games" page becomes the new
--    campaign's overview.
-- 2. The Old World Campaign's status page becomes "Final Standings", built
--    from the last update (July 20, 2025) of the campaign's Google Slides deck.
-- 3. Each finished campaign names its winners at the top (from the old
--    site's home page; the Old World winner per the deck and the owner).
-- 4. A proofreading pass over the archive: typos, copy-paste slips (e.g.
--    "Daemon VP" in non-Daemon reports), duplicated paragraphs, dead Google
--    Sites anchors and links, and the stray "2024." footer from the import.
--
-- Generated from the live text; bodies are set in full.
-- ============================================================================

insert into public.seasons (slug, name, year, starts_on, ends_on, status, game_system, game_edition, games, display_order, hero_image_url, description_md)
values ('old-world-returns', 'Old World Returns!', 2024, '2024-02-01', '2024-12-31', 'completed', 'Warhammer Fantasy', 'Old World',
        '[{"system": "Warhammer Fantasy", "edition": "Old World"}]', 5,
        'https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-bret-feb24/image-1.jpg',
        $md$> And some things that should not have been forgotten were lost. History became legend. Legend became myth. And for ten long years, the greatest wargame of all time passed out of all knowledge.
>
> — PJ the Wise

Until 2024, baby! Warhammer Fantasy is back as Warhammer: The Old World, and this campaign covers all my games of it in 2024. I wrote them up mostly for my own memory, but also to give some of my buds the chance to read about my games even if they don't get a chance to play often.

**PJ's 2024 record:** 32 games, 14 wins and 18 losses. 30 with the Empire (13 wins, 17 losses) and 2 with Chaos Dwarfs (1 win, 1 loss).

Each game is listed as: My Army vs Opponent's Army (Opponent) - Battle Size - Month Year - Win/Loss/Draw. Games marked (!) were really close and exciting, so if you only read a few, start with those. Games are listed in the order they were played, grouped by event and army, and the ones with a full report are linked.

## 2024 in numbers

- 30 games with the Empire: 13 wins and 17 losses (43% win rate)
    - 15 Escalation League games
    - 6 tournament games
- 2 games with Chaos Dwarfs: 1 win and 1 loss (50% win rate)
- Across both armies:
    - 24 games in person, 8 on Warhall
    - 4 games that were mostly narrative
    - 9 games at 2000 pts, 23 at 1250 pts or below
    - 13 games with a fully painted and based army

## Empire in the Mighty Meeple Escalation League

1. [Empire vs Goblins](/archive/recaps/ow-emp-vs-gob-mar24) (Kris) - 500 pts - March 2024 - Win
2. [Empire vs Goblins](/archive/recaps/ow-emp-vs-gob-mar24-2) (Kris) - 500 pts - March 2024 - Win
3. [Empire vs Daemons](/archive/recaps/ow-emp-vs-daemon-apr24) (Eric) - 500 pts - April 2024 - Win
4. [Empire vs Daemons](/archive/recaps/ow-emp-vs-daemon-apr24-2) (Eric) - 500 pts - April 2024 - Win
5. [Empire vs Bretonnia](/archive/recaps/ow-emp-vs-bret-apr24) (Chris A.) - 750 pts - April 2024 - Loss (!)
6. [Empire vs Ogres](/archive/recaps/ow-emp-vs-ogre-apr24) (Tim) - 750 pts - April 2024 - Loss
7. Empire vs Ogres (Patrick) - 750 pts - April 2024 - Win
8. Empire vs Goblins (Kris) - 750 pts - April 2024 - Win
9. Empire vs Goblins (Kris) - 1000 pts - May 2024 - Loss
10. Empire vs Beastmen (Josh M.) - 1000 pts - May 2024 - Loss
11. Empire vs Dark Elves (Josh D.) - 1000 pts - May 2024 - Win
12. Empire vs Goblins (Ben W.) - 1000 pts - June 2024 - Loss
13. Empire vs Vampire Counts (Brian F.) - 1250 pts - June 2024 - Loss (!)
14. Empire vs Empire (Ian) - 1250 pts - July 2024 - Loss
15. Empire vs Beastmen (Josh) - 2000 pts - August 2024 - Loss

## Empire vs High Elves: Tears of Isha

Played at [Old Alliances](/archive/events/old-alliances), our 5th edition Tears of Isha campaign adapted to The Old World.

1. Empire vs High Elves (Chris R.) - 830 pts - July 2024 - Win
2. Empire vs High Elves (Chris R.) - 830 pts - July 2024 - Loss

## Empire Pickup Games

1. [Empire vs Bretonnia](/archive/recaps/ow-emp-vs-bret-feb24) (Kris) - 1250 pts - February 2024 - Win (!)
2. [Empire vs High Elves](/archive/recaps/ow-emp-vs-he-feb24) (Chris R.) - 1250 pts - February 2024 - Loss
3. [Empire vs Wood Elves](/archive/recaps/ow-emp-vs-wood-apr24) (Grizz) - 1000 pts - April 2024 - Loss (!)
4. Empire vs Daemons (Andrew) - 750 pts - April 2024 - Loss
5. Empire vs High Elves (Drew) - 1250 pts - May 2024 - Loss
6. Empire vs Dark Elves (Paul L.) - 2000 pts - September 2024 - Win
7. Empire vs Orcs & Goblins (Kris S.) - 2000 pts - December 2024 - Win

## Empire in Square Based Online Tournament #2: North America East

1. Empire vs Bretonnian Exiles (Shayne/Auce) - 2000 pts - October 2024 - Loss
2. Empire vs Chaos Dwarfs (Jack/Myr) - 2000 pts - October 2024 - Loss

## Empire in Square Based Online Tournament #2: Regional (NA East)

1. Empire vs Empire (Tom S./SullyofPhilly) - 2000 pts - October 2024 - Loss
2. Empire vs Beastmen (FredPennerFan420) - 2000 pts - November 2024 - Loss
3. Empire vs Wood Elves (Chuck C./Cclynes4) - 2000 pts - November 2024 - Win
4. Empire vs Dwarfs (Brian/Ktro) - 2000 pts - December 2024 - Win

## Chaos Dwarfs in the Multiplayer Campaign

These two were played in the [Old World Campaign](/archive/seasons/old-world-campaign).

1. Chaos Dwarfs vs High Elves (Chris R.) - 1000 pts - October 2024 - Win
2. Chaos Dwarfs vs Orcs & Goblins (Kris S.) - 1000 pts - December 2024 - Loss
$md$)
on conflict (slug) do nothing;

update public.recaps
set season_id = (select id from public.seasons where slug = 'old-world-returns')
where slug in ('ow-emp-vs-bret-feb24', 'ow-emp-vs-he-feb24', 'ow-emp-vs-gob-mar24', 'ow-emp-vs-gob-mar24-2', 'ow-emp-vs-daemon-apr24', 'ow-emp-vs-daemon-apr24-2', 'ow-emp-vs-bret-apr24', 'ow-emp-vs-ogre-apr24', 'ow-emp-vs-wood-apr24');

delete from public.archive_pages where slug = 'ow-2024-battle-reports';

update public.archive_pages set title = 'Final Standings' where slug = 'ow-current-status';

-- The owner's family address is not published anywhere on the site.
update public.events set location = 'PJ''s Basement, Clemmons, NC'
where id = '5d62cbf8-972f-427c-9e77-8cad94a77112';

update public.archive_events set description_md = $md$# Drafted!

![](https://ik.imagekit.io/carolinafirstandonly/events/drafted/image-1.jpg)

# Drafted! - Q1/Q2 2026

“The greatest victory of Chaos is not won by armies, but by the moment a good man decides his burden is someone else’s.”

— Saying of the Knights Templars

## Overview

The adventurers first uncovered hints of something foul in Bögenhafen almost by accident. What began as a simple errand through the dock district turned strange when they found odd ledgers, shipments marked with unfamiliar sigils, and scraps of parchment etched with the eight-pointed star hidden in a merchant’s warehouse. A cellar beneath the building held darker proof: scorched ritual circles, guttered black candles, and the lingering stink of warp-tainted incense. Whatever had happened there had been recent—and whatever the cult planned next was likely worse. The party exchanged uneasy looks, weighed the danger, and decided that discretion was the better part of survival. Before dawn they quietly rode out of town, telling themselves that the authorities—or someone more suitably heroic—would deal with it.

Months later that decision tasted like ashes. Their coin vanished in bad ale, worse gambling, and the endless road, until the last of their silver was gone. When recruiters of the provincial levy came through, promising meals and forgiveness of certain “misunderstandings,” the adventurers found themselves wearing the colors of the local army marching under grim banners. Now the road bends back toward Bögenhafen once more—but this time at the head of a column of nervous soldiers sent to reclaim a town overrun by cultists and daemons. As the walls appear on the horizon, the party recognizes the smoke rising above the rooftops and the distant echo of unholy bells… and realizes the horror awaiting them is the very one they chose not to stop.

## The enemy

The scout’s report was delivered breathless, boots still muddy, cloak half-torn by thorns from the forest's edge. He refused ale until he had spoken. When he did, his voice shook despite his effort to steady it.

“I swear by Sigmar, I ain’t seen the like of it before… and I pray I never do again.

It started with the sky.

Not clouds, mind you—colors. Wrong ones. Purples and blues swirling like oil on water. Then something moved inside it… wings the size of a windmill’s sails. A great bird-thing, but no bird Emperor ever made. Feathers of flame, eyes like burning lanterns. It floated above the rest like it owned the very air.

And gods help me, I think it did.

That creature was the master of them all—casting fire from its claws, laughing like a mad scholar. Blue flames rained down around it that burned the ground but not the things marching beneath.

Beneath that horror came the chattering mob.

Little things at first glance… pink as raw meat and giggling like children who know a cruel joke. But there were dozens of them. Two mobs at least—one small pack, maybe ten or so… and another nearly twice that size. They capered and shrieked in a tongue I couldn’t bear listening to long.

And among them marched the worst of that lot—tall, twisted things with long arms like burning branches. They spat gouts of warp-fire. Five of them I counted clearly, though the smoke made it hard to be certain. Wherever they pointed their hands the earth blackened.

That was only the first host.

Behind them strode something far worse.

A towering daemon, tall as an ogre but leaner, crowned with horns and wrapped in shadow like a cloak. It walked like a king surveying his lands. The others kept their distance from it. I think it was their lord… or maybe their executioner.

Around that monster ran hunting beasts—five red hounds with brass collars and jaws that never stopped snapping. They didn’t bark. They howled, like war horns made of meat.

Trailing behind them slithered three… things. I barely have words for them. Great piles of rot and tentacles, dragging themselves through the mud and leaving slime behind. The air around them smelled like a battlefield three days after the crows leave.

And dancing among that filth were six pale creatures shaped like women—but wrong. Too graceful. Too sharp. They moved like blades through water, laughing softly as they went.

I thought that was the whole host.

I was wrong.

From the tree line came the braying.

Beastmen. A small warband, but brutal looking. One big brute with twisted horns led them—carrying himself like a chieftain. Around ten of the goat-things marched behind him, banging crude weapons on shields like they were eager for blood.

And with them… the monsters.

Three Minotaurs.

Huge even by their kind. Muscles like siege engines and horns wide enough to gore a horse clean through. They walked at the rear like living battering rams.

“So that’s what’s coming for us,” the scout finished quietly.

“One sky-daemon leading a swarm of those pink horrors and fire-spitters… a horned prince commanding blood-hounds, rot-beasts, and those clawed temptress things… and a beastman warband with minotaurs bringing up the rear.”

He swallowed hard.

“I don’t know what foul alliance binds them… but I counted near sixty creatures of Chaos if I counted true.”

The man looked around the room at the gathered soldiers.

“And they’re marching this way.” ⚔️🔥

## The Empire Army

The sergeant dragged a whetstone down his halberd and gave the new recruits a long, unimpressed look.

“Welcome to the army of The Empire, whelps. Since you’re likely to die beside these fine folk, you may as well know their names.”

He jerked his chin toward the hill where the command banners snapped in the wind.

“That’s General Aldric von Krieger, riding his griffon Stormtalon. Veteran of three campaigns and owner of the daemon-killing blade Griefcleaver. Try not to embarrass him. Beside him rides the banner of Sir Otto Falkenhayn, bearer of the Valorous Standard of Altdorf. When that banner’s standing, men fight. When it falls… well, they usually don’t.”

He pointed toward the block of infantry drilling in the mud.

“That wall of iron is Captain Marta Riedel’s 1st Halberdiers – the Sockeyes. Thirty stubborn Reiklanders with halberds longer than their tempers. They hold the line while the rest of us pray the cannons do their job.”

The sergeant gestured toward the artillery park behind them.

“Guns belong to Master Gunner Holtz Brunner. Those two cannons are Iron Saint and Black Comet—fine pieces that can punch through a troll, a beastman, or a church wall if needed. That ugly contraption beside them is the Helblaster Sigmar’s Thunder. Fires so fast it turns a charge into soup. And that crew tamping powder is Old Kappel’s Bombard, our mortar—best used against enemies far away… preferably very far away.”

He nodded toward the treeline where bowstrings creaked.

“Scouts are the Grunburg Marksmen and the Altdorf Foresters—two bands of Reikland archers who know their way through woods and river fog better than most soldiers know their own boots.”

Down the road a patrol of cavalry wheeled their horses.

“That lot is Lieutenant Kaspar Dieter’s Outriders. Repeater guns, fast horses, and just enough discipline to stay out of the cannons’ way.”

His tone shifted slightly as a group of heavily armored knights assembled near the banner.

“And those shining statues there are Baron Lukas von Reik’s Reiksguard, the knights of The Silver Mantle. When they charge, the ground shakes and the enemy remembers somewhere else they’d rather be.”

Finally the sergeant pointed skyward, where wings cut through the clouds.

“And circling above is Magister Adelhard Zweig, master wizard of the Colleges, riding his pegasus Auriel. Carries scrolls to break enemy spells and a wand called Jetfire that can burn a monster to cinders.”

He planted the butt of his halberd in the mud and gave the recruits a crooked grin.

“So there you have it—generals, guns, knights, and a wizard who might accidentally incinerate you.”

He nodded toward the road ahead.

“Congratulations. You’re now part of the army marching on Bögenhafen… and rumor says the cultists own the place.”

## Frequently Asked Questions

- What edition will the game be played in? 5th! Guess-range weapons and magic cards in all their glory!

$md$
where slug = 'drafted';

update public.archive_events set description_md = $md$# Old Alliances

![](https://ik.imagekit.io/carolinafirstandonly/events/old-alliances/image-1.jpg)

# Old Alliances - July 27, 2024

An Alliance once existed between Clemmons and Winston-Salem. Long ago we painted armies and rolled dice together. We come to honor that allegiance.

— Calvinius at the Battle of Capernaum

## Overview

Old friends and allies – Drew Moxon will be in town on July 27, 2024! As an homage to yesteryear a few of us are planning to meet up and hang out and play some Warhammer at PJ's Basement in Clemmons, NC from 12pm-6pm.

## What to bring

Please bring a snack, drinks (both alcoholic and non-alcoholic are fine), and if you want to roll dice you may wish to bring your lucky dice.

## Activities

- Warhammer Old World – Tears of Isha Campaign – Chris Rice and I will bring armies for the classic Empire vs High Elves matchup (only classic because both he and Drew fielded High Elves and I played Empire, lol). We are adapting the 5th edition Tears of Isha Campaign to be played in the current edition. Interested players will be divided up into teams with the goal of playing 2 scenario games over the afternoon (no need to bring minis or make lists – we should have everything ready). If we have time we can re-rack scenarios if they are lopsided (or even swap sides). This is a great way to learn the rules or see the game in action if you don’t want to roll dice as a haughty High Elf or filthy human.

- Build Stations – Need to build some minis? We will have a couple of build stations available if you want to build/assemble some minis. Make sure to bring your models, clippers, and glue (I should have a couple of cutting mats).

- Eight Bit Nintendo in High Def – I will bring the Nintendo AVS along with a couple of controllers and games if people want to relive the glory that was 80s/90s San Francisco 49ers football, play some Tecmo Super Bowl scrimmages, or otherwise throw down some old games.

- Catching Up – We're old now - take some time to catch up and check up on your buds.

## Invite List

- Paul Street

- Chris Rice

- Drew Moxon

- William Baucom

- Brian Foster

- Andrew Denson

- Alex Taylor

### Invited but unable to attend

- Colby Joyner

## Frequently Asked Questions

- Can I bring my spouse/significant other? Sure!  

- Mind if I bring my kid(s)? Go for it. My family does have a bunch of birds/chickens/peacocks if you want to take them for a walk around the property and look at things.

- What if I can only drop by? By all means if you want to just drop by for a few minutes and catch up feel free to do so.

- Oh man, I still hang out with so and so from the Hanes middle school days, who we used to play Warhammer with, can I invite them? Probably – tell me how many and who is coming so I can plan beforehand but it should not be a problem (these names come to mind although it has been years since I talked to them: Jon C, Dylan G, Justin Paul, etc.)

- Parking? Recommend you park on the paved driveway side of the house, in one of these areas. It will be on the far side of the house from the direction you will be approaching.

![](https://ik.imagekit.io/carolinafirstandonly/events/old-alliances/image-2.jpg)
$md$
where slug = 'old-alliances';

update public.archive_events set description_md = $md$# Showdown at Snyder's

Talk about a bad ass event! Hosted by the one and only Kris Snyder — this was a blast — we had a very fun group of people come out to the event:

**Host / Organizer / Adjudicator** — Kris Snyder

### Team Imperium

- Carson Street (Knights)
- Matt "Grizz" Myers (Salamanders)
- Chris Rice (Eldar)

### Team Chaos

- Bill Foster (Death Guard)
- Mike Holstein (Traitor Guard)
- Paul Street (Daemons)

Essentially the format of this event was three rounds of games:

1. Round one consisted of players pairing off and playing 1v1 in a custom narrative scenario.
2. Round two swapped those players around and had them play another 1v1 in another custom scenario.
3. Round three was a mass 3v3 game in a single scenario — the side that won the last game would win the gameday!

Games were played in early December (2023) at Kris's place.

## Preparation

Game days and other events are a great reason to get models painted — for this event I thought I needed to get some daemons ready. I'd had these models for a while and this was the perfect reason to get them painted up. The biggest models I painted were Be'lakor and a Slaanesh Daemon Prince.

## Round One

Round one consisted of three scenarios:

1. **Trench Line** — Where my Daemons played against Carson's Knights.
2. **Rail Yard** — Where Mike's Traitor Guard faced Chris's Eldar.
3. **Ruins** — Bill's Death Guard assailed Planetary Defense Forces defended by Grizz's Salamanders.

A review of every scenario is shown below — Kris set them up ahead of time and made grayscale photos of the terrain as prep for players. Talk about a cool setup. You can browse the scenarios below. Games were played at 500 points for the 1st round, 1k for second, and 1k for each army (3k per side) for the final round.

[Showdown at Snyder's — Scenario Presentation](https://docs.google.com/presentation/d/1RxvXdmWKizaKodygzID24KzLqrSfvHW5MjtAeksmpLg/present)

**My game:** For my first game I got paired against my wife, Carson, and talk about getting my shit kicked in. Whew — 500 pts of Daemons vs Knights did not go well. From memory I fielded a unit of Plaguebearers, Nurglings, Bloodletters, and a Slaanesh Daemon Prince. I believe I played against a single Knight and did maybe 7 wounds to it. Otherwise it was a pretty big blowout. The amazing thing about this scenario is that it let you use the Earthshaker cannons to shoot other tables. As we were playing we mostly supported the game with Grizz against Bill (to little effect).

**Other games:** On the other tables Mike (Traitor Guard) had some horrendous dice rolling and lost to Chris's Eldar, while Bill (Death Guard) managed to kill all PDF forces in his game against Grizz (Salamanders). This put the Chaos forces down 1 game to 2 — however both games that Chaos lost did not affect the final battle; the game we won did. So all in all we thought we (Chaos) had a pretty good chance here.

<figure>
  <img
    src="https://ik.imagekit.io/carolinafirstandonly/events/showdown-at-snyders/round-one-knight-shelling.jpg"
    alt="Carson's Knight lobbing shells at other tables while Chris (Eldar) and Mike (Traitor Guard) fight over the train yard."
  />
  <figcaption>This is a great shot as you can see Carson's Knight lobbing shells at other tables while Chris (Eldar) and Mike (Traitor Guard) fight right over the train yard. We imagined that her knight was kicking or picking up and throwing the shells rather than operating the gun.</figcaption>
</figure>

## Round Two

Ok, round two is probably where we lost the game day — while Bill would continue to carry us (Chaos), it was a complete disaster for myself and Mike only had a draw against Grizz. Games were 1k points in size and featured:

1. **My Daemons against Chris Rice and his Eldar** — talk about a freaking catastrophe — this game did not go well. While Be'lakor and the Daemon Prince would acquit themselves well, the Eldar units massacred my infantry units. The end result was a tragic Eldar victory where they would command an additional two tanks and a Baneblade in the final battle! We played the mission Tank Factory but I just did not have enough tough units to withstand any shooting from the Eldar and lost many of the objectives. Lacking enough maneuver elements to get those objectives back really hampered my chances of making this more competitive.
2. **Bill (Death Guard) vs my wife (Knights)** for the airfield on a second table — Bill managed to come away with his second win of the day. Carson really enjoyed this game and said Bill is the best of my friend group for her to play against. Bill would try his best to carry us (Mike and me) through the game day with this second victory.
3. **Mike (Traitor Guard) vs Grizz (Salamanders)** would fight to a draw in their game (over the cathedral) — being a little behind the other tables in game resolution; however, their game had a negligible impact on the final game.

Images below show how my game went — Be'lakor almost made it through the Dire Avengers and Striking Scorpions but eventually fell to the mass attacks, mostly because he took six wounds from an Eldar-driven Leman Russ earlier in the game!

<figure>
  <img
    src="https://ik.imagekit.io/carolinafirstandonly/events/showdown-at-snyders/round-two-belakor-1.jpg"
    alt="Be'lakor advances into the Eldar lines."
  />
  <figcaption>Be'lakor advances into the Eldar lines.</figcaption>
</figure>

<figure>
  <img
    src="https://ik.imagekit.io/carolinafirstandonly/events/showdown-at-snyders/round-two-belakor-2.jpg"
    alt="Be'lakor in the thick of the Dire Avengers and Striking Scorpions."
  />
  <figcaption>Be'lakor in the thick of the Dire Avengers and Striking Scorpions.</figcaption>
</figure>

<figure>
  <img
    src="https://ik.imagekit.io/carolinafirstandonly/events/showdown-at-snyders/round-two-belakor-3.jpg"
    alt="Be'lakor falls to massed Eldar attacks after taking six wounds from a Leman Russ."
  />
  <figcaption>Be'lakor falls to massed Eldar attacks after taking six wounds from a Leman Russ.</figcaption>
</figure>

## The Final Round

So the final round battle was a wild time — with so many advantages for the Imperial side, we needed a lot of luck to pull out a victory. Unluckily for us that did not happen — although Bill would try to drag us across the finish line to victory (destroying multiple units including the Baneblade with his Knights), in the end the Chaos forces lacked enough melee threat to take the Cathedral from the Imperials. Unable to commit Be'lakor to the front and instead having to use him to hold the opposite side of the table objectives resulted in not enough forces concentrated on the cathedral half of the board.

Overall it was a great game day but ended up in an Imperial victory. Congrats to Carson, Grizz, and Chris Rice, and thanks to Kris Snyder for hosting and setting everything up.

Enjoy some pictures and captions of the game below.

<figure>
  <img
    src="https://ik.imagekit.io/carolinafirstandonly/events/showdown-at-snyders/final-factory-capture.jpg"
    alt="Chris's Eldar capture the factory and two tanks; Mike deploys his Traitor Guard, Poxwalkers, and Bill's Chaos Knights in the lower right."
  />
  <figcaption>Here you can see the disastrous consequences of my game with Chris — his capture of the factory and two tanks resulted in a significant bonus to his side compared to ours. In the lower right you can see Mike placing out his Traitor Guard; the Poxwalkers that Bill won from game one and Bill's Chaos Knights (he switched from Death Guard to Knights for the final game).</figcaption>
</figure>

<figure>
  <img
    src="https://ik.imagekit.io/carolinafirstandonly/events/showdown-at-snyders/final-imperial-deploy.jpg"
    alt="The Imperial players deploy in cover."
  />
  <figcaption>The Imperial players desperately deploy in cover to avoid a possible Chaos first turn of shooting.</figcaption>
</figure>

<figure>
  <img
    src="https://ik.imagekit.io/carolinafirstandonly/events/showdown-at-snyders/final-vindicare.jpg"
    alt="A Vindicare Assassin surveys the battlefield."
  />
  <figcaption>A Vindicare Assassin surveys the battlefield for his next target.</figcaption>
</figure>

<figure>
  <img
    src="https://ik.imagekit.io/carolinafirstandonly/events/showdown-at-snyders/final-baneblade-down.jpg"
    alt="The Baneblade has been eliminated but Chaos infantry are missing from the middle of the board."
  />
  <figcaption>Although we (Chaos) managed to eliminate the Baneblade we made little headway across the board — here you can see most of the enemy army intact but almost no infantry of ours in the center of the field or even on their side of the board.</figcaption>
</figure>

<figure>
  <img
    src="https://ik.imagekit.io/carolinafirstandonly/events/showdown-at-snyders/final-grizz-terminators.jpg"
    alt="Grizz's Terminators stand triumphant inside the unbreached chapel."
  />
  <figcaption>Grizz's Terminators stand triumphant inside the unbreached chapel to end the game day.</figcaption>
</figure>
$md$
where slug = 'showdown-at-snyders';

update public.archive_pages set body_md = $md$The campaign map and standings were kept in a [Google Slides deck](https://docs.google.com/presentation/d/14NdWlOF6kT1VOn_5_VLyt6HYscCaryX0XALb0_YrXm4/present), updated weekly as battles were reported. These are the standings from its last update, on July 20, 2025.

| Army | Player | Territories | Won | Lost | Drawn |
| --- | --- | --- | --- | --- | --- |
| Chaos Daemons | Andrew Denson | 6 | 3 | 0 | 1 |
| Empire | Paul Street | 5 | 0 | 1 | 2 |
| Goblins | Kris Snyder | 4 | 1 | 1 | 0 |
| High Elves | Chris Rice | 4 | 1 | 1 | 1 |
| Chaos Dwarfs | Brian Foster | 4 | 1 | 2 | 1 |
| Dwarfs | William Baucom | 4 | 0 | 1 | 1 |
| Bretonnia (Errantry Crusade) | Carson Street | 3 | 0 | 0 | 0 |

That's 9 campaign games: 6 won outright and 3 drawn. No player fought as an ally. Each army's racial bonus is described on the [campaign page](/archive/seasons/old-world-campaign), and each territory on the [Territory Chart](/archive/pages/ow-territory-chart).

## Chaos Daemons (Andrew Denson)

Campaign winner. Territories: 6. Record: 3 wins, 0 losses, 1 draw.

- Treasure Hoard (up to 5 magic items of any value)
- Road (+40 points to the army limit)
- Pass (+70 points to the army limit)
- Forest (2 more war machines or chariots)
- Sacred Grove (one level 2 wizard)
- Town (up to 3 characters)

Racial bonuses: It's a Giant! and Gifts of Chaos.

## Empire (Paul Street)

Territories: 5. Record: 0 wins, 1 loss, 2 draws.

- Treasure Hoard (up to 5 magic items of any value)
- Trade Route (one magic item up to 50 points)
- 2 Villages (one unit champion each)
- Sacred Grove (one level 2 wizard)

Racial bonus: Quantity is a Quality All Its Own.

## Goblins (Kris Snyder)

Territories: 4. Record: 1 win, 1 loss, 0 draws.

- Treasure Hoard (up to 5 magic items of any value)
- 3 Villages (one unit champion each)

Racial bonus: WAAAGGHHH! At the last update the bonus stood at 0 points (0 stacks).

## High Elves (Chris Rice)

Territories: 4. Record: 1 win, 1 loss, 1 draw.

- Sacred Grove (one level 2 wizard)
- Gold Mine (up to 3 magic items of up to 100 points each)
- Village (one unit champion)
- Shrine (one level 3 wizard and one magic item up to 50 points)

Racial bonus: Masters of Magic.

## Chaos Dwarfs (Brian Foster)

Territories: 4. Record: 1 win, 2 losses, 1 draw.

- Temple (one level 4 wizard and one magic item up to 75 points)
- 2 Trade Routes (one magic item up to 50 points each)
- Tavern (can recruit mercenaries)

Racial bonus: Blackfire Industry.

## Dwarfs (William Baucom)

Territories: 4. Record: 0 wins, 1 loss, 1 draw.

- Wizard's Tower (one extra level 1 wizard, or a Runesmith)
- Trade Route (one magic item up to 50 points)
- Pass (+100 points to the army limit)
- Treasure Hoard (up to 5 magic items of any value)

Grudges: 1, against Chris Rice's High Elves.

Racial bonuses: Book of Grudges and Rune Magic.

## Bretonnia: Errantry Crusade (Carson Street)

Territories: 3. Record: no games played.

- Mountain (up to 3 large monsters or monstrous cavalry units)
- Road (+10 points to the army limit)
- Tavern (can recruit mercenaries)

Racial bonus: Honor and Chivalry.
$md$
where slug = 'ow-current-status';

update public.archive_pages set body_md = $md$![](https://ik.imagekit.io/carolinafirstandonly/pages/ow-custom-cards/image-1.jpg)

# Lore of Magic Cards

Ever wanted some cool custom magic cards? Well lucky for you I have a few extra from a production run I did for my local gaming group.

There is one card for each main spell book lore and also for all the lores from the Forces of Fantasy, Ravening Hordes, Arcane Journals, and legacy army lists - coming out to 105 cards total. Cards will come packaged in a nice tin box. Below are images of the printed cards along with samples of the card fronts and backs.

Cards can be purchased either by emailing [strepj+warhammer@gmail.com](mailto:strepj+warhammer@gmail.com) or in person. If I have cards in stock I will send you a PayPal (Goods and Services) invoice - if not I will put you on a waiting list until I have 6 orders then invoice you. If you are local to Charlotte, NC I can sell them in person via cash, CashApp, or PayPal (Friends and Family).

![](https://ik.imagekit.io/carolinafirstandonly/pages/ow-custom-cards/image-2.jpg)

![](https://ik.imagekit.io/carolinafirstandonly/pages/ow-custom-cards/image-3.jpg)

![](https://ik.imagekit.io/carolinafirstandonly/pages/ow-custom-cards/image-4.jpg)

![](https://ik.imagekit.io/carolinafirstandonly/pages/ow-custom-cards/image-5.jpg)

![](https://ik.imagekit.io/carolinafirstandonly/pages/ow-custom-cards/image-6.jpg)

![](https://ik.imagekit.io/carolinafirstandonly/pages/ow-custom-cards/image-7.jpg)

# Universal Magic Item Cards

If you also want common magic cards - I have a set of those also. The set comes with 72 cards - a single copy of every item but also multiples of things like Dispel Scrolls, Burning Blades, and other items. These cards will come simply shrink wrapped (no fancy tin) to keep prices down. Images of the cards and samples of the card fronts and backs are shown below.

Cards can be purchased either by emailing [strepj+warhammer@gmail.com](mailto:strepj+warhammer@gmail.com) or in person. If I have cards in stock I will send you a PayPal (Goods and Services) invoice - if not I will put you on a waiting list until I have 6 orders then invoice you. If you are local to Charlotte, NC I can sell them in person via cash, CashApp, or PayPal (Friends and Family).

\*Note that I modified the back from the prototype seen above. Front and back samples shown below.

![](https://ik.imagekit.io/carolinafirstandonly/pages/ow-custom-cards/image-8.jpg)

![](https://ik.imagekit.io/carolinafirstandonly/pages/ow-custom-cards/image-9.jpg)

![](https://ik.imagekit.io/carolinafirstandonly/pages/ow-custom-cards/image-10.jpg)

![](https://ik.imagekit.io/carolinafirstandonly/pages/ow-custom-cards/image-11.jpg)
$md$
where slug = 'ow-custom-cards';

update public.archive_pages set body_md = $md$Players are free to fight each other as they wish, representing skirmishes along their common borders, intrusions into their rivals' territory and outright invasions. The number of territories held by each player indicates the size and power of their realm. The more territories a player has the bigger and better their power base. When battle is joined both players must stake one of their territories. Spies cannot be staked in this way. Each player nominates the territory to be staked before the game begins. After the game is over an additional territory is generated from the territory chart.

## Steps to Setting Up Your Campaign Game

1. Find an opponent(s)

    - Soliciting allies or multi-player games should be done in this step.

2. Agree on time and date to play

3. Stake [territories](/archive/pages/ow-territory-chart)

4. Agree on or generate a [scenario](/archive/pages/ow-scenarios)

5. Set up terrain, potential methods:

    - Setup by third party after describing scenario and territories staked

    - Setup by host and visitor chooses side

    - Setup using alternate terrain placement - [https://tow.whfb.app/battlefield-terrain/placing-terrain](https://tow.whfb.app/battlefield-terrain/placing-terrain)

    - Setup using old 5th edition rules - [https://5th.whfb.app/scenery/placing-scenery](https://5th.whfb.app/scenery/placing-scenery)

6. Generate Spells (if applicable)

7. Generate Spy effects if applicable.

8. Conduct Deployment

9. Determine first turn

10. Play the game

11. Generate a new territory for the victor to choose from

12. Victor chooses either the newly generated territory or the enemy's staked territory

13. Defeated party gets the remaining territory

14. Inform the campaign organizer of results via Google form: [https://forms.gle/JXPzpKe9e9camjbe8](https://forms.gle/JXPzpKe9e9camjbe8)

15. Update your campaign notebook

## Battlefield

The territory staked can be used as the basis for working out the battlefield if players wish. For example if one player stakes a Wizard's Tower and their enemy stakes a Forest, the table might include a tower and could certainly be fairly heavily wooded.  

If using the terrain generator charts to setup the table, allow each player to set up one item that represents their territory rather than rolling randomly. Imagine the battle as a clash along the players' common border, through territories controlled by the players.

Normally each player uses his entire army, even though their points values may be different. If playing one of the battle scenarios which is not evenly matched to begin with (such as the Ambush) it is suggested that each player's army be reduced in proportion of the points values normally allowed. For example, in a Last Stand proportions are 2:1, so the attacker uses all his army and the defender uses half his army. In the Ambush the proportions are 3:2, so the defender uses all his army and the attacker 2/3 of his army.

## Winning Territory

The player who wins the game retains their original territory and selects either of the two remaining territories to add to their own. This will be their rival's territory or the new one. The loser takes the territory that is left. If the winner takes their rival's territory the loser is assumed to have been forced back into the newly generated territory. If the winner takes the new territory then the battle has determined which side will possess the new land.

In the event of a draw both sides retain their territories and the player with the least territory gains a new one. If both players have the same amount of territory roll a dice to decide who gets the new territory.

## Underdogs

If a player has at least twice as much territory as their opponent then their enemy is an 'Underdog'. The following rules help to protect underdogs and also encourage players to fight opponents more-or-less on their own level.  

If a player is an underdog they can raid their enemy's land. A raid is fought exactly like any other game, except that both armies are limited to the same maximum points value set by the underdog. The points value must be at least 800 points and it can be as high as the underdog's entire army. In the case of an Ambush, Last Stand or other battle scenario where the points are not evenly balanced to begin with, then the forces are kept in proportion.  

Because the underdog player is making a surprise raid into enemy territory, taking advantage of their small size to penetrate deeply into their enemy's lands, they may pick which territory their enemy must stake. Obviously, an underdog will choose the best targets to raid!

Furthermore, both armies are limited in choice as if the staked territories are the only territories either player had. This represents the fact that only local troops are available to fend off the raid, while the raiders are a nimble and mobile force.

## Allies

Armies are not permitted to include allied contingents as the army lists normally allow. Instead, a player can ask another player to ally with him for a battle so long as he could normally recruit allies of that race. For example, High Elves can have Empire allies but not Vampire Counts.

The ally brings along 350 points chosen freely from his army list (as is normal for allies) but restricted by his own territory. These allied troops are directly under the command of the ally player who brings along and fights with his own models during the game. A player who includes an ally can therefore field an extra 350 points of troops, and this forms a considerable incentive to use allies. A player can solicit the aid of several allies if he wishes, but the total combined points value of all allied forces cannot exceed 350 points.  

An ally does not have to put up any territory at all in order to fight. On the other hand he cannot win any new territory either. The idea behind allies is partly to allow players with small armies to participate, and partly to encourage players to conspire and politic against each other! A player who sweeps all before him will find it hard to recruit allies, whilst other players will be happy to ally against them.

## Multi-player Battles

Many players enjoy the company of other gamers and prefer to fight games with two or more players on the same side. If players wish to do this they can still use the campaign rules described above, with the following extra rules for multi-player games.

Two players can join forces to fight two other players, three can get together to take on three others, and so on. Each player brings and controls his own troops during the battle. One player from each side must be nominated as the overall commander (the Commander-in-Chief) and only that player's General model is considered to be the General during the game. Other players' Generals are reduced to the rank of subordinate commanders and treated as characters. Each player may include an army standard in his force, but the re-roll bonus applies only to that player's forces - not to those of his confederates.

Combined armies must consist of armies that can normally ally as indicated in the Warhammer Armies book for that army. So, a confederation of High Elves and Empire armies is allowed, High Elves and Vampire Counts is not.

When fighting battles with more than one player on a side each player must stake one territory. However if any player has twice the territory of the enemy player with the most territory then they must stake two territories.

After the game generate a further territory for each pair of players. So, for a two-a-side game generate two more territories, for a three-a-side game generate three, and so on.

The winning side retains its own territories and captures the remaining territories except one territory for each of the losers. The victorious side divides the territories it has won between the players as evenly as possible. The losers retain their original territories if these have not been captured by the enemy, but otherwise must divide the remaining territories between themselves.

If players cannot agree exactly how to divide up their territories then the Commander-in-Chief of each side may allocate the territories. If there is an odd number of territories to be divided the C-in-C must allocate them as evenly as possible, but can decide which players will receive the extra territories.
$md$
where slug = 'ow-fighting-battles';

update public.archive_pages set body_md = $md$Players can mutually pick any scenario they wish, however they have been listed here along with 2D6 dice roll values in case they wish to generate a scenario randomly. Players are encouraged to pick scenarios that align to their narrative (example: playing an ambush scenario when an underdog is raiding a larger opponent).

Players should use the below links for setup - however they should use the victory points listed at the end of this page instead of the victory points for each separate edition.

## 2 Ambush (Asymmetric)

Link: [https://5th.whfb.app/starting-a-game/scenario-6-ambush](https://5th.whfb.app/starting-a-game/scenario-6-ambush)

Note that no victory points are awarded for table quarters in this scenario.

## 3 Meeting Engagement

Link: [https://tow.whfb.app/warhammer-battles/meeting-engagement](https://tow.whfb.app/warhammer-battles/meeting-engagement)

## 4 Command and Control

Link: [https://tow.whfb.app/warhammer-battles/command-and-control](https://tow.whfb.app/warhammer-battles/command-and-control)

Note that controlling the special feature will score 2 Victory Points in our current scoring chart.

## 5 Break Point

Link: [https://tow.whfb.app/warhammer-battles/break-point](https://tow.whfb.app/warhammer-battles/break-point)

## 6 Flank Attack

Link: [https://tow.whfb.app/warhammer-battles/flank-attack](https://tow.whfb.app/warhammer-battles/flank-attack)

## 7 Open Battle

Link: [https://tow.whfb.app/warhammer-battles/open-battle](https://tow.whfb.app/warhammer-battles/open-battle)

## 8 Secret Dispositions

Link: [https://5th.whfb.app/starting-a-game/scenario-2-secret-dispositions](https://5th.whfb.app/starting-a-game/scenario-2-secret-dispositions)

## 9 Mountain Pass

Link: [https://tow.whfb.app/warhammer-battles/mountain-pass](https://tow.whfb.app/warhammer-battles/mountain-pass)

## 10 Breakthrough

Link: [https://5th.whfb.app/starting-a-game/scenario-8-break-through](https://5th.whfb.app/starting-a-game/scenario-8-break-through)

Note that no victory points are awarded for table quarters in this scenario.

## 11 Treasure Hunt

Link: [https://5th.whfb.app/starting-a-game/scenario-9-treasure-hunt](https://5th.whfb.app/starting-a-game/scenario-9-treasure-hunt)

Note that the side with the treasure at the end of the game earns double victory points, multiply their entire Victory Point score by 2.

## 12 Last Stand (Asymmetric)

Link: [https://5th.whfb.app/starting-a-game/scenario-7-last-stand](https://5th.whfb.app/starting-a-game/scenario-7-last-stand)

Note that the defender scores 5 automatic victory points so long as they have at least 1 unit of troops still fighting at the end of the game.

## Victory Point Schedule

Instead of using the victory points from each edition (5th and Old World) we have combined them into one victory point schedule that aligns both editions with some rebalancing. Note that these victory points intentionally buff core units and infantry units and slightly nerf other types of units.
$md$
where slug = 'ow-scenarios';

update public.archive_pages set body_md = $md$Players must keep a record of their territory from the beginning of the campaign. A notebook or campaign diary is ideal, and can be used to keep a separate record of your troops' performance and anything else you may wish to remember (grudges for example . . . Dwarf players are especially keen on this sort of thing).

To generate a territory roll two ordinary D6s one after the other. The first dice roll represents 'tens' and the second 'ones' to give you a score between 11 and 66. The method of rolling two dice is referred to as a D66 roll.

Each player generates three initial territories from the Territory Chart below.

## 11-12 Wizard's Tower

For each Wizard's Tower you control your army may include an extra level 1 wizard.

## 13\-14 Sacred Grove

For each Sacred Grove you control your army may include one level 2 wizard.

## 15 Shrine

For each Shrine you control your army can include one level 3 wizard and one magic item of up to 50 points. The magic item can be carried by any suitable character.

## 16 Temple

For each Temple you control your army can include one level 4 wizard and one magic item of up to 75 points. The magic item can be carried by any suitable character.

## 21-26 Village

For each Village under your control your army can include 1 unit champion.

## 31-32 Town

If you have a Town under your control your army can include up to 3 characters chosen from the following: a unit Champion, Hero, or Army Standard Bearer.

## 33\-34 Tavern

Your army may recruit mercenary units as per your normal army restrictions. Mercenary characters do not count against your character limits (such as Prince Uther).

## 35-43 Trade Route

For each Trade Route under your control your army may include 1 magic item up to 50 points value.

## 44 Silver Mine

For each Silver Mine under your control your army may include up to 3 Magic items of up to 75 points each.

## 45 Gold Mine

For each Gold Mine under your control your army may include up to 3 magic items of up to 100 points each.

## 46 Treasure Hoard

If you control a Treasure Hoard your army can include up to 5 magic items of any points value within the normal restrictions of your army list.

## 51 Road

If you control a Road you are able to move troops more quickly to meet your enemy. To represent this add +D6x10 points to your army for each Road under your control. Roll when the Road is generated to fix its value - this is the value of that Road territory. If you stake a Road territory in a battle and win, then the value of the Road increases by a further D6x10 points to represent your expanding control.

## 52 Bridge

If you control a Bridge you are able to move troops more quickly to meet your enemy. To represent this add +2D6x10 points to your army for each Bridge under your control. Roll when the Bridge is generated to fix its value - this is the value of that Bridge territory.

## 53 Pass

If you control a Pass you are able to move troops through to reach the enemy. To represent this add +3D6x10 points to your army for each Pass under your control. Roll when the Pass is generated to fix its value - this is the value of that Pass territory.

## 54-56 Mountains

If you control a Mountain your army can include up to D3 large monsters or monstrous cavalry units. Roll when the Mountain is generated to determine how many monsters it can support - this is the fixed value of the Mountain. In addition roll a D6. On the score of a 6 the Mountain contains a Gold Mine (see above). Dwarfs and Chaos Dwarfs generate a gold mine on a roll of 4+ instead of 6.

## 61-63 Forest

If you control a Forest your army has sufficient supplies of wood to include a further D3 war machines. Roll when the forest is generated to determine how many machines it can support - this is the fixed value of the Forest territory.

## 64 Ruins

If you control an area of Ruins then before every game you can send searchers to find magic items amongst the debris. Generate an extra D6x10 points and choose a magic item up to this value. The magic item can be given to any character/champion in the normal way. The magic item is retained by your forces and its value is added to the total points of your army. However if the character carrying the item is killed the item is lost and its value must then be deducted from your army.

## 65 Lost Valley

You control a secret valley sheltered from the weather and abundant with natural resources. Roll again twice on this chart - the valley has the territory value of both rolls combined. The Lost Valley is only a single territory even though it has the resources of two. A Lost Valley cannot include other Lost Valleys.

## 66 Spy

You have a well established network of spies and informers. Spies are not territory, so if you generate a Spy generate another territory immediately. If you already have a Spy (you may only have one spy network), simply re-roll this result. See the special rules below.

## Spies

Spies represent agents and sympathizers in the enemy's ranks or amongst his subject peoples. If you have a spy network then you can use it to spy on your enemy's territory and conduct acts of sneaky espionage. If you wish you can use a spy at the start of a game. Roll a dice.

### 1 Spy Caught

Spy is caught and killed immediately and your spy network is uncovered - you lose your spy network.

### 2 VIP Injured

Your spy managed to injure an enemy very important person! Nominate any character in the enemy army other than the general. That model starts the game with one less wound remaining - if this would reduce the character to 0 wounds they are not deployed and considered destroyed for victory point purposes.

### 3 Raided the Supply Train

Spy leads a group of dissidents to raid the enemy's supply train, delaying the enemy's arrival and allowing your army to get into position faster. You can move each of your units 4" forward at the start of the battle and before either side takes first turn (this is done after it has been decided which player takes the first turn, but before the beginning of the first turn).

### 4 Battle Plans Stolen

Your spy managed to steal the enemy's battle plans. The other player must deploy their entire army first instead of alternating unit deployment, allowing you to deploy after knowing the enemy's formation.

### 5 Poisoned Supplies

Spy poisons wells and food provisions. At the start of the first turn the enemy rolls a D6 for each of his units. A unit which rolls a 1 is suffering from the effect of the poisoned water and cannot move or shoot in the first turn. Otherwise it is unaffected.

### 6 General Poisoned

Spy poisons enemy general. At the start of each of his turns the opposing player rolls a D6. On the roll of a 1 or 2 the general is suffering the effects of the poison and must lose either 1 point of Toughness, Strength, or Wounds (the player whose general has been poisoned may decide). A general reduced to 0 Strength or Toughness is assumed to fall into a coma and is removed as a casualty.

## The Player's Realm

Players are permitted to hold up to 12 territories. If a player wins more than 12 territories they must abandon some territories, though they can choose which to keep and which to give up.
$md$
where slug = 'ow-territory-chart';

update public.archive_pages set body_md = $md$# House Rules

![](https://ik.imagekit.io/carolinafirstandonly/pages/s2-house-rules/image-1.jpg)

# Down to the Wire

Add the following text to each Narrative Mission in the Mission Objectives section for all Progressive Objectives that are scored at the end of the Command Phase. In the fifth battle round, the player who has the second turn does not score victory points for this objective at the end of their Command phase; instead, they score at the end of their turn.

![](https://ik.imagekit.io/carolinafirstandonly/pages/s2-house-rules/image-2.jpg)

# Dice for the Dice Gods

When units are choosing battle honors that have a roll-able table such as [Battle Traits](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Battle-Traits), [Weapon Enhancements](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Weapon-Enhancements), or [Battle Scars](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Battle-Scars) - the player must roll on the table, they are not permitted to choose their upgrades unless the mission rules state specifically that they choose a battle trait of their choice. Players may select Warlord Traits, Relics, and Crusade Relics as normal.

# Architect of Fate

To balance out the Dice for the Dice Gods rule when it provides a trait that has no utility, the following Requisition is added to the [base rulebook requisitions](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Requisitions).

ARCHITECT OF FATE - 1 RP

Purchase this Requisition immediately after you have rolled an upgrade for a unit that has gained a promotion (ranked up) OR immediately when a unit has gained a battle scar. You may re-roll the die roll when adding your battle honor or determining your battle scar. If your Order of Battle contains any units with the keyword TZEENTCH or AELDARI PSYKER roll a d6 when you purchase this requisition, on a roll of 3+ this requisition costs 0 instead of 1. This requisition can only be used once per upgrade or battle scar (i.e. you may not re-roll multiple times in a row).

\*Because this requisition was not selected in phase one, the cost has been reduced and a mechanic introduced which can make it free for TZEENTCH or AELDARI armies.

![](https://ik.imagekit.io/carolinafirstandonly/pages/s2-house-rules/image-3.jpg)

![](https://ik.imagekit.io/carolinafirstandonly/pages/s2-house-rules/image-4.jpg)

# Hidden Cost of Daemon Worship

When using the [Daemonic Ritual](https://wahapedia.ru/wh40k9ed/factions/chaos-daemons/#Daemonic-Ritual) ability, controlling players must spend one Command Point per die used in the summoning ability. i.e. if a player wishes to summon a unit of Daemons with two dice, they would pay two command points in order to attempt the summoning roll - if the summoning roll fails they still lose the spent Command Points.

# The Bell of Lost Souls

During Phase Three of the Campaign if an Imperial Player's faction is in last place (i.e. has the lowest Strategic Value of all factions) this rule will go into effect.  

Instead of moving in their Movement phase, any IMPERIUM CHARACTER can, at the end of their Movement phase, attempt to summon a [DAMNED LEGIONNAIRE](https://wahapedia.ru/wh40k9ed/factions/space-marines/Damned-Legionnaires) unit with this ability by performing an Imperial Prayer (the character cannot do so if they arrived as reinforcements this turn, or if they were themselves summoned to the battlefield this turn).

Roll up to 3 dice – this is your summoning roll. For each die you roll you must spend a command point. You can summon one new [DAMNED LEGIONNAIRE](https://wahapedia.ru/wh40k9ed/factions/space-marines/Damned-Legionnaires) unit with the Imperial Prayer ability to the battlefield that has a Power Rating equal to or less than the total result. This unit is treated as reinforcements for your army and can be placed anywhere on the battlefield that is wholly within 12" of the character and more than 9" from any enemy model. If the total rolled is insufficient to summon any unit, the prayer fails and no new unit is summoned.

![](https://ik.imagekit.io/carolinafirstandonly/pages/s2-house-rules/image-5.jpg)

![](https://ik.imagekit.io/carolinafirstandonly/pages/s2-house-rules/image-6.jpg)

# For Every Sin a Painted Miniature

Summoned units such as Daemons summoned via [Daemonic Ritual](https://wahapedia.ru/wh40k9ed/factions/chaos-daemons/#Daemonic-Ritual) or [Damned Legionnaires](https://wahapedia.ru/wh40k9ed/factions/space-marines/Damned-Legionnaires) summoned by an Imperial Prayer must be painted. The painting gods declare their due for free units.

# A Space Marine is Never Late, Nor Is He Early

Strategic Reserve and Reinforcement units can never arrive on the battlefield in the first battle round. Any Strategic Reserve or Reinforcement unit that has not arrived on the battlefield by the end of the third battle round counts as having been destroyed, as do any units embarked within them (this does not apply to units that are placed into Strategic Reserves after the first battle round has started).

![](https://ik.imagekit.io/carolinafirstandonly/pages/s2-house-rules/image-7.jpg)
$md$
where slug = 's2-house-rules';

update public.archive_pages set body_md = $md$## Campaign Phases

Each campaign turn consists of four phases:

- Strategy Phase – In this phase each player submits one order using the campaign map as a reference: attacking, supporting, defending, or intensive training.

- Scenario Phase – In this phase player matchups are determined along with available scenario tables. This step permits players to find out who to schedule games against and determine if they are in a multiplayer game.

- Battle Phase – Once players have their matchups they must schedule and play their games - using the scenario list provided, players may either roll a D6 on their table scenario OR they may mutually decide on playing a scenario from the list.

- Resolution Phase – In this phase the results of each game from the battle phase are resolved, map locations change hands accordingly, and special end turn rules are resolved, lastly victory conditions are checked at the end of this phase.

## Strategy Phase

During this phase players will have three days to submit their orders. Each player may submit one order per phase detailed below - use the [google form](https://forms.gle/p9FHiyRykB8C585w9).

### Attack

Players submitting an attack order specify which location they hold that they are attacking from, and which location they are attacking into. Attackers may only attack hexes adjacent to a system they control except when they no longer have a home system (see the house rule Nomads).

- Players may attack another player’s system. If the attacking player wins the battle during the resolution phase the system will change hands to the victor.

- Players may also attack an unclaimed system – this is called a colonization. In this case the player must simply schedule a game against any other campaign player – this simulates empires absorbing a sector with some native resistance. For the player who “defends” the unclaimed system – these battles can serve as a narrative hook to add in additional characters to your order of battle (maybe you are a Knight player and wish to add a Freeblade to your roster – potentially this Knight came to your empire after his home world was destroyed by Tyranids and you played with this unit against the Tyranid player when they colonized a system).

- Some players such as Chaos and Eldar players have special campaign rules which permit them to treat non-adjacent hexes as adjacent in some circumstances.

- Need to see some examples? Check out the [Special Move Examples](/archive/pages/s3-special-move-examples) page.

### Support

Often players may form alliances due to narrative, convenience, or common enemy. In these cases players may wish to support another player taking a system (maybe their common enemy is about to win the campaign and a last ditch effort must be attempted to avoid defeat) rather than fight a free for all game for the territory. Players may then decide to support a “friendly” player's attack by specifying the location of the army they are supporting (i.e. the territory that the other player is attacking from) and also specifying the target location. As with attacking, players may only support other players' attacks if they are adjacent to the system being attacked (but not necessarily to the system of the army they are supporting).

- Supporting is a powerful way to gain an advantage, break a player who is defending an important system, or play in team games – however if you support an attack that does not occur you will find yourself playing an outnumbered game as a defender rather than an attacker!

- The supporting player does not gain the system when supporting an attacker - the main attacker still receives the system.

### Defend

Players may be down to their last territory or hold a key system needed for victory, they may know deep down in their spirit stones that an enemy attack is coming – rather than attack an enemy sector they may dig in. To defend a player specifies one of their own systems and specifies they are defending that system. They will receive a bonus to their command points if attacked in the defended system, depending on game size.

- Combat Patrol +3 CP

- Incursion +6 CP

- Strike Force +12 CP

- Onslaught +16 CP

### Intensive Training

Occasionally there will be turns where you will be unable to participate in any games - vacation, work trips, or family outings may preclude you from participation. Since the default battle results may force you to cede systems you cannot schedule a defense of - you may instead select this action to gain some campaign benefit while not participating. Your crusade force gains the following benefits, however you cannot gain a system for any reason (you may still participate as the defender in colonization games).

- Select six units to gain one experience point

- Gain one requisition point

## Scenario Phase

After all orders have been received or the strategy phase deadline has been reached the campaign team will assign games (i.e. who should play whom) and specify which scenario table is available for their game (players may choose one scenario from their table if they mutually agree). Below are the possible scenario lists and different conditions for using each scenario table - these will be assigned by the Campaign Master. This process should take no more than two days.

### Colonization with Sole Attacker

(Combat Patrol)

1. [Annihilation (Open War)](/archive/pages/s3-scenario-annihilation)

2. [Sweep and Clear (MRB)](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Sweep-and-Clear)

3. [Supply Drop (MRB)](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Supply-Drop)

4. [Assassinate (MRB)](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Assassinate)

5. [Survey and Secure (BTV)](https://wahapedia.ru/wh40k9ed/the-rules/beyond-the-veil/#Survey-and-Secure)

6. [PLANETSTRIKE: Vanguard Operations (Containment)](https://wahapedia.ru/wh40k9ed/the-rules/containment/#Vanguard-Operations)

(Incursion)

1. [Annihilation (Open War)](/archive/pages/s3-scenario-annihilation)

2. [Supply Cache (MRB)](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Supply-Cache)

3. [Sabotage (MRB)](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Sabotage)

4. [The Ritual (MRB)](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#The-Ritual)

5. [Dominate the Field (BTV)](https://wahapedia.ru/wh40k9ed/the-rules/beyond-the-veil/#Dominate-the-Field)

6. [PLANETSTRIKE: Surgical Strike (Containment)](https://wahapedia.ru/wh40k9ed/the-rules/containment/#Surgical-Strike)

(Strike Force)

1. [Annihilation (Open War)](/archive/pages/s3-scenario-annihilation)

2. [Supplies From Above (MRB)](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Supplies-From-Above)

3. [Cut Off the Head (MRB)](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Cut-Off-the-Head)

4. [Raze and Ruin (MRB)](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Raze-and-Ruin)

5. [Ambush (MRB)](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Ambush)

6. [PLANETSTRIKE: Seize and Destroy (Containment)](https://wahapedia.ru/wh40k9ed/the-rules/containment/#Seize-and-Destroy)

### Colonization with Two Attackers OR Systems Attacking Each Other (2 Players)

(Combat Patrol)

1. [Annihilation (Open War)](/archive/pages/s3-scenario-annihilation)

2. [Sweep and Clear (MRB)](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Sweep-and-Clear)

3. [Supply Drop (MRB)](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Supply-Drop)

4. [Survey and Secure (BTV)](https://wahapedia.ru/wh40k9ed/the-rules/beyond-the-veil/#Survey-and-Secure)

5. [Lying in Wait (BTV)](https://wahapedia.ru/wh40k9ed/the-rules/beyond-the-veil/#Lying-in-Wait)

6. [Regroup (BTV)](https://wahapedia.ru/wh40k9ed/the-rules/beyond-the-veil/#Regroup)

(Incursion)

1. [Annihilation (Open War)](/archive/pages/s3-scenario-annihilation)

2. [The Relic (MRB)](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#The-Relic)

3. [Sabotage (MRB)](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Sabotage)

4. [Recon Patrol (MRB)](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Recon-Patrol)

5. [Behind Enemy Lines (MRB)](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Behind-Enemy-Lines)

6. [Dominate the Field (BTV)](https://wahapedia.ru/wh40k9ed/the-rules/beyond-the-veil/#Dominate-the-Field)

(Strike Force)

1. [Annihilation (Open War)](/archive/pages/s3-scenario-annihilation)

2. [Narrow the Search (MRB)](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Narrow-the-Search)

3. [Cut Off the Head (MRB)](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Cut-Off-the-Head)

4. [Raze and Ruin (MRB)](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Raze-and-Ruin)

5. [Ambush (MRB)](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Ambush)

6. [Abandoned City (BTV)](https://wahapedia.ru/wh40k9ed/the-rules/beyond-the-veil/#Abandoned-City)

### Multiplayer (3 or more non allied players) Colonization OR Two or Three Players Attack Another Player (i.e. No Supporting Armies)

(Combat Patrol)

[Hold the Center (Catastrophe)](https://wahapedia.ru/wh40k9ed/the-rules/catastrophe/#Hold-the-Centre)

(Incursion)

[Headhunt (Catastrophe)](https://wahapedia.ru/wh40k9ed/the-rules/catastrophe/#Headhunt)

(Strike Force)

[Marching Columns (Catastrophe)](https://wahapedia.ru/wh40k9ed/the-rules/catastrophe/#Marching-Columns)

### One Player Against Another Player With Support

Note that all of these scenarios are from the Open War mission pack and actually have asymmetric army sizes - i.e. one side is larger than the other. Supported attackers are one of the best ways to punch through heavily defended systems or even stop the momentum of runaway players.

(Incursion)

[Hold at All Costs (Small Size)](/archive/pages/s3-scenario-hold-at-all-costs)

- Attacker 30 PL

- Supporter 15 PL

- Defender 30 PL

(Strike Force)

[Hold at All Costs (Medium Size)](/archive/pages/s3-scenario-hold-at-all-costs)

- Attacker 50 PL

- Supporter at 25 PL

- Defender at 50 PL

[Hold at All Costs (Large Size)](/archive/pages/s3-scenario-hold-at-all-costs)

- Attacker 60 PL

- Supporter at 30 PL

- Defender at 60 PL

### Player Who Supported Another Player Who Did Not Attack

This is the risky downside of supporting another player - if that player does not keep their word on attacking (perfidious Eldar!) or even simply miscommunicates this can result in a tough game for the supporting army.

(Combat Patrol)

[Death or Glory](/archive/pages/s3-scenario-death-or-glory)

- Support at 12 PL

- Defender at 25 PL

(Incursion)

[Death or Glory](/archive/pages/s3-scenario-death-or-glory)

- Support at 25 PL

- Defender at 50 PL

(Strike Force)

[Death or Glory](/archive/pages/s3-scenario-death-or-glory)

- Support at 50 PL

- Defender at 100 PL

### Player Attacking Another Player’s Territory OR Player with Support Attacking Another Player with Support

(Combat Patrol)

1. [Annihilation (Open War)](/archive/pages/s3-scenario-annihilation)

2. [Assassinate (MRB)](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Assassinate)

3. [Data Acquisition (BTV)](https://wahapedia.ru/wh40k9ed/the-rules/beyond-the-veil/#Data-Acquisition)

4. [PLANETSTRIKE: Vanguard Operations (Containment)](https://wahapedia.ru/wh40k9ed/the-rules/containment/#Vanguard-Operations)

5. [PLANETSTRIKE: Drop and Demolish (Containment)](https://wahapedia.ru/wh40k9ed/the-rules/containment/#Drop-and-Demolish)

6. [PLANETSTRIKE: Evac Under Fire (Containment)](https://wahapedia.ru/wh40k9ed/the-rules/containment/#Evac-Under-Fire)

(Incursion)

1. [Annihilation (Open War)](/archive/pages/s3-scenario-annihilation)

2. [Behind Enemy Lines (MRB)](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Behind-Enemy-Lines)

3. [Flanking Manoeuvre (BTV)](https://wahapedia.ru/wh40k9ed/the-rules/beyond-the-veil/#Flanking-Manoeuvre)

4. [PLANETSTRIKE: Planetary Assault (Containment)](https://wahapedia.ru/wh40k9ed/the-rules/containment/#Planetary-Assault)

5. [PLANETSTRIKE: Vital Strongpoint (Containment)](https://wahapedia.ru/wh40k9ed/the-rules/containment/#Vital-Strongpoint)

6. [PLANETSTRIKE: The Lure (Containment)](https://wahapedia.ru/wh40k9ed/the-rules/containment/#The-Lure)

(Strike Force)

1. [Annihilation (Open War)](/archive/pages/s3-scenario-annihilation)

2. [Ambush (MRB)](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Ambush)

3. [Last Stand (BTV)](https://wahapedia.ru/wh40k9ed/the-rules/beyond-the-veil/#Last-Stand)

4. [PLANETSTRIKE: Planetfall (Containment)](https://wahapedia.ru/wh40k9ed/the-rules/containment/#Planetfall)

5. [PLANETSTRIKE: Desperate Assault (Containment)](https://wahapedia.ru/wh40k9ed/the-rules/containment/#Desperate-Assault)

6. [PLANETSTRIKE: Planetquake (Containment)](https://wahapedia.ru/wh40k9ed/the-rules/containment/#Planetquake)

## Battle Phase

Once player matchups have been determined and potential scenarios shared with players - players should attempt to schedule games as soon as possible with their opponents. In general players will have two weeks to complete their games. Due to the nature of life however it may not be possible to schedule a game, here are some common scenarios that can occur and the default outcome:

1. Unable to schedule a one on one game when a player attacks another player's system

    - Default result is that the attacker wins.

2. Unable to schedule a game where players have systems attacking one another

    - Both systems switch control.

3. Unable to schedule a game over a colonization (as the colonizing player)

    - The colonizer player automatically counts as losing and does not gain the territory.

4. Unable to participate in a multiplayer (free for all / catastrophe) game

    - Remaining players will play the scenario without you

5. Unable to participate as a supporting player

    - Players will continue to play a Hold At All Costs battle except the supported player will be at a disadvantage (i.e. they will play an even battle rather than having more forces)

6. Unable to participate when supported by another player

    - Remaining players switch to playing scenarios under the Player Who Supported Another Player Who Did Not Attack condition

## Resolution Phase

In the resolution phase systems change hands and victory conditions are checked; the order of this phase is explained below:

1. The results of the battle phase are resolved, in the order they were submitted.

2. Any special abilities executed in the resolution phase are submitted and resolved.

3. [Victory conditions](/archive/pages/s3-victory-conditions) are checked - In the rare circumstance that multiple (i.e. more than one) player achieves their Major Victory condition in the same turn, play will continue until there is a turn where only a single player is fulfilling their Major Victory win condition.

## Cicatrix Maledictum (Great Rift Turns)

There are five turns that will not follow the standard four phase format. Those turns are shown on the [Season 3 Data sheet](https://docs.google.com/spreadsheets/d/10rlSgiBbioQZh4kH0E4v_zdqZvXq6nYBwvn1GSY-p8U/edit?usp=sharing). Instead of the normal Strategy, Scenario, Battle, Resolution Phases players are free to schedule and play up to two battles during these turns against any opponent. These turns represent instability in the galaxy due to the Great Rift - where forces and entire planets are transported in time and space to random locations.

Designer's Note: These Great Rift turns serve two purposes - first they allow players to easily play against other players not in their region (whether that is physical distance or campaign map distance) and there are certain win conditions that require players to control systems in both Imperium Nihilus and Imperium Sanctus however their faction may be unable to traverse the Great Rift hexes (Tyranids, Orks, and Eldar are all required to either win battles against players in another sector or hold systems in a sector that is not their starting area).

1. The results of the battles in the Great Rift Turns are resolved in the order they were submitted.

2. Players cannot use special actions limited to the strategy or resolution phases (such as Absorb Biomass or Water Caste Diplomacy) during Great Rift turns.

3. [Victory conditions](/archive/pages/s3-victory-conditions) are checked at the end of the turn - In the rare circumstance that multiple (i.e. more than one) player achieves their Major Victory condition in the same turn, play will continue until there is a turn where only a single player is fulfilling their Major Victory win condition.

To schedule battles in a Great Rift turn players follow the below sequence of operations:

1. Find an opponent(s).

2. Agree with your opponent(s) if this game will be for an unclaimed system or if each player will wager a system.

    - If players decide to play over an unclaimed system, the winner will claim that system. Note that if you play a game over an unclaimed system that was previously claimed during the same turn you will not gain that system (i.e. if two games go on at the same time over the same system - the game that finishes first claims the system - the other players gain experience from their games but do not gain the system).

    - If players decide to wager - each player wagers a system - once players can agree upon an equivalent wager the winner then gains the wagered system of the loser.

3. Agree to play either a normal mission or a Planetstrike mission.

4. Follow the appropriate [mission pack for normal games](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#CRUSADE-MISSION-PACK) or [Planetstrike games](https://wahapedia.ru/wh40k9ed/the-rules/containment/#PLANETSTRIKE-MISSION-PACK).

5. Log your result via the battle results form.
$md$
where slug = 's3-campaign-turns';

update public.archive_pages set body_md = $md$![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-faq/image-1.jpg)

## What if my participation will be limited?

Often times life may preclude you from playing for weeks or even a couple of months. First off do not get discouraged - players who can't get a whole lot of games in should aim for a Minor Victory instead of a Major Victory. With a minor victory you only need to control a few territories and can even achieve it within the last month or two of the campaign. Lastly - focus on playing small games if time is limited - a 25 Power Level Combat Patrol game can be completed in 2 hours.

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-faq/image-2.jpg)

## Where is the discord?

[https://discord.gg/WqQs328c9M](https://discord.gg/WqQs328c9M)

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-faq/image-3.jpg)

## Can we use Special Characters?

Yes, but they (i.e. the special character) will not gain experience.

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-faq/image-4.jpg)

## Can you summon units turn one?

Yes, because summoned units do not exist in your roster until added they do not fall under the restriction of starting the game somewhere other than the battlefield.

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-faq/image-5.jpg)

## Where do we submit our results?

One player from each game should [submit their result](https://forms.gle/pvQQyPfveeMFZZoe6) - it is not necessary for both players to submit their game; only one submission is required.

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-faq/image-6.jpg)

## What is the difference between a Reinforcement unit and a Strategic Reserve unit? And who can arrive first turn?

Ok so this is somewhat complicated, take a seat, stay a while, and listen:

1. Reinforcement unit - a unit that starts the battle not on the battlefield. Usually designated during the Declare Reserves and Transports portion of the pre-game. Typical examples are Space Marines in Drop Pods, Space Marine Terminators, Eldar Falcon Grav Tanks. These units typically deep strike.

    - Can these units arrive first turn? No, unless they have a special rule saying they can like Drop Pods and Eldar Falcon Grav Tanks.

2. Strategic Reserve \- a unit that you generally pay Command Points to not start on the battlefield. Usually this includes units that you do not wish to setup at the beginning of the battle but do not have the ability to deep strike - infantry units, tanks, etc.

    - Can these units arrive first turn? Generally no, but depends on the mission - some mission types like Planetstrike allow this to happen for the attacker, other missions like Recon Patrol specify that this should happen in the mission rules.

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-faq/image-7.jpg)

## Can we use Legends units?

Yes!

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-faq/image-8.jpg)

## Can we use Forgeworld units?

Yes!

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-faq/image-9.jpg)

## Can we use non Games Workshop minis?

Yes!
$md$
where slug = 's3-faq';

update public.archive_pages set body_md = $md$Players' Order of Battle Power Rating (or Supply Limit) starts at 100 Power Level rather than 50 Power Level.

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-house-rules/image-1.jpg)

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-house-rules/image-2.jpg)

# The Bell of Lost Souls

Instead of moving in their Movement phase, any IMPERIUM CHARACTER can, at the end of their Movement phase, attempt to summon a [DAMNED LEGIONNAIRE](https://wahapedia.ru/wh40k9ed/factions/space-marines/Damned-Legionnaires) unit with this ability by performing an Imperial Prayer (the character cannot do so if they arrived as reinforcements this turn, or if they were themselves summoned to the battlefield this turn).

Roll up to 3 dice – this is your summoning roll. For each die you roll you must spend a command point. You can summon one new [DAMNED LEGIONNAIRE](https://wahapedia.ru/wh40k9ed/factions/space-marines/Damned-Legionnaires) unit with the Imperial Prayer ability to the battlefield that has a Power Rating equal to or less than the total result. This unit is treated as reinforcements for your army and can be placed anywhere on the battlefield that is wholly within 12" of the character and more than 9" from any enemy model. If the total rolled is insufficient to summon any unit, the prayer fails and no new unit is summoned.

# Codex Reinforcements

If units within your Order of Battle receive a new codex during the course of the campaign you should "modernize" them within two turns (approximately 4 weeks) of your book's release. All of these updates are "free" (i.e. do not cost requisition points).

- All units must convert to their new power level and updated stats/abilities.

- Units with 8th edition Warlord Traits or Relics must exchange them for a new Warlord Trait and Relic from the most recent codex (they don't have to pick a different one if their trait/relic appears unchanged in an update).

- Units may exchange up to two [Battle Honours](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Ranks-and-Battle-Honours) (e.g. [Battle Traits](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Battle-Traits), [Psychic Fortitudes](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Psychic-Fortitudes), [Weapon Enhancements](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Weapon-Enhancements) and [Crusade Relics](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#Crusade-Relics)). They may exchange these for new Battle Honours from the main rulebook or their updated codex.  

Designer's Note: The role or stats of units may drastically change from codex to codex - exchanging two Battle Honours attempts to let players replace no longer relevant upgrades but still keep the same feel of the unit as before the codex update.

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-house-rules/image-3.jpg)

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-house-rules/image-4.jpg)

# Down to the Wire

Add the following text to each Narrative Mission in the Mission Objectives section for all Progressive Objectives that are scored at the end of the Command Phase. In the fifth battle round, the player who has the second turn does not score victory points for this objective at the end of their Command phase; instead, they score at the end of their turn.

# Hidden Cost of Daemon Worship

When using the [Daemonic Ritual](https://wahapedia.ru/wh40k9ed/factions/chaos-daemons/#Daemonic-Ritual) ability, controlling players must spend one Command Point per die used in the summoning ability. i.e. if a player wishes to summon a unit of Daemons with two dice, they would pay two command points in order to attempt the summoning roll - if the summoning roll fails they still lose the spent Command Points.

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-house-rules/image-5.jpg)

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-house-rules/image-6.jpg)

# More More More

The Increase Supply Limit Requisition increases your Supply Limit by 10 Power instead of the original 5 Power.

# Nomads

If you lose your last system - defined as your home system - your army will then become Nomads until you successfully win an attack on a system (either over another player or a colonization). The following rules apply to you when you lack a home system.

1. Your army treats all hexes adjacent to the Great Rift (where the hazard markers are) as being adjacent.

2. You may only issue Attack or Intensive Training orders.

This represents your army and supporting infrastructure fleeing into warp space to avoid complete destruction.

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-house-rules/image-7.jpg)

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-house-rules/image-8.jpg)

# A New Way to See Paint

Remove the following text from section #16 of the [CRUSADE MISSION PACK](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#CRUSADE-MISSION-PACK) and #17 of the [PLANETSTRIKE MISSION PACK](https://wahapedia.ru/wh40k9ed/the-rules/containment/#PLANETSTRIKE-MISSION-PACK):

In addition, if every model in a player’s army was painted to a [Battle Ready standard](https://www.warhammer-community.com/2019/05/21/introducing-battle-readygw-homepage-post-1fw-homepage-post-1/), that player is awarded a bonus 10 victory points. This gives the player a maximum total score out of 100 victory points.

Add the following text to section #17, subsection #2 Update Experience Points of the [CRUSADE MISSION PACK](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/#CRUSADE-MISSION-PACK) and section #18, subsection #2 of the [PLANETSTRIKE MISSION PACK](https://wahapedia.ru/wh40k9ed/the-rules/containment/#PLANETSTRIKE-MISSION-PACK):

- Paint for the Paint Gods: Each unit that was part of your army list for this battle and was painted to a [battle ready standard](https://www.warhammer-community.com/2019/05/21/introducing-battle-readygw-homepage-post-1fw-homepage-post-1/) gains 1 experience point.

# No Sniper Firestorms

When playing [PLANETSTRIKE](https://wahapedia.ru/wh40k9ed/the-rules/containment/#PLANETSTRIKE-MISSION-PACK) missions, add the following paragraph at the end of the [FIRESTORM](https://wahapedia.ru/wh40k9ed/the-rules/containment/#Firestorms) section.

Instead of suffering D3+3 mortal wounds if within 3" of a Firestorm marker, CHARACTER units with 9 or fewer wounds suffer D3 mortal wounds. CHARACTER units with 9 or fewer wounds suffer only 1 mortal wound if within 4-6" of a Firestorm marker, instead of D3 mortal wounds.

Designer's Note: This should reduce the ability of a firestorm to "snipe" characters which doesn't make much logical sense.

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-house-rules/image-9.jpg)
$md$
where slug = 's3-house-rules';

update public.archive_pages set body_md = $md$[![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-map/image-1.jpg)](https://drive.google.com/uc?id=1TX4b4cMfh3MjAkI3pMTmqWyHu3toiu76)

Campaign map - click on the map for a detailed view.

Want to take a look at prior turns? Check out the [google drive](https://drive.google.com/drive/folders/19mNMIxutxEQUVyXVuW9ziTVTpn-kgcRr?usp=sharing).
$md$
where slug = 's3-map';

update public.archive_pages set body_md = $md$## Standard Attack Moves

Most factions attack other systems simply by being adjacent to them. Here are two examples:

In the first example the Tau player (yellow) attacks unoccupied system Golgotha (called a colonization). He can do so because this system is adjacent to one of his systems. The Tau player cannot attack Rhidol to the north because he lacks the ability to traverse the Great Rift hexes (those with the hazard markers). Other valid moves include attacking Magma Codelian from Yo'vai or attacking the Catacomb of the Architects from Kor'Tal.

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-special-move-examples/image-1.jpg)

In the second example below the Chaos player (red) attacks the Ork player's system, Fort Nexus. He can do so because this system is adjacent to one of his systems. Other valid moves include (but aren't limited to) attacking Inferno Reach (from Octarius or Randoryn Alpha), attacking Seidon from Octarius, or attacking Fe'saan from Octarius.

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-special-move-examples/image-2.jpg)

## Chaos Attacks Across the Rift

Chaos factions treat rift locations as both adjacent and free movement - in this case the Red Chaos player can attack any of the green Ork systems shown but has attacked Medusa VII from Randoryn Alpha.

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-special-move-examples/image-3.jpg)

## Eldar Attacks Through Webway Gates

Eldar factions treat Webway systems as adjacent hexes (denoted by the icon in the lower right of the hex). In this example the Eldar player is able to colonize Commorragh because he controls another Webway gate (Crucible of Tales).

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-special-move-examples/image-4.jpg)

## Orks Attack Across Rift

Ork factions can also traverse the Great Rift - however they can only move through one hex of the Great Rift for free. In this example the Ork player is able to colonize Loxar IX from T'olku. Note that he could not colonize this system from Als'anta.

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-special-move-examples/image-5.jpg)
$md$
where slug = 's3-special-move-examples';

update public.archive_pages set body_md = $md$There are two possible win conditions for each player in the campaign - players can either win a Major Victory or a Minor Victory. Only a single player can win a Major Victory, while a Minor Victory may be achieved by any number of players. At the end of each turn in the Resolution Phase victory conditions are checked. If there is a single player who has achieved their Major Victory win condition, then we proceed to check if any other players have achieved a Minor Victory. All other players are then considered defeated.

Designer's Note: In the rare circumstance that multiple (i.e. more than one) player achieves their Major Victory condition in the same turn, play will continue until there is a turn where only a single player is fulfilling their Major Victory win condition.

If by the end of the campaign a single player has not obtained a Major Victory, the victor will be determined by the following with subsequent tiebreakers:

1. Total number of systems controlled

2. Tiebreaker: Number of victory conditions completed

3. Tiebreaker: Total number of campaign wins

4. Tiebreaker: Head to Head Record

5. Tiebreaker: Best Record Against Common Opponents

6. Tiebreaker: Strength of Opponents

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-victory-conditions/image-1.jpg)

## Chaos Win Conditions

### Major Victory

- First Among the Gods . . . You control 7+ systems

- Despoil and Defile . . . You control at least one Shrine World

- Chaos Undivided . . . At least two Shrine Worlds must be Chaos controlled

### Minor Victory

- Slaves to Darkness . . . Another Chaos Player wins a Major Victory

- Blessed by the Gods . . . You control 4+ systems

- The Defiler . . . You control a Shrine World

### Campaign Ability

- Hellforges . . . when defending a system with a hellforge, Chaos forces may summon daemons without paying the command point cost (per the Hidden Cost of Daemon Worship House Rule)

- Masters of the Warp . . . Chaos players may attack into and out of the rift as long as they control a territory adjacent to the rift. Rift territories are passable, are all considered adjacent, and are free to move through for Chaos players.

- Eighth Edition Veterans . . . If adding units to your order of battle from the 8th edition Chaos Space Marines codex, you may elect to add them to your Order of Battle at the Blooded rank.

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-victory-conditions/image-2.jpg)

## Eldar (Asuryani) Win Conditions

### Major Victory

- Empire Restored . . . You control 7+ systems

- Safe Passage . . . Control at least half (3+) of the Webway Gates

- The Great Enemy . . . Ensure no Hellforges are controlled by Chaos Players

### Minor Victory

- Another is the Greatest Among Us . . . An Eldar player wins a major victory

- Legacy of our Ancestors . . . Control 2+ Webway Gates

- Doom Averted . . . You control 4+ systems

### Campaign Ability

- Webway Gates . . . Eldar Players treat Webway gates as adjacent hexes.

- Foretold . . . During each turn, select one player and predict how many territories they will end the turn with (e.g. Vior'la (PS) will end turn one with 4 territories) - if you are correct select one PSYKER unit to gain 2 experience points OR gain one requisition point.

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-victory-conditions/image-3.jpg)

## Eldar (Harlequin) Win Conditions \*\*NEW\*\*

### Major Victory

- A Masterpiece of Theatre . . . Complete a [Grand Performance](https://wahapedia.ru/wh40k9ed/factions/aeldari/#Grand-Performances) to the Masterpiece of Theatre Level

- Safe Passage . . . Control at least half (3+) of the Webway Gates and all Webway Gates must be Aeldari Controlled

- A Performance Witnessed by All . . . Win at least one game against each faction during the campaign: Imperial, Chaos, Tau, Eldar, Tyranid, Ork

### Minor Victory

- A Supporting Role . . . An Eldar player wins a major victory

- Guardians of the Black Library . . . Control 2+ Webway Gates

- Accomplished Performance . . . Complete a [Grand Performance](https://wahapedia.ru/wh40k9ed/factions/aeldari/#Grand-Performances) to the Accomplished Performance Level

### Campaign Ability

- Webway Gates . . . Eldar Players treat Webway gates as adjacent hexes.

- Daemonifuge . . . You may add [Ephrael Stern and Kyganil of the Bloody Tears](https://wahapedia.ru/wh40k9ed/factions/adepta-sororitas/Ephrael-Stern-and-Kyganil-of-the-Bloody-Tears) to your Order of Battle, they gain the HARLEQUINS keyword if you do, but do not gain a <SAEDATH>. If you control a Shrine World or are participating in a Support action of an Imperial player, when adding [Ephrael Stern and Kyganil of the Bloody Tears](https://wahapedia.ru/wh40k9ed/factions/adepta-sororitas/Ephrael-Stern-and-Kyganil-of-the-Bloody-Tears) to your army roster in an [Auxiliary detachment](https://wahapedia.ru/wh40k9ed/the-rules/core-rules/#Auxiliary-Support-Detachment), the command point cost of the Auxiliary detachment is refunded. Finally if you are playing a defensive battle over a Shrine World you control you gain free Sisters of Battle units with a total PL of 3/6/11.

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-victory-conditions/image-4.jpg)

## Imperium Win Conditions

### Major Victory

- Glory to the Emperor . . . You control 7+ systems

- First Among the Faithful . . . You must control two Shrine Worlds

- Cleanse and Purify . . . No Hellforges in your starting sector (Nihilus or Sanctus) must be Chaos controlled

### Minor Victory

- Duty is its own Reward . . . Another Imperial Player wins a Major Victory

- Faith and Fury . . . You control a Shrine World

- Faith without Deeds Is Worthless . . . You control 4+ systems

### Campaign Ability

- Bulwark of Humanity . . . Imperial players gain command points when playing a battle against another player attacking one of their systems based on game size 2/4/6

- Shrine Worlds . . . When summoning Damned Legionnaires via The Bell of Lost Souls house rule, if the Imperial player is playing a game over a Shrine World (attacking or defending) they may summon without paying the command point cost.

- Eighth Edition Veterans . . . If adding units to your order of battle from the 8th edition Imperial Guard (Astra Militarum) codex, you may elect to add them to your Order of Battle at the Blooded rank.

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-victory-conditions/image-5.jpg)

## Ork Win Conditions

### Major Victory

- Da Biggest and Da Greenest! . . . Your Warlord reaches Legendary experience rank

- The old ways are best . . . You control 6+ systems

- We fight cos we woz born to fight . . . Win at least one game against each faction during the campaign: Imperial, Chaos, Tau, Eldar, Tyranid, Ork

### Minor Victory

- There is always something bigger . . . Another Ork Player wins a Major Victory

- I'll be the big boss one day! . . . Your Warlord is of Heroic Rank

- Orkz is fer fight’n! . . . You control 4+ systems

### Campaign Ability

- No Gellar Field No Problem . . . Ork units may traverse one Rift Hex for free when giving orders.

- Unstoppable Momentum . . . If an Ork player plays in a battle (or battles) in the prior turn and is not defeated they gain command points for battles in the next turn 1/1/2. This bonus can stack up to three times to max at 3/3/6.

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-victory-conditions/image-6.jpg)

## Tau Win Conditions

### Major Victory

- For the Greater Good . . . You control 10+ systems

- Convert the Faithful . . . You control at least one Shrine World

- Find a Way Home . . . Hold at least one territory on the campaign map border

### Minor Victory

- Not Yet Our Time . . . Another player wins a major victory from one of the following factions: Imperial, Eldar

- The Patient Hunter . . . You control 7+ systems

### Campaign Ability

- Water Caste Diplomacy . . . You may spend 4 Requisition Points once per turn at the end of resolution phase to automatically colonize an adjacent empty hex (i.e. without playing a battle for it)

![](https://ik.imagekit.io/carolinafirstandonly/pages/s3-victory-conditions/image-7.jpg)

## Tyranid Win Conditions

### Major Victory

- One Hive Mind to Rule Them . . . You control 7+ systems

- Infiltration and Seduction . . . You must hold one system in Imperium Sanctus

- The Great Devourer . . . Tyranid forces must control more than half of the Imperium Nihilus systems (10+ systems)

### Minor Victory

- Slave to the Hive Mind . . . Another Tyranid Player wins a Major Victory

- Hungering Nightmare . . . You control 4+ systems

### Campaign Ability

- Ravenous Attacker . . . When attacking another player's systems gain command points based on game size (1/2/4)

- Absorb Biomass . . . Once per turn (in the Strategy Phase) you may elect to turn any system you control that is not a Dead World into a Dead World, you may then gain one requisition point

## Key Terminology

Dead World \- A planet/system type that has no effect except on the campaign map visualization and some campaign abilities.

Imperium Nihilus - The nineteen (19) systems on the top right of the map (i.e. the north area above the Great Rift). Represents the Greensboro/Raleigh play group.

Imperium Sanctus \- Refers to the systems on the bottom left side of the map (i.e. the south area below the Great Rift). Represents the Charlotte play group.

Game Size \- some abilities may refer to gaining a bonus based on game size and will show up as three numbers 2/4/6 for example. This means in Combat Patrol size games you gain 2, Incursion 4, and Strike Force 6.
$md$
where slug = 's3-victory-conditions';

update public.recaps set body_md = $md$### Game Size: 750 points

### Scenario: [Open Battle](https://tow.whfb.app/warhammer-battles/open-battle)

### Restrictions: No Level 4s, No Magic Items

### Edition: Warhammer The Old World 1.0

### Month and Year: Apr 2024

### Event: Escalation League at Mighty Meeple

With my 500 point games going swimmingly in our escalation league I was HYPE to play more games - my first match in the 750 point games would be against none other than Chris A. - someone who I had never played before but showed up with a great black and yellow color scheme Bretonnian army.

This game would mark one of the first times I used a Wizard!

Empire:

- General w/ Great Weapon, Pistol, and Full Plate

- Captain with Full Plate and Battle Standard

- 5 Empire Knights with Command

- Roughly 30 Halberdiers with Command

- 10 Free Company as Detachment

- Level 2 Wizard on Pegasus with Daemonology

- 5 Outriders with Marksman with Blunderbuss and Musician

Bretonnians:

- Paladin (General)

- Level 2 Damsel on Horse

- 24 Men at Arms with Command and Grail Monk

- 5 Knights of the Realm with Command

- 6 Knights Errant with Command

- 3 Pegasus Knights with Command

## Deployment

Guess who did not take a picture first turn?!? This guy - I immediately started moving my guys up the board before taking a picture - at the end of turn one I did manage to take a quick picture though.

First off the store was crowded this day and we ended up playing on a very narrow 3x4 board (basically the 6x4's were split in half) which greatly diminished the benefits of fast movement - overall probably a slight negative for my opponent but also limiting for my army with three mounted units.

Regardless he deployed Pegasus Knights on my left flank with Knights Errant, his Damsel and the Men at Arms in the center of the field. On my right he posted up his Knights of the Realm with his general.

Deploying opposite of him I ended up deploying the Outriders on a Hill with my Halberdiers and detachment in the center. On my right flank I deployed my Knights and kept my wizard out of line of sight from the Damsel by deploying him behind the ruins.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-bret-apr24/image-1.jpg)

Into the breach!

## First Turn

Chris decided that his Bretonnians would wisely pray for the Lady's protection in turn one handing the first turn to my army. I moved up slightly with the majority of my army and unleashed my brand new Wizard, casting The Summoning on the Knights of the Realm with the general. In an amazing display of luck - three knights were killed and the unit failed their panic check!

In return Chris's damsel killed five halberdiers with a Wind Blast! Who would have thought that the Empire vs Bretonnian matchup would start off as a duel of Wizards.

## The Mid Game

### Turn Two

Wizards continued to dominate turn two - the Knights of the Realm with the Bretonnian general failed to rally and fled off the table! While my Outriders managed to kill two of the three Pegasus Knights - the last one completed his charge. In return the Damsel killed another five halberdiers with a second Wind Blast.

Additionally the Knights Errant and Men at Arms charged into my Free Company screen - at this point I am thinking my army is in a strong position having almost neutralized the best threats of my opponent's army.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-bret-apr24/image-2.jpg)

The enemy general has fled!

As expected the Knights Errant and Men at Arms scattered my Free Company Detachment - unfortunately for me the Knights Errant ended up in my backfield while the Men at Arms stopped right in front of my Halberdiers.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-bret-apr24/image-3.jpg)

The Bretonnians strike back, keeping heart even though their general had fled the field.

### Turn Three

The Pegasus Knights managed to eliminate all but a single outrider - the unit managed to hang on for a bit because the Marksman managed to challenge the Pegasus Knight Champion, but eventually the unit was reduced and the Outriders Fell Back in Good Order (FBIGO) even though only one remained. The Halberdiers managed to charge the Men at Arms but unfortunately only killed a few and combat was a draw!

On my right flank I moved my wizard to challenge the Damsel in the open field and was surprised to find out that Damsels have Magic Resistance (2). I imagine that my wizard felt like Gob from Arrested Development.

Finally on my far right flank I reformed my Knights so that they would be ready to accept a charge from either the Pegasus or the Knights Errant later in the battle.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-bret-apr24/image-4.jpg)

The battle hangs in the balance!

### Turn Four

My Wizard was punished for his huge mistake and outdueled by the Damsel - he was Wind Blasted off the table. My Halberdiers managed to defeat and run down the Men at Arms but they had been severely reduced by this point and were down to a measly 10 personnel including characters.

Chris wisely utilized his Pegasus Knight to finish off the final Outrider and reformed his Knights Errant to prepare for a face off against my Knights.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-bret-apr24/image-5.jpg)

Let's get readdddyyyyyyy for some Knight on Knight action in Turn Five

## Late Game

Into turn five the game still hung in the balance. Although the Damsel had eliminated my wizard she was not able to escape my General with a pistol - he managed to shoot her over two turns and eliminate her (notice that I had turned my unit into marching column to get the General up front).

On the right flank my Knights Fell Back in Good Order (FBIGO) against the Knights Errant after losing combat. Looking at the images I think the only reason they lost was because the Knights Errant Champion defeated the Empire Knight Champion with a point of overkill (otherwise the combat was a draw with three killed models on both sides).

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-bret-apr24/image-6.jpg)

Coming down to the wire: 12 Empire models left against 5 Bretonnians.

### Final Turn

The end of the game ended up with a few key things:

- Empire Knights being eliminated by the Pegasus Knight

- Before dying the Damsel managed to kill a few more Halberdiers

- Knights Errant charged the Halberdiers and eliminated the unit

The below images are how the game ended. In retrospect we may have played an additional turn because . . . we were having a blast and forgot to keep track of turns.

The game ended with the Knights fighting the characters (I think they killed them but I can't even remember). After tallying it up it ended up being a narrow loss for me - the Bretonnians capturing two of my banners was the difference between a defeat and a draw. I believe the final score was like 700 to 500.

## End Game Summary and Lessons Learned

WHAT A GAME! Honestly every game I have played against Bretonnians has been a thrilling blast. Except Wind Blast \- wind blast was not a good time for my halberdiers. My big lessons learned were:

1. Do not try to Wizard duel a Damsel with an Empire Wizard - her higher magic resistance puts her at a slight advantage.

2. Take the time to finish off units - Chris managed to clean up my depleted units - if he hadn't the outcome could have been substantially different. My inability to kill his Pegasus Knight allowed him to pick up around 200 points from my Knights and Outriders. In conjunction with this it may behoove me to bring a unit like Pegasus Knights - maybe a Captain on Griffon or potentially a Grand Master on Pegasus.

3. Panic!!! - The enemy general panicked off the table - make sure you make enemies take panic checks when necessary. Also remember that Empire units with a Captain or General are immune to panic. As an amusing mannerism - every time I would have taken a panic check, I like to remind my opponent that I am immune to it.

### Men of the Match

Although he was outdueled my Wizard on Pegasus did manage to defeat the enemy general and Knights of the Realm.

### Final Tally

- Empire VP: Enemy General Killed, Paladin, Knights of the Realm, 25% of Pegasus Knights, Damsel, Men at Arms

- Bretonnian VP: 2x Banners Captured, Knights, Outriders, Halberdiers, Battle Standard Bearer, Free Company
$md$, title = $md$Empire vs Bretonnia (April 2024)$md$
where slug = 'ow-emp-vs-bret-apr24';

update public.recaps set body_md = $md$### Game Size: 1250 points

### Scenario: Flank Attack

### Restrictions: No Level 4 casters, no magic items over 50 points

### Edition: Warhammer The Old World (Release Version)

### Month and Year: Feb 2024

### Event: One-off Gameday setup by Kris at Mighty Meeple

This battle against Kris was a great time - my first game of Old World and it was a complete blast. I have had many games against Bretonnia in the past as the old gaming group in Winston featured Justin N., who loved playing Bretonnians.

My list consisted of:

- General on foot with great weapon, full plate and pistol

- Battle Standard Bearer with Full Plate

- 23 Halberdiers (General and BSB in this unit)

- 10 Free Company Detachment

- 13 Greatswords

- Warrior Priest (accompanied Greatswords)

- 10 Handgunners with Champion with Long Rifle

- 5 Archers

- Cannon

- Helblaster

- Master Engineer with long rifle

Arrayed against me were roughly:

- Baron on Horse

- Paladin/BSB on Horse

- Level 2 Damsel

- 2x Blocks of 6 Knights of the Realms

- 1x Large Knights of the Realm Block

- 2x 10 Peasant Archers

- 15 Men at Arms

- Trebuchet

## Deployment

The flank attack scenario is interesting in that each player selects a portion of their army that can be deployed on the flanks - however this selection is secret so you don't have any idea whether your opponent is running his cav or something else - plus they have to choose the side they are flanking from before deployment (also done in secret). I really enjoy this scenario and you can find the rules at: [https://tow.whfb.app/warhammer-battles/flank-attack](https://tow.whfb.app/warhammer-battles/flank-attack)

In the end I chose my Inner Circle Knights to be the flanking force and Kris chose his shooting units - which turned out to be a genius play.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-bret-feb24/image-1.jpg)

Here's the deployment - on the far side is Kris's army and on the near side is mine.

## Early Turns

The below picture shows the bottom of turn one of the game (Kris elected to pray and go second) - I generally moved up and reshuffled my army to have a little better facing. The Knights moved into position to flank Kris's right (our left) while I moved up bait units (Archers and Free Company) to muddy up the field and screen the rest of my army. My shooting was completely ineffectual - I only killed a single Knight. In return Kris's trebuchet destroyed my helblaster with a single shot! This greatly reduced my control of the middle of the field and put me on the back foot. I was relying on the helblaster to force Kris's army to engage immediately but with it removed the "tempo" of the game slowed considerably as the shooting advantage was suddenly with the Bretonnians!

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-bret-feb24/image-2.jpg)

## Mid Game

Ok mid game (bottom of turn two) is shown below - the flank combat on the left side went down in my favor - my counter charging Inner Circle Knights defeated the Bretonnian Lance on our left but the middle of the field was a complete disaster. My right side was severely overmatched with a unit of Knights outflanking me and my Greatswords being blocked in by a Men at Arms unit in the midfield. It was at this point that I thought the game was honestly out of reach but a few opportune dice rolls would end up turning this game around.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-bret-feb24/image-3.jpg)

## Late Game

It's around this time I forgot to take a ton of pictures - so this last picture encapsulates about 2-3 turns of gameplay. To make this simpler I put in three callouts and I'll explain what happened in each section.

1. On the left flank my Inner Circle Knights defeated the Knights of the Realm, reformed and charged the Men at Arms in the center of the board. You'll notice they captured the banner of the Knights unit (by the little marker behind them). This unit was really my MVP (most valuable player) and in a really odd display showed how Imperial Knights can outduel Bretonnian Knights - the ability to counter charge this edition makes Initiative in Knight on Knight combat super important and probably favors Elf and Chaos cavalry over most others.

2. The large Halberdier unit was mercilessly dominated throughout much of the game - losing models to the trebuchet and the dual Bretonnian charge (both of the Knights units on the right side charged it) - however when the unit FBIGO (fell back in good order) Kris only followed up with the smaller unit of the Knights of the Realm - this resulted in the Halberdiers winning the secondary combat and subsequently overrunning into Kris's back lines. In all honesty this decision is probably what kept me in the game - when you have the enemy general on the ropes I think you have to follow up with everything into them.

3. Kris's large unit of Knights of the Realm acquitted themselves well - after beating the Halberdiers that had both the BSB and General, he reformed, charged in and destroyed the Stubborn Greatsword unit. However some opportune shots from the cannon ([Needs More Nails!](https://tow.whfb.app/war-machines/grapeshot)) helped eliminate the unit resulting in only his three characters wandering around in my backfield.

Oh yeah - that damned trebuchet that killed 2 Knights, 7 Halberdiers, and my Helblaster - misfired and destroyed itself.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-bret-feb24/image-4.jpg)

## End Game and Summary

Overall the game was an awesome time - especially because Kris had his entire army already painted and rebased. Kris thought I won the game although I thought it was a draw; in the end we didn't bother tallying the scores as other players had been waiting around a while and we wanted to start a second game ASAP (some players had finished up an hour before us! in their lopsided games).

### Final Tally

Empire VP: 3x Units of Knights of the Realm with their Commands; 1x trebuchet; 2x Banner Captures

Bretonnian VP: 1x Unit of Greatswords, 1x Warrior Priest, 1x unit of 5 archers, 1x unit of 10 Free Company, 1x Helblaster, 1x Banner Captured, and 25% of the Halberdiers (if you reduce an enemy to 25% of its starting strength you count 25% of its victory points even if they aren't dead/fleeing).

### Lessons Learned

1. Old World is a ton of fun!

2. War Machines that can indirect fire are pretty good - I had wished I had fielded some to eliminate and fire back at the trebuchet and enemy archers.

3. Shooting at BS3 . . . it is just not good - the handgunners did almost nothing the entire game.

4. Always follow up on the enemy general when you have them on the ropes - remember you score 100 extra victory points for him!

5. Cavalry on Cavalry combat is devastating - initiative is king in that scenario.

6. Bretonnian charges are still scary and only dedicated combat units (Greatswords, Knights) stand a chance.
$md$
where slug = 'ow-emp-vs-bret-feb24';

update public.recaps set body_md = $md$### Game Size: 500 points

### Scenario: [Meeting Engagement](https://tow.whfb.app/warhammer-battles/meeting-engagement)

### Restrictions: No Level 4 casters, No Magic Items

### Edition: Warhammer The Old World 1.0

### Month and Year: Apr 2024

### Event: Escalation League at Mighty Meeple

With the month of April we had our first official start to the league and pairings were drawn - my first match up was against Eric's Chaos Daemons - he played a Nurgle monogod list.

Having had some success with my 500 point list in past games, I stuck with it for the first round (500 pts) of the escalation league; here it is in a more formal format:

**The Empire of Man, Escalation 500 (494 pts)**

- Characters (60 pts)
    - Captain of the Empire (60 pts): hand weapon, great weapon, pistol, full plate armour, General
- Core (317 pts)
    - 5 Empire Knights with full command (128 pts)
    - 6 Free Company Militia, a detachment for the State Troops (36 pts)
    - 23 State Troops with halberds and full command (153 pts)
- Special (117 pts)
    - 5 Outriders with a Marksman with grenade launching blunderbuss, and a Musician (117 pts)

Eric went with a Nurgle Daemons list:

**Daemons of Chaos (495 pts)**

- Characters (175 pts)
    - Daemonic Herald of Nurgle (175 pts): Plaguesword, Death's Heads, Level 1 Wizard, General, Palanquin of Nurgle, Daemonology
- Core (320 pts)
    - 10 Plaguebearers of Nurgle (130 pts)
    - 10 Plaguebearers of Nurgle (130 pts)
    - 5 Chaos Furies (60 pts)

## Deployment and Why You Shouldn't Play Meeting Engagement in Small Games

Ok - this game shows the reason to not play meeting engagement at small points levels. First off the 12" distance between deployment zones can greatly skew games at the small level. Secondly the random deployment vs reserves of some units can also greatly skew the game. This game mode is probably fine for 1250 points and above but I would really avoid it in smaller games.

In the meeting engagement scenario each player rolls a D6 for every unit in their list - if a player rolls a "1" then that unit starts in reserve. If you have many maneuver elements this is not a big deal - however at small games even being down one unit will be 25% or 33% of your army. In this case Eric rolled a "1" for TWO of his four units resulting in half his army not being deployed at the start.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-daemon-apr24/image-1.jpg)

The view from my deployment zone shows how meagre Eric's deployment is. He has deployed quite a bit back from the deployment line but he'll basically have to give me the middle of the field uncontested which will greatly limit the mobility of his reserves once they come on the board.

## Early and Mid Game

### Turn One

If I recall correctly - Eric had first turn and moved up his General and Plaguebearers slightly just out of charge range of most of my army. In turn one my Outriders opened up killing SEVEN Plaguebearers with a single round of shooting. I also advanced my Knights onto the hill to head off Eric's reserves and potentially threaten a flank charge if his units stalled instead of approaching my line.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-daemon-apr24/image-2.jpg)

At the bottom of turn one . . . Eric only has four models on the board . . . not looking good for the Daemons.

### Top of Turn Two

In the top of turn two Eric attempts to buy some time by throwing his general into the halberdiers. The Plaguebearers shamble forward to guard the Herald/General's flank. Eric also brought on both his reserve units almost directly into the fight (i.e. they are deployed and moved very close to my Knights).

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-daemon-apr24/image-3.jpg)

Can the Herald/General stall the Empire advance?!?

### Bottom of Turn Two

The Outriders shoot again and manage to completely destroy the Plaguebearers - additionally due to losing combat the herald has taken three wounds (from daemonic instability). On the hill the Knights charge the Plaguebearers and manage to win combat but not decisively (a single model on both sides is killed).

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-daemon-apr24/image-4.jpg)

Things continue to look grim for the Daemons with the Herald/General almost dead and a unit of Plaguebearers down.

### Top of Turn Three

The Herald challenged and killed my Empire Captain (general) Konrecht - however it was not enough to stave off instability and he disappeared into the ether, permitting the Empire infantry to overrun in his turn. The Furies would rear charge the Knights - end up winning combat then chasing them down and capturing their banner.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-daemon-apr24/image-5.jpg)

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-daemon-apr24/image-6.jpg)

The Furies managed to run down the Knights - combined with eliminating my general Eric made a respectable showing on turn three keeping it a game.

## Late Game

Turn four went quickly - although Eric was able to keep the hill with his Plaguebearers - the Furies were not able to escape the unerring fire of the Outriders - resulting in their second unit kill of the game. With Eric down to one unit and the majority of my army still intact I believe we called the game with the hope of re-racking for a more competitive game.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-daemon-apr24/image-7.jpg)

## End Game Summary and Lessons Learned

Do not play Meeting Engagement at low points values - you would think that this scenario would be best played by small armies - but it just has too large a random chance of screwing one player. Other than that a few things that I learned:

1. I need to stop accepting challenges with my Captain/General. Unless the opponent is a man or a goblin - take it with the unit champion - my guy got pasted against just a baseline daemon herald.

2. People say that ballistic skill shooting has been nerfed - which it has been - but I will say that Outriders are definitely still good - I had never used them in previous editions so I was pleasantly surprised with their coming out performance this game.

### Men of the Match

OUTRIDERS! Killing two units of Daemons was a huge net positive for us and when building subsequent lists I would name these guys the Daemonquell Riders.

### Final Tally

- Empire VP: General, Herald of Nurgle, Plaguebearers, Furies

- Daemon VP: General, Captain, Knights
$md$
where slug = 'ow-emp-vs-daemon-apr24';

update public.recaps set body_md = $md$### Game Size: 500 points

### Scenario: [Mountain Pass](https://tow.whfb.app/warhammer-battles/mountain-pass)

### Restrictions: No Level 4 casters, No Magic Items

### Edition: Warhammer The Old World 1.0

### Month and Year: Apr 2024

### Event: Escalation League at Mighty Meeple

With the prior game being not particularly competitive Eric and I re-racked for a second game - I think he had to drive a while on a weekday so it would certainly suck to drive an hour, play a game over two hours and then drive back home with not that competitive of a game. This time we ended up playing Mountain Pass.

Same lists as the [prior game](/archive/recaps/ow-emp-vs-daemon-apr24).

**The Empire of Man, Escalation 500 (494 pts)**

- Characters (60 pts)
    - Captain of the Empire (60 pts): hand weapon, great weapon, pistol, full plate armour, General
- Core (317 pts)
    - 5 Empire Knights with full command (128 pts)
    - 6 Free Company Militia, a detachment for the State Troops (36 pts)
    - 23 State Troops with halberds and full command (153 pts)
- Special (117 pts)
    - 5 Outriders with a Marksman with grenade launching blunderbuss, and a Musician (117 pts)

Eric went with a Nurgle Daemons list:

**Daemons of Chaos (495 pts)**

- Characters (175 pts)
    - Daemonic Herald of Nurgle (175 pts): Plaguesword, Death's Heads, Level 1 Wizard, General, Palanquin of Nurgle, Daemonology
- Core (320 pts)
    - 10 Plaguebearers of Nurgle (130 pts)
    - 10 Plaguebearers of Nurgle (130 pts)
    - 5 Chaos Furies (60 pts)

## Deployment

Mountain Pass is an interesting scenario in that it plays along the narrow rather than the long side of the table. This scenario limits the usefulness of fast maneuver elements and gives a slight advantage to more elite armies. Additionally unlike the last game all units start on the table at the same time. At 500 points this is not a big deal because we barely have enough units to cover the length of the table but at higher point values it has a very different tactical feel. Tragically I took the pictures for this game in a horrible haphazard way and some are landscape vs portrait - I've tried to fix the orientation but some of the pictures may look rotated.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-daemon-apr24-2/image-1.jpg)

On my left (top) I have deployed Outriders, Free Company on the Hill, Halberdiers in the center line with characters and my Knights on my right flank. Opposing me Eric has deployed Furies on the Hill on my left flank and placed his Plaguebearer blocks in the center of the board.

## The Game

### Turn One

I took WAY less pictures this game . . . and I often find that is the case for the second or third game I play in a session - I get a bit caught up in making the game play fast and forget to take pictures. So this battle report will be a bit light on the pictures. During the first turn Eric moved his furies up into my flank while my army edged forward to meet his main force which held their relative position.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-daemon-apr24-2/image-2.jpg)

At the bottom of turn one . . . a much more balanced game than our last game - Eric has all his units on the table!

### Turn Two

The Daemonquell riders (Outriders) would once again shoot at Plaguebearers this game and kill three with their first volley. The Infantry blocks moved up slightly while the Knights failed their charge due to failing their fear test against the Plaguebearers. In retrospect, this was actually a mistake as the Knights had the same unit strength as the Plaguebearers and should have been able to charge without testing (not that big of a deal though).

The Furies would flank charge my Free Company detachment who fled - due to the mountain pass mission they fled out of the pass leaving the flank of the parent unit, the Halberdiers, available to be charged. Let me tell you Furies are MEAN. Furious Charge is a great ability and allowed them to pour 10 attacks into the flank of Halberdiers - killing all available opponents who could fight back, disrupting the formation and causing the Halberdiers to give ground.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-daemon-apr24-2/image-3.jpg)

Furies in the flank . . . this can't be that bad can it?

### Middle and Late Game - From Memory Without Pictures

After two rounds of fighting the Halberdiers the Furies would peel off and eventually destroy my Outrider unit - however the Outrider unit was able to kill their third unit of Daemons on the day (2x in the previous game) by managing to shoot down the Plaguebearer unit on my left flank (pictured below near top) as the combat between the Halberdiers and Furies raged on.

The fleeing Free Company would never make it back into the fight as I stupidly never paid the points to upgrade to a militia leader (who would have given them 7 leadership) which meant they needed to pass a Leadership 6 rally test - they would not be able to do so this game.

On the other flank my Knights would subsequently pass their fear check - charge and destroy the one unit of Plaguebearers on my right flank (right side of picture below) while the Halberdier block would fight the lone Herald and destroy him through combat resolution.  

With only his Furies left on the table we would eventually close out five turns with the Halberdiers and Knights still on the board also.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-daemon-apr24-2/image-4.jpg)

Late in the game: the Outriders shoot down the Plaguebearers on my left (top) while the Knights take on the unit on my right.

## End Game Summary and Lessons Learned

Overall this was a much closer game, probably due to Eric having his whole army available from Turn One. Here are some takeaways I had from the game.

1. Chaos Furies - DUDE, take them - they are excellent. Many attacks on the charge and highly maneuverable - they function like Fast Cav does in most other lists except instead of shooting they get into melee with you and claw you to death. 100% recommend at least a unit or two in any Daemon list.

2. Outriders absolutely continued to punish armies who lack effective range mitigation or their own range - this probably makes them strong against armies like Beastmen, Daemons, Undead, and Chaos Warriors - however they don't have high armor or toughness so might fall prey to enemy armies with significant shooting capability (Dwarfs, Elves, etc.).

3. With how expensive Daemon units are - they struggle to put enough maneuver elements out in small games - I would recommend that you typically play them in games at 750 points or more.

### Men of the Match

OUTRIDERS! The Daemonquell Riders would continue living up to their namesake with their second game in a row of destroying an enemy unit.

### Final Tally

- Empire VP: General, Herald of Nurgle, 2x Plaguebearer Units

- Daemon VP: Free Company, Outriders
$md$
where slug = 'ow-emp-vs-daemon-apr24-2';

update public.recaps set body_md = $md$### Game Size: 500 points

### Scenario: [Break Point](https://tow.whfb.app/warhammer-battles/break-point)

### Restrictions: No Level 4 casters, No Magic Items

### Edition: Warhammer The Old World 1.0

### Month and Year: Mar 2024

### Event: Preparation for Escalation League at Mighty Meeple

In preparation for our escalation league at Mighty Meeple Kris and I decided to play a few games to get some reps in before the official start to our escalation league. As part of the escalation league we build out a small army and paint it over a few months - we start at 500 points and build up to 2000 points increasing army size by 250 points each month. This is a great method to keep small achievable goals and keep your hobby momentum up. Thanks to Zach, Ian, and Dan for coordinating most of the league.

During each month players are paired up to get games in - although we can play extra games - Kris and I both wanted to play a few games since we had only played one day before and only had a few games under our belts. This scenario, Break Point, is one of the most straightforward in the rulebook and is all about reducing your enemy below 25% of his starting unit strength - a perfect scenario for new players.

My list consisted of (pictured):

- Empire Captain with Full Plate, Pistol and Greatsword (General)

- 23 Halberdiers with Command

- 6 Free Company

- 5 Empire Knights with Command

- 5 Outriders with Marksman with Grenade Launching Blunderbuss

Arrayed against me were roughly:

- 10 Goblin Archers

- ~20 Goblins with Spears and Shields

- ~20 Goblins with Spears and Shields

- Goblin Big Boss

- Goblin Shaman

- 5 Wolf Riders

- 1 Goblin Wolf Chariot

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-gob-mar24/image-1.jpg)

## Deployment

The battlefield was relatively open with two sets of forest in the mid board. Kris deployed his heavy hitters (Wolf Riders and Chariot) in the middle of the board flanked by his infantry blocks and his goblins with bows out on the flank. I opposed him with my mainline infantry, detachment and outriders while leaving my Knights to threaten his left (my right) flank.

After deployment I remember immediately thinking that I was vastly outnumbered and my army might be having a rough go of it. After all he had twice the characters, infantry blocks and cavalry (including his chariot).

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-gob-mar24/image-2.jpg)

When I deploy my army I always think of those little speeches the [commanders give in the Total War games](https://youtu.be/arFrCogZ_GI?si=ME3pZAEXX3HT5X-E).

## Early Turns

### Top of Turn One

Being outnumbered but not necessarily outgunned, my plan was to force the Goblin army to attack piecemeal and then try to pick off elements in sequence. This would permit me to fight on even numbers rather than outnumbered and I would just have to weather the storm without taking too much damage in the first wave. To achieve this I moved the Free Company up within the maximum charge range of the Wolf Riders so they would have to test for Impetuous. If successful I could force the wolf riders out of position and either:

1. Charge them subsequently with my Halberdier block.

2. Shoot them at close range with the Outriders in Skirmish formation

On my right flank I had my Knights move up to threaten the secondary (no character) block of Goblins.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-gob-mar24/image-3.jpg)

Forward to bait out the enemy!

I also had my outriders start engaging the enemy Goblin archers killing two in the first turn - otherwise at 500 points the early turns go very quickly.

### Bottom of Turn One

Kris's army conducted a good bit of shuffling and critically his Wolf Riders failed their Impetuous test and charged headlong at my Free Company. My Free Company were able to stand and shoot and killed two of the Wolf Riders before they even made it to combat.

When combat came the Wolf Riders only managed to kill two of the six free company - this resulted in four free company fighting back who managed to wipe out the attacking Wolf Riders!

Talk about over performing! What's even crazier is that the Free Company failed their restrain test and overran closer to Kris's lines, giving them the chance to charge the chariot in turn 2!

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-gob-mar24/image-4.jpg)

Faith, steel . . . and GUNPOWDER!

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-gob-mar24/image-5.jpg)

Bait success!!!

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-gob-mar24/image-6.jpg)

Wait . . . what in Sigmar's name - six free company kill five Wolf Riders and in their zeal for more combat charge towards the enemy lines!?!

## Mid Game

After having removed the enemy cavalry I thought I was in great shape for this turn - my Free Company detachment was in position to charge the Wolf Chariot and I had a clear charge for the Knights on the flank. Confident that my Knights could beat a unit of Goblins and with the Free Company having already out performed their points cost I only needed two more things to go my way:

1. The Outriders to outshoot the Goblins with bows.

2. The Goblin Shaman to not cast anything game breaking.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-gob-mar24/image-7.jpg)

Things actually went way better than expected with two more enemy regiments defeated in turn two.

### Top of Two - Game Blown Wide Open

Only one thing did not go my way in turn two - my Outriders killed a measly single Goblin with a volley fire . . . on the other hand the Knights defeated the Goblins on the right flank AND the Free Company destroyed the Wolf Chariot in a shocking display of bravery, wit, and downright foolhardiness. The Goblin Shaman did nothing again (I believe he failed to cast any spells in the first two turns) - so at this point the enemy forces had been reduced below 50% and only two Free Company and two Knights had been injured.

## Late Game

With the game well in hand we continued to play it out thinking it would only last 15-20 more minutes. Really only a few critical things happened for the rest of the game:

1. The Outriders eventually won their shooting duel with the Goblin Bows - forcing them to flee from Panic then riding up and gunning them down as they fled.

2. The Goblin Shaman finally did something and managed to Wind Blast the Free Company off the board.

3. The Halberdiers and Knights would charge the Goblin block containing the characters in the front - and although the Captain would take a wound in the challenge the combined might of the Knights and Halberdiers would defeat and catch the Goblin block.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-gob-mar24/image-8.jpg)

The illustrious Free Company would be eliminated by the Goblin Shaman here.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-gob-mar24/image-9.jpg)

The big matchup of the game the Empire Captain against the Goblin Big Boss - general on general combat.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-gob-mar24/image-10.jpg)

With the Goblins in dire straits they finally reached their breaking point.

## End Game and Summary

By far the most lopsided game of The Old World I had played so far - this was probably the first time ever I had used my Empire army and the army felt Elite - having higher Weapon Skill, Leadership and being better equipped than my opponent's forces was a very odd but welcome feeling. If this is what playing Elves or Dwarfs feels like I can completely understand why people enjoy playing those armies. As a learning game though we mostly gained insights into Kris's goblins rather than my Empire.

### What we learned about Goblins

They need to have large units to fully use Warband to increase their leadership. Goblin armies also desperately need a Battle Standard Bearer to re-roll break tests. When Kris expands to 750 points he needs to include a BSB - especially if he continues to primarily bring core units. Also we definitely failed to roll saves for the Chariot because we couldn't find its save value easily (it's 5+).

### Men of the Match

Definitely the Free Company - when a six man detachment kills five Wolf Riders and a Wolf Chariot . . . that's a level of overperformance that should be recorded in the annals of history. After this day I would refer to this Free Company detachment as the Wolfsbane Chargers.

### Final Tally

- Empire VP: Opponent Tabled, Enemy General Defeated, Two Banners Captured

- Goblin VP: Free Company detachment

### Lessons Learned

1. Free Company are still good - although they have many weaknesses (such as Levy) - two attacks on a cheap core unit is hard to come by. Instead of using this unit as redirect bait they can be deadly flankers or units in their own right if they can strike first.

2. Five Knights with Full Command - I used to think that the five man Knight units with full command from 4th and 5th edition were not sufficient to get the job done, they can absorb almost no casualties - but this unit continued to surprise me with its effectiveness. Even taking a core consisting of many 5 man Knights units seems like a reasonable idea now, the fact that a five man Knight unit has a good chance of defeating enemy core and can clear chaff cheaply means they have a spot in any list.

3. Man - magic is a gamble - Kris's shaman did little all game and could not exploit my list's magical weakness.

4. Small games can be fun but also one-sided - if they are very one sided consider "re-racking" and playing another quick game if your opponent has the time (doubly so if they drove a long way to play).
$md$
where slug = 'ow-emp-vs-gob-mar24';

update public.recaps set body_md = $md$### Game Size: 500 points

### Scenario: [Mountain Pass](https://tow.whfb.app/warhammer-battles/mountain-pass)

### Restrictions: No Level 4 casters, No Magic Items

### Edition: Warhammer The Old World 1.0

### Month and Year: Mar 2024

### Event: Preparation for Escalation League at Mighty Meeple

With my last game against Kris having ended quickly (really only three turns) we decided to take a quick break for lunch and then roll into a grudge match - this time we would run a new scenario - Mountain Pass and play with the same armies - hopefully having a more competitive game.

Same list as last game:

- Empire Captain with Full Plate, Pistol and Greatsword (General)

- 23 Halberdiers with Command

- 6 Free Company

- 5 Empire Knights with Command

- 5 Outriders with Marksman with Grenade Launching Blunderbuss

Kris also used the same list:

- 10 Goblin Archers

- ~20 Goblins with Spears and Shields

- ~20 Goblins with Spears and Shields

- Goblin Big Boss

- Goblin Shaman

- 5 Wolf Riders

- 1 Goblin Wolf Chariot

## Deployment and First Turn

With the first game being too much of a landslide victory - Kris and I reracked and played [Mountain Pass](https://tow.whfb.app/warhammer-battles/mountain-pass). You set up on a narrow board and fight a hectic battle on short width. The scenario always makes me think of the Spartans fighting the Persians at the Hot Gates - a desperate fight with limiting terrain with one army vastly outnumbered. In this case Kris's army was the Persians and the troops of the Empire were the Spartans.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-gob-mar24-2/image-1.jpg)

This isn't the deployment picture . . . but rather the end of the first turn - like an idiot I forgot to take a deployment picture.

Kris has deployed his archers on the left flank and filled the center of his board with his goblin blocks. His right flank is anchored by his chariot and cavalry (wolf riders).

Arrayed against him I deployed my Outriders on the left flank thinking I could move them up while being shielded from the rock outcropping and then advance my infantry up the middle. I deployed Knights on the right flank in order to counter Kris's maneuverability.

During the first turn both armies shambled forward - my Outriders did manage to gun down three goblins and force them to fail a panic test forcing them to eventually flee off the board.

## Mid Game

### Turn Two

Having eliminated the Goblins with Bows with the Outriders, the Outriders started firing on the goblin unit with characters - killing enough to cause a panic check but buoyed by his large amount of friends the Goblin Big Boss steadied his courage and the unit held. High off of their success in the prior game the Knights charged the Goblins devoid of characters in an attempt to dislodge them from the Hill - this would leave the entire flank open to be exploited by Wolf Riders and the Chariot - however with the "Wolfsbane Chargers" free company destroying both units last game I was not too concerned about the flank being open.

On Kris's turn he finally managed to get a few spells off - you'll notice the halberdiers were down about 7 men due to a combination of [Wind Blast](https://tow.whfb.app/spell/wind-blast) and [Summon Elemental Spirit](https://tow.whfb.app/spell/summon-elemental-spirit). This was a huge upgrade for him considering that his wizard did nothing noteworthy in the prior game. He also moved his Chariot and Wolf Riders up the flank.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-gob-mar24-2/image-2.jpg)

Here you can see one of the example Magic cards I put together for the lores of magic (see [Custom Magic Cards](/archive/pages/ow-custom-cards)). If you would like a copy I am having a few sets printed. You can message me on Steam, Discord, or email if you would like a set - I'll give you a quote or sell you any extra sets I have lying around.

### Turns Three and Four

Man, I did not take enough pictures and only have one picture for the rest of this game. So I'll describe what happened for this picture and then cover the rest in a later section. Basically three major developments occurred:

1. The Knights defeated the Goblins on the hill top and ran them down.

2. The Goblin wizard managed to destroy the free company with spells (I think it was Wind Blast that got them).

3. The remaining Goblin block charged, won combat, and pushed back the halberdiers - but Sigmar blessed their leadership roll and they only gave ground.

The Outriders also managed to chip away at the Wolf Riders but they were close enough to use the warband leadership of the Goblin Big Boss and did not panic.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-gob-mar24-2/image-3.jpg)

At this point the game looks almost evenly balanced - if the Goblins could eliminate my Halberdier block it could be a very close game indeed!

## Late Game

No pictures here as I forgot but the game had a few more hilarious moments.

1. The Chariot would charge the Knights in the rear, not cause a single wound, then be defeated and chased down. We actually had to ask another table if you could pursue a defeated enemy if they rear charged you and you still won - it turns out you can.

2. The Goblins would reduce the Halberdiers to less than 25% of their original unit strength but never broke them.

## End Game and Summary

This was a much better game - more enjoyable for both players and much closer than my last. The wizard doing much more damage was a clear example of how much spell selection matters to wizards and how variable magic can be game to game - clearly impactful but occasionally a full on dud like it was the game before this one.

### Men of the Match

Definitely the Knights - defeating another Goblin Regiment and Chariot after being charged in the rear was clutch and saved the game from being a draw or worse. With a four game tally of: Bretonnian Knights of the Realm, 2x Regiments of Goblins, and a Goblin Wolf Chariot I decided to nickname these guys the Lanceguard of the Reik.

### Final Tally

- Empire VP: Chariot, Goblin Infantry Regiment, Goblin Bowmen, One Banner Captured

- Goblin VP: Free Company detachment; 25% of Halberdiers (Each enemy unit that has been reduced to less than 25% of its starting Unit Strength at the end of the battle is worth a number of Victory Points equal to 25% of its points cost, rounding fractions up).

### Lessons Learned

1. Wolf Chariots Need More Than One In a Unit - a single wolf chariot is not able to punch above its weight class - they should probably be in units of two or more.

2. Wind Blast \- Wind blast is good . . . and probably the best spell in the Elementalism lore. Highly recommend taking it if you roll it.
$md$
where slug = 'ow-emp-vs-gob-mar24-2';

update public.recaps set body_md = $md$### Game Size: 1250 points

### Scenario: Flank Attack

### Restrictions: No Level 4 casters, no magic items over 50 points

### Edition: Warhammer The Old World (Release Version)

### Month and Year: Feb 2024

### Event: One-off Gameday setup by Kris at Mighty Meeple

I bet you are thinking . . . Empire vs High Elves . . . what an interesting matchup. Let me tell you right here this is the single gaming matchup that I have played the most of in my time of Warhammer across all game systems. Both my buddy (Drew) and my pal (Chris) played High Elves growing up and I've got dozens of games against High Elves. Tragically this doesn't mean I'm any good, and I probably lost 75% of my games against them in 5th and 7th edition.

6th edition was glorious though, mostly because the High Elf book was atrocious . . . anyways onto the game!

My list consisted of (same list I played against Kris's Bretonnians):

- General on foot with great weapon, full plate and pistol

- Battle Standard Bearer with Full Plate

- 23 Halberdiers (General and BSB in this unit)

- 10 Free Company Detachment

- 13 Greatswords

- Warrior Priest (accompanied Greatswords)

- 10 Handgunners with Champion with Long Rifle

- 5 Archers

- Cannon

- Helblaster

- Master Engineer with long rifle

Arrayed against me were roughly:

- Level 3 Wizard on Foot

- 18 Swordmasters of Hoeth

- 10 Archers

- Great Eagle

- 20 Spearmen with Battle Standard Bearer

- 7x White Lions

- Bolt Thrower

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-he-feb24/image-1.jpg)

## Deployment

Having won my last game - we elected to play something similar to cutthroat - I would stay on the same table, side, and scenario and Chris would deploy his army where Kris's army had deployed last game. We again played flank attack - which has been quickly growing on me: [https://tow.whfb.app/warhammer-battles/flank-attack](https://tow.whfb.app/warhammer-battles/flank-attack)

Having had a good time last game I elected to deploy in a very similar manner (game was both fun and competitive last time - why change it). Knights flanking on the left while army was deployed centrally. Chris deployed his White Lions in the flanking portion and maybe his Eagle also. The rest of his foot slogging army deployed normally.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-he-feb24/image-2.jpg)

Here is the view from Chris's side of the table!

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-he-feb24/image-3.jpg)

Maybe a little disorienting but the bottom of turn one is shown above.

## Early Turns

I'll describe the action that happened above in the first turn. Based on my deployment I thought I had the game under control due to a few factors:

- I had Knights on the left flank unopposed

- Helblaster had a commanding view of the battlefield against slow moving footsloggers

- My cannon destroyed Chris's bolt thrower on turn one for first blood

- I had strong matchups with stubborn Greatswords paired off against Swordmasters while the Knights flanked

- I had a clean plan to get the charge on the spearmen.

I believed Chris had the uphill battle and I settled into my advantageous position in turn two. In turn three the fighting started in earnest.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-he-feb24/image-4.jpg)

Charge!!! Mighty Halberdiers with two characters charge roughly 16 High Elf Spearmen . . . ez pz right?

## Mid Game

My plan to get off a charge relied on using my Free Company as bait on the right side of the battlefield - getting the spearmen out of position and then charging and breaking or pushing back the enemy spearmen. As you can see above the charge did go off however things did not go well for me and I made a slew of tactical errors.

1. Free Company are actually very good and should rarely if ever be thrown away. Using them to bait a spearmen company into a position where I could charge them (and thus the spears would fight with an additional rank) was downright stupid. The free company unit could have faced off against the white lions or even sat in the wings to make a [supporting charge](https://tow.whfb.app/warhammer-armies/supporting-charge).

2. While the enemy Spearmen Champion and my Halberdier Champion fought each other in the first challenge (and of course the Halberdier won because halberds are the best) the second challenge was an unmitigated catastrophe. The Elven BSB would kill my BSB which would greatly damage my ability to stay in combat (no more re-roll break tests).

The end result is that instead of routing or even pushing back the elves - my halberds were stuffed on the hill, down a Battle Standard Bearer and subsequently charged in the flank by White Lions (below). Terrible Terrible Damage would ensue.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-he-feb24/image-5.jpg)

## More Mid Game

My initial smug attitude was greatly diminished by this point - instead of holding my right flank - it had been disintegrated. The Free Company were destroyed after reckless use, my battle standard was down, and my large infantry block was headed for disaster.

The rest of the table was not faring much better and I ran into the following problems.

1. I didn't effectively concentrate my shooting - probably due to the Level 3 wizard casting a ward save on the Swordmasters - however even with a cannon, archers, handgunners, and Helblaster I just took a rank off the spearmen and the swordmasters instead of focusing down one unit. This lack of concentrated fire probably doomed me.

2. The level 3 wizard also cast a vortex that slowed my flanking Knights who would not arrive to combat until turn four - far too late to impact the outcome of the game. I should have deployed them in marching column or maybe even deployed them centrally.

3. I had a great eagle on my Helblaster crew. Not good.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-he-feb24/image-6.jpg)

## Late Game

Well. Shit. As you can see from the above image my right flank has completely folded. The elven battle standard bearer eventually killed my BSB, General, and unit Champion - he then proceeded to kill my Warrior Priest - killing almost every character except for the Engineer. My only hope is for the Greatswords to hold and for the Knights to charge and break the swordmasters from the rear.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-he-feb24/image-7.jpg)

What can men do against such reckless hate?

## End Game and Summary

Unfortunately my Greatswords fell back in good order and Chris managed to restrain and reform his Swordmasters. The Eagle, although in the picture above, would be killed by Grapeshot from the Cannon while both Chris's Swordmasters and Spearmen would be bruised but neither would flee or lose any victory points. The Knights would charge the Swordmasters in the last turn but fail to break them and run them down. My army would close this game out with a relative whimper - and while we did destroy a fair amount of elves very few victory points were scored.

As an aside - I took no mages but never felt particularly overmatched by magic. Chris and I discussed and while important it is far more subtle in its game impact compared to 5th or 8th edition magic.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-he-feb24/image-8.jpg)

Those of you who have played a lot of Total War: Shogun 2 will be familiar with this meme which perfectly encapsulates my performance in this game.

### Final Tally

Empire VP: Great Eagle, Bolt Thrower

High Elf VP: 1x Warrior Priest, 1x unit of 10 Free Company, 1x Helblaster, 23x Halberdiers, 1x General, 1x Battle Standard Bearer, 1x Master Engineer, and two Banner Captures

### Lessons Learned

1. While strong mages are not overpowering at moderate points levels, even without bringing magic defense, they can still be impactful by directly deleting units.

2. Concentrate your fire - the goal of ranged weapons is to cause panic in the enemy lines and piecemeal their advance - if I could have eliminated one unit or even made it show up later the game would have been much closer.

3. Handgunners suck man, I should probably drop them.

4. Don't set up charges against spearmen - control the shooting tempo and make them take the disadvantage of charging you.

5. I probably need a unit to deal with enemy flyers and potentially a unit to harass/eliminate enemy backline units - enemy archers were never touched in my first two games.
$md$
where slug = 'ow-emp-vs-he-feb24';

update public.recaps set body_md = $md$### Game Size: 750 points

### Scenario: [Open Battle](https://tow.whfb.app/warhammer-battles/open-battle)

### Restrictions: No Level 4s, No Magic Items

### Edition: Warhammer The Old World 1.0

### Month and Year: Apr 2024

### Event: Escalation League at Mighty Meeple

Back to back games in the same day! Unfortunately this game would not be nearly as close as my earlier Bretonnian game. Additionally although Tim's list is not strictly legal (usually you need 1000 points before taking items like Mournfang Cavalry and an Ironblaster) we still played anyway - better to have games with painted minis than strictly follow an org chart in these friendly pick up games where the winner did not matter.

Empire:

- General w/ Great Weapon, Pistol, and Full Plate

- Captain with Full Plate and Battle Standard

- 5 Empire Knights with Command

- Roughly 30 Halberdiers with Command

- 10 Free Company as Detachment

- Level 2 Wizard on Pegasus with Daemonology

- 5 Outriders with Marksman with Blunderbuss and Musician

Ogres:

- Ogre Mage (General) (Butcher)

- 2 Ogre Cav (Mournfang Cavalry)

- 8 Ogre Infantry

- 1 Ogre Cannon (Ironblaster)

## Deployment

Another game day game on a very narrow board. This board setup would actually prove disastrous for me this time as I could not adequately spread out. The terrain setup was the same as the prior game and I deployed with my Halberdiers in the center again. This time I placed my Knights on the left flank and placed my Outriders on the hill. Attempting to hide my Wizard from the enemy cannon I placed him behind the ruins.

Tim's army in contrast was even more straightforward - with three units and a character he deployed with the Mournfang Cavalry on one flank and attempted to give his Ironblaster a commanding view of the field.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-ogre-apr24/image-1.jpg)

Fully painted ARMIES! Let's GOOOOO!!!!

## First Turn

The first turn of the game went pretty poorly for me. I didn't take many casualties from the Ironblaster but unfortunately my Knights were killed after they counter charged into the Ogre Mournfangs. The disastrous combat permitted the Mournfang cav to overrun into my Outriders and I was effectively down two units within the first turn. The rest of my army shimmied forward preparing for a big infantry throw down in the middle of the board. Tim's ironblaster killed a single halberdier.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-ogre-apr24/image-2.jpg)

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-ogre-apr24/image-3.jpg)

## The Mid Game

### Turn Two

Turn two ended up being a lot of maneuvering - Tim essentially mopped up the Outriders while I planned to forestall them with my Free Company detachment.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-ogre-apr24/image-4.jpg)

I'm already down two units in the bottom of turn two.

### Turn Three

Understanding that I desperately needed to eliminate the Ogre Cavalry I moved my Wizard to support my Free Company - both units combined shooting and spell casting managed to eliminate one Mournfang and wound the remaining Mournfang - if I could eliminate the Mournfang unit I could stand an outside chance of winning the game. In the middle of the board my Halberdiers charged into Tim's Ogres - but his casting of Toothcracker - which improves the Toughness of a nearby unit - was a catastrophe.

Really Tim's Butcher/Caster would absolutely dominate this game almost always getting his spells off each turn - this contrasted spectacularly with my Wizard who managed to do nothing most of the time.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-ogre-apr24/image-5.jpg)

Just need to get rid of the Mournfang cavalry and I can stand a chance.

## Late Game

Well . . . I didn't end up getting rid of the Ogre Cavalry - the unit would manage to run down my Free Company and be in the rear arc of my Halberdiers - who although not losing combats by much, and even winning a round - were unable to make any purchase against the constantly Toothcracked Ogre Infantry. The Ogre Cannon, which also seemed to be a chariot, moved around to the flank of my Halberdiers - and even with my characters the unit could not hold up against the combined might of the ogres.  

Over the last three turns they would table everyone but my Wizard and give up no victory points.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-ogre-apr24/image-6.jpg)

Victory Points were like 900 to 0.

## End Game Summary and Lessons Learned

Ouch! This game was painful - I had no answer for Tim's Mournfang Cavalry and that combined with his wizard casting tons of spells and mine rarely casting made for a quick but not competitive game.

1. Sometimes things do just not go your way and you will get stomped.

2. Units that are 0-X per 1000 points should probably not be used in less than 1000 point games - this game and my next one would make it obvious to me that some units just don't have decent answers at low points levels.

3. [Toothcracker](https://tow.whfb.app/spell/toothcracker) \- Holy crap is that a good spell - although we may have played it incorrectly in our game - I think we had Tim casting it into combat and the duration lasting until his next player turn instead of just his current turn. Regardless it is a very good spell.

### Men of the Match

None really - my army got pounded into dust.

### Final Tally

- Empire VP: None

- Ogre VP: 2x Banners Captured, General Killed, All Units Except Wizard
$md$
where slug = 'ow-emp-vs-ogre-apr24';

update public.recaps set body_md = $md$### Game Size: 1000 points

### Scenario: [Meeting Engagement](https://tow.whfb.app/warhammer-battles/meeting-engagement)

### Restrictions: Pre-Picked Lists - Opponent Chooses

### Edition: Warhammer The Old World 1.0

### Month and Year: Apr 2024

### Event: New Player Intro

With a slew of escalation games played in the prior few weeks a significant amount of interest was drawn up from some other gaming friends. One of my buddies that normally plays 40k, Grizz (Matt), wanted to try out Old World. In comparison to normal games where each player builds a list - I built two lists from available models and let Grizz choose which side he wanted to run. This has an interesting effect on the lists as I wanted to have balanced lists but was also heavily constrained by which models we had that were assembled and based. Grizz would end up selecting the Wood Elf list.

Empire:

- General w/ Great Weapon, Pistol, and Full Plate

- Captain with Full Plate and Battle Standard

- 5 Empire Knights with Command

- 30 Halberdiers with Command

- 10 Free Company as Detachment

- 14 Empire Greatswords with Command

- Great Cannon

- 5 Outriders with Marksman with Blunderbuss

Wood Elves:

- Glade Lord with Great Weapon

- 8 Deepwood Scouts with Hagbane Tips

- 10 Glade Guard with Swiftshiver Shards

- 17 Eternal Guard with Command

- 8 Wardancers with Bladesinger

- Treeman

I tried to create balanced lists with the big exception that I had no ready Wood Elf cavalry models - with that in mind I figured the Treeman would be a good add and give me the option of adding in a cannon for Empire counterplay. Another pretty big decision I made was to eliminate magic and not provide a Wizard or magic items to either side - this would simplify the game and make it play a bit faster.

## Deployment

We ended up with Meeting Engagement as the game scenario and setup a wooded hilly area for terrain - it seems dumb to play Wood Elves on a board without many woods. All units arrived on time with none delayed. I started to deploy my army in a line while Grizz stacked his entire army in the nearby wooded area. Overall I think this was great play by Grizz - as the light cover would help his small elite force stop at least my Outriders from decimating them with shooting. It also made me realize that a Mortar or Rocket Launcher in my lists could take this deployment option away in future games I play - something that I would need to file away for future consideration.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-wood-apr24/image-1.jpg)

Grizz has wisely deployed his entire army in the Woods in his deployment to reduce my shooting effectiveness. Unfortunately I have limited counterplay in my list (no mortars or vortexes) to force him out.

## The Game

### Turn One

With deployment out of the way I won the roll off for first turn and advanced up the board - the Wood Elves had a shooting advantage with two high Ballistic skill shooting units - so I needed to come to grips with them as soon as possible. The biggest things that happened were:

- My cannon missed the Treeman . . . because of course it would - rolling 10 for its overshot and overshooting him (I guessed 8" from the front).

- Grizz's Wood Elves shifted around laterally to get better shots - his shooting would panic the outriders and also take out a few Halberdiers.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-wood-apr24/image-2.jpg)

Greatswords staring down a Treeman . . . and the cannon didn't even hit it in the first turn.

### Turn Two

In turn two I moved up slightly hoping that Grizz will fail his charge with his eternal guard, my Outriders rallied and moved up the board. My cannon - again did nothing of note . . . I think it misfired but did not blow itself up. The Outriders, even with all the minuses to hit did kill a few Eternal guard though.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-wood-apr24/image-3.jpg)

Lines are about to meet!

### Mid Game

Grizz's turn two was quite a bit more eventful - and a whole lot happened:

- His archers managed to kill two Knights and force them to panic and Fall Back in Good Order.

- In an absolutely devastating blow to my army - my Halberdier block with two characters would be defeated, break, and subsequently be run down and scattered - I failed two break tests at 9 . . . and was really on my backfoot.

- The Greatswords would be charged by the Treeman, they would be beaten but fell back in good order (due to Stubborn) and expanded their frontage - they also managed to cause a wound.

This really felt like the game was blown wide open - and I went from playing for a win to playing for a draw.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-wood-apr24/image-4.jpg)

Disaster in the middle of the board!

### The Empire Strikes Back

The out of position Eternal Guard were then shot by everything I had - Cannon grapeshot, Outriders, and Free Company throwing weapons would almost delete the entire unit and force them below 25% - this in turn caused a panic check which the Elves failed! Being below 25% they could only ever rally on double ones (insane courage). That was a huge turnaround for me . . . and was clearly showing how much psychology affects a Warhammer Fantasy game . . . as opposed to Warhammer 40k where it is an afterthought. We did permit Grizz to roll two attempts to rally the Elves each turn (one for Rally Cry and one for standard Rally Fleeing Troops) - Rally Cry doesn't specify it can't be used when fleeing and thematically makes a ton of sense. However it would not matter as insane courage wasn't rolled the rest of the game.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-wood-apr24/image-5.jpg)

Elves in the open against Empire guns?!!? Myrmidia smiles upon us - the favored sons of the Empire!

### Late Game

More critical psychology would affect turn three - Elven shooting would destroy my Outriders unit, while my Knights would fail to rally and eventually flee off the board. Grizz's eternal guard were again unable to rally and in a crazy twist of fate - the Greatswords managed to win a combat against the Treeman. The Treeman was stubborn so Grizz had the opportunity to Fall Back in Good Order instead of test - however he rolled an 11 and fled! The Greatswords managed to catch him in pursuit and run him down . . . I should name them the "Lumberjacks." Elsewhere Grizz again failed to rally the Eternal Guard and the Wardancers charged the Free Company in the flank.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-wood-apr24/image-6.jpg)

Ooof - Elf shooting still giving me problems late game.

### The End is Near

During the last turn of the game the Wardancers would wipe out the Free Company and overrun into the cannon crew. With both of those units defeated we decided to call the game there - only the three Greatswords survived the battle on the Empire side (and the three Knights who fled off the board - hah!).

![](https://ik.imagekit.io/carolinafirstandonly/recaps/ow-emp-vs-wood-apr24/image-7.jpg)

Although some of the Wardancers were eliminated - not enough were killed to score the unit.

## End Game Summary and Lessons Learned

Although this was not a close game - it was a fun one with failed leadership and break tests all over the place - in reality we failed many more than we passed on both sides.  

1. Wood Elf shooting is no joke - even with only two units - the superior range and good Ballistic Skill made them a feared option which killed off all my cavalry without too much trouble.

2. I really need a Mortar or Helstorm Rocket Launcher - increasingly I think not controlling the tempo with superior shooting makes playing with Empire very very tough. In past editions I always brought heavy artillery and infantry armies, this edition I've brought much more cavalry (as a percentage of my army lists).

### Men of the Match

Greatswords! This unit managed the unlikely and defeated a Treeman - it may have been luck - but it is better to be lucky than good!

### Final Tally

- Empire VP: Treeman, 50% of Enemy General, 75% of Eternal Guard

- Wood Elf VP: Enemy General Killed, Banner Captured, Knights, Outriders, Halberdiers, Cannon, Free Company, 25% of Greatswords
$md$
where slug = 'ow-emp-vs-wood-apr24';

update public.recaps set body_md = $md$# Battle Report: The Reckoning

The following narrative battle report covers a game between Bill's Dark Angels and Paul's Inexorable Death Guard. Written by Bill Foster.

Brother Librarian Marbius rolled his shoulders in his Blue Terminator Plate; its deep Navy Blue made him stand out significantly from the deep forest green armor plate of his fellow Dark Angels, and the Night Black Armor of the newly arrived Ravenwing Attack Bike Squad on his left flank.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-entrapment/image-1.jpg)

All Space Marine Librarians of all Chapters typically wore the Blue plate signifying their membership in the Librarius, but Brother Librarian Marbius’s Terminator plate had one outstanding outlier…the Bone White shoulder Pauldron signifying his membership to the Dark Angels Inner Circle, the Deathwing. He grimaced; the campaign had been difficult, with battles lost to the savage Orks, and a closely lost confrontation with the Death Guard, indeed his trusted Lieutenant, Brother Freed, still lay in the Apothecarium aboard the Cruiser “Caliban’s Storm”.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-entrapment/image-2.jpg)

The Intercessor Sergeant to his right scanned the noxious fog rolling over the forested hillsides to their front, racked a round into the chamber of his Bolt Rifle, and quietly stated, “The Hated 14th Legion again marches on our lines, My Lord.”

Marbius replied, “Let them know who they march upon, Brother…”

The Intercessor Sergeant started to slowly beat his fist on his chest plate, timing his percussions with his two hearts.

Then the Primaris Marines in his squad followed suit, slowly beating their chest plates…and Dark Angels down the line followed suit…The Eradicators in their Heavy Gravis Armor, The Ravenwing astride their attack bikes, even Honored Brother Lucerian enthroned in his Massive Redemptor Dreadnought suit slammed his Combat Fist against his chest plate.

The thunderous percussions echoed over the valley, the valley soon to be filled with Smoke, Gunfire, Shell Casings, Blood, and the bodies of the fallen.

The Dark Angels started to whisper over the beating of their armor plate “we have come…we are death”

The whisper became a chant “We Have Come…We Are Death”

The chant became a shout “We Have Come…We Are Death!”

The shout became a Battle Cry “WE HAVE COME…WE ARE DEATH!!!”

As the first lines of the Death Guard emerged from the Noxious Fog, Brother Librarian Marbius aimed “Foe Smiter”, his relic Storm Bolter at the enemy and invoked the courage of the Dark Angels “FOR THE LION!!!” and the Dark Angels unleashed their fury and anger.
$md$
where slug = 's2-battle-report-entrapment';

update public.recaps set body_md = $md$# Flood Tide on Fathom

This narrative battle report contains pictures and narrative summary of the events of a game played between Chris Rice's Eldar and Mike's Death Guard on October 9th. Written by Chris Rice.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-flood-tide-on-fathom/image-1.jpg)

The discovery of the Death Guard’s plague tanks represented an urgent strategic threat. They were accumulating a contagion to unleash on the human forces, designed to render the vast numbers of dead more susceptible to becoming corpse puppets of chaos. The suffering decay of those who survived would feed the power of the Death Guard as well. This threatened to break what paltry resistance the imperials were providing. Due to the urgency of this mission, the Bloodcrafters strike force met with additional elements of the Glasper squadron and new aspect warrior reinforcements to aid in the assault.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-flood-tide-on-fathom/image-2.jpg)

The Aeldari forces quickly gained control of the facilities and set to draining the vile poxwaters that were amassing in the storage vats. Karash led the aspect warriors' initial maneuver to quickly outflank the ponderous chaos host. Poxridden corpses and cultists alike fell in a wind of shurikens, half of them rising again only to be cut down a second time. But these were mere pawns; their masters remained hidden from sight. As the autarch soared onward, his search found the sorcerer hidden amidst their ranks. A single shot from his expertly crafted pistol ripped the plaguecaster’s bloated body apart into a flaming husk.

As the psychic resistance of the vile sorcerer faded from Prydain’s mind, the farseer’s vision reached forward to reveal the enemy’s true plans. Their leader and his personal retinue standing ready in the teleportarium stepped through the warp and to the heart of the battle. With Aeldari speed these moments of foresight were more than enough to greet these warriors with a storm of blades and heat. Despite their bulwark of armor and their unfeeling hides, the barrage of high energy weapons staggered the leaders of the plague hosts. Many fell in the first instants of their arrival with their momentum crippled, and only an unnatural and disgusting resilience prevented total annihilation. However, the rising flood waters increasingly bogged the entire battlefield, and the surviving chaos warriors were far too slow to save their facility. Remaining Aeldari forces swiftly withdrew from the increasingly toxic waters of the site, victorious.
$md$
where slug = 's2-battle-report-flood-tide-on-fathom';

update public.recaps set body_md = $md$# Battle Report: Reclaiming of the Book of St Lucius

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-reclaiming-book-of-st-lucius/image-1.jpg)

The following narrative battle report covers a game between Carson's Sisters of the Argent Shroud and Paul's Inexorable Death Guard. Written by Carson Owens.

A world rotting. People crying out in pain, tortured by disease. Katherina looked around desperately for her sisters only to be met with creatures bearing only a slight resemblance to them. Their flesh twisted with boils. It melted and reformed with every hit of her bolter fire. Behind them, glowing golden, was the Book Of Saint Lucius.

Canoness Katherina Anais sat bolt upright. Dreams of her homeworld, Kaenore XI, had plagued her since the forgeworld fell to Nurgle seven years prior. She knew now what had to be done; the Emperor's true message was finally revealed to her, she had to retake her home and the relic for the glory of the Imperium.

Silent prayers and bolter fire covered the surface of Kaenore XI. Other factions would be screaming as their sisters morphed into daemons, but the Order Of The Argent Shroud knew better; Bolter fire was louder than words could ever hope to be.

Katherina felt like a coward avoiding battle, but the relic had to be reclaimed. That was her real mission.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-reclaiming-book-of-st-lucius/image-2.jpg)

She watched pleased as her sisters took out horde after horde of daemons on the world she lost so long ago. A smile crept onto her lips as Asa Arzt, her unit's Hospitaller, sang hymns to the God Emperor from the balcony of the convent they grew up in. The same they’d been forced to flee from as Nurgle's sickness took the planet.

Few had been lost, Katherina was skeptical that it had been so easy, but she wasn't one to second guess the God Emperor's mercy. One squad of sisters released from duty and a broken but fixable immolator was a small price to pay for the book of Saint Lucius.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-reclaiming-book-of-st-lucius/image-3.jpg)

Katherina's boots clicked on the marble tile of the Hospitaller's ward in their starship base. The ward was unusually quiet. Asa was tending the bodies of the martyrs. She washed their faces and stitched their wounds, ensuring perfection as they were released from duty for one final time.

“This is for you, Asa,” Katherina placed the relic on the desk cluttered with bandages and medical texts, “A gift from the God Emperor for your service.”

The two girls smiled at each other, neither knowing the other was marked for greatness, but still somehow, knowing that their destinies were intertwined nonetheless.
$md$
where slug = 's2-battle-report-reclaiming-book-of-st-lucius';

update public.recaps set body_md = $md$# Campaign Master Edicts

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-campaign-master-edicts/image-1.jpg)

# Reinforce the Beleaguered

At the end of each campaign phase, each player can be awarded additional Requisition points based on how their alliance did during the phase. The alliance that earned the fewest war zone points is awarded the most Requisition points, representing that alliance calling for aid and doubling their efforts to achieve victory in the following campaign phase. Remember that each player can never have more than 5 Requisition points; any excess points are lost.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-campaign-master-edicts/image-2.jpg)

# The greatest teacher is failure

At the end of a campaign phase, if a player lost all the games they played during that phase, they can roll 2D6. They gain that many experience points to distribute freely across the units in their Crusade force.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-campaign-master-edicts/image-3.jpg)

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-campaign-master-edicts/image-4.jpg)

# A Grand Alliance

At the end of each campaign phase, each player from the winning alliance gains 5 experience points to distribute freely across units in their Crusade force.

# Dark Vengeance

If a player defeats an enemy player who defeated them in their previous meeting in the campaign, after that game, the winning player can select one additional unit from their army to be Marked for Greatness.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-campaign-master-edicts/image-5.jpg)

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-campaign-master-edicts/image-6.jpg)

# Keep it Secret - Keep it Safe!

At the beginning of each Campaign Phase - players will roll on the [Secret Order](https://wahapedia.ru/wh40k9ed/the-rules/charadon/#Secret-Orders) list. If they achieve their Secret Order they will earn 2 war zone points for their faction.

# Warseers and Portents

At the beginning of each Campaign Phase - each player will submit a prediction: they must choose two players and the outcome of the battle (i.e. (Space Marines) William Baucom and (Space Marines) Brian Foster will play and William Baucom will Win). If by the end of the campaign phase this condition is met, the predictor will score 4\* war zone points for their faction.

\*This value was increased from 2 to 4 after phase one. Also the requirement to pick battle size was dropped.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-campaign-master-edicts/image-7.jpg)

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-campaign-master-edicts/image-8.jpg)

# The Legend Killer

Once per campaign phase players may play that phase's legendary mission for an additional War Zone point (phase one - [Rout on Okharium](https://wahapedia.ru/wh40k9ed/the-rules/charadon/#Rout-on-Okharium); phase two - [Flood Tide on Fathom](https://wahapedia.ru/wh40k9ed/the-rules/charadon/#Flood-Tide-on-Fathom); phase three - [Desperation and Despair](https://wahapedia.ru/wh40k9ed/the-rules/charadon/#Desperation-and-Despair)).
$md$
where slug = 's2-campaign-master-edicts';

update public.recaps set body_md = $md$# Phase One

With 12 games played in just over one month; phase one of our season two campaign is complete! Phase one of the campaign saw the Attackers faction run away with 31 Warzone points followed by the Defenders with 23 and the Raiders with 14. Thanks to everyone for playing and making a ton of hobby progress. Based on the [Campaign Master Edicts](/archive/recaps/s2-campaign-master-edicts) a few factions will now receive additional requisition points under the Reinforce the Beleaguered rule:

- Defenders: Brian Foster, Bill Foster, Kris Snyder, and Carson Owens will all receive one free requisition point.

- Raiders: Colby Joyner, Chris Rice, and Pat Morton will all receive two free requisition points.

Remember that requisition points cannot be stored past five so make sure to spend them if they would take you over five. I recommend that you increase your supply limits (particularly aim for 75 PL of supply limit in phase two).

Many players only had the opportunity to play a few games and may have ended up losing all of their games. In this case those players receive 2D6 free experience to distribute across their force due to the campaign edict – The greatest teacher is failure; those players were:

1. Bill Foster (Dark Angels)

2. Kris Snyder (Imperial Guard)

3. Pat Morton (Tyranids)

4. Chris Rice (Eldar)

I know what you are thinking – man the factions that lost got a ton of buffs; free requisition points, experience points and the like . . . what the hell did the Attackers get for winning? Players on the winning faction receive five experience points (Grand Alliance) to distribute across their forces.

1. Mike Holstein (Death Guard)

2. Justin Nolan (Adeptus Mechanicus)

3. William Baucom (Space Marines)

4. Paul Street (Death Guard)

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-one/image-1.jpg)

## Attackers: 31

Battle Points: 27

Secret Agenda Points: 4

Warseer Predictions Points: 0

Legendary Mission Points: 0

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-one/image-2.jpg)

## Defenders: 23

Battle Points: 21

Secret Agenda Points: 2

Warseer Predictions Points: 0

Legendary Mission Points: 0

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-one/image-3.jpg)

## Raiders: 14

Battle Points: 14

Secret Agenda Points: 0

Warseer Predictions Points: 0

Legendary Mission Points: 0

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-one/image-4.jpg)

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-one/image-5.jpg)

# [Phase One Analysis](/archive/recaps/s2-phase-one-analysis)

A breakdown of the games played, trends, and anticipated changes for phase two.

# [The Reclamation of the Book of Saint Lucius](/archive/recaps/s2-battle-report-reclaiming-book-of-st-lucius)

Check out a narrative battle report of the Defenders' first win!

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-one/image-6.jpg)

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-one/image-7.jpg)

### [Dark Angels](/archive/recaps/s2-bills-dark-angels)

Keep Calm and Hunt the Fallen (Bill Foster)

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-one/image-8.jpg)

### [Deathwatch](https://docs.google.com/spreadsheets/d/1LIDIrRsdi-vvcPf6OgpvukLde532iHU4xaxDu-V3dOE/edit?usp=sharing)

Burn the Alien! (Brian Foster)

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-one/image-9.jpg)

[Voyager Marines](https://docs.google.com/spreadsheets/d/1MTMe005KGT0edpTXptf86Q0Ko0g6rCnkNqaZRdRcvNo/edit?usp=sharing) - Renegades

(William Baucom)

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-one/image-10.jpg)

[Adeptus Mechanicus](https://docs.google.com/spreadsheets/d/19HGo6rhTwAaQaCp4ssbYMRqk6cFivzdPON1Q7nybViQ/edit?usp=sharing) - Scavengers

(Justin Nolan)

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-one/image-11.jpg)

[Tyranids](https://docs.google.com/spreadsheets/d/1gdkFpKQc9y6Q9oRb6JfbKX8NnTcxT8RhHuvaJlPDhbA/edit?usp=sharing) - Hive Fleet Cerberus

(Pat Morton)

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-one/image-12.jpg)

[Il-Kaithe Eldar](https://docs.google.com/spreadsheets/d/1XVBaRZUsa3e8wBDlUTOkc_Xfm0hOECUtSJTGFVCb0I4/edit?usp=sharing) - The Perfidious Alien

(Chris Rice)

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-one/image-13.jpg)

## [Orks! Orks! Orks!](/archive/recaps/s2-colbys-orks)

Colby Joyner's Ork army!

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-one/image-14.jpg)

## [Mortarion's Anvil Death Guard](https://docs.google.com/spreadsheets/d/1GOta5hG0BNaFiiwMC3Gp6UEpcttDk3ESQzHY2ISPZLI/edit?usp=sharing)

Mike Holstein's Death Guard!

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-one/image-15.jpg)

## [Sisters of the Argent Shroud](https://docs.google.com/spreadsheets/d/1A87_2j_yHHmdc0tDXi7GeCgM9WgYx6k0ub1NQJ0ULPI/edit?usp=sharing)

Carson Owens' faithful Sisters list!

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-one/image-16.jpg)

## [Inexorable Death Guard](https://docs.google.com/spreadsheets/d/1xq__sDOTcJA5JysNXDKjaQF3TIny-Eh5Zy-N8rr8FS4/edit?usp=sharing)

Paul Street's Death Guard 2nd Plague Company.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-one/image-17.jpg)

## [Valhallan!](https://docs.google.com/spreadsheets/d/1oZiCMWPHdrAPO6JOM6hTG37QvR3BYjnhXnCMqQBMnck/edit?usp=sharing)

I said infantry, lots of infantry. By Kris Snyder.
$md$
where slug = 's2-phase-one';

update public.recaps set body_md = $md$# Phase One Analysis

With phase one down we thought it would be great to show a rudimentary analysis and summary of the outcomes and potential design changes for Phase Two. \- Paul Street

# Game Sizes

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-one-analysis/image-1.jpg)

In Phase One almost all games were played at the Incursion level – I found this interesting as I thought there would be more games played at the Combat Patrol level; this clearly shows that players in our group prefer larger to smaller games and the current adage that 50 PL games are the sweet spot between army building, gameplay decisions, and play time seems to hold true. I suspect that we will find half our games in Phase 2 will be Strike Force size – although I hold out hope we will see some Combat Patrol level games also (but I am a sucker for the fast paced games of Combat Patrol).

# Win Rates

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-one-analysis/image-2.jpg)

Win rates in the campaign were a little lopsided in phase one – the Attackers almost won half of all games – and in the phase we had four players go undefeated:

1. Mike Holstein (Death Guard) 2-0

2. Justin Nolan (Adeptus Mechanicus) 2-0

3. Carson Owens (Sisters of Battle) 2-0

4. Colby Joyner (Orks) 3-0

Of these players two had very close games (Mike’s Death Guard beat Bill’s Dark Angels in a game that went down to the wire – and Carson’s Sisters won a game against my Death Guard which was literally the closest game of Warhammer I have ever played). What is more interesting is that no army with an 8th edition codex won a game . . .

1. Pat Morton (Tyranids) 0-1

2. Chris Rice (Eldar) 0-1

3. Kris Snyder (Imperial Guard) 0-3

This leads me to consider that next season 8th edition books may need some kind of buff. Potentially something like all Warlord and Relic traits do not cost requisition points, or they gain additional command points based on game size (2 for combat patrol, 3 for incursion, 4 for strike force . . . etc.). We’ll see if, as players get more games with their armies, the wins will become more evenly distributed.

# Warseers and Portents

One of my favorite created Campaign Edicts was Warseers and Portents. The name is a reference to an old Warhammer website from the early 2000s (Portent) that had amazing rumors and was very well run. When Portent finally shut down it was replaced by Warseer – which at first was great then turned into utter garbage (the dark days of 5th thru 7th edition 40k and 8th edition fantasy). Anyways I thought it was cool to have a mechanic that would engage players in other games by having them predict the winners/losers and battle size.

# Warseers and Portents - Phase One Results

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-one-analysis/image-3.jpg)

So the participation rate for Phase One was only at 50% - I think this was due to half the players not playing around with the website much – having said that – this was an optional task and players were not required to make a prediction.

Additionally in phase one we asked for the player to predict the battle size – in all cases every player picked Incursion. This led me to drop the battle size from the prediction requirement – generally whenever you see a system where everyone picks the same thing . . . you don’t really have an option there and you should remove it.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-one-analysis/image-4.jpg)

When it came to choosing winners people focused on Chris’s Eldar, my Death Guard (Paul), and Colby’s Orks for wins. Pink is my army (Paul) and green was William Baucom’s Space Marines. One of the predictions for Colby’s Orks winning is for phase two.

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-one-analysis/image-5.jpg)

When it came to predicting the loser – almost half the predictions were me . . . really? Dark red is Chris Rice’s Eldar – with the exception of me it seems loser predictions were spread out. I tend to think that the lot of you were griefing me.

Finally we get to the meat; did anyone pick a winner in phase one? The answer was surprisingly . . . no. Here were the predictions (predictor omitted to protect the innocent):

1. Death Guard (PS) over Sisters (CO) – this battle happened twice but the Sisters won both times.

2. Space Marines (WB) over Eldar (CR) – this battle did not occur.

3. Eldar (CR) over Deathwatch (BF) – this battle did not occur.

4. Orks (CJ) over Death Guard (PS) – this battle did not occur.

5. Eldar (CR) over Death Guard (PS) – this battle did not occur.

6. Death Guard (PS) over Dark Angels (BF) – this battle did not occur.

I was a little surprised in that we had 6 predictions and only one battle occurred . . . that got me to thinking . . . how many winner/loser combinations were possible? Based on 11 players and two player games – the answer was actually 110 ([math](https://www.hackmath.net/en/calculator/combinations-and-permutations?n=11&k=2&order=1&repeat=0)).

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-one-analysis/image-6.jpg)

This means if you randomly picked the winner and loser your chances of picking correctly were very low (<1%). Now of course players can also limit their picks with better information – they can pick people who live near each other and are likely to play . . . but even if you pick a combo from the smallest hub (Greensboro) there are still [20 combinations](https://www.hackmath.net/en/calculator/combinations-and-permutations?n=5&k=2&order=1&repeat=0). That means even with good information the chance of succeeding is still around 5%. In light of the low chance of success we’ll increase the reward for Warseers and Portents to 4 Warzone points in phase two – this would make it equivalent to winning an incursion level game – which I think is reasonable for making a 1/20 chance prediction.
$md$
where slug = 's2-phase-one-analysis';

update public.recaps set body_md = $md$# Phase Three

# Phase Three Warzone Scoring

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-three/image-1.jpg)

## Attackers: 29

Battle Points: 26

Secret Agenda Points: 2

Warseer Predictions Points: 0

Legendary Mission Points: 1

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-three/image-2.jpg)

## Defenders: 7

Battle Points: 7

Secret Agenda Points: 0

Warseer Predictions Points: 0

Legendary Mission Points: 0

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-three/image-3.jpg)

## Raiders: 20

Battle Points: 17

Secret Agenda Points: 2

Warseer Predictions Points: 0

Legendary Mission Points: 1

# Battle Results

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-three/image-4.jpg)

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-three/image-5.jpg)

# [Availability Tracker](https://xoyondo.com/dp/c7BhMyBz4iW9EUD)

Need to schedule games with players? Check out the availability tracker for phase 3 [here](https://xoyondo.com/dp/c7BhMyBz4iW9EUD).

# Army Lists

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-three/image-6.jpg)

## Attackers' Army Lists

- [Voyager Marines](https://docs.google.com/spreadsheets/d/1MTMe005KGT0edpTXptf86Q0Ko0g6rCnkNqaZRdRcvNo/edit?usp=sharing) - William Baucom

- [Sanguine Mist Adeptus Mechanicus](https://docs.google.com/spreadsheets/d/19HGo6rhTwAaQaCp4ssbYMRqk6cFivzdPON1Q7nybViQ/edit?usp=sharing) - Justin Nolan

- [Inexorable Death Guard](https://docs.google.com/spreadsheets/d/1xq__sDOTcJA5JysNXDKjaQF3TIny-Eh5Zy-N8rr8FS4/edit?usp=sharing) - Paul Street

- [Mortarion's Anvil Death Guard](https://docs.google.com/spreadsheets/d/1GOta5hG0BNaFiiwMC3Gp6UEpcttDk3ESQzHY2ISPZLI/edit?usp=sharing) - Mike Holstein

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-three/image-7.jpg)

## Defenders' Army Lists

- Space Wolves - Tim Schaefer

- [Dark Angels](/archive/recaps/s2-bills-dark-angels) - Bill Foster

- [Deathwatch](https://docs.google.com/spreadsheets/d/1LIDIrRsdi-vvcPf6OgpvukLde532iHU4xaxDu-V3dOE/edit?usp=sharing) - Brian Foster

- [Argent Shroud Sisters of Battle](https://docs.google.com/spreadsheets/d/1A87_2j_yHHmdc0tDXi7GeCgM9WgYx6k0ub1NQJ0ULPI/edit?usp=sharing) - Carson Owens

- [Valhallan Imperial Guard](https://docs.google.com/spreadsheets/d/1oZiCMWPHdrAPO6JOM6hTG37QvR3BYjnhXnCMqQBMnck/edit?usp=sharing) - Kris Snyder

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-three/image-8.jpg)

## Raiders' Army Lists

- [Hive Fleet Cerberus Tyranids](https://docs.google.com/spreadsheets/d/1gdkFpKQc9y6Q9oRb6JfbKX8NnTcxT8RhHuvaJlPDhbA/edit?usp=sharing) - Pat Morton

- [Il-Kaithe Eldar](https://docs.google.com/spreadsheets/d/1XVBaRZUsa3e8wBDlUTOkc_Xfm0hOECUtSJTGFVCb0I4/edit?usp=sharing) - Chris Rice

- [Goffz and Evil Sunz Orks](/archive/recaps/s2-colbys-orks) - Colby Joyner
$md$
where slug = 's2-phase-three';

update public.recaps set body_md = $md$# Phase Two

Phase two would prove to be our shortest and least participated phase of the campaign - although we did conduct two game days - one at Mighty Meeple and one at Carolina Tabletop Games the overall volume of games was down 33% from the prior phase. This meant that each game was critically important and the Raiders absolutely killed it this phase going a combined 5-0. Phase two of the campaign saw the Raiders faction run away with 28 Warzone points followed by the Defenders with 12 and the Attackers with 10. Highlights from this phase included:

- A new player! Tim Schaefer, who got in two games.

- Bill once again painting all of his Dark Angel models.

- Every faction won at least one game.

Based on the [Campaign Master Edicts](/archive/recaps/s2-campaign-master-edicts) a few factions will now receive additional requisition points under the Reinforce the Beleaguered rule:

- Defenders: Brian Foster, Bill Foster, Kris Snyder, and Carson Owens will all receive one free requisition point.

- Attackers: William Baucom, Mike Holstein, Paul Street, and Justin Nolan will all receive two free requisition points.

Remember that requisition points cannot be stored past five so make sure to spend them if they would take you over five. I recommend that you increase your supply limits.

Many players only had the opportunity to play a few games and may have ended up losing all of their games. In this case those players receive 2D6 free experience to distribute across their force due to the campaign edict – The greatest teacher is failure; those players were:

1. Paul Street (Death Guard) - whew that ugly 0-3!

2. Kris Snyder (Imperial Guard) - some day the codex will be good!

I know what you are thinking – man the factions that lost got a ton of buffs; free requisition points, experience points and the like . . . what the hell did the Raiders get for winning? Players on the winning faction receive five experience points (Grand Alliance) to distribute across their forces.

1. Chris Rice (Eldar)

2. Pat Morton (Tyranids)

3. Colby Joyner (Orks)

# Phase Two Warzone Scoring

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-two/image-1.jpg)

## Attackers: 10

Battle Points: 9

Secret Agenda Points: 0

Warseer Predictions Points: 0

Legendary Mission Points: 1

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-two/image-2.jpg)

## Defenders: 12

Battle Points: 12

Secret Agenda Points: 0

Warseer Predictions Points: 0

Legendary Mission Points: 0

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-two/image-3.jpg)

## Raiders: 28

Battle Points: 19

Secret Agenda Points: 4

Warseer Predictions Points: 4

Legendary Mission Points: 1

# Battle Results

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-two/image-4.jpg)

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-two/image-5.jpg)

# [Availability Tracker](https://xoyondo.com/dp/RXgwzs10i88Ab65)

Need to schedule games with players? Check out the availability tracker for phase 2 [here](https://xoyondo.com/dp/RXgwzs10i88Ab65).

# [Battle Report: The Reckoning](/archive/recaps/s2-battle-report-entrapment)

Dark Angels fight the Death Guard in the latest battle report by Bill Foster!

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-two/image-6.jpg)

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-two/image-7.jpg)

# [Battle Report: Flood Tide on Fathom](/archive/recaps/s2-battle-report-flood-tide-on-fathom)

Check out a new narrative battle report - this time Flood Tide on Fathom about a match between Chris Rice's Eldar and Mike's Death Guard.

# Army Lists

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-two/image-8.jpg)

## Attackers' Army Lists

- [Voyager Marines](https://docs.google.com/spreadsheets/d/1MTMe005KGT0edpTXptf86Q0Ko0g6rCnkNqaZRdRcvNo/edit?usp=sharing) - William Baucom

- [Sanguine Mist Adeptus Mechanicus](https://docs.google.com/spreadsheets/d/19HGo6rhTwAaQaCp4ssbYMRqk6cFivzdPON1Q7nybViQ/edit?usp=sharing) - Justin Nolan

- [Inexorable Death Guard](https://docs.google.com/spreadsheets/d/1xq__sDOTcJA5JysNXDKjaQF3TIny-Eh5Zy-N8rr8FS4/edit?usp=sharing) - Paul Street

- [Mortarion's Anvil Death Guard](https://docs.google.com/spreadsheets/d/1GOta5hG0BNaFiiwMC3Gp6UEpcttDk3ESQzHY2ISPZLI/edit?usp=sharing) - Mike Holstein

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-two/image-9.jpg)

## Defenders' Army Lists

- Space Wolves - Tim Schaefer

- [Dark Angels](/archive/recaps/s2-bills-dark-angels) - Bill Foster

- [Deathwatch](https://docs.google.com/spreadsheets/d/1LIDIrRsdi-vvcPf6OgpvukLde532iHU4xaxDu-V3dOE/edit?usp=sharing) - Brian Foster

- [Argent Shroud Sisters of Battle](https://docs.google.com/spreadsheets/d/1A87_2j_yHHmdc0tDXi7GeCgM9WgYx6k0ub1NQJ0ULPI/edit?usp=sharing) - Carson Owens

- [Valhallan Imperial Guard](https://docs.google.com/spreadsheets/d/1oZiCMWPHdrAPO6JOM6hTG37QvR3BYjnhXnCMqQBMnck/edit?usp=sharing) - Kris Snyder

![](https://ik.imagekit.io/carolinafirstandonly/recaps/s2-phase-two/image-10.jpg)

## Raiders' Army Lists

- [Hive Fleet Cerberus Tyranids](https://docs.google.com/spreadsheets/d/1gdkFpKQc9y6Q9oRb6JfbKX8NnTcxT8RhHuvaJlPDhbA/edit?usp=sharing) - Pat Morton

- [Il-Kaithe Eldar](https://docs.google.com/spreadsheets/d/1XVBaRZUsa3e8wBDlUTOkc_Xfm0hOECUtSJTGFVCb0I4/edit?usp=sharing) - Chris Rice

- [Goffz and Evil Sunz Orks](/archive/recaps/s2-colbys-orks) - Colby Joyner
$md$
where slug = 's2-phase-two';

update public.recaps set body_md = $md$# Showdown at Snyder's

Talk about a bad ass event! Hosted by the one and only Kris Snyder — this was a blast — we had a very fun group of people come out to the event:

**Host / Organizer / Adjudicator** — Kris Snyder

### Team Imperium

- Carson Street (Knights)
- Matt "Grizz" Myers (Salamanders)
- Chris Rice (Eldar)

### Team Chaos

- Bill Foster (Death Guard)
- Mike Holstein (Traitor Guard)
- Paul Street (Daemons)

Essentially the format of this event was three rounds of games:

1. Round one consisted of players pairing off and playing 1v1 in a custom narrative scenario.
2. Round two swapped those players around and had them play another 1v1 in another custom scenario.
3. Round three was a mass 3v3 game in a single scenario — the side that won the last game would win the gameday!

Games were played in early December (2023) at Kris's place.

## Preparation

Game days and other events are a great reason to get models painted — for this event I thought I needed to get some daemons ready. I'd had these models for a while and this was the perfect reason to get them painted up. The biggest models I painted were Be'lakor and a Slaanesh Daemon Prince.

## Round One

Round one consisted of three scenarios:

1. **Trench Line** — Where my Daemons played against Carson's Knights.
2. **Rail Yard** — Where Mike's Traitor Guard faced Chris's Eldar.
3. **Ruins** — Bill's Death Guard assailed Planetary Defense Forces defended by Grizz's Salamanders.

A review of every scenario is shown below — Kris set them up ahead of time and made grayscale photos of the terrain as prep for players. Talk about a cool setup. You can browse the scenarios below. Games were played at 500 points for the 1st round, 1k for second, and 1k for each army (3k per side) for the final round.

[Showdown at Snyder's — Scenario Presentation](https://docs.google.com/presentation/d/1RxvXdmWKizaKodygzID24KzLqrSfvHW5MjtAeksmpLg/present)

**My game:** For my first game I got paired against my wife, Carson, and talk about getting my shit kicked in. Whew — 500 pts of Daemons vs Knights did not go well. From memory I fielded a unit of Plaguebearers, Nurglings, Bloodletters, and a Slaanesh Daemon Prince. I believe I played against a single Knight and did maybe 7 wounds to it. Otherwise it was a pretty big blowout. The amazing thing about this scenario is that it let you use the Earthshaker cannons to shoot other tables. As we were playing we mostly supported the game with Grizz against Bill (to little effect).

**Other games:** On the other tables Mike (Traitor Guard) had some horrendous dice rolling and lost to Chris's Eldar, while Bill (Death Guard) managed to kill all PDF forces in his game against Grizz (Salamanders). This put the Chaos forces down 1 game to 2 — however both games that Chaos lost did not affect the final battle; the game we won did. So all in all we thought we (Chaos) had a pretty good chance here.

<figure>
  <img
    src="https://ik.imagekit.io/carolinafirstandonly/events/showdown-at-snyders/round-one-knight-shelling.jpg"
    alt="Carson's Knight lobbing shells at other tables while Chris (Eldar) and Mike (Traitor Guard) fight over the train yard."
  />
  <figcaption>This is a great shot as you can see Carson's Knight lobbing shells at other tables while Chris (Eldar) and Mike (Traitor Guard) fight right over the train yard. We imagined that her knight was kicking or picking up and throwing the shells rather than operating the gun.</figcaption>
</figure>

## Round Two

Ok, round two is probably where we lost the game day — while Bill would continue to carry us (Chaos), it was a complete disaster for myself and Mike only had a draw against Grizz. Games were 1k points in size and featured:

1. **My Daemons against Chris Rice and his Eldar** — talk about a freaking catastrophe — this game did not go well. While Be'lakor and the Daemon Prince would acquit themselves well, the Eldar units massacred my infantry units. The end result was a tragic Eldar victory where they would command an additional two tanks and a Baneblade in the final battle! We played the mission Tank Factory but I just did not have enough tough units to withstand any shooting from the Eldar and lost many of the objectives. Lacking enough maneuver elements to get those objectives back really hampered my chances of making this more competitive.
2. **Bill (Death Guard) vs my wife (Knights)** for the airfield on a second table — Bill managed to come away with his second win of the day. Carson really enjoyed this game and said Bill is the best of my friend group for her to play against. Bill would try his best to carry us (Mike and me) through the game day with this second victory.
3. **Mike (Traitor Guard) vs Grizz (Salamanders)** would fight to a draw in their game (over the cathedral) — being a little behind the other tables in game resolution; however, their game had a negligible impact on the final game.

Images below show how my game went — Be'lakor almost made it through the Dire Avengers and Striking Scorpions but eventually fell to the mass attacks, mostly because he took six wounds from an Eldar-driven Leman Russ earlier in the game!

<figure>
  <img
    src="https://ik.imagekit.io/carolinafirstandonly/events/showdown-at-snyders/round-two-belakor-1.jpg"
    alt="Be'lakor advances into the Eldar lines."
  />
  <figcaption>Be'lakor advances into the Eldar lines.</figcaption>
</figure>

<figure>
  <img
    src="https://ik.imagekit.io/carolinafirstandonly/events/showdown-at-snyders/round-two-belakor-2.jpg"
    alt="Be'lakor in the thick of the Dire Avengers and Striking Scorpions."
  />
  <figcaption>Be'lakor in the thick of the Dire Avengers and Striking Scorpions.</figcaption>
</figure>

<figure>
  <img
    src="https://ik.imagekit.io/carolinafirstandonly/events/showdown-at-snyders/round-two-belakor-3.jpg"
    alt="Be'lakor falls to massed Eldar attacks after taking six wounds from a Leman Russ."
  />
  <figcaption>Be'lakor falls to massed Eldar attacks after taking six wounds from a Leman Russ.</figcaption>
</figure>

## The Final Round

So the final round battle was a wild time — with so many advantages for the Imperial side, we needed a lot of luck to pull out a victory. Unluckily for us that did not happen — although Bill would try to drag us across the finish line to victory (destroying multiple units including the Baneblade with his Knights), in the end the Chaos forces lacked enough melee threat to take the Cathedral from the Imperials. Unable to commit Be'lakor to the front and instead having to use him to hold the opposite side of the table objectives resulted in not enough forces concentrated on the cathedral half of the board.

Overall it was a great game day but ended up in an Imperial victory. Congrats to Carson, Grizz, and Chris Rice, and thanks to Kris Snyder for hosting and setting everything up.

Enjoy some pictures and captions of the game below.

<figure>
  <img
    src="https://ik.imagekit.io/carolinafirstandonly/events/showdown-at-snyders/final-factory-capture.jpg"
    alt="Chris's Eldar capture the factory and two tanks; Mike deploys his Traitor Guard, Poxwalkers, and Bill's Chaos Knights in the lower right."
  />
  <figcaption>Here you can see the disastrous consequences of my game with Chris — his capture of the factory and two tanks resulted in a significant bonus to his side compared to ours. In the lower right you can see Mike placing out his Traitor Guard; the Poxwalkers that Bill won from game one and Bill's Chaos Knights (he switched from Death Guard to Knights for the final game).</figcaption>
</figure>

<figure>
  <img
    src="https://ik.imagekit.io/carolinafirstandonly/events/showdown-at-snyders/final-imperial-deploy.jpg"
    alt="The Imperial players deploy in cover."
  />
  <figcaption>The Imperial players desperately deploy in cover to avoid a possible Chaos first turn of shooting.</figcaption>
</figure>

<figure>
  <img
    src="https://ik.imagekit.io/carolinafirstandonly/events/showdown-at-snyders/final-vindicare.jpg"
    alt="A Vindicare Assassin surveys the battlefield."
  />
  <figcaption>A Vindicare Assassin surveys the battlefield for his next target.</figcaption>
</figure>

<figure>
  <img
    src="https://ik.imagekit.io/carolinafirstandonly/events/showdown-at-snyders/final-baneblade-down.jpg"
    alt="The Baneblade has been eliminated but Chaos infantry are missing from the middle of the board."
  />
  <figcaption>Although we (Chaos) managed to eliminate the Baneblade we made little headway across the board — here you can see most of the enemy army intact but almost no infantry of ours in the center of the field or even on their side of the board.</figcaption>
</figure>

<figure>
  <img
    src="https://ik.imagekit.io/carolinafirstandonly/events/showdown-at-snyders/final-grizz-terminators.jpg"
    alt="Grizz's Terminators stand triumphant inside the unbreached chapel."
  />
  <figcaption>Grizz's Terminators stand triumphant inside the unbreached chapel to end the game day.</figcaption>
</figure>
$md$
where slug = 'showdown-at-snyders';

update public.seasons set description_md = $md$**Winner:** Andrew Denson's Chaos Daemons, with 3 wins, no losses and 1 draw, holding 6 territories when the campaign closed in July 2025. See the [Final Standings](/archive/pages/ow-current-status) for every army.

The rules provided here are an alteration of the multiplayer campaign rules from the 5th edition Battle Book to work with the current edition of the Old World. They describe a Warhammer campaign system suitable for a group of four or more players.  

The goal for each player in a multi-player campaign is to accomplish a Major Victory by obtaining more territories than the majority of their opponents and winning the final battle against the next largest rival power. The runner up is the player who manages to come in second for territories and play in the final battle. Other players can achieve a minor victory if they provide allied troops to the winner during the final battle.

## Our Campaign (October 2024 thru July 2025)

In our case the campaign will run 9 months from October 2024 thru July of 2025 or until two players obtain 12 territories - if that occurs the top two players will play a game to determine winner and runner up.  

If two players have not obtained 12 territories by July 4, 2025 then the two players with the most territories will play for campaign winner - if multiple players are tied for the 1st or 2nd spot (by number of territories) players will be placed into brackets by win/loss record and conduct a play in on July 19th, 2025 with the final game to be played on July 26th, 2025.

Campaign status and territories were updated weekly; the last update is on the [Final Standings](/archive/pages/ow-current-status) page.

### Conquer and Explore

The campaign takes place near the Worlds Edge Mountains - a wild and lawless land between the empires of the Dwarf Holds and the slaver city states of the Chaos Dwarfs. To begin the campaign each player generates three territories from the chart shown on the territories page. These represent a mix of settlements, terrain, and resources which their army controls. Once the campaign is under way new players can join at any time simply by generating three random territories from the chart.

Each player makes a note of their territories on a sheet of paper or in their campaign notebook - if players are playing in our local campaign they should submit their territories via the Google form at [https://forms.gle/JXPzpKe9e9camjbe8](https://forms.gle/JXPzpKe9e9camjbe8)

### Armies

Players choose an army of 1,000 points for each battle and forces are chosen afresh every time the army fights, although each player must stick to the same army - Orcs, Empire, Bretonnians, Lizardmen, etc. Furthermore players must use the same Grand Army or Army of Infamy (ex. Bretonnian Exiles).

Designer's Note: 1,000 points was chosen as the original 5th edition battle book recommends 1,500 point armies - however unit costs were substantially more - limiting the armies to 1,000 points results in about the same number of models in this edition (Old World) as compared to prior editions.

Armies are chosen from the appropriate Legacy Army List, Ravening Hordes, Forces of Fantasy, or Arcane Journal. Players or hosts of gamedays/events may agree to further restrictions, here are some examples of what could be included:

Designer's Note: The first list of restrictions is common for tournament play in 5th edition - it is a good idea if you are running a gameday that is more similar to a tournament or round robin event.

- No special characters.

- No unridden large monsters.

- No more than one war machine to be chosen for each regiment of troops included in an army.

- Wizards are limited to a maximum magic level of 3, no magic items can improve on this.

- Magic items with a points value of more than 50 cannot be included.

- All games to end within 2.5 hours or after the completion of 4 turns within 2.5 hours.

Additional themed restriction ideas are included below:

- No magic is permitted at all - the ebb and flow of magical power leaves the area devoid of magic.

- Wizards not allowed or reduced to a maximum of one per side.

- No characters can carry more than a single magic item.

- No flying creatures allowed due to bad weather.

- No cavalry allowed because terrain is too rough.

- Only troops with a move of 6"+ allowed - the armies represent fast moving foragers.

- No heavy troops (save of 4+ or better) as the armies represent lightly armed advance forces.

- All missile fire including magic missiles reduced to half range due to high winds.

- All shooting is worked out at an additional -1 to hit due to darkness.

- No gunpowder weapons allowed due to damp weather.

- Each side nominates one unit of troops as "grizzled veterans" and adds +1 leadership.

## Army Restrictions

The types and quantity of troops that armies can field is restricted by the territory they control. As the army's commander expands their territories they also expand their army, attracting heroes and wizards to their cause, acquiring riches, and winning new magic items. To start off each player is restricted in their choice as follows:

### Strategic Features

Such as bridges, roads, and passes - limit access by your armies. To represent this armies are chosen to 1,000 points and larger armies can only be assembled by taking control of bridges, roads, and passes.

### Wizards

Each army may have one level 1 wizard and cannot include any other wizards unless the player's territory includes wizard's towers, sacred groves, shrines, or temples.

### Other characters

Each army must be led by a character chosen from the Warhammer Armies army list. The General can be a wizard if the army list allows this. Otherwise the army may not include heroes, champions, or other non-wizard characters unless the player controls villages or towns.

### Magic Items

Each army can include one magic item worth up to 50 points. More magic items can be included if the player controls a source of income in the form of trade route, mines, treasure or mysterious ruins.

### War Machines and Chariots

Each army can include up to one war machine or chariot (or unit of light chariots) and cannot include more unless the player controls Forests to provide wood to build machines and fuel furnaces.

Designer's Note: This is a significant change from the Old World ruleset, which rarely limits chariots. In general we have observed that players will spam chariots before taking infantry, which was expressly limited back in 5th edition, so we have leaned that way here also.

### Large Monsters and Monstrous Cavalry

You cannot choose Monstrous Cavalry units (ex. Dragon Ogres, Demigryph Knights, Pegasus Knights) or Monsters unless the player controls mountains where such beasts live. Trolls, Ogres and other monstrous infantry which normally fight as foot regiments don't count for this purpose - Giants, Manticores, Dragons, Giant Eagles and such like do.

Designer's Note: This is a substantial change from the 5th edition ruleset - primarily because Monstrous Cavalry are extremely overpowered in the current edition - this limits their use heavily and makes players have to choose between large monsters which are substantially better than prior editions or selecting some of the best units.

### Allies

You cannot choose allies as part of your army. However you are allowed to ally with other players as described on the [Fighting Battles page](/archive/pages/ow-fighting-battles).

### Mercenaries

You cannot choose mercenaries in your army unless you have Tavern territory. Characters and magic items in mercenary units (such as Prince Uther's Dragon Company) do not count against army limits.

## Army Specific Special Rules

The following sections describes some special rules to start out each army in a fluffy manner - if you are running your own campaign consider these optional.

### Dwarfs

Book of Grudges - When defeated by an opposing player, the next time the Dwarf player plays the same player they may add a free Dragon Slayer or Doomseeker to their army. This bonus stacks up to three times but resets (i.e. no additional slayers) once the Dwarf player defeats their opponent. The Dragon Slayer(s) or Doomseeker(s) may not purchase any magic items/runes.

Rune Magic - Instead of taking a level 1 wizard - Dwarfs may instead take a Runesmith. Instead of taking a level 2 wizard, Dwarfs may instead take a Runelord. Instead of taking a level 3 or 4 wizard Dwarfs may instead elect to select an Anvil of Doom - if they do they must also use their appropriate war machine allocation since the Anvil of Doom is both a wizard and war machine. Additionally magic item allowances may be spent on runes - note that this is per item limit not a per rune limit - for example a Great Weapon with the Rune of Fury (25 pts) and the Rune of Might (20 pts) would only count as one 45 point magic item not as two separate items.

### Bretonnia

Honor and Chivalry - When rolling for a territory Bretonnian players who roll a Spy result instead change that roll to Lost Valley. No upright Bretonnian would stoop to spying and poison! Note that this restriction does not apply to Bretonnian players who are playing as Bretonnian Exiles. Bretonnian armies may take a Paladin Army Standard Bearer without controlling a necessary Town.

### Empire

Quantity is a Quality All Its Own - Empire armies start with one additional territory (and thus start with four instead of three) roll for its generation as normal.

### High Elves

Masters of Magic - High Elf armies start with the ability to take one Level 2 wizard instead of one level 1 wizard.

### Wood Elves

The Trees are Moving - One of the elven starting territories is always a Forest, additionally the war machine allowance from Forests can be used to recruit Treeman.

### Warriors of Chaos

Raiders - May elect to play underdog games against opponents with more territories than themselves rather than just those opponents who have double (or more) territories.

### Beasts of Chaos

It's a Giant! - Beastmen armies always start with an allowance of one unit in the large monsters or monstrous cavalry category, regardless of whether they have a Mountain.

### Tomb Kings

Mortuary Cult - Tomb King armies start with the ability to take two level 1 wizards instead of one.

### Orc and Goblins

WAAAGGHHH! \- Each time an Orc and Goblin army wins, they may add 50 points to their army allowance, this bonus stacks until the army is defeated (a draw does not count as a defeat, just a good scrap) and may stack up to three times.

### Dark Elves

Masters of Magic - Dark Elf armies start with the ability to take one Level 2 wizard instead of one level 1 wizard.

### Chaos Dwarfs

Blackfire industry \- Chaos Dwarfs armies start with the ability to take two war machines in their starting allocation instead of one.

### Ogres

It's a Giant! - Ogre armies always start with an allowance of one unit in the large monsters or monstrous cavalry category, regardless of whether they have a Mountain.

### Lizardmen

It's a Jungle out there \- Lizardmen players always start with one territory as a Lost Valley, they roll for their other two territories as normal.

### Skaven

I'm telling you it was a man sized RAT \- Skaven armies always start with a Spy network in addition to their three starting territories.

### Chaos Daemons

It's a Giant! - Chaos Daemon armies always start with an allowance of one unit in the large monsters or monstrous cavalry category, regardless of whether they have a Mountain.

Gifts of Chaos - Chaos Daemon armies are unable to select common magic items - instead their Chaos Gifts and Daemonic Icons use their magic item allowance (i.e. if you have a trade route, a Chaos Daemon player could take up to two gift(s)/icon(s), each gift/icon up to 50 points - one from their base allocation, and an additional from their trade route).

### Vampire Counts

Growing Horde - Each time a Vampire Count army wins, they may add 50 points to their army allowance, this bonus stacks up to three times and remains until the army's general is destroyed in close combat. Wins against other Vampire Counts or Tomb Kings players do not generate bonus stacks, although if the general is destroyed in close combat in those games it will still reset the bonus.

## Territory Chart

Want to see what territories you can obtain? Or the maximum number of territories per player? Head over to the [Territory Chart](/archive/pages/ow-territory-chart).

## Choosing Characters

Some armies have characters that can be upgraded to Wizards, such as Vampires in the Vampire Counts army or Greater Daemons in the Chaos Daemons army. These characters can only have magic levels if the player qualifies for a wizard of the appropriate level.  

Example: A Vampire Counts player has a Sacred Grove, which permits them to take a level 2 wizard. Armies are also permitted to take a level 1 wizard as part of their initial allocation. Therefore the Vampire player could field:

- Vampire with two wizard levels and a Level 1 necromancer OR

- Level 2 necromancer and a Vampire with one wizard level

If the player did not have a Sacred Grove they would be limited to selecting either the Vampire to have a single wizard level or a separate Necromancer character.

## Fighting Battles

Great now you know the base rules . . . how do you go about setting up games? Head on over to the [Fighting Battles page](/archive/pages/ow-fighting-battles).
$md$
where slug = 'old-world-campaign';

update public.seasons set description_md = $md$**Winner:** None. Season I was a crusade season with no win conditions.

> There was no victory, only war. - Mikemus Maximus

Season one was simply our crusade season near the beginning of 9th edition - Brian Foster, William Baucom, Paul Street, Mike Holstein, and Bill Foster played games. Games were played using 9th edition rules.

We did not take the time to set win conditions or track overall records or objectives.
$md$
where slug = 'season-1';

update public.seasons set description_md = $md$**Winners:** Chaos (the Attackers): Mike Holstein, Justin Nolan, Paul Street and William Baucom. 12 players took part, playing 9th edition rules in 2021.

![](https://ik.imagekit.io/carolinafirstandonly/seasons/season-2/image-1.jpg)

## Standings after Phase Two

Twenty games and two phases of the campaign down! The [Phase Two](/archive/recaps/s2-phase-two) page has been finalized with 8 games played over two game days. The story for phase two was absolutely dominant play by the Raiders faction who went undefeated - in [Phase Three](/archive/recaps/s2-phase-three) it looks to be a close match with Attackers at 29 and Raiders at 20. Although the Defenders only have 7, three big wins could put them back in contention.

Strategic Value Campaign:

Attackers: 1

Raiders: 2

Defenders: 0

![](https://ik.imagekit.io/carolinafirstandonly/seasons/season-2/image-2.jpg)

## [Phase One Analysis](/archive/recaps/s2-phase-one-analysis)

An overview of trends, changes and other key discussion from phase one of the campaign.

![](https://ik.imagekit.io/carolinafirstandonly/seasons/season-2/image-3.jpg)

## [Narrative Battle Report](/archive/recaps/s2-battle-report-reclaiming-book-of-st-lucius)

Check out a narrative battle report of Carson's Sisters of the Argent Shroud against Paul's Plague Marines.

Games will be Narrative Play (Crusade) using Power Level instead of points. The goal of the campaign is to have your faction obtain the highest [Strategic Value](https://wahapedia.ru/wh40k9ed/the-rules/charadon/#Winning-the-Campaign). To determine the winner of each campaign phase war zone points will be awarded - scoring will be dictated based on game size and winner via [War Zone points](https://wahapedia.ru/wh40k9ed/the-rules/charadon/#War-Zone-Points) from War Zone: Charadon Act I: The Book of Rust. You can view the war zone scoring via [Wahapedia](https://wahapedia.ru/wh40k9ed/the-rules/charadon/#War-Zone-Points). In addition to war zone points for battle size; during each phase of the campaign all players will generate a [Secret Order](https://wahapedia.ru/wh40k9ed/the-rules/charadon/#Secret-Orders) by rolling a D6 and submit a prediction via Warseers and Portents. Once per campaign phase players may play that phase's legendary mission for an additional War Zone point (phase one - [Rout on Okharium](https://wahapedia.ru/wh40k9ed/the-rules/charadon/#Rout-on-Okharium); phase two - [Flood Tide on Fathom](https://wahapedia.ru/wh40k9ed/the-rules/charadon/#Flood-Tide-on-Fathom); phase three - [Desperation and Despair](https://wahapedia.ru/wh40k9ed/the-rules/charadon/#Desperation-and-Despair)).

![](https://ik.imagekit.io/carolinafirstandonly/seasons/season-2/image-4.jpg)

## [Phase One](/archive/recaps/s2-phase-one)

September 1st thru October 6th

[Irradiated Wasteland](https://wahapedia.ru/wh40k9ed/the-rules/charadon/#Irradiated-Wasteland) rules will be in effect.

![](https://ik.imagekit.io/carolinafirstandonly/seasons/season-2/image-5.jpg)

## [Phase Two](/archive/recaps/s2-phase-two)

October 7th thru November 17th

[Metalican Redoubt](https://wahapedia.ru/wh40k9ed/the-rules/charadon/#Metalican-Redoubt) rules will be in effect.

![](https://ik.imagekit.io/carolinafirstandonly/seasons/season-2/image-6.jpg)

## [Phase Three](/archive/recaps/s2-phase-three)

November 18th thru December 31st

[Ascendancy of Entropy](https://wahapedia.ru/wh40k9ed/the-rules/charadon/#Ascendancy-of-Entropy) rules will be in effect.

[![](https://ik.imagekit.io/carolinafirstandonly/seasons/season-2/image-7.jpg)](/archive/pages/s2-player-hub-greensboro)

### Hub - Greensboro

Encompassing all players in Clemmons, Winston Salem, Greensboro, Raleigh and the surrounding areas.

[![](https://ik.imagekit.io/carolinafirstandonly/seasons/season-2/image-8.jpg)](/archive/pages/s2-player-hub-charlotte)

### Hub - Charlotte

Consists of the Charlotte Metro area and surrounding suburbs.

[![](https://ik.imagekit.io/carolinafirstandonly/seasons/season-2/image-9.jpg)](/archive/pages/s2-player-faction-defender)

## Defenders

Recommended faction for all Imperial Factions

[![](https://ik.imagekit.io/carolinafirstandonly/seasons/season-2/image-10.jpg)](/archive/pages/s2-player-faction-attacker)

## Attackers

Recommended faction for all Chaos Armies (or those dastardly Imperials who have recently fallen to Chaos)

[![](https://ik.imagekit.io/carolinafirstandonly/seasons/season-2/image-11.jpg)](/archive/pages/s2-player-faction-raider)

## Raiders

Recommended faction for all other Armies

# House Rules

[House Rules](/archive/pages/s2-house-rules) - to more adequately balance games and keep games moving quickly the linked house rules will apply to all games.

[Campaign Master Edicts](/archive/recaps/s2-campaign-master-edicts) - to ensure that a faction does not have a runaway lead the linked Campaign Master Edicts will be live during this campaign.

![](https://ik.imagekit.io/carolinafirstandonly/seasons/season-2/image-12.jpg)

[![](https://ik.imagekit.io/carolinafirstandonly/seasons/season-2/image-13.jpg)](https://forms.gle/5qe91mUCiKPoy3Ub6)

# Interested in Signing Up?

Please [submit](https://forms.gle/TWhfo4Nzi1PGUwoQ8) your Name, Phone Number, Email, Hub Location, and Army in the linked form.

![](https://ik.imagekit.io/carolinafirstandonly/seasons/season-2/image-14.jpg)

[Submit your secret order](https://forms.gle/V3Jbho3YwTg7TKwy9)!

![](https://ik.imagekit.io/carolinafirstandonly/seasons/season-2/image-15.jpg)

[Submit a battle result](https://forms.gle/313WzC1EFaAd877WA)!

![](https://ik.imagekit.io/carolinafirstandonly/seasons/season-2/image-16.jpg)

[Submit your Warseers and Portents prediction](https://forms.gle/Npwig6qLFj96xsa27)!

![](https://ik.imagekit.io/carolinafirstandonly/seasons/season-2/image-17.jpg)

Need a Crusade Roster Format? [Check out this one](https://docs.google.com/spreadsheets/d/10S23JPtOah6DB6xG61JHj7gMAxkgByxmuAd8nszNMpc/edit?usp=sharing)!
$md$
where slug = 'season-2';

update public.seasons set description_md = $md$**Winners:** The Tyranids of Justin Nolan and Pat Morton. 13 players took part, playing 9th edition rules in 2022.

Leaderboard (below) | [Submit Turn Orders](https://forms.gle/p9FHiyRykB8C585w9) | [Submit Battle Results](https://forms.gle/pvQQyPfveeMFZZoe6) | [Special Rules Submission](https://forms.gle/FwiFaYCJ3Ff37zui8) | [Season 3 Data](https://docs.google.com/spreadsheets/d/10rlSgiBbioQZh4kH0E4v_zdqZvXq6nYBwvn1GSY-p8U/edit?usp=sharing)

![](https://ik.imagekit.io/carolinafirstandonly/seasons/season-3/image-1.jpg)

## Turn Five Results!

- Hive Fleet Blue Crush (JN) attacks Vior'la Tau (PS) @ Fe'saan - [Attack Scenarios](/archive/pages/s3-campaign-turns) - Vior'la Tau (PS) defends!

- Hive Fleet Kerberos (PM) attacks Il-Kaithe (CR) @ Jollov - [Attack Scenarios](/archive/pages/s3-campaign-turns) - Il-Kaithe (CR) defends!

- WAAAGH! (GRIZZ) colonizes @ Wrath's Spire - [Colonization Scenarios](/archive/pages/s3-campaign-turns) - WAAAGH! (GRIZZ) succeeds!

## Queued Games!

There is one game left from turn three it needs to be played ASAP.

- WAAGH! (CJ) attacks The Plexian Nest (Neutral) - [Colonization Scenarios](/archive/pages/s3-campaign-turns)

There are two games left from turn four, they should be played ASAP.

- Hive Fleet Blue Crush (JN) attacks Deathwatch (BF) @ Castilos Nullifact - [Attack Scenarios](/archive/pages/s3-campaign-turns)

- Imperial Knights (MH) attacks Vior'la Tau (PS) @ Fe'saan - [Attack Scenarios](/archive/pages/s3-campaign-turns)

There was one game in turn four unable to be played due to prior games being unresolved and some problems with scheduling.

- Hive Fleet Kerberos (PM) attacks Coven of Shattered Visage (WB) @ Pax Argentius

    - These two players should receive an intensive training action for that turn instead.

There are two games left from turn five, they should be played ASAP.

- Il-Kaithe (CR) attacks Deathwatch (BF) @ Honourum - [Attack Scenarios](/archive/pages/s3-campaign-turns)

- WAAGH! (CJ) attacks Hive Fleet Kerberos (PM) @ Misery - [Attack Scenarios](/archive/pages/s3-campaign-turns)

## Introduction

Welcome to Carolina First and Only's Season Three Campaign! Similar to past campaigns - games will be Narrative Play (Crusade) using Power Level instead of points. This season's campaign will run from April 18th, 2022 to December 12th, 2022 and by popular demand will be a map campaign.  

The goal of this year's campaign is to dominate the galaxy by holding systems and, depending on your faction, controlling specific systems on the map. A full list of win conditions can be found on the [Victory Conditions](/archive/pages/s3-victory-conditions) page.

To get started in the campaign use the [Crusade rules sections](https://wahapedia.ru/wh40k9ed/the-rules/narrative-play/) to build out your Order of Battle with two key changes:

1. Players' Order of Battle Power Rating (or Supply Limit) starts at 100 Power Level rather than 50 Power Level.

2. The Increase Supply Limit Requisition increases your Supply Limit by 10 Power instead of the original 5 Power.

Designer's Note: These two changes are in response to lessons learned from our last campaign. The original Increase Supply Limit Requisition and 50 Power Level starting Order of Battle size were simply too small for players to even play 100 Power Level games by the end of the campaign, even when they had played 6-10 games. This should also open up the possibility for players to play multiple sub-factions or at least be able to tailor options to opponents if they are not having success.

![](https://ik.imagekit.io/carolinafirstandonly/seasons/season-3/image-2.jpg)

Artwork by [Thomas Elliott](https://art-of-thomas-elliott.tumblr.com/)

# Quick Overview

Players will generally start off the campaign by creating an Order of Battle - at a minimum this Order of Battle should contain 25 Power Level worth of units and enough units to play a "Combat Patrol" (that means at least a Patrol detachment or Super Heavy detachment if playing Knights). Good formats to track your Order of Battle include any of the Google Sheets at [tcrepo](https://docs.google.com/spreadsheets/d/10S23JPtOah6DB6xG61JHj7gMAxkgByxmuAd8nszNMpc/edit#gid=0), [reddit](https://docs.google.com/spreadsheets/d/1hqP9-R3rqHTFYUmUFhqt9KVC9USY4MSs-OdGsvJHMNg/edit?usp=sharing), or [battle bunker](https://docs.google.com/spreadsheets/d/1-fq0uo_j2muCZYBRaRMIXnCGr03Fb5Utc8ey7nCD64k/edit?usp=sharing). Feel free to reach out to [our discord](https://discord.gg/WqQs328c9M) if you need help.  

You may go over 25 Power Level (it is recommended to go to 50 Power Level initially) and may even fill your entire 100 Power Level roster at the beginning of your campaign. Of course you can purchase Increase Supply Limit requisitions to increase your Order of Battle's roster even further.

Although you are not required to play games with painted miniatures - units that are fully painted will gain experience faster (per the [House Rules](/archive/pages/s3-house-rules)) and playing games is always a great motivator to make progress in both building and painting. After your army is ready, once the campaign starts each two week period will generally follow the below format:

1. Players will have three days to submit their orders.  

2. Campaign games will then be assigned over the next two days. The map will be updated to show current actions.

3. Over the next week and a half players will need to schedule and play their games with their opponent. Players will log their results in a [Google form](https://forms.gle/pvQQyPfveeMFZZoe6).

4. At the end of the two week period we will update the map with systems changing hands and determine if there is a victor - if not we will proceed to the next turn.

A more detailed view of the campaign turns can be seen on the [Campaign Turns](/archive/pages/s3-campaign-turns) page.

![](https://ik.imagekit.io/carolinafirstandonly/seasons/season-3/image-3.jpg)

# Campaign Turns and Map

The campaign will be played in two week turns. Each turn will have four phases with players giving a strategic order and then having a little less than two weeks to schedule and play their games. The four phases of a turn are: Strategy, Scenario, Battle, and Resolution. A full description of the campaign turn is available on the [Campaign Turns](/archive/pages/s3-campaign-turns) page. To see the campaign map please see the [Campaign Map](/archive/pages/s3-map) page. To submit your turn orders please use the [Google form](https://forms.gle/p9FHiyRykB8C585w9).

# House Rules

[House Rules](/archive/pages/s3-house-rules) - to more adequately balance games and keep games moving quickly the linked house rules will apply to all games.

[Victory Conditions](/archive/pages/s3-victory-conditions) - want to see the victory conditions for each faction? This is where you find them.

[FAQ](/archive/pages/s3-faq) - answers to some frequently asked questions.

[Submit Turn Orders](https://forms.gle/p9FHiyRykB8C585w9) - Once every two weeks make sure you submit your turn orders.

[Submit Battle Results](https://forms.gle/pvQQyPfveeMFZZoe6) - Send them in through the google form.

[Special Rules Submission](https://forms.gle/FwiFaYCJ3Ff37zui8) - Need to absorb biomass? Take over a system with diplomacy or foretell the doom of the galaxy? Use the linked form.

![](https://ik.imagekit.io/carolinafirstandonly/seasons/season-3/image-4.jpg)
$md$
where slug = 'season-3';
