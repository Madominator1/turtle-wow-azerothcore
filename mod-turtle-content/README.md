# mod-turtle-content

Turtle WoW content for AzerothCore 3.3.5a: **new zones, NPCs, quests, items, loot, objects, dungeons and two new playable races — the Goblin (Horde) and the High Elf (Alliance)** — in one complete module (server SQL + C++, client patches, map data, tools, docs).

Quick install, one page: **INSTALL.txt**. Français : **INSTALLATION.txt** et **LISEZMOI.md**.

## What's inside

| Part | What it does |
|---|---|
| Zones | Turtle's new zones and fixes to 3.3.5 zones (Arathi, Balor, Gilneas, Tel'Abim, Hyjal, Moonwhisper Coast, … see `docs/ZONES.md`), and the three race start zones: **Thalassian Highlands**, **Alah'Thalas** (High Elves) and **Blackstone Island** (Goblins) |
| Races | **Goblin** (race 9) and **High Elf** (race 22) with their ~190 quests, racial spells, starting gear, languages, mage portals, class quests (hunter taming, etc.) — everything in `data/sql/db-world/` (SQL 045–048, 950 and up) and `src/mod_turtle_content_races.cpp` |
| Client | `client/patch-y.mpq`, `client/patch-z.mpq`, `client/patch-r.mpq` and the `WowTurtle.exe` patcher |
| Server data | ready-made maps / vmaps / mmaps for all the Turtle terrain, with an installer that makes a backup |

**Tested with:** the WoW 3.3.5a **HD client, 32-bit, from ChromieCraft** (recommended: best results). Another 3.3.5a client may work but images and client tables can differ. Server core: AzerothCore `b4bbae96` with mod-playerbots, `Expansion = 1`, MySQL in **strict mode** (every SQL file was tested twice in strict mode).

## New in version 2

| Raid or dungeon | Who | Entrance | Bosses |
|---|---|---|---|
| **Tower of Karazhan** (map 814) | raid group, up to 40 players, levels 60-67 | Deadwind Pass, the small bridge at Karazhan's service door: walk up to the gate | Keeper Gnarlmoon, Ley-Watcher Incantagos, Anomalus, Echo of Medivh, King (chess), Sanv Tas'dal, Rupturan the Broken, Kruul, Mephistroth |
| **Lower Karazhan Halls** (map 832) | raid group, up to 10 players, levels 60-67 | Deadwind Pass, Karazhan's main door: walk up to the gate | Brood Queen Araxxna, Lord Blackwald II, Clawlord Howlfang, Grizikil, Moroes |
| **Black Morass**, Turtle's version (map 833) | up to 5 players, levels 58-65 | Tanaris, Caverns of Time: the usual Black Morass portal | Chronar, Epidamu, Drifting Avatar of Sand, Time-Lord Epochronos, Mossheart, Rotmaw, Antnormi |

- The 3.3.5 Karazhan and Black Morass do not change: from level 68 (Karazhan) or 66 (Black Morass) the same doors lead to them.
- **Tower of Karazhan and Lower Karazhan Halls need a raid group.** Alone, or in a normal group, the game answers "You must be in a raid group to enter this instance." The gate itself stays closed, as on Turtle: the entrance is just in front of it.
- **The Tower needs its key** (Upper Karazhan Tower Key), as on Turtle: the quests "The Key to Karazhan" start with Lord Ebonlocke in Darkshire. `TurtleContent.KarazhanTowerKey = 0` turns this off. The Lower Halls need no key. The two raids have a 5-day lock.
- The red orb next to the chessboard leads to the Rock of Desolation. It opens for the whole raid with the Scepter of Medivh, or once the King is dead. Lord Blackwald II comes when the Dark Rider Champion is dead. Moroes is friendly: talk to him when the other four bosses are dead.
- Bosses use Turtle's spells, timers, damage and immunities (C++ in `src/bosses`). Quests, loot, voices and music are included.
- **Coming from version 1:** rebuild the core, run `INSTALLER-CARTES.bat` again, give every player the new patches. The database updates itself (only new files are added).

### Fixed on December 27, 2026

- Scarlet Monastery, Graveyard: both staircases to the lower floor are open. An invisible flat ground cut them in the middle.
- Gilneas City (28 doors) and Tower of Karazhan (3 doors): the doors stand in their doorways, as on Turtle. They looked like half a door. On Turtle these doors are scenery: they do not open.
- 576 creatures have Turtle's real size. The Arcane Guardians of Alah'Thalas were almost 5 times too tall; a few others were too small. Their melee reach follows. The creatures of 3.3.5 do not change.
- Felstrider Retreat: grass and flowers instead of seaweed. Eight other sets of small ground plants had the same mistake, and 15 more used stand-in plants or none: they all have Turtle's plants now.
- Music: about 200 places play Turtle's own music and ambience. Many Turtle areas were silent, or played the music of a 3.3.5 place which has the same number (older notes below that say "zone music left out" are no longer true). This is why `patch-y.mpq` is much bigger.
- Minimap: Ursan Heights and about 200 other map tiles, and 15 buildings or dungeons, now show the same drawing as on Turtle. In the Scarlet Monastery Armory some rooms stay black or striped: Turtle's own drawings of those rooms are missing or belong to other rooms.
- Dungeon entrances and zone passages: one client table (AreaTrigger) was in the wrong order in the first builds of version 2, so walking into some entrances did nothing. It is fixed; replace patch-y.mpq.
- Loot: six dungeon bosses, Armory Quartermaster Daghelm among them, drop their Turtle items. They dropped nothing useful. Wrong items are gone too: a few bosses and quests gave a level-80 item of 3.3.5 which has the same number as Turtle's item, and 14 set-exchange quests gave the same piece back.
- 237 items have their Turtle bonuses again (critical strike, hit, dodge, parry, block, haste, armor penetration), written as 3.3.5 ratings worth the same at level 60.
- Two companions can be found again: Skitterweb Hatchling and Araxxna's Hatchling.
- Flight masters: Slickwick Oil Rig, Ironforge Airfields and Gnomeregan Reclamation have their flights. As in the original game, a flight point only shows after you have been there. **For Tel'Abim: talk once to its flight master, Tezzin; then the flight from Gadgetzan appears.**
- The boat from Auberdine to Alah'Thalas now stops with its bow against the west pier: walk on and off, no jump needed. It still touches the dock a little when it comes and goes, like the original boats of this harbor (Turtle's own place is used by the 3.3.5 Exodar boat).
- High Elves: their own background on the character selection screen. Random names work for High Elves and Goblins (Turtle's names; Turtle only has six for Goblins).
- **Coming from the version 2 of December 25 or 26:** copy the new module folder over the old one (new database files), give every player the 3 new patches, and run `INSTALLER-CARTES.bat` again. No rebuild.
- **Client:** the advised one is still the 32-bit 3.3.5a HD client from ChromieCraft. An ordinary 3.3.5a client now opens too, but only with `WowTurtle.exe`; what still looks wrong there is in the known limits.

### New in version 2q (December 31, 2026)

This version replaces 2p.

- **Fixed: high elves had no talents.** Their talent window only showed the glyphs, for every class. All the talent trees are there now. The other races were not affected. Points already saved were never lost.
- **Update from 2p:** give every player the new `patch-y.mpq`. The server does not change.

### New in version 2p (December 30, 2026)

This version replaces 2o.

- **Everything can be turned on or off in the settings files, never in the database.** `mod_turtle_content.conf` has one line per dungeon, raid and land: 1 = on, 0 = off. Each new dungeon and raid also has the health and the damage of its monsters. The guide is at the top of the file.
- **The shop of Turtle WoW**, in its own folder, `mod-turtle-shop`: 190 articles, paid with gold, reputation or quests. There is no real money. The server owner writes the prices in `mod_turtle_shop.conf`; until then, nobody can buy. Players need the small addon of that folder.
- **Dragonmaw Retreat:** the back exit gate opens when Zuluhed the Whacked dies, as on Turtle. It stayed closed. We compared the closed doors of the other new dungeons with Turtle's scripts: they were already right.
- **Fixed:** a page of the gardening book showed the letters \n instead of new lines.
- **Fixed:** the Libram of the Resolute works again. The professions had removed its spell.
- **Limit:** a creature of the original game that Turtle removed does not come back when its land is turned off.
- **Update:** copy the 3 folders, run CMake, rebuild, and give every player the new patches. The map files are the same as in 2n.

### New in version 2o (December 30, 2026)

This version replaces 2n. Test robots took the Turtle quests from their real givers and handed them in to their real receivers. About 1,500 objectives were also done for real: kills, loot, objects and scenes.

- **Quest items that could not be had:** they now drop, are sold or are found where Turtle has them. This covers quest starting items, plans, librams, portal tomes, the Kolkanis head and others.
- **Pieces that could not be put together:** idol and jewelry pieces asked for the same piece twice. They now join, and their quests (41282, 41333 to 41337, 41345) can be finished.
- **Loot that was too strong:** level 70 to 80 items no longer drop from level 60 bosses. 51 bosses drop one item per series, as in Turtle.
- **Quest chains and races:** closed chains are open again, and quests are offered to the races Turtle gives them to.
- **Scenes:** Insom'ni and Deathguard Maverick go back to their post. The scenes of Ralathius, Baxxil, Razjal, Gartside, Tazzo and Karfang no longer stop halfway.
- **People and objects:** doubled people are gone, missing people, guards and coins are back, and the jukebox and radios play.
- **Professions:** Pietro Paraveno sells his patterns, and bags have the right category.
- **Known limit:** 40 Turtle tier sets (item sets 641 to 680) have no set bonus yet.
- **Update:** copy both folders, run CMake, rebuild, and give every player the new patches. The map files are the same as in 2n.

### New in version 2n (December 30, 2026)

Version 2l was checked in the real game. This version fixes what was found there. It replaces 2l and 2m.

- **Game freeze fixed:** the Thalassian Mailbox (12 in the world, one next to the high elf start) could freeze the game for good. Its model had an animation table without an empty entry, and the game searched it forever. 871 models had such a table; all are repaired.
- **Bael Modan (the Barrens):** the hall under the mountain is back and its entrance is open. Its 30 golems and the crates stood in the void, and three quests could not be done.
- **Checkered cubes:** 42 helmets without a model for some races now have one.
- **High elf character screen:** the couch, the books, the shelf and the blue floor have their own colors again.
- **136 characters and herbs or veins that were under the ground or in the air** stand on the ground: the Conquistadores camp in Tanaris, crews, camps and others.
- **Trainers of the professions** offer their lessons and goods, no longer the reset of talents.
- **Ostarius and Timbermaw Hold:** a portal or device that is closed really disappears. Some stayed until their time ran out, even after the fight.
- **Seen in the game:** the professions windows and their trainers, trees, tent, fishing boat, planter and every growth stage of the five plants, the zeppelin at both docks, the whole Ostarius fight, the Kronn fight in Timbermaw Hold with its dream portals, the Bael Modan hall. The quests from start to end and the 323 recipes were checked by test robots.
- **Coming from 2m:** only `patch-y.mpq`, the client checker and the guides are new. Nothing changes on the server.
- **Coming from an older version, 2l included:** copy both folders, run CMake, rebuild, install the map files again (INSTALLER-CARTES or install_maps.py) and give every player the new patches.

### New in version 2l (December 30, 2026)

**The zip now has a second folder, `mod-turtle-professions`: Turtle's professions, as an option.** Copy it into `modules` too, next to this one.

- **Jewelcrafting:** Turtle's trainers, plans and recipes, with gemology and goldsmithing. The jewelcrafting of 3.3.5 stays too.
- **Survival:** trainers, about 1,000 trees to cut at any time (3,000 places), tents, fishing boats, fishing traps.
- **Gardening:** gardeners, seeds, wooden planters and five plants, cabbage included.
- **Each one has its own yes/no switch.** Open `mod_turtle_professions.conf`, write 1 (on) or 0 (off), type `.reload config`. No restart. Do not want any of them? Do not copy the folder.

**In the world (this module):**

- 65 missing quests: the druid's Swift as a Swifthoof line, the Mysterious Cow Scrolls, the Way of Spiritwalking, Gates of Uldum, the Pricolich, the Scythe of the Goddess and others, with their characters, objects, items and rewards.
- **Ostarius, the Gate Keeper of Uldum** (Tanaris), can be summoned and fought. It takes a raid group, and he comes back after 7 days, as on Turtle.
- The zeppelin between Orgrimmar and Kargath.
- Rental mounts, training dummies and a dice player in the cities.
- Turtle creatures and objects come back after the same time as on Turtle. Creatures of 3.3.5 do not change. Several casters no longer cast without a pause.
- High Speaker Jam'wahli and two Timbermaw bosses give the loot that was missing.
- **How it was checked:** by test robots on a test server: 64 of the 65 quests from start to end, the whole Ostarius fight, the 323 recipes of the professions, trees, tents, boats, traps, the cabbage and the three switches. The 65th quest, "Training the Beast", needs a human hunter, which this module does not have.
- **Coming from an older version:** copy both folders, run CMake, rebuild, give every player the new patches. Install the map files again: version 2n has new ones.

### New in version 2k (December 29, 2026)

**The 3 tools now also exist in Python, for Linux and macOS.** Windows players change nothing: the `.bat` files are still there and need no Python.

| What | Windows | Linux, macOS |
|---|---|---|
| Make `WowTurtle.exe` | `PATCHER_WowTurtle.bat` | `python3 TurtlePatcher.py /path/to/game` |
| Check a client | `CHECK_CLIENT.bat` | `python3 CheckClient.py /path/to/game` |
| Install the server maps | `INSTALLER-CARTES.bat` | `python3 install_maps.py /path/to/Data` |
| Remove the server maps | `ANNULER-CARTES.bat` | `python3 install_maps.py --undo /path/to/Data` |

- They need Python 3.6 or later and nothing else.
- They were compared with the Windows ones on a Windows PC: same `WowTurtle.exe` byte for byte, same verdicts on 24 good and broken clients, same maps installed and removed. They have not been run on a real Linux or macOS machine yet: tell us if something goes wrong.
- **Coming from version 2j:** nothing else is new. No rebuild, same patches, same maps, same database.

### New in version 2j (December 29, 2026)

**A new dungeon: Karazhan Crypt** (map 800), 5 players, level 60 (you can enter from level 55).

- **Entrance:** Deadwind Pass, in the crypt under Morgan's Plot. The gate needs the Karazhan Crypt Key.
- **The key:** do "The Mystery of Karazhan" with Magus Ariden Dusktower (Alliance) or "The Depths of Karazhan" with Kor'gan (Horde). Quest VI gives the key, quest VII sends you inside.
- **7 bosses:** Archlich Enkhraz, Corpsemuncher, Commander Andreon, Marrowspike, Hivaxxis, Guard Captain Gort (he walks around), Alarus.
- **Alarus** only comes once the six Necrotic Runes are used.
- 5 more quests, 68 items, two treasure chests, a pet (Midnight) and a new priest spell (Shadow Mend, with 25% reduced threat as on Turtle).

**Fixed in the whole world:** creatures of the original world now use powers they could never pay for (Sunder Armor of the Spitefin Murlocs, Backstab of the Defias Smugglers and about 250 others), as on Turtle. Twelve Turtle casters no longer repeat one spell so fast that their other spells never come.

- **Coming from any older version:** copy the new module folder over the old one, **run CMake again and rebuild, run `INSTALLER-CARTES.bat` again** (the dungeon has its own server maps), then give every player the 3 patches. The database updates itself.
- Seen in the real game: the gate with and without the key, the way in, the loading screen, the rooms, the maps, the bosses' looks and several of the guards.
- Tested by robots only: the seven fights, the loot, the runes, the doors, the 5 quests (completed with a command, handed in), the special items. Not tested yet: a group of real players, so the difficulty may need tuning.
- What is not exact: 24 jewelcrafting plans were left out (they come with the professions extension of version 2l, like the cabbage of the salad recipe).
- Thanks again to **Thorsten42** (https://github.com/Thorsten42/vmangos, GPL-2.0): the dungeon follows his research, written again for AzerothCore.

### New in version 2h (December 29, 2026)

**A new raid: Timbermaw Hold** (map 819), up to 20 players, level 60.

- **Entrance:** Winterspring, in Darkwhisper Gorge, far in the south. You need a raid group. The lock is 7 days.
- **10 bosses:** Karrsh the Sentinel, Rotgrowl and Kodiak, Loktanag the Vile, Ormanos the Cracked, Chieftain Partath, Trioch the Devourer, Selenaxx Foulheart, Archdruid Kronn, Ursol, Peroth'arn.
- **Before Ursol:** kill the guardians of the four braziers, then put the fires out with the essence. This opens the way.
- **Peroth'arn** only comes once Ursol is dead. When he throws his dirks and his shield is broken, disarm him: he becomes vulnerable.
- 28 quests, 162 items, with their special effects.

- **Coming from any older version:** copy the new module folder over the old one, **run CMake again and rebuild, run `INSTALLER-CARTES.bat` again** (the raid has its own server maps), then give every player the 3 patches. The database updates itself.
- Seen in the real game: the entrance, the inside of the raid, all ten bosses in their places, the start of the fight against Karrsh.
- Tested by robots only: the ten fights, the special effects of most items, and the 28 quests (taken, completed with their items given by a command, handed in). Not tested yet: a full raid of real players, so the difficulty may need tuning.
- What is not exact: two quest characters (High Speaker Jam'wahli, Leni) and three quest objects (Sand-buried Silver Blade, Altar of Depths, Vine of Aln) stand where the quest texts say, not at Turtle's exact spot. Some chances of item effects are estimates.
- Two items (a cape and a leather helm) have a texture that we could not find anywhere, so they can look wrong.
- Our own rules for bots in this raid could not be tested.
- Thanks again to **Thorsten42** (https://github.com/Thorsten42/vmangos, GPL-2.0): the raid follows his research, written again for AzerothCore.

### New in version 2g (December 29, 2026)

**The Tower of Karazhan is complete.**

- **Mephistroth**, the last boss, was missing. He is there with his whole fight: Nightmare Crawlers, Sleep Paralysis, the Hellfury Shards, the Rain of Outland at half health, Shackles, Doom and Dread, Burning Hatred at the end.
- **Rupturan** has his real fight: he breaks into three Fragments and the Felheart. The three Fragments must die within a few seconds of each other, or he comes back.
- **The Queen** comes into the chess fight when the first piece falls. With Dark Subservience on you, `/bow` or `/kneel` next to her within 8 seconds.
- Gnarlmoon, Incantagos, the Echo of Medivh, the King, Sanv Tas'dal and Kruul: timers and missing abilities corrected.
- About 300 creatures were missing in the Tower: they are in place, with their groups, patrols and loot.
- The ways: the key at the entrance, the orb and its Scepter, the Gate of Desolation after Kruul, and Pa'dal at the entrance, who sends you to the bosses already dead.
- 72 quests: the key, the Scepter, the class sets of the Tower, the hunt for the Gemstone of Zhan. 164 items and their sets.

**In the world:** 4 stable masters and 7 trainers of the Turtle zones do their job again, and 47 vendors sell 120 goods that were missing.

- **Coming from any older version:** copy the new module folder over the old one, **run CMake again and rebuild**, then give every player the 3 patches. The database updates itself. No new server maps since December 27.
- Tested by robots with this version's database: the abilities of the bosses changed here, the key, the orb, the gate, Pa'dal, the 72 quests (taken, completed, handed in), the stables, trainers and vendors. Not tested yet: a full raid of real players, so the difficulty may need tuning.
- What is not exact: some values are estimates, marked "estimated" in the code. 18 of the 38 new set bonuses work; the others have no equivalent yet. The last step to the Scepter goes through Naxxramas, which is level 80 in 3.3.5: this is why the orb also opens after the King.
- Thanks to **Thorsten42** (https://github.com/Thorsten42/vmangos, GPL-2.0): these fights, places and repairs follow his research, written again for AzerothCore.

### Fixed in version 2f (December 29, 2026)

- Minimap: some squares still showed the old 3.3.5 drawing, although the ground itself was repaired (near Powder Town in Stonetalon, for example). 317 minimap images are corrected. Straight cuts in the minimap of the two continents went from 1080 to 10; none of the 10 can be repaired without drawing something that is not on the ground.
- Seen in the game: the minimap near Powder Town. The other places were checked in the images.
- Tested again by robots in this version's database: all 33 entrances and exits of the module, the Translocation Orbs, "Teleport: Alah'Thalas" and "Portal: Alah'Thalas" (cast, and the portal used), both stairs of the Scarlet Monastery Graveyard, the loot of the repaired bosses, the two companions.
- **Coming from version 2e or any version 2 of December 27 or later:** copy the new module folder over the old one and give every player the 3 patches. No rebuild, no new server maps.

### Fixed in version 2e (December 29, 2026)

- The ground of the whole world: every edge between two pieces of ground was compared with Turtle's, on both continents. Every straight cut between two ground textures that Turtle does not have is repaired, on land and under water: 4451 pieces of ground in 109 map tiles, 2d included. The whole coast between Stonetalon and Desolace now has Turtle's ground.
- Neon grass: version 2d put back a grass texture that 3.3.5 shows in a neon color, on 374 pieces of ground in Gilneas and on the north coast of Kalimdor. It is gone. Do not use version 2d.
- South of Gillijim's Isle: the map announced 17 empty sea tiles that only the HD client has. Any other client could crash there (`CMap::SafeOpen`, `Azeroth_25_60.adt`). They are no longer announced.
- Hyjal: shadows cut in a straight line. Razorfen Downs: small steps in the ground, up to 0.35 yd.
- A straight cut that also exists on Turtle is kept as it is (Loch Modan, for example).
- Seen in the game, with the HD client: the coast of Stonetalon, Moonwhisper Coast, Felwood, Tanaris, Gilneas, Badlands, Wetlands, Dun Morogh, Plaguewood, and the sea south of Gillijim's Isle without a crash. The other places were checked in the files. The crash fix was not tried with an ordinary client.
- **Coming from version 2d or any other version 2:** copy the new module folder over the old one and give every player the 3 patches. No rebuild, no new server maps.

### Fixed in version 2d (December 28, 2026)

- Mage spells "Teleport: Alah'Thalas" and "Portal: Alah'Thalas": they have Turtle's own icons, and the portal shows Alah'Thalas. They used the icons and the portal of Darnassus. The casting effect is the same as on Turtle.
- Tanaris, Land's End Beach: the dark squares and straight cuts in the sand are gone. The same defect was searched on both continents: 2443 pieces of ground in 59 map tiles have Turtle's ground again, more than half of them under the sea. The lighting of the ground was also cut in a straight line between some pieces, in Tanaris and elsewhere: it now joins in 359 map tiles. The shape of the ground does not change. Six minimap tiles follow.
- About 395 straight edges were left in 2d. They are repaired in 2e.
- Seen in the game: the two icons, the open portal and both places in Tanaris. The other repaired places were checked in the files.
- **Coming from a version 2 of December 27:** copy the new module folder over the old one (one new database file, added at the next start) and give every player the 3 patches. No rebuild, no new server maps.

### Added in version 2b (December 27, 2026)

- **"Your login interface files are corrupt. Please reinstall the game."** Nothing is broken, do not reinstall. An ordinary `Wow.exe` refuses every changed login screen, and `patch-r.mpq` changes it. The new patcher makes a `WowTurtle.exe` that accepts it: start `WowTurtle.exe`, not `Wow.exe`. **If your `WowTurtle.exe` was made from an ordinary `Wow.exe`, make it again.** Made from the ChromieCraft HD `Wow.exe`, it comes out exactly the same as before.
- Normal `patch-z.mpq`: 118 files of the character screens added. On an ordinary client the creation screen was all green and the character list gave a Lua error.
- `client/CHECK_CLIENT.bat` is new: no Python needed, it only reads, and it says in English and French what is wrong and what to do.
- **Coming from the first version 2 of December 27:** only the normal `patch-z.mpq` (not the HD one), the patcher, the checker and the guides are new. Nothing changes on the server.
- How it was checked: we have no original `Wow.exe`, so the "ordinary" one of our tests was rebuilt from the HD one. With it and a nearly original client, the game opened, and the creation and character screens were seen without the error. A Goblin was seen entering the world once.

**How these fixes were checked**

- Seen in the real game: the Scarlet Monastery stairs, the doors, the size of the Arcane Guardians, the plants of Felstrider Retreat, the minimap of Ursan Heights, Tel'Abim and Stonetalon, the loot of the six bosses, the flights and their three new flight masters, walking on and off the boat at Auberdine, the High Elf background, the random names, the entrances of Tower of Karazhan, Lower Karazhan Halls, Gilneas City and Dragonmaw Retreat.
- Seen with the boat's previous stop only, then done again by a test robot: the whole boat trip, there and back.
- Music: sound was measured in the game in Alah'Thalas, the Thalassian Highlands, Tel'Abim and Gilneas City. The tracks were compared with Turtle's in the files, not by ear.
- Checked in the files or by test robots only: the other map tiles, music places, ground plants and creature sizes, most of the 237 items, and the other dungeon entrances.

### Fixed on December 26, 2026

- Alah'Thalas: the two Translocation Orbs work every time, up and down. They used to stay blocked after one click.
- Same bug fixed on six quest objects: Abandoned Murloc Hut and Nest, both Mysterious Glittering Objects, Corrupted Crystal and Grain Sacks.
- The road from the Eastern Plaguelands to the Ghostlands is open. Turtle blocks it with a fallen tree because it has no Ghostlands; 3.3.5 does. This is a wanted difference with Turtle.
- Stonetalon Mountains, near Powder Town: the plain brown squares have Turtle's ground textures again. 161 pieces of ground repaired in 26 map tiles.
- There is no portal from Alah'Thalas to Stormwind, as on Turtle: take the boat to Auberdine or the flight master.
---

## 🧒 The 5-year-old version

Think of your game as a Lego house. This module is a big Lego box that adds new lands and two new heroes, the **Goblin** and the **High Elf**.

1. **The kitchen (the server)** gets the module and the map files.
2. **Every player's room (the client)** gets 3 little files (`patch-y`, `patch-z`, `patch-r`).
3. **The little wizard** (`PATCHER_WowTurtle.bat`) makes a *copy* of the game called `WowTurtle.exe` that can show the High Elf without crashing. **Your real game is never touched.** Don't like it? Throw the copy away. 🗑️

## Install (in this order)

### 1. Every player — the client
1. Copy `client/patch-y.mpq`, `client/patch-z.mpq` and `client/patch-r.mpq` into the `Data` folder of the client (replace the old ones; keep a copy first). **Do not rename them** — the game loads patches in alphabetical order. If your client already has a `patch-x.mpq` (HD skies, about 90 MB), take the `patch-z.mpq` from `client/OPTION-CLIENT-HD` instead.
2. Delete the client's `Cache` folder.
3. Copy `client/WowTurtle_patcher/PATCHER_WowTurtle.bat` and `TurtlePatcher.ps1` next to `Wow.exe` (the game folder, not `Data`) and double-click the `.bat`. Linux: `python3 client/WowTurtle_patcher/TurtlePatcher.py /path/to/game`. You must see a green **"OK: WowTurtle.exe created"**. Always start the game with **`WowTurtle.exe`**: an ordinary `Wow.exe` says "Your login interface files are corrupt" with our patches.
4. Optional: copy the 2 files `client/CHECK_CLIENT.bat` and `client/CheckClient.ps1` next to `Wow.exe` and double-click the `.bat`. Linux: `python3 client/CheckClient.py /path/to/game`. It changes nothing in the game. Green = good, yellow = look at it, red = fix it. It writes `CHECK_CLIENT_REPORT.txt`, without your name or folders, to send if you ask for help.

**How the patcher works (simple):** the original `Wow.exe` has a small drawer that only holds 22 races. The High Elf is race number 23, has no room, and the game crashes on the character-creation screen. The patcher makes `WowTurtle.exe`, a copy of `Wow.exe` with a bigger drawer (64 races). It checks every byte first; if your `Wow.exe` is not the expected 3.3.5a build 12340 (32-bit) it stops and changes nothing. `Wow.exe` is never modified; to remove everything, delete `WowTurtle.exe`. It also removes the signature check of the login and character screens, which `patch-r.mpq` changes; the `Wow.exe` of the ChromieCraft HD client has no such check. With that HD client, only *creating* a High Elf needs `WowTurtle.exe`. With an ordinary client, `WowTurtle.exe` is always needed. The 64-bit client is not patched.

### 2. The server — map data (worldserver stopped)
The map data is **ready-made**: nothing to rebuild. You need about 3 GB free, plus room for the backup.
1. Double-click `server-data\INSTALLER-CARTES.bat`. It looks for your server's `Data` folder (the one with `maps`, `vmaps`, `mmaps`, `dbc`); if it cannot find it, paste it. It backs up every file it replaces, then copies the maps.
2. To go back: `server-data\ANNULER-CARTES.bat`.
3. Linux: stop the server, then `python3 server-data/install_maps.py /path/to/Data` (the `DataDir` of your `worldserver.conf`). To go back: the same with `--undo`. It also backs up every file it replaces.

The data is made for AzerothCore 3.3.5a as of December 2026 (vmaps 4.8). If your server reports a wrong vmap or mmap version at startup, your AzerothCore is too old or too new for it.

### 3. The server — module
1. Copy this folder to `azerothcore-wotlk/modules/mod-turtle-content`. For Turtle's professions, also copy `mod-turtle-professions` to `azerothcore-wotlk/modules/mod-turtle-professions`.
2. **Re-run CMake and rebuild the core** (the module has C++ files: loader, world, bosses and `mod_turtle_content_races.cpp`).
3. Copy `conf/mod_turtle_content.conf.dist` next to your other module configs (optional, defaults are fine).
4. **Back up `acore_world`**, then start the worldserver. The AzerothCore updater applies every file of `data/sql/db-world/` by itself (`Updates.EnableDatabases` must include the world database, which is the default).
5. In `Server.log` you should see the `mod_turtle_…` updates applied and: `mod-turtle-content: … creatures and … gameobjects from Turtle WoW are loaded`.

**Rollback:** restore your database backup, remove the module folder, restore the backed-up `Data` folders and the old `patch-*.mpq`. Undo scripts for each SQL are in `sql_rollback/` (never applied automatically); delete the matching `mod_turtle_…` rows from the `updates` table too.

## 🧝 The two new races

| Race | Side | Start zone |
|---|---|---|
| **Goblin** | Horde | Blackstone Island |
| **High Elf** | Alliance | Thalassian Highlands + Alah'Thalas |

Options (in `mod_turtle_content.conf`, default `1`):

| Option | 1 | 0 |
|---|---|---|
| `TurtleContent.Races.Enable` | Goblin and High Elf can be created | Creation refused (existing characters stay playable) |
| `TurtleContent.Races.DeathKnight` | Goblin / High Elf death knights possible | None |
| `TurtleContent.Races.TurtleRacials` | Turtle racial spells | Removed at login |

### Known limits (honest list)
- **Checked on a test server with robots**: install on an empty database, creation of both races, quests accepted and turned in by commands, boss fights, mounts, boats. Not everything was seen on screen by a real player: please report what looks wrong.
- AzerothCore: the race SQL works with the old and the new table layout (`raceMask`, update `2026_12_08_04`). The **C++ was only compiled on `b4bbae96`**.
- Ordinary client (not HD): player Goblins have a wrong skin (brown body, black face), and some hair, beards and skins of the other races can be missing. They need the character models of the HD client.
- Tower of Karazhan: the fight against Rupturan is a reconstruction (Turtle never published its own), and the orb to the Rock of Desolation is our choice.
- **Not in this version**: Scarlet Citadel, Turtle's talents and combat rules.
- High Elf eyes are **green** (Blood Elf model), not blue.
- Death knights are refused for **all** races when `Expansion = 1` (a server rule, not this module).
- World map: the Blackstone Island is drawn on the Kalimdor map. On the Azeroth map, Thalassian Highlands and Alah'Thalas are clickable but use the stock WotLK art (Turtle redrew that area).
- Quests 39980 / 39981 have no giver placed; 80115–80119 are old letters without giver (dead on Turtle too); 80388 only in hardcore mode at level 1 (like Turtle).
- Some quests need Jewelcrafting 200, engineer items or ore; the Ashfeather Swooper (60162) stuns the hunter like on Turtle.
- Playerbots with the new races: appearances in place, not tested in full. Character-creation screen checked at 1024×768 and 1280×1024 only.
- The patcher was tested on a real Windows machine. The one of version 1 was tested with Warden active (no detection); the bytes added in version 2b, for an ordinary `Wow.exe`, were not.

---

## Layout

```
data/sql/db-world/        auto-applied by AzerothCore
  mod_turtle_000_common.sql            custom items, item_dbc rows, Turtle reference loot
  mod_turtle_001_... and up            zones, dungeons, quests
  mod_turtle_950_... and up            Goblin and High Elf, crafts, mounts, final fixes
sql_rollback/             undo files (manual)
client/patch-y.mpq        client patch: terrain, buildings, map art and the client tables (DBFilesClient)
client/patch-z.mpq        client patch: fixes, map work, race tables (loads after patch-y)
client/patch-r.mpq        client patch: character-creation screen for the two new races, Kalimdor map tile with Blackstone Island
client/WowTurtle_patcher/ makes WowTurtle.exe (High Elf creation, and the login screen on an ordinary Wow.exe)
client/CHECK_CLIENT.bat   checks a client, read-only (needs CheckClient.ps1 next to it; Linux: CheckClient.py)
client/OPTION-CLIENT-HD/  patch-z.mpq for clients that already have patch-x.mpq (HD skies)
server-data/              ready-made maps, vmaps, mmaps + INSTALLER-CARTES.bat / ANNULER-CARTES.bat (Linux: install_maps.py)
src/                      C++ (loader, startup report, races, boss and zone scripts)
conf/                     module config
docs/ZONES.md             status of every zone
docs/zones/*.md           per-zone detail: what was moved, held back, substituted
tools/turtle2ac/          the converter that generates data/ and client/
```

## Reserved IDs

| What | Range |
|---|---|
| Creature / gameobject GUIDs | 9,100,001 – 9,999,999 (10,000 per zone slot; Arathi = slot 0) |
| Reference loot | 9,100,000 + Turtle reference id |
| Gossip menu / npc_text (only if a Turtle id collides) | Turtle id + 9,000,000 |
| Hand-written SmartAI rows | `id` ≥ 100 |
| Timed action lists | creature entry × 100 + n |
| Trainers | trainer Id = creature entry |
| New object display rows | 30,000 + Turtle display id |
| New area exploration bits | 3618 and up (fixed per area in the zone file; Balor 3624–3639, Stormwrought Ruins 3640, Northwind 3641–3662, Grim Reaches 3663–3682) |
| Turtle area ids 3.3.5 uses for another area (written under a new id: `config.json` → `area_id_remap`) | 6100 and up (Hawk's Vigil 6100, Dun Agrath 6101) |
| Map | 818 (Stormwrought Ruins, Turtle's id; unused in 3.3.5) |
| Area triggers | 5900 and up |
| Flight master nodes / paths / path points | 441–447, then 437 down to 406 (436 and 437 in use) (the 3.3.5 client only knows nodes below 448) / 1990 and up / 60000 and up |
| Graveyards (`game_graveyard`) | 1900 and up |
| Spawn pools | 9,100,000 + slot × 1,000 + n |
| `game_tele` | 9100 and up (new land only) |
| `dungeon_access_template` | 242–246, 250–255 (the column is a TINYINT) |
| Turtle items whose id 3.3.5 uses for a different item | 1,000,000 + Turtle item id |
| Client-table and server `*_dbc` rows | from fixed bases, never right after the stock ids (HD patches and other modules use those): LoadingScreens 900+, MapDifficulty 1000+, WorldMapArea 2000+, WorldMapOverlay 3000+, LightParams 3000+, Light 4000+, WMOAreaTable 60000+ |
| Book pages (`page_text`) | Turtle's ids (50000+); a page 3.3.5 already has keeps the 3.3.5 text |
| Map object unique ids in converted tiles | 0x7F000000 + slot × 65,536 + n |

Some Turtle quests are given or taken by NPCs that 3.3.5 already has. When such an NPC has no quest-giver flag in 3.3.5 (Lord Falconcrest, Anduin Wrynn, Avette Fellwood, Slagg), the zone file adds it and its rollback file restores the original flags.

Creature, quest and gameobject entries keep their Turtle IDs. Every one is checked against your `acore_world`, and none collide so far.

Items are different: Turtle numbered its own items (Balor quest items, keys, dungeon drops) with ids that 3.3.5 uses for Wrath gear. The build compares names. If the names are close, the item is the same one renamed by Blizzard and the 3.3.5 item is used. If 3.3.5 moved the item to a new id (the TBC throwing weapons, whose old ids are now "Broken …" junk), the new 3.3.5 item is used. Otherwise the Turtle item gets id 1,000,000 + its Turtle id, with its own Item.dbc row in the client patch. `check.py` reports any module item whose 3.3.5 item is a different one.

## Terrain modes

Turtle reshaped parts of the existing world. In Arathi, Wildtusk Village and the Ruins of Zul'Rasaz are carved out of mountains that are cliffs on a stock 3.3.5 client. Each zone has a `terrain` setting:

- **`turtle`** (Arathi now): Turtle's map tiles go into the client patch and the server map data. Spawns keep Turtle's exact positions and nothing is held back.
- **`turtle` with `merge_region`** (Northwind): for map tiles Turtle shares with live 3.3.5 land. Each tile stays the 3.3.5 one and only some 33-yard chunks come from Turtle: the chunks Turtle marks as the zone, and the chunks where Turtle reshaped the ground (those keep their 3.3.5 area). The edges where the two meet are then made to line up exactly. 3.3.5 buildings (Stormwind City, the harbor) are kept, and Turtle's are added where they stand. With `"reshaped": "connected"` (Grim Reaches) only reshaped ground that touches the zone is taken, so Turtle's unrelated edits in the same tiles (Badlands, Grim Batol) stay 3.3.5. With `"reshaped": "sea"` (Gillijim's Isle, Turtle land on deep 3.3.5 sea) only the sea bed around the zone is added, never a neighbouring Turtle zone; tiles 3.3.5 does not have at all are built on a copy of a stock open-sea tile (`ocean_base`), and at the seams the 3.3.5 sea floor rises to meet Turtle's ground (`stitch_onto: donor`).
- **`stock`**: for zones whose tiles aren't converted yet. Spawns are placed on the stock 3.3.5 ground. Subzones listed in `hold_until_terrain_patch` are held back, along with their NPCs, objects and quests.

The tiles are cleaned up for 3.3.5 when they're converted:
- broken empty-liquid offsets (these crash AzerothCore's map extractor)
- water layers that Turtle's tools duplicated up to 32 times
- Turtle's object IDs, which are moved to a reserved range so they can't clash with neighbouring stock tiles

## Current status

See `docs/ZONES.md`.

**Balor** (zone 5561), Turtle's island west of Stormwind Harbor, in its Turtle spot on the Eastern Kingdoms map:
- 27 Turtle tiles (the island plus the sea around it); 14 of them are new to the 3.3.5 continent and are added to `Azeroth.wdt`. The seams against the 3.3.5 tiles (Westfall coast, harbor waters) match.
- 16 areas, 115 NPC types (1084 spawns, including herbs, ore, chests and critters with their spawn pools), 57 quests, 274 objects, a graveyard, sky/fog lighting, minimap and world map with subzone overlays.
- Flight paths: SI:7 Outpost ⇄ Sentinel Hill (Alliance), Stormbreaker Point ⇄ Grom'gol (Horde).
- Four Turtle-made doodad models are replaced with 3.3.5 ones (a wagon, a throne, a wall shield, a red waterfall). Two NPCs use stand-in models (Tidecaller Mrglrar, Kilrogg Deadeye).
- Quest mechanics that Turtle runs from gossip scripts are converted to SmartAI: inspecting the three agents' bodies ("To The Darkest Places"), the Tidal Altar giving the Pearlescent Shard ("Ceaseless Storms") and summoning the Abysstide Siren ("Calming The Tempest", one Siren at a time). "Explosives Make My Heart Go BOOM!" (C++ on Turtle) is in `manual/046_balor.py`: the barrel, crate and box offer "Place the explosives" while that objective is open.
- Quest chains: "Into The Tortured Past" needs a lead-in quest from a Turtle zone that isn't ported, so that link is removed and the quest is available on its own.
- Left out: the castle gate (Turtle-only key lock) and two props with Turtle-only models.

**Stormwrought Ruins** (map 818), the 5-player dungeon under Stormwrought Castle (level 35+):
- Entrances: the front and back portals at the castle. Dungeon map, room names, loading screen and minimap are included.
- 564 creatures; the 12 bosses (Dagar, Oronok, Duke Balor IV, Tidebane, Stormsong, Theodorus, Halthas, Eldermaw, Mycellakos, Drazare, Ighal'for and Mergothid) are re-scripted as SmartAI from Turtle's C++, including Ighal'for's channel at the Bloodstone with imp waves and Mergothid's release. The four Chamber Levers open the secret portcullis.
- Turtle's custom boss spells use the closest 3.3.5 spells (listed in `docs/zones/047_stormwrought_ruins.md`); Turtle's voice lines are shown as text without sound.
- The two Stormwrought Castle Gates (opened with the Key to Stormwrought Castle) are left out, so those passages are open. A new key lock would need a row in the client's Lock.dbc, which isn't in the extracted client data.
- "Artifact of the Dark Lady" (from the Broken Bloodstone Pendant drop) is included and is turned in to Lady Sylvanas Windrunner. "All That Is Left" (Etched Toy Sword) is left out because its turn-in NPC lives in a Turtle zone that isn't ported.
- "Crystal Clear Impression" (bring a Stormwrought Crystal to Grukson Slatebeard at Slatebeard's Forge in Grim Reaches) is included now that Grim Reaches is built.

**Northwind** (zone 5581), Turtle's forest north of Stormwind, in its Turtle spot between Stormwind, Dun Morogh and Searing Gorge:
- 28 merged map tiles (see "Terrain modes"). The 3.3.5 spawns on those tiles keep their ground, and the Twilight cave in Searing Gorge and its entrance are untouched. Stormwind's harbor tile is merged too, so the HD texture patches' version of two harbor-side tiles is replaced by the standard 3.3.5 tile plus Turtle's chunks.
- 22 areas (Ambershire, Amberwood Keep, the Jousting Grounds, Crystal Falls and the rest), 228 NPC types (1538 spawns, including herbs, ore, critters and chests with their spawn pools), 47 quests, 629 objects, buildings, minimap and world map with subzone overlays, sky/fog lighting.
- Ambershire inn (rest area), Alliance and Horde graveyards, and the Ambershire flight master with Turtle's paths to Stormwind and Thorium Point.
- Turtle's C++ (`northwind.cpp`) is in `manual/048_northwind.py`: the Dark Iron Gunpowder Kegs ("Darker than Iron" and, unlike on Turtle, also the Horde's "Vile Dwarven Pigs") and Duke Sherwood's jousting show every 90 minutes, with Turtle's timing and texts. Gossip-script quests (School Assistance, Empty Houses, Shadow's Vision and others) are converted by the build. Quest 41768's turn-in, Katrana Prestor, isn't in 3.3.5's Stormwind, so King Varian takes it.
- Stand-ins: the armoured tournament horses use Argent Tournament warhorses, ducks are chickens, the fox and the Cheese Wizard are cats; Turtle's zone music becomes Elwynn's. A barn, a leaf pile, a tub and a pet rock use 3.3.5 models.
- Left out: two quests Turtle never finished ("Far From Home" has no quest giver spawned, "After All This Time" no turn-in object), a piano prop (no 3.3.5 model), three Survival gathering nodes, and the rental horses' C++ (the horses stand there as props).

**Grim Reaches** (zone 5602), Turtle's dwarven highlands east of Loch Modan and the Wetlands, raised out of what is open sea in 3.3.5:
- 28 merged map tiles. Almost all of the zone's ground was sea in 3.3.5; where it meets the Wetlands and Loch Modan only the slopes that join them come from Turtle, and every 3.3.5 NPC and object on those tiles keeps its ground.
- 20 areas (Dun Kithas, Shatterblade Post, the Grim Hollow, Sal'Galaz Mines, Zarm'geth Stronghold, the Ruins of Grim Batol and the rest), 126 NPC types (1394 spawns), 82 quests, 520 objects, Turtle's buildings (Dun Kithas's hall and ramparts, dwarven towers and walls, Grim Batol's outer city and a crypt), minimap and world map with subzone overlays, sky/fog lighting.
- Inns at Dun Kithas and Shatterblade Point, two graveyards, and flight masters: Dun Kithas ⇄ Thelsamar (Alliance), Shatterblade Post ⇄ Hammerfall (Horde).
- Two Ironforge NPCs the zone's quests need are added: Lord Nazgrim Redbrand ("Ore Must Flow") and Tarwegg Dustbrow ("Damaged Relic Mechanism"). "I Am Become Death..." is given by 3.3.5's Oglethorpe Obnoticus in Booty Bay.
- "The Ritual of Uth'okk" (a Turtle quest script) is in `manual/049_grim_reaches.py`: Far Seer Mothang performs the ritual when the quest is accepted. "Expelling Evil" (summoning the Flame of Dagnoth's spirit) and "The Skardyn" (listening to Sarthyss) are converted by the build.
- Stand-ins: Thromrar Darkflame (a Turtle-made Skardyn) uses a Dark Iron look and has no special abilities, since his C++ isn't in either source folder; the Banner of Baggoth uses a dwarven banner; the zone music is the Wetlands'.
- Left out: "Honoring Old Alliances" (starts at Turtle's Lor'themar in Quel'Thalas), Tarwegg's two quests for other places (Uldaman, Windhorn Canyon), Turtle's Survival trees, and the Grim Batol / Dragonmaw Retreat dungeon entrances (separate dungeons, not ported yet).

**Gilneas** (zone 5179), Turtle's kingdom south of Silverpine, behind the Greymane Wall (land 3.3.5 has but nobody can reach):
- 25 merged map tiles. Turtle's ground is taken where Turtle marks it Gilneas and where its reshaped ground touches the zone; Silverpine and the coast around it stay 3.3.5. Every Gilneas spawn stands on ground identical to Turtle's (1,654 checked), and of the 165 3.3.5 spawns on these tiles only one Reef Frenzy fish off the coast has new seabed under it.
- 28 areas (Gilneas City, Ravenshire, Ravenwood Keep, Stillward Church, the Dryrock Pit and Mine, Greymane's Watch, Freyshear Keep and the rest), 148 NPC types (1,181 spawns), 96 quests, 475 objects, Turtle's Gilneas buildings and keep walls, minimap and world map with 22 subzone overlays, sky/fog lighting, Turtle's 60 % rain.
- Shademore Tavern (inn), the Gilneas graveyard, flight masters at Ravenshire and Stillward Church.
- Quest NPCs outside the zone are added: Dark Ranger Anya (Undercity), Corporal Danmere and Dockmaster Lorman (Theramore), Larodar Wildwhisper (Thalanaar, Feralas, for the Lurn Five-Pelts chain). (Builds before 2026-10-07 put the three Kalimdor ones on the Eastern Kingdoms map; fixed.)
- Turtle's quest scripts are in `manual/050_gilneas.py`: Parnabus's binding ritual, the necklace on Franklin Blackheart's grave, Lord Darius Ravenwood's debrief, Willow at Aliattan's Campfire, Greta Longpike's passphrases, and the hand-in scenes of Mordren, Ravenwood and Orvan Darkeye.
- Stand-ins: Turtle's Gilneans use 3.3.5 human looks, its worgen the 3.3.5 worgen, the worgen casters a black worgen, Baron Perenolde an undead, the Widow of the Woods a Northrend geist, ravens an owl; Holy Strike, Swipe and Enrage use 3.3.5 NPC versions. Two bedroll props (Cataclysm models) are left out.

**Gillijim's Isle** (zone 408), Turtle's jungle island south-west of Stranglethorn, where 3.3.5 has only deep open sea:
- 25 island tiles merged with the 3.3.5 sea, 6 of them new to the 3.3.5 continent (added to `Azeroth.wdt`). Turtle's sea bed around the island comes along, so the shallows do not end in a cliff; where the island meets Lapidis Isle (another Turtle zone, not ported) the 3.3.5 sea floor is raised to the island's edge. Every island spawn stands on ground identical to Turtle's (1,045 checked); no 3.3.5 spawn or object stands on these tiles.
- 18 subzones (Maul'ogg Refuge and Post, Zul'Razar and its ruins, the Jade Mine, Kalkor Point, Kazon Island, Distillery Island, Faelon's Folly, Deeptide Sanctum and the rest), 87 NPC types (737 spawns, with herbs, ore and chests), 27 quests, 309 objects, minimap and world map with subzone overlays. The island uses only original game buildings and props.
- Maul'ogg Refuge inn, the island graveyard, and the Maul'Ogg Refuge flight master (Horde, to Booty Bay, as on Turtle).
- Turtle's quest scripts are in `manual/052_gillijims_isle.py`: Lord Cruk'Zogg ("The Maul'ogg Crisis I" and drinking the potion in IX), Insom'ni's potion ritual (VIII) and his Lapidis Isle scenes (his tale, the key attunement, the walk to the centre of Kazon Island that calls up Fearoth), 'Moonshine' Marty's recipe, the Mournful Apparition crate, Blazno Blastpipe's hand-in scene, Captain Saltbeard's line.
- "The Maul'ogg Crisis" runs across the world as on Turtle: Seer Bol'ukk on Lapidis Isle (III), Pethax Blackhorn in Felwood (V, added by Lapidis Isle), Turtle's Gorilla Ligament drop on the Un'Goro gorillas (VI) and the Atal'ai Chest in the Sunken Temple (VII) are added.
- Stand-ins: Aquitus uses the green water elemental (Turtle's poison-elemental model is not in 3.3.5); one ritual visual spell is left out.
- Garfield Sparkblast's Bloodsail chain, whose middle part is on this island, is built with Stranglethorn Vale (below).
- Left out: Turtle's zone music. (The Timbermaw Hold quests Insom'ni gives came in version 2h.)

**Lapidis Isle** (zone 409, 3.3.5's "Island of Doctor Lapidis"), Turtle's island north of Gillijim's Isle:
- Merged the same way as Gillijim's Isle; the six tiles the two islands share are merged on top of Gillijim's, so the cliffs where Gillijim's shallows met the 3.3.5 deep sea are gone. Every Lapidis spawn stands on ground identical to Turtle's (1,517 checked); the 28 3.3.5 spawns on these tiles keep their ground.
- 10 subzones (Caelan's Rest, the Tower of Lapidis, Zul'Hazu, Hazzuri Glade, Gor'dosh Heights, Bright Coast, the Wallowing Coast, Crown Island, the Rock, Shank's Reef), 109 NPC types (785 spawns), all 37 quests, 734 objects, Turtle's inn and lumber mill buildings, minimap and world map with subzone overlays.
- Caelan's Rest inn, the island graveyard, and the Caelan's Rest flight master (Alliance, to Booty Bay, as on Turtle).
- Turtle's quest scripts are in `manual/053_lapidis_isle.py`: Arnold Boran's letters and his brothers Samual (Southshore, added) and Karl (Menethil Harbor: the 3.3.5 NPC gets a gossip menu, restored by the rollback), Chef Jenkel's salt (and his cooking-trainer menu), Seer Bol'ukk's tale, Archmage Ansirem Runeweaver's spell for "The Tower of Lapidis IV" (3.3.5 NPC, Dalaran), Colonel Hardinus's cheer, the Arch Hydromancer's and Captain Ironhoof's lines. Hargul the Hardy's islet north of the island and Pethax Blackhorn in Felwood are added.
- Turtle's quest drops on 3.3.5 creatures are added as quest-only loot (the rollback removes exactly those rows): Pristine Thunderhead Horn (Azshara hippogryphs), Pure Volcanic Ember (Un'Goro fire elementals), Pure Aqua Orb (Sea Elementals), Jadefire Felhorn (Felwood satyrs).
- Left out: the Magically Sealed Door of the Tower (a Turtle-only key lock; the tower is open, the Lapidis Tower Key from "The Tower of Lapidis X" is not needed), two Boralus banner props (no 3.3.5 model), Turtle's zone music. Fearoth fights as a plain elite (Turtle's C++ for him is not ported).

**Tel'Abim** (zone 5121, new), Turtle's island east of Tanaris in Kalimdor, the first Kalimdor zone:
- Merged the same way as Gillijim's Isle: 3.3.5 has open sea there, and 18 of the island's tiles do not exist in 3.3.5 at all (added to `Kalimdor.wdt`, built on a moved 3.3.5 sea tile). The Lost Rigger Cove coast of Tanaris (tiles x 42) is not touched. Every island spawn stands on ground identical to Turtle's (1,079 checked); no tile edge around the island cracks.
- 8 subzones (The Shallow Strand, Tel Co. Basecamp, Bixxle's Storehouse, Highvale Rise, The Derelict Camp, Tazzo's Shack, The Jagged Isles, The Washing Shore), 61 NPC types (587 spawns), 40 quests, 496 objects, Turtle's goblin and Utari buildings, minimap and world map with subzone overlays.
- The Tel Co. Basecamp inn, the island graveyard, and the Tel Co. Basecamp flight master (both factions, to Gadgetzan, as on Turtle).
- Turtle's quest scripts are in `manual/054_tel_abim.py`: Leezza Fraxtoggle's tale ("Gargantuan Information!"), Nibu ("The Missing Friend!"), Gelwig Darkbrow's plans at Steamwheedle Port (added, with his Tanaris quests left out), Tazzo Gearfire growing the Gargantuan Banana ("The Final Test") and the hand-in lines of Tazzo, Bixxle Screwfuse, Pumpworker Zalwan, Wazlon Headiron and Sneel Fizzwack.
- Bixxle Screwfuse's chain runs as on Turtle: Jabbey in Steamwheedle Port (3.3.5 NPC) gives "Operation Help Jabbey" (Darneg Darkbeard is added in Blackrock Depths), and "The Dark Iron Desecrator" needs the Magma Condensor Crate (Blackrock Depths) and the Intricate Arcanite Barrels (Lower Blackrock Spire), both added. Turtle's quest drops on 3.3.5 creatures are added as quest-only loot: Blighted Essence (Blighted Horrors, Eastern Plaguelands), Molten Fragment (Molten Destroyers, Molten Core), Frostwoven Chillwind Horn (Chillwind Chimaeras, Winterspring).
- Turtle's monkeys (the Peach King, Highvale Chimpanzees and Monkeys, Ebu, Simbu, Nibu) use the small 3.3.5 gorilla: Turtle's monkey model does not exist in 3.3.5.
- Fixed 2026-10-07: Sneel Fizzwack and the Dark Spirit of Loresh are no longer trainers (Turtle only lists their pets' spells). Left out: Pumpworker Zalwan's two Moonwhisper Coast quests (another Turtle zone), two unfinished Turtle quests ("Translating The Unknown", "A Mossy Mystery") and the Mosscovered Chest, the Tropical Wood Trees (Turtle's Survival gathering), one bedroll prop (no 3.3.5 model), Turtle's zone music. Tel'Abim is not on the Kalimdor continent hover map (the hand-made world-map patch has no Kalimdor work yet).

**Mount Hyjal** (zone 616, 3.3.5's unused "Hyjal" area), Turtle's Hyjal north of Felwood, Ashenvale's edge and west of Winterspring:
- Merged like Northwind and Grim Reaches: Turtle's Hyjal chunks on Kalimdor tiles 34-39 x 21-24 replace 3.3.5's empty Hyjal, plus Turtle's reshaped ground only where it touches the zone; Felwood, Winterspring and Ashenvale stay 3.3.5. Every Hyjal spawn stands on ground identical to Turtle's (1,226 checked); the 15 3.3.5 spawns on these tiles keep their ground; no tile edge cracks.
- 12 subzones (Nordanaar, Nordrassil Glade, Barkskin Plateau and Village, Bleakhollow Crater, Circle of Power, The Ruins of Telennas, Zul'Hatha, Darkhollow Pass, The Emerald Gateway, Darkroot Cave, Barkskin Hold), 93 NPC types (750 spawns), 66 quests, 481 objects, Turtle's furbolg caves, troll ruins and Malorne shrine, minimap and world map with subzone overlays, room names in Darkroot Cave and Barkskin Hold.
- The Nordanaar inn, two graveyards, and the Nordanaar flight master (both factions, to Everlook in Winterspring, as on Turtle).
- Turtle's quest scripts are in `manual/055_mount_hyjal.py`: Ralathius's "Into the Dream V" ritual (three Nightmare Apparitions, then Ysera, Ursoc and Goldrinn) and his Ysera scene for "Into the Dream VI", Itharius handing over the Into the Dream IV items (3.3.5 NPC, Swamp of Sorrows), Loremaster Taerlon's book, Buthok Cloudhorn's runestone ritual, the Dissipating Spectre, Arch Druid Dreamwind's line, and the Runestones of Nordrassil and Cenarius that carry you between them after "The Runestone Scepter".
- Turtle NPCs just outside the zone that its quests need are added: Everwyl Moonseeker, Enthelar Valebranch, Shadowhunter Trak'nal and Kiri Starstalker (Winterspring), Canos Clearwood (Eastern Kingdoms). Niremius Darkwind and Zafan stand in Felwood and come with its file (`024`). Turtle's quest drops on 3.3.5 creatures in Kalimdor, Dire Maul, the Sunken Temple and the Eastern Plaguelands are added as loot rows (the rollback removes them).
- Stand-in models: the Vilemusk satyrs use the male satyr (Turtle's female satyr is not in 3.3.5), the new furbolg chiefs and envoys 3.3.5 furbolgs of their tribe, Kiri Starstalker a Moonglade Warden.
- Left out: the Scythe of the Goddess chain (it starts in Duskwood and runs through Darnassus, Thunder Bluff and Gilneas: a piece of its own), the Emerald Sanctum (Turtle raid) and its four quests, the Bright Dream Shard exchanges that reward Turtle-only recipes, patterns, sigils, a companion or an illusion (26 quests: they can only teach Turtle-only spells), the Fourth Feather of Medivh (Karazhan chain), the Star/Dead Wood Trees (Survival), Turtle's zone music. Hyjal is not on the Kalimdor continent hover map (patch-z has no Kalimdor work).

**Wetlands** (zone 11, a 3.3.5 zone Turtle reworked): the 3.3.5 Wetlands, its NPCs and quests stay as they are; Turtle's additions are merged in:
- Terrain: only the Wetlands chunks Turtle reshaped or gave one of its new subzones are taken from Turtle (Hawk's Vigil, Dun Agrath, the Ruins of Grim Batol and the Dragonmaw Retreat entrance, the reshaped mountains around Grim Batol); the rest of the zone keeps its 3.3.5 ground. Turtle's Dun Morogh slopes under Dun Agrath (with its Ironforge Airfields) come along so the ground meets without steps. 3.3.5's Grim Batol entrance building is replaced by Turtle's. All 611 Turtle spawns stand on ground identical to Turtle's; of the 1,640 3.3.5 spawns on these tiles, five whose ground Turtle changed (two herbs and three creatures) are moved to the new ground (the rollback restores them); no tile-edge cracks.
- Four new subzones: Hawk's Vigil and Dun Agrath (written as area ids 6100 and 6101: 3.3.5 uses Turtle's ids 4018/4019 for Northrend areas), Ruins of Grim Batol, Dragonmaw Retreat. 142 NPC types (326 spawns), 38 quests (the Hawk's Vigil investigation, the Dun Agrath chains, Bert Mano's dream chain, the League quests), 319 objects (furniture and critters of Turtle's new villages included), the Dun Agrath inn keeper with 3.3.5's innkeeper menu, the Dun Agrath flight master (Alliance, to Menethil Harbor).
- Turtle's quest scripts are in `manual/056_wetlands.py`: Bert Mano (his wife's evidence; the Felbound Pendant calls Hedania), Barthos Thundercrank building the Oscilation Inhibited Disk, Harlus Ashbuckle (Martin Corinth) attacking when sentenced. Links of the chains filed elsewhere are included: "Sweet Dreams are Made of This" (Stormwind; Lesser Felguards in Ashenvale drop its item), "The Stockade Search" (a crate in the Stormwind Stockade), "Investigating Corinth" and "Uncovering Evidence" (Thelsamar). Turtle's quest drops on 3.3.5 creatures (stalkers, razormaws, oozes, raptors) are added as loot rows. Rann Blackbeard and Orion Coalborn at the Airfields are spawned for "The Pie Delivery" and "Tinkering Away".
- Left out: Turtle's level-60 Vladeus Springriver chain ("Thandol Span" and its Scarlet attack on the bridge), the horse rental, Gowlfang's, Bogpaw Truthsay's and Okul's quests (those NPCs only appear through Dragonmaw Retreat's boss scripts, which are not in either Turtle source tree), seasonal-event decorations, the Survival trees, and the path from Dun Agrath to the Airfields flight point (another Turtle zone). The world map stays 3.3.5's (Turtle's redrawn Wetlands art is not shipped: the hand-made world-map patch overrides the overlay table).

**Dragonmaw Retreat** (map 816), Turtle's 5-player dungeon under Grim Batol (level 25+):
- Entrances in the Wetlands (Grim Batol) and in Grim Reaches, with the two exits inside; dungeon map, room names, loading screen, the Wetlands Crossroads graveyard for releasing.
- 34 NPC types (463 spawns), 296 objects, 7 quests ("The Redbrand Lie" with the Redbrand Tablet and Torwyn Redbrand in Ironforge, "Pedestal of Unity", and the Wetlands quests about the retreat). "The Ancient Wildhammer Tome" in Grim Reaches can now be started: its tome lies in this dungeon.
- The five bosses (Gowlfang, Bogpaw Truthsay, Halgan Redbrand, Searistrasz, Zuluhed the Whacked) fight and speak as in Turtle's scripts. Many Dragonmaw orcs use stand-in models (list in `docs/zones/057_dragonmaw_retreat.md`).
- The Lower Reserve Gate opens with the key of the quest "Pedestal of Unity". The back exit gate opens when Zuluhed the Whacked dies.
- Left out: the Survival trees.

**Stranglethorn Vale** (zone 33, a 3.3.5 zone Turtle reworked lightly): the 3.3.5 Stranglethorn, its NPCs and quests stay as they are; Turtle's additions are merged in:
- Terrain: Turtle's new pirate camp, Bloodsail Retreat, on the south coast east of Booty Bay (26 chunks of tiles 32_59 and 33_59, seams within 0.05 yd, no cracks). The rest of the zone keeps its 3.3.5 ground. Three 3.3.5 Skymane Gorillas that stood where the camp is are removed, as on Turtle (the rollback restores them); the other 63 3.3.5 spawns on those tiles keep their ground. The minimap keeps the 3.3.5 picture (too few chunks changed).
- 47 NPC types (43 spawns, credit dummies included), 51 quests, 356 objects (the camp's furniture, crates and kegs, the Crystalvein ore inside Crystalvein Mine, Bloodsail supply crates, bananas). Two more quests of these chains are filed with their own zones: "Taking over Faldir's Cove" (Arathi, `001`) and "Legend of Dawnstone" (Gilneas, `006`).
- Garfield Sparkblast's pirate chain (16 quests: Booty Bay -> Faldir's Cove in Arathi -> Gillijim's Isle -> Bloodsail Retreat). Turtle sets reputation directly in C++; here the quests reward it, and both quests open with a warning: "Red Flag over the Sea" gives +6,500 Bloodsail Buccaneers (a character who never killed pirates lands exactly at Neutral, so the camp's pirates stop attacking), "Making a Statement" takes 50,000 Booty Bay reputation, and 3.3.5 passes half of that to Gadgetzan, Everlook and Ratchet: their goblins and guards turn hostile.
- The camp's quests (The Bet, Smuggling Ale - Barkeep Morag in Orgrimmar sells its jug, Another Day of Labor, Charming a Charmer, We Must Have Rum and the four "To Rum it All" turn-ins, Sark's Grudge, Naming the Vessel), Vil'do One-Tusk's chain to Feralas (Fazgel Mechaflame, Lyvdia Dawnbird, Arcanist Sovatir), the Bloodsail Compound I-V and the Venture Co. camp's quests ('Wincing' Willy, Falgig Wazzlewrench, Raga Darkeye; Jabbey in Tanaris), 'Slip's chain (Yig Oilfuse in the Barrens, Wally Wisecrack in Hillsbrad), Vess (High Explorer Magellas, Ironforge), Morgan the Storm and "The Iron Patch" (Baron Revilgaz), Crystalvein Mine Cleanup, South Seas Delicacy, Cartel Gold Donations, Dry Hiding.
- Turtle's quest scripts are in `manual/058_stranglethorn_vale.py`: Garfield's gossip (the reputation step, the toast, naming the ship), Morgan the Storm and Fazgel Mechaflame turning on the player, the Blast Powder Kegs and the Huge Keg of Rum, Baron Revilgaz receiving the Jolly Roger, Vil'do, Lyvdia Dawnbird handing over the statue and notes, Arcanist Sovatir. Turtle's quest drops on 3.3.5 creatures (naga, gorillas, scorpids, Ironpatch) are added as loot rows.
- Stand-ins: the camp's pirates use 3.3.5 pirate models (Turtle's own are not in 3.3.5; list in `docs/zones/058_stranglethorn_vale.md`), the Shadowhorn Stag the 3.3.5 stag. Kin'Tozo fights as a plain elite (his C++ is not in either source tree). Gold-Tooth Gary only talks (his dice game is Turtle C++).
- Left out: the Blood Ring at the Gurubashi Arena (Turtle's arena system: its vendors, quests and spectators), the Shellcoin scene in Booty Bay (Marlos Catos and the investors), the rented riding wolves at Grom'gol, the Survival trainer and "To Survive in the Jungle", the Survival trees, Shalgrig Pipeshack's chain to Turtle's Sparkwater Port (new land in Durotar, not ported; his "Dry Hiding" is in), "To Build a Pounder" (its chain runs elsewhere), three objects with Turtle-only models (bedrolls, a feast table), seasonal decorations.

**Azshara** (zone 16, a 3.3.5 zone Turtle reworked): the 3.3.5 Azshara, its NPCs and quests stay as they are; Turtle's additions are merged in:
- Terrain: Turtle's two new camps, Flaxwhisker Front (gnomes, on the south coast by the Gadgetsprings) and Bloodfist Point (orcs, in the north-east by Legash Encampment): 38 chunks of tiles 42_27 and 43_22, seams within 0.5 yd, no cracks. One 3.3.5 Coralshell Lurker whose sea floor Turtle raised is moved onto it (the rollback restores it); the other 87 3.3.5 spawns on those tiles keep their ground. The rest of Azshara keeps its 3.3.5 ground.
- 50 NPC types (48 spawns, credit dummies included), 61 quests, 348 objects (the camps, the Macrochelys camp on Forlorn Ridge, Eldarath Ley-Shards, the Way-Stones of Eldarath and Dorath, the Spitelash Shrines). Quest chains: the Flaxwhisker gnomes (to Magus Bromley and Tinkmaster Overspark in Gnomeregan), the Gadgetsprings' Azure Scale and Gyronautical Compass, the Rethress naga (Tide Mistress Rashal), Magus Bromley and Archmage Ansirem's dampening chain, the Keepers of Eldarath (Keeper Iselus, Keeper Laena, the ley lines), Bloodfist Point (Dag'grak, Katokar Bladewind, Yharg'osh's ritual and the dragons of Lake Mennar up to Arch Druid Hamuul Runetotem, Nulda's supplies), Archmage Xylem's leyline investigation (Tharessa, the Resonating Pedestal), Akh Z'ador ("Learn Of My Past", the two "Rift Fatigue" quests and "The Riftwalker's Cane"; they follow Sanv K'la's chain in the Swamp of Sorrows, `020`).
- Turtle's quest scripts are in `manual/059_azshara.py`: Analyzor 53G, Tharessa turning on the player; Fendo Wobblefizz building the gear; Keeper Iselus's staff ritual; the Way-Stones teleporting a player who carries the Staff of Eldara; the Ashan Stone; Katokar's and Iselus's answers; Yharg'osh's ritual (he walks to the cliff, calls the winds and kneels); the Lake Mennar shore; the Resonating Pedestal; Magus Bromley's words; Akh Z'ador's story (offered while "Learn Of My Past" is in progress; it completes the quest). Turtle's quest drops on 3.3.5 creatures (Mistwing Rogues, the blue dragonflight, Coralshell Lurkers, the Legashi satyrs, Immol'thar, Jaedenar demons, Mosshoof stags, Thunderhead hippogryphs, Blood Elf surveyors, Jammal'an, Spitelash Sirens, the coast's makrura) are added as loot rows.
- Stand-ins: Turtle's Dispelling Scroll is a Turtle-only spell whose handler is not in the source: the Spitelash Shrines take the scroll instead ("Interfering Naga"). Several naga, Tharessa, Akh Z'ador and Dag'grak Bloodfist use stand-in models (list in `docs/zones/059_azshara.md`). Tarangos fights as a plain elite (his C++ is not in either source tree).
- Left out: Timbermaw Hold (Turtle's 20-player raid, map 819; added in version 2h) and the Azshara edge of Winterspring's furbolg village (Grathnol's Sapta quests; Turtle reshaped that ground for the village and the raid's approach), Moonwhisper Coast (Turtle's new zone north of Azshara, not ported), the Sparkwater Port chain (Gazztoggle Krewpipe, Frix Tallycog: it starts in Turtle's new Durotar land), Akh Z'ador's quests to Kas'tal in the Blasted Lands, "Rite of Resurrection" (started by an item), "Altar of an Ancient Evil" and "A Hidden Compartment" (their items have no source in Turtle's database), the Survival trees, the training dummies, seasonal decorations.

**Stormwind City** (zone 1519, a 3.3.5 city Turtle changed lightly): Turtle's Stormwind and harbor are the same WotLK buildings 3.3.5 has; the 3.3.5 city, its NPCs and quests stay as they are; Turtle's additions are merged in:
- Terrain: Davenburg, Turtle's small Kul Tiras settlement in the harbor's north-east shipyard (its town hall, two farmhouses and shipwrecks: 12 chunks of tile 29_47, area id only, ground within 0.5 yd; one city chunk of 30_47 sits under the city's buildings). 3.3.5's icebreaker hulls and gryphon hangar stay. The 461 3.3.5 spawns on those tiles keep their ground; no cracks.
- 96 NPC types (129 spawns, credit dummies included), 12 quests, 617 objects: the Kul Tiras embassy at Davenburg (Vice Admiral Renhoff, Emissary Valorcall, the sailors and marines; "Controlling Sailors", "A Sailor's Love" / "Charys' Response" with 3.3.5's Charys Yserian, "Embassy Blues"), the Thalassian Alliance and high elf refugees (Illyanah Dawnstar's embassy with its inn, trainers and vendors; Applebough's "Apple a Day"), the harbor's dock workers, Maison Serendipity (clothing vendors), the Gadgetzan Times newspapers, Koli Steamheart and Pepin Ainsworth's Vault quests (below), Lord Ivar Pyrewood ("Legacy of Perenolde": its dossier drops from Overlord Grigor in Gilneas, so the quest is filed with Gilneas, `006`), Operative Simmons and Steelwing, and Brother Kristoff's "To Sorrowguard Keep" (the lead-in to the Swamp of Sorrows' keep).
- Turtle's quest scripts are in `manual/060_stormwind_city.py`: Sailors Hylreth and Brewen answering, Sailor Pardol picking a fight and yielding at half health, Iluria Nightwhisper's Healing Balm, Applebough's and Koli Steamheart's words. Steelwing flies to the SI:7 Outpost on Balor: Turtle's scripted flight path is ported with a start node of its own (432, no flight master, so no flight-master route ever uses it).
- Class trainers (the harbor's hunter trainers, the high elf priest, mage and hunter trainers) teach 3.3.5's own trainer list for their class (Turtle's lists stop at the vanilla ranks). The same now applies to Gilneas's hunter trainer (`006`).
- Left out: Turtle's systems: shop refunds (Baron Bobby), title masking (Bustus), the hair dyes, transmogrification (Felicia, Ophelia and "Fashion Demands Sacrifices"), the Shellcoin scene, the bounty board, the rented horses, the guild vault (Teller Plushner), companion pets (Tolif Valanor), Valiant's tabard and armored warhorse, the pet trainer (3.3.5 has no pet training), Turtle's own Jewelcrafting (the Fencer family), the fountain's collectible coins, the jukebox, gardening, the Survival tent, Turtle's barber chairs (3.3.5 has its own barbershop there). Quests whose other end is Turtle content not ported: the Uncommon Journal, Thalassian Diplomacy (Ironforge), The Old Church of Westfall VII-IX, The Scales of War, Training the Beast, the Winter Veil chain, the Earlwake quests (Karazhan), the SI:7 / Scarlet chain. The high elf race quests (Turtle's race bit is the Blood Elf here). Six objects with Turtle-only models (Boralus banners, a Thalassian mailbox, a baby, a bedroll, a soccer ball), seasonal decorations.

**Stormwind Vault** (map 35, area 5087), Turtle's 5-player dungeon (level 58+) in the vault map Blizzard left unused:
- 3.3.5 has the same map (StormwindPrison) as an unused non-instance map: the module turns its Map row into a dungeon (the rollback brings the stock row back). Entrances: Turtle's three (two in the city's Dwarven District, one at Mirror Lake in Elwynn), the exit inside, the Elwynn graveyard for releasing, the generic dungeon loading screen (3.3.5's own) and Turtle's world-map drawing.
- 15 NPC types (137 spawns), 130 objects, "The Tome of Arcane Intricacies and Magical Phenomenon IX" (Mazen Mac'Nadir, Stormwind); Koli Steamheart's and Pepin Ainsworth's "Recovering Vault Shackles" and "Ending Arc'Tiras" (Alliance and Horde versions) are filed with Stormwind (`016`).
- The six bosses (Arc'tiras, Black Bride, Volkan Cruelblade, Tham'Grarr, Aszosh Grimflame, Damian) fight with their Turtle spell lists only: their C++ scripts are not in either Turtle source tree. Volkan Cruelblade and Arc'tiras use stand-in models; Soulless Husks have no 3.3.5 model (invisible placeholder). Turtle's vault music is left out (no 3.3.5 sound entries).

**Thousand Needles** (zone 400, a 3.3.5 zone Turtle changed lightly): the 3.3.5 zone, its NPCs and quests stay as they are; Turtle's additions are merged in:
- Terrain: 36 chunks of tiles 33_40, 35_41, 38_41 and 38_42 (seams within 1.2 yd, no cracks): Sagh's Refuge (the Windhorn tauren's camp in the west canyons), the Blackwind tauren camp around the entrance cave of Windhorn Canyon, and Torthon Stonemane's hut. The entrance cave (MooCave) has its origin just over the Dustwallow Marsh line, so its chunk is taken by name. The 368 3.3.5 spawns on those tiles keep their ground within 0.8 yd. The south-east tip of the Shimmering Flats is left as 3.3.5: Turtle raised it by up to 85 yd as part of its northern Tanaris rework (Sandmoon Village), for a Tanaris port.
- 43 NPC types (115 spawns), 6 quests, 221 objects: the Windhorn tauren (Malgan, Sagh, Brolan, Aganna, Ruhit; "The Need to Survive", "Relics of the Windhorn Tribe", "The Wrath of Malgan"), the Blackwind tauren at the canyon, Cairne Bloodhoof's Deathtotem chain (Cliffwatcher Longhorn, Rahauro: "Rumors of the Deathtotem", "Uncovering the Rumors", "Information for Cairne"; its last step is filed with Windhorn Canyon), the Thunderhorn Clan on Thunderhorn Peak (vendors, a spirit guide), the Mirage Raceway's race crews, spectators and drink vendors, and a small goblin camp on the Shimmering Flats (vendors, a fish merchant).
- Left out: Turtle's race at the Mirage Raceway (Dolores, the rocket cars and the four race quests: Turtle C++ and custom spells), the Riding Wyvern on Thunderhorn Peak (Turtle's free-flight rental), gardening, the Survival trees, three objects with Turtle-only models (a bedroll, beach buckets), seasonal decorations.

**Windhorn Canyon** (map 820, area 5641), Turtle's 5-player dungeon (level 26+) in a hidden canyon of Thousand Needles:
- Turtle's 9 map tiles and its canyon buildings, its loading screen and world-map drawing, room names, the entrance in the Blackwind cave and the exit inside, Turtle's Windhorn Canyon graveyard for releasing. Turtle's zone music id is 3.3.5's Pit of Saron music: Thousand Needles' music is used instead.
- 28 NPC types (278 spawns), 50 objects (the Windhorn Relics, chests, herbs and ore). "In Search of Tauren Relics" (Tarwegg, Grim Reaches) and "Destroy the Deathtotem" (Cairne Bloodhoof) are filed here; the Windhorn tauren's quests are in Thousand Needles (`018`).
- The bosses (Chieftain Shalk Blackwind, Bonespeaker Narlgom, Champion Rotag, Prophet Stormhoof, Pathun Duskhide, Ahgk'tos the Pure, Walgan Bloodcaller, Ambassador Vortalus, Grand Elder Skystrider, the Storm Guardian) fight with their Turtle spell lists only: their C++ scripts are not in either Turtle source tree, and their lines are missing from Turtle's database. Nine Turtle-only spells are dropped (Molten Blast, Earth Shield, Flame of Shalk, Pulverize, Blackwind Aura ...). Pathun Duskhide and the Deathtotem Behemoth have no 3.3.5 model (invisible placeholders); many Blackwind tauren use stand-in models.

**Swamp of Sorrows** (zone 8, a 3.3.5 zone Turtle changed lightly): the 3.3.5 zone, its NPCs and quests stay as they are; Turtle's additions are merged in:
- Terrain: Sorrowguard Keep (area 5075), Turtle's Alliance keep on the north-west hills by the Deadwind Pass border: 53 chunks of tile 36_51 (14 of them the Deadwind mountainside behind the keep, which Turtle reshaped across the border; they keep their 3.3.5 area) and 4 chunks of 38_50. Seams within 4.4 yd, no cracks. The 236 3.3.5 spawns on those tiles keep their ground, except one ore spot on the reshaped mountainside, which is moved down onto the new ground (the rollback restores it).
- 20 NPC types (21 spawns), 25 quests, 378 objects: the keep's garrison (reached from Stormwind with Brother Kristoff's "To Sorrowguard Keep", filed with Stormwind, `016`; Watch Sergeant Arthur, Watch Paladin Janathos, Sir Areyntall, Janet Hollowworth, Quartermaster Davin, 'Sly' Duncan and the vendors; "Biggs' Report to Sorrowguard", "Iron for Sorrowguard" and the sword delivery with Clarise Gnarltree in Duskwood, "The Murloc Menace", "Tales of the Past" and "The Forgotten Tome" with Archbishop Benedictus, "The Orb of Kaladus" in the Scarlet Monastery Library), Sanv K'la's draenei exiles by Magtoor ("The Sanv Charm", "Draenic Communication", "Finding Akh Z'ador", which leads on to Akh Z'ador's quests in Azshara), Turtle's new quests for 3.3.5 NPCs (Magtoor and Masat T'andr at the draenei camp; Thultash, Thultazor and Zun'dartha in Stonard), Sorrowclaw ("The Hunt for Sorrowclaw").
- `manual/064_swamp_of_sorrows.py`: the exiles' thanks when Magtoor rewards "Noboru the Cudgel"; Turtle's quest drops on 3.3.5 creatures (Noboru, crocolisks, Tangled Horrors, Marsh murlocs, Swamp Jaguars, Deathstrike Tarantulas, the green dragonflight, Kazkaz the Unholy) as quest-only loot rows. Sorrowguard's watchmen, Sanv K'la and Akh Z'ador use stand-in models.
- Left out: the cave under the south-east (3.3.5 fills it with its Nethergarde miners, who stay): Turtle's Boulderclaw tunnelers, Gorlush the Trampler and gem deposits in it belong to its Nethergarde rework and wait for a Blasted Lands port. The last quests of Kor'gan's "The Depths of Karazhan" chain (Turtle's Karazhan Crypt; added in version 2j), the two expedition camps in the south-east and their cultists (Grungi and Re'than: the middle of High Explorer Magellas's and Sage Truthseeker's level-60 Uldum chains, whose other steps are in Un'Goro, the Barrens and a scripted event at the Uldum pedestal; the camps' tents stay as scenery), Kas'tal's chain from the Blasted Lands (Akh Z'ador <Riftmaster>, "Fate Of The Harborage" and Sanv K'la's option for it), "The Collector" (Turtle's Jewelcrafting) and "Gratitude Of Kum'isha", "Homecoming" (Moonwhisper Coast), the Garrison Supply Caches (for a Blasted Lands quest), Swampwalker Krug (Survival trainer), the rented mounts, training dummies, the Survival trees, two bedrolls with Turtle-only models, seasonal decorations.

**Stonetalon Mountains** (zone 406, a 3.3.5 zone Turtle reworked): the 3.3.5 zone, its NPCs and quests stay as they are; Turtle's additions are merged in:
- Terrain: Turtle's new subzones on 27 tiles (seams within 0.5 yd, no cracks): Bael Hardul (the Explorer's League dwarves, with an inn and a gryphon master), Bramblethorn Pass (quilboar), Powder Town (goblins, with an inn), the Blacksand Oil Fields and the Venture Company Camp, Broken Cliff Mine, the Earthen Ring's camp by Sun Rock, and Amani'Alor (a Revantusk troll village on Turtle's new north-west coast, raised out of 3.3.5's Veiled Sea; the sea bed around it comes along). Turtle's reshaped edges of Desolace, the Barrens and the Zoram Strand next to these are taken too (they keep their 3.3.5 areas). Of the 1,316 3.3.5 spawns on those tiles, three stood under Turtle's raised ground and are moved up (a Raging Cliff Stormer, an Antlered Courser, a Wild Steelbloom; the rollback restores them).
- 118 NPC types (491 spawns), 51 quests, 566 objects; flight path Bael Hardul <-> Astranaar (node 431, Alliance), inns at Bael Hardul and Powder Town, a graveyard at Amani'Alor. Quest hubs: Bael Hardul (Grumnir Battlebeard, Mountaineer Truthforge, Lead Explorer Whitepeak, Maloran Oakbranch, Harlek Vaultshield's Sputtervalve gyrocopter, Prospector Flinthammer; "Dwarves of Bael Hardul" from Delgren the Purifier in Ashenvale), Powder Town (Senior Foreman Nazz Firecracker's shredder chain, Security Officer Mort Tozzlefume, Head Technician Klazfit, Gig Xevno), Gizzin Wildbucket's camp, Silmaron and Dalanas Swiftfeather (Blacksand, Broken Cliff Mine), Conservationist Yalus, the Earthen Ring (shaman quests from Farseer Greka and Shovu, Ohona Riverbend's Maraudon quest; three shaman trainers teaching 3.3.5's shaman list, vendors, a quartermaster), Amani'Alor (Mystic Guya'jin and Warleader Zol'majin, the Revantusk cloth donations, a quartermaster, a bear vendor, a stable master); Maggran Earthbinder at Sun Rock Retreat gets Turtle's "Pest Control".
- `manual/065_stonetalon_mountains.py`: Grumnir Battlebeard's story ("A Journey for Vengeance") and Faldan Moonshatter's ("Conflicting Questions"; Faldan stands by Astranaar as an extra spawn, and Scartusk, south of Astranaar, for "The Battlebeard Legacy"), the quest givers' words on reward, Turtle's quest drops on 3.3.5 creatures (Sandfury trolls of Zul'Farrak among them).
- Left out: "Blasting Stonetalon!" (starts in Turtle's Sparkwater Port), "Dreadful Worries" (ends in Turtle's Feralas), "The Means To Heal" (its drop comes from Turtle's Ashenvale frog game), Faldan's own Ashenvale quests, The Artificer (Turtle's Jewelcrafting), the Survival trainer and trees, the pet collector, Winter Veil's Father Bear, rented mounts, training dummies, seasonal decorations. The world map stays 3.3.5's: Turtle redrew Stonetalon larger, and Amani'Alor lies past the edge of the 3.3.5 drawing (world-map art is the patch-z work).

**Badlands** (zone 3, a 3.3.5 zone Turtle reworked): the 3.3.5 zone, its NPCs and quests stay as they are; Turtle's additions are merged in:
- Terrain: Turtle's new subzones on 12 tiles (seams within 4.8 yd, no cracks): the Ruins and Temple of Corthan (Turtle's ogre ruins, with a crypt under the temple), the Angor Digsite, the Ruins of Zeth, the Crystalline Oasis and Pinnacle, Redbrand's Digsite, Scalebane Ridge (the Shadowforge hunters' camp above Lethlor Ravine), and Turtle's reshaped mesa over Angor Fortress and Uldaman's entrance. The Stonesplinter edge of Loch Modan next to it is taken too (it keeps its 3.3.5 area). The Grim Reaches tiles shipped before are built on, not replaced. Of the 1,429 3.3.5 spawns on those tiles, the ones inside Angor Fortress and Uldaman's entrance stay indoors under both grounds; two that stood where Turtle built its camps are removed, as Turtle has it (a Scalding Whelp, an Enraged Rock Elemental), and three whelps on the raised slopes of Lethlor Ravine and a Wild Steelbloom spot are moved up (the rollback restores them all).
- 29 NPC types (130 spawns), 22 quests, 28 objects: the Forgotten Keeper's Corthan chain ("In Your Own Defense", "The Land of Kings", "The Curse of Zetharia", "The Last Corthan", then Marauder King Corthan's "A King's Plea" and "Undoing the Curse" against Zetharia), Surveyor Bronzehorn's "Digsite Deterioration" and "The Redbrand Archive" (to Torwyn Redbrand in Ironforge), Senator Broadbelt's "Angor Fortress" and "Captain Barlgruf", Asza's "Roses are Red, Dragons are Blue...", the Explorer's League camp (Noli: "Ms. Fix-it!" and "Pitch a Tent"; Prospector Brotalus: "Re-assembler!"), and Turtle's new quests for 3.3.5 NPCs: Warlord Goretooth and Lexlort in Kargath ("The Shadowforge Menace", "The Shadowforge Captain", "Scaling the Ridge", "Bane of Scalebane"), Lucien Tosselwrench ("A Heart of Stone"), Senator Barin Redstone in Ironforge ("Scalebane Ridge", "The Head of the Hunters") and Sir S. J. Erlgadin at Nesingwary's Expedition ("A Razor's Edge", started by a knife the Shadowforge Skinners drop).
- `manual/066_badlands.py`: the Gong of Corthan ("The Land of Kings": struck with the Mallet of Zeth, it calls up the echoes of Corthan and his lords, who speak; the gong rests while they are out) and the Forgotten Keeper's tale over six pages ("The Curse of Zetharia"); Turtle's quest drops on 3.3.5 creatures (Shadowforge dwarves, Stone Golems, buzzards and coyotes, Stonevault ogres); the spawn changes above. The new ogres, dwarves and Earthen use stand-in models.
- Left out: Karfang Hold and the Hateforge ground (Turtle gives them to the Burning Steppes), Merk Boltratch and Turtle's Orgrimmar - Kargath zeppelin (a new transport route), Thegren's and Jarkal Mossmeld's quests (Turtle's Jewelcrafting), "Glittering like Gold" (started by a Dusty Coin; it ends at Senator Ryedol, who is not in this build), rented mounts, a Turtle-only Survival tree, seasonal decorations.

**Feralas** (zone 357, a 3.3.5 zone Turtle reworked in its east): the 3.3.5 zone, its NPCs and quests stay as they are; Turtle's additions are merged in:
- Terrain: Turtle's new Thalanaar camp, Chimaera Roost Vale (area 5210, Turtle's elven ruins in the south-east) and the Feralkin Cave (area 5556, a mushroom cave north of the Lower Wilds), on 9 tiles (seams within 1.2 yd, no cracks); the ridge Turtle raised south of the vale is taken whole (it keeps its 3.3.5 area). Turtle's Mulgore work on the same tiles (Red Cloud Roost, Windswept Heights) waits for a Mulgore port. Of the 472 3.3.5 spawns on those tiles, two NPCs by Thalanaar's moonwell are moved down with Turtle's lowered ground (the rollback restores them).
- 34 NPC types (about 100 spawns), 19 quests, 301 objects: Thalanaar (Commander Anashya Starfall: "Woodpaw Disarray", "The Grimtotem Plot" against Marat Grimtotem, "The Word of the Archdruid" to Fandral Staghelm, and her two Thousand Needles quests filed with 018; Sentinel Glensha's "Provisions for Thalanaar"; Bethelon Wildwhisper's "Chimaeran Task"; Calaran Windseeker's "The Gnarled Bramblehide" in Razorfen Kraul, with Turtle's Bramblehides spawned there), Larodar Wildwhisper's chain (he came with Gilneas, `006`: "The Ruins of Isildien", and "Feralkin of Feralas" to Cenerron in the Feralkin Cave, whose "Essence of Zalmos" now has its giver; the Ancient Guardian in Durotar drops the essence), Velos Sharpstrike in Chimaera Roost Vale ("Cleansing the Roost", "Feeding the Younglings", "Harness of Chimaeran"), the orc shamans' "The Way of the Spiritwolf" I-V (from Kardris Dreamseeker in Orgrimmar to Margok Hatewind and the Ancient Wolf Spirit), Makya Hillmoon on the Isle of Dread ("Dreadful Worries" from Spirit Guide Tohnizte in Stonetalon, "Slithering Snakes"), Latronicus Moonspear's "Lady Janira", Grug'thok the Seer at the Ruins of Isildien (a plain elite: Turtle's boss script is not in the source), and two camps Turtle built for player guilds (the Twin Colossals camp with an innkeeper and vendors, the SQUAD camp in the south).
- `manual/067_feralas.py`: the Ancient Wolf Spirit (Spiritwolf III: the powder; IV: its tale, credit after 28 s; V: it fights and yields at 10 % health, crediting everyone it fought), Turtle's quest drops on 3.3.5 creatures (Longtooth wolves, Frayfeather hippogryphs, Lord Vyletongue in Maraudon, the Galak Messenger and Galak centaurs), the two Thalanaar NPCs above. The Spiritwolf V reward spell (Turtle's Feral Spirit) has no 3.3.5 equivalent outside the Enhancement talent and is left out.
- Left out: the rented flying mounts (Riding Gryphon, Beaky), Dinka Dinker (serves only the 'Traveler' guild), gardening spots, gem deposits (Turtle's Jewelcrafting), training dummies, two Survival trees, seasonal decorations. Fazgel Mechaflame, Lyvdia Dawnbird and the Highborne statues at the Ruins of Isildien came with Stranglethorn (`014`), Larodar with Gilneas: this zone does not spawn them twice.

**Felwood** (zone 361, a 3.3.5 zone Turtle changed lightly): the 3.3.5 zone, its NPCs and quests stay as they are; Turtle's additions are merged in:
- Terrain: Talonbranch Glade's new buildings (an outpost, a two-storey house, a moonwell, tents and a dock) and the Shrine of the Betrayer (area 5224, Turtle's subzone in Shatter Scar Vale where the blood elves gather) on 3 tiles (seams within 0.4 yd, no cracks); Hyjal's shipped tiles are built on, not replaced. Of the 194 3.3.5 spawns on the changed tiles, one herb spot on the hill Turtle lowered at Talonbranch is moved down onto it (the rollback restores it).
- 18 NPC types (37 spawns), 19 quests, 107 objects: Niremius Darkwind the demon hunter ("By Any Means Necessary" I-V, "To Hunt The Hunter" against Faladar Starsplinter; he and Zafan came with Hyjal's file before and are Felwood's now), the Blood Elf Loyalists at the Shrine of the Betrayer and Saloran Nightwell's "They Call Themselves Illidari", Taloras Gladewind's camp at Talonbranch Glade ("Unhallowed Branches", Vana Gracefall's "No Questions Asked", Malora Valeheart's trade goods), Torgen Blackscar and Apothecary Clarkson at Bloodvenom Post ("The Blood Elf Intrusion", "Tainted Ooze Samples"), Golhine the Hooded's two new quests ("In Foreign Hearts" with Tel'Abim's basilisks, "Bearing the Corruption"), and "The Felwood Conspiracy" (Sentinel Briariel at the Emerald Sanctuary, Yohan Wildwalker, Marlonias Shademoon, on to Shandris Feathermoon).
- `manual/068_felwood.py`: Niremius's ritual when "By Any Means Necessary V" is accepted (he channels, speaks twice and the quest completes after 25 s), his apology on "By Any Means Necessary III", Turtle's quest drops on 3.3.5 creatures (Jaedenar satyrs, Hazzas in the Sunken Temple, the Felwood oozes, Irontree treants, Ironbeak owls).
- Left out: gem deposits (Turtle's Jewelcrafting), two Survival trees, a seasonal decoration. The Shadeflayer trolls (Zul'Hatha) are Hyjal's and came with it.

**Ashenvale** (zone 331, a 3.3.5 zone Turtle changed lightly): the 3.3.5 zone, its NPCs and quests stay as they are; Turtle's additions are merged in:
- Terrain: Commander Starwind's night elf outpost at Forest Song (Turtle's two-storey house, guard tower and tents in place of two elven ruins; 3.3.5's draenei at Forest Song stay), the cave by Mystral Lake that leads into the Crescent Grove, and a tent west of the outpost, on 3 tiles (30 chunks; seams within 0.4 yd, no cracks). The 258 3.3.5 spawns on those tiles keep their ground within 0.6 yd (and a campfire at Forest Song still stands on Turtle's slightly raised ground).
- 52 NPC types (129 spawns), 47 quests, 552 objects: Forest Song's outpost (Commander Starwind and Brolthan Ironglade: "Patience is the Key" / "Pressure is the Key", "The Outrider", "The Mortal Strike", "Havoc on the Battlefield", "The Final Strike", on to Fandral Staghelm and Tyrande Whisperwind, "Kaldorei Relics", "Kaldorei Weaponry"; Delos Talonheart's "Hidden but not Gone", "The True Enemy", "The Fall in Demon Canyon"; Kerrulg's "A Foul Effigy", started by an effigy the Bleakheart Shadowstalkers drop; Alleana Moonfeather's hippogryph quests "Treats for Training", "Words of Wisdom" (with the four Kalimdor hippogryph masters) and "The Family Name" (Sharptalon)), Grol the Exile's furbolg quests ("The Rampant Groveweald", "The Unwise Elders", "Reduced to Madness"), the Evermoons ("Aggressive Wildlife", "Alpha Aggression", "Old Greypaw"), Hadanos Greenblade's "Saltspittle Raiders", Faldan Moonshatter's two quests (he came with Stonetalon), Kalanar Brightshine's "Kalanar's Mallet", Aelennia Starbloom's "The Moonshrine Ruins" (Blackfathom Deeps; Turtle's Moonshrine Blooms are spawned there), and the Horde's Warsong camp (Loruk and Taupo Foreststrider, Norvok Hawkspear, Commander Grushak, Farseer Grimeye and Witch Doctor Jin'Zil: twelve quests from "A Brother's Worried Mind" to "The Seeker's Demise").
- `manual/069_ashenvale.py`: Old Greypaw hears the player out and turns on them; Brolthan's and Starwind's tellings over five pages each (credit on the last); the hippogryph masters' extra option for "Words of Wisdom" (Teloren, Baritanas Skyriver, Vesprystus and Daelyshia, 3.3.5 NPCs: the option is added to their 3.3.5 menus, Daelyshia gets Teloren's menu - Turtle gave her the same one; the rollback removes it all); Sharptalon's words for "The Family Name"; the exploration trigger at the Barrow Den for "What We Know"; the quest givers' lines on reward (Daela cries for Old Greypaw); Turtle's quest drops on 3.3.5 creatures (Ghostpaw Runners, Saltspittle murlocs, the Bleakheart, Xavian and Felmusk satyrs, crawlers, Ashenvale bears, Giant Foreststriders, the Shadethicket ancients, Diathorus the Seeker and the Demon Fall Canyon demons). Kerrulg and Grol the Exile use stand-in furbolg models.
- Left out: the rented riding wolves, Zephyra (Turtle's flying-mount service), Lord Rygel and the Lake Toads (Turtle's frog-hopping game), Winter Veil's Father Bear, two invisible quest triggers (one for 3.3.5's Kerlonian escort, which AzerothCore scripts itself, one for a deprecated quest), two Survival trees, seasonal decorations. Three objects with Turtle-only models (a druid stone, two bedrolls) stay invisible.

**Crescent Grove** (map 802, areas 5077 and 5078 Vilethorn Scar), Turtle's 5-player dungeon (level 32+) under Ashenvale:
- Turtle's 17 map tiles, its loading screen, a world-map entry, the entrance in the cave by Mystral Lake and the two exits inside, the Astranaar graveyard for releasing.
- 31 NPC types (459 spawns), 14 objects (Kalanar's Strongbox, herbs). "The Crescent Grove" (Denatharion, Darnassus) and "Rooting Out Evil" (Loruk Foreststrider, Ashenvale) are filed here; Grol the Exile's and Loruk's other Grove quests are in Ashenvale (`025`).
- The bosses (Grovetender Engryss, Keeper Ranathos, High Priestess A'lathea, Fenektis the Deceiver, Master Raxxieth) fight with their Turtle spell lists (Engryss, Ranathos and Raxxieth also speak at 50 % health); Turtle has no C++ for them. Elder 'One Eye', Elder Blackmaw, Grovetender Engryss and the Blacktalon satyr women use stand-in models. Faerie Fire (rank 4, not in 3.3.5) is replaced by 3.3.5's Faerie Fire.

**Dustwallow Marsh** (zone 15, a 3.3.5 zone Turtle changed lightly): the 3.3.5 zone, its NPCs and quests stay as they are; Turtle's additions are merged in where they do not collide with 3.3.5's own (the project's rule: where Turtle's version would break or overlap 3.3.5 content, 3.3.5 stays and Turtle's part is left out):
- Terrain: Westhaven Hollow (area 5114), Turtle's ruined human village on new land raised out of the bay in the south-east (a chapel, farmhouses, a two-storey house, footbridges, a dock), on 5 tiles (seams within 0.5 yd, no cracks). Two 3.3.5 Muckshell crabs that stood in that bay are removed, as on Turtle (the rollback restores them).
- 39 NPC types (128 spawns), 58 quests, 85 objects: Theramore (Colonel Breen's "Reports of Dustwallow" with Captain Wallace Cross and Captain Harker; Magus Halister's "Mannoroc Demonic Sigil" and "Manuscript on Hydromancy II"; Old Bryan's "The Mirefin Nuisance" and "Stolen Oil"; Dockmaster Lorman's deliveries; Sergeant Terresa's "Marglum Blood-eye"; Captain Wallace Cross's deliveries to Bryan Cross in Stormwind; Captain Harker's "Securing Northpoint"; the Gilneas Brigade's footmen; Lorath Silverwing, Theramore quartermaster), Captain Garran Vimes's long chain with Falgran Hastil from "Report from Falgran" to "The Second Meeting" (the privates at Sentry Point and North Point, Sputtervalve in Ratchet, the Turmoiled Grave, Paval Reethe's spirit), Kagoro's chain at Brackenwall with Krog, Mangletooth and Gizzix Grimegurgle, Turtle's new quests for 3.3.5 NPCs (Tharg, Ogg'marr, Balai Lok'Wein, "Swamp Eye" Jarl, Privateer Groy, Gazlowe's "Letter to Mudsprocket"), Moxie Steelgrille's zeppelin-crash quests at Beezil's Wreck, Bourok, Vixie Dampknob and Qik Peddlechin at Mudsprocket, N'ribbi's "The Way Of The Witch Doctor" IV-V, and Private Glenndel's "Bar'thog the Wicked" at Westhaven Hollow. Chieftain Razortusk is added just over the Barrens line (the boar's trail clue). The stolen oil shipment Gilneas's "The Gilneas Lighthouse II" needs is now spawned.
- `manual/071_dustwallow_marsh.py`: the privates' answers ("The Shield's Owner"), Falgran's and Kagoro's two talks each (up to three minutes, one at a time; credits at the end), Magus Halister's divination ritual with Paval Reethe's spirit, the captains' reports, Jabbey's package in Gadgetzan ("The Good Snuff"; the 3.3.5 NPC gets a menu with his goods and the package option, restored by the rollback), N'ribbi's serum and the toads' cheer, Gizzix's words, Turtle's quest drops on 3.3.5 creatures. Falgran Hastil is a 3.3.5 template that 3.3.5 only summons for a moment in Theramore: the spawn added at the Quagmire gets scripts of its own so that 3.3.5's "walk away and despawn" does not run on it. Archmage Ansirem's part of "Preparation for Divination" is in `manual/053_lapidis_isle.py`. Sergeant Terresa and Private Valnor, whom Turtle placed on the exact spot of Lieutenant Nath and Ithania, stand 2.5 yd beside them. Bourok uses a stand-in ogre model.
- Left out because 3.3.5 has its own content there: Turtle's copy of Mudsprocket (its Drazzit, Gizzix, Krixil, Razbo, innkeeper, flight master, a hunter trainer, Bulum and 95 decorations: 3.3.5's own town stays, and the Turtle quests of its Drazzit and Gizzix go to 3.3.5's), Deserter's Hideout (Turtle built it on 3.3.5's Direhorn Post, the Grimtotem camp of "Raze Direhorn Post!" and "Direhorn Raiders": Daelin's Brigade, Sellick Voss and the quests that need them - "Daelin's Brigade", "Theramore Deserters", "And Justice for All", "Justice for Dustwallow"), Blackhorn Village (Turtle's quillboar camp on the spot of 3.3.5's northern Grimtotem camp: the Blackhorn quillboar, Targos Hatewind, "The Blackhorn Conflict", "Blackhorn Village"). Also out: the Key to Karazhan chain and Dolvan Bracewind (a piece of their own), "Restocking for Vacation" (its fishing rod and backpack have no source in Turtle's database), the training dummies, rented wolf, Survival trees, a soccer ball with a Turtle-only model, seasonal decorations. The Witch Doctor V reward spell (Turtle's Hex) and the spell N'ribbi teaches are Turtle-only and left out.

**Turtle's reputations**: Turtle's own factions get real 3.3.5 reputations (client patch Faction/FactionTemplate rows + `faction_dbc` / `factiontemplate_dbc`): Kul Tiras, Durotar Labor Union and Earthen Ring (Turtle's ids are other factions in 3.3.5 - Lower City, Bladespire Clan, Spirits of Shadowmoon - so they get new ids 2001-2003), Draenei Exiles (10), and Dalaran, Theramore, Silvermoon Remnant and Revantusk Trolls (3.3.5 has these factions but not as reputations). Quest rewards, kill reputation, quartermaster requirements and the NPCs' faction templates follow (Kul Tiras' sailors and marines, the Durotar Labor Union goblins, the Earthen Ring and the Revantusk trolls had 3.3.5 templates of other factions; Lapidis Isle's and Davenburg's Kul Tiras NPCs were hostile to everyone). Reputation indexes 105-112 (3.3.5 uses 0-104).

**Gilneas City** (map 815, area 5208), Turtle's 10-player dungeon (level 40), a walled-off copy of the city:
- Turtle's 16 map tiles, its own loading screen, the entrance and exit portals in the city, the Gilneas graveyard for releasing.
- 20 NPC types (340 spawns), 269 objects. Bosses from Turtle's C++ as SmartAI (`manual/051_gilneas_city.py`): Regent-Lady Celia Harlow and Regent-Lord Mortimer Harlow switch to dragonkin form and Blast Wave below 50 %, Genn Greymane (Drain Life, Mortal Strike, Curse of Agony, a Fear and a line at 50 %), Greymane Knights and Nobles, and the yells of Matthias Holtz, Judge Sutherland, Dustivan Blackcowl and Marshal Magnus Greystone. Turtle's voice files and the rain inside are left out.

Arathi Highlands has Turtle terrain:
- **New subzones:**
  - Farwell Stead
  - Wildtusk Village
  - Ruins of Zul'Rasaz
  - The Rasaz Trails
  - Gallant Square
  - Livingstone Croft
- **Content:** 48 NPC types (112 spawns), 27 quests, 575 objects. Four of the quests are Turtle additions given by 3.3.5 NPCs (Lord Falconcrest's three Stromgarde quests, Mu'uta's "They're In The Way!").
- **Stand-ins:** objects whose model only exists in Turtle's client use the closest 3.3.5 model. These are a few banners, beach chairs, parasols, a painting and a small church; see `docs/zones/045_arathi_highlands.md`.
- **Left out:** Turtle's Survival "Shade Wood Tree" gathering nodes. Their lock type doesn't exist in 3.3.5.
