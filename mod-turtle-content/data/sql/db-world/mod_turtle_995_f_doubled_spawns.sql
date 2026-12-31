-- mod-turtle-content: people and objects of the base game that the module had placed a second time.
-- The one of the base game stays, at the place Turtle gives it, and the copy goes away.
UPDATE `creature` SET `position_x` = -4875.45, `position_y` = 597.12, `position_z` = 378.474, `orientation` = 3.7275, `spawntimesecs` = 300, `wander_distance` = 0, `MovementType` = 0 WHERE `guid` = 26 AND `id` = 6569; -- Gnoarn
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 26 AND b.`id` = c.`id` WHERE c.`guid` = 10070639; -- Gnoarn
UPDATE `creature` SET `position_x` = -4867.2, `position_y` = 573.873, `position_z` = 378.472, `orientation` = 2.50219, `spawntimesecs` = 300, `wander_distance` = 0, `MovementType` = 0 WHERE `guid` = 33 AND `id` = 6169; -- Klockmort Spannerspan
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 33 AND b.`id` = c.`id` WHERE c.`guid` = 10070640; -- Klockmort Spannerspan
UPDATE `creature` SET `position_x` = -4872.92, `position_y` = 574.462, `position_z` = 378.472, `orientation` = 1.36066, `spawntimesecs` = 300, `wander_distance` = 0, `MovementType` = 0 WHERE `guid` = 40 AND `id` = 4081; -- Lomac Gearstrip
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 40 AND b.`id` = c.`id` WHERE c.`guid` = 10070642; -- Lomac Gearstrip
UPDATE `creature` SET `position_x` = -4804.15, `position_y` = 649.676, `position_z` = 378.471, `orientation` = 5.23495, `spawntimesecs` = 300, `wander_distance` = 0, `MovementType` = 0 WHERE `guid` = 41 AND `id` = 5174; -- Springspindle Fizzlegear
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 41 AND b.`id` = c.`id` WHERE c.`guid` = 10070643; -- Springspindle Fizzlegear
UPDATE `creature` SET `position_x` = -4800.71, `position_y` = 642.841, `position_z` = 378.472, `orientation` = 3.72463, `spawntimesecs` = 300, `wander_distance` = 0, `MovementType` = 0 WHERE `guid` = 43 AND `id` = 11029; -- Trixie Quikswitch
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 43 AND b.`id` = c.`id` WHERE c.`guid` = 10070641; -- Trixie Quikswitch
UPDATE `creature` SET `position_x` = 1628.54, `position_y` = -4432.94, `position_z` = 13.6229, `orientation` = 2.4369, `spawntimesecs` = 30, `wander_distance` = 0, `MovementType` = 0 WHERE `guid` = 4661 AND `id` = 6929; -- Innkeeper Gryshka
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 4661 AND b.`id` = c.`id` WHERE c.`guid` = 9700033; -- Innkeeper Gryshka
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 5625 AND b.`id` = c.`id` WHERE c.`guid` = 9130214; -- Muck Splash
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 5800 AND b.`id` = c.`id` WHERE c.`guid` = 9130203; -- Twilight Geomancer
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 5801 AND b.`id` = c.`id` WHERE c.`guid` = 9130204; -- Twilight Geomancer
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 5803 AND b.`id` = c.`id` WHERE c.`guid` = 9130215; -- Muck Splash
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 5810 AND b.`id` = c.`id` WHERE c.`guid` = 9130216; -- Muck Splash
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 5852 AND b.`id` = c.`id` WHERE c.`guid` = 9130217; -- Muck Splash
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 5853 AND b.`id` = c.`id` WHERE c.`guid` = 9130218; -- Muck Splash
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 5854 AND b.`id` = c.`id` WHERE c.`guid` = 9130219; -- Muck Splash
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 5856 AND b.`id` = c.`id` WHERE c.`guid` = 9130220; -- Muck Splash
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 5861 AND b.`id` = c.`id` WHERE c.`guid` = 9130199; -- Twilight Fire Guard
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 5863 AND b.`id` = c.`id` WHERE c.`guid` = 9130200; -- Twilight Fire Guard
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 5864 AND b.`id` = c.`id` WHERE c.`guid` = 9130201; -- Twilight Fire Guard
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 5865 AND b.`id` = c.`id` WHERE c.`guid` = 9130205; -- Twilight Geomancer
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 5866 AND b.`id` = c.`id` WHERE c.`guid` = 9130206; -- Twilight Geomancer
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 5867 AND b.`id` = c.`id` WHERE c.`guid` = 9130202; -- Twilight Fire Guard
UPDATE `creature` SET `position_x` = -5316.28, `position_y` = -2989.24, `position_z` = 322.12, `orientation` = 0.991482, `spawntimesecs` = 100, `wander_distance` = 0, `MovementType` = 0 WHERE `guid` = 8273 AND `id` = 1686; -- Irene Sureshot
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 8273 AND b.`id` = c.`id` WHERE c.`guid` = 10070115; -- Irene Sureshot
UPDATE `creature` SET `position_x` = -5329.84, `position_y` = -2985.33, `position_z` = 325.176, `orientation` = 4.29565, `spawntimesecs` = 100, `wander_distance` = 0, `MovementType` = 0 WHERE `guid` = 8274 AND `id` = 954; -- Kat Sampson
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 8274 AND b.`id` = c.`id` WHERE c.`guid` = 10070117; -- Kat Sampson
UPDATE `creature` SET `position_x` = -5365.06, `position_y` = -2958.17, `position_z` = 323.813, `orientation` = 1.20196, `spawntimesecs` = 100, `wander_distance` = 0, `MovementType` = 0 WHERE `guid` = 8277 AND `id` = 10930; -- Dargh Trueaim
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 8277 AND b.`id` = c.`id` WHERE c.`guid` = 10070114; -- Dargh Trueaim
UPDATE `creature` SET `position_x` = -5349.06, `position_y` = -3022, `position_z` = 326.232, `orientation` = 2.78219, `spawntimesecs` = 100, `wander_distance` = 0, `MovementType` = 0 WHERE `guid` = 8278 AND `id` = 1687; -- Cliff Hadin
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 8278 AND b.`id` = c.`id` WHERE c.`guid` = 10070116; -- Cliff Hadin
UPDATE `creature` SET `position_x` = -4077.97, `position_y` = -3886.52, `position_z` = 184.634, `orientation` = 1.28405, `spawntimesecs` = 300, `wander_distance` = 0, `MovementType` = 2 WHERE `guid` = 9874 AND `id` = 12899; -- Axtroz
UPDATE `creature_addon` SET `path_id` = 100709750 WHERE `guid` = 9874;
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 9874 AND b.`id` = c.`id` WHERE c.`guid` = 10070975; -- Axtroz
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 17637 AND b.`id` = c.`id` WHERE c.`guid` = 9150023; -- Wallace the Blind
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 17736 AND b.`id` = c.`id` WHERE c.`guid` = 9150001; -- Haggard Refugee
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 17738 AND b.`id` = c.`id` WHERE c.`guid` = 9150013; -- Sickly Refugee
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 17823 AND b.`id` = c.`id` WHERE c.`guid` = 9150002; -- Haggard Refugee
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 17912 AND b.`id` = c.`id` WHERE c.`guid` = 9150014; -- Sickly Refugee
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 17923 AND b.`id` = c.`id` WHERE c.`guid` = 9150015; -- Sickly Refugee
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 17924 AND b.`id` = c.`id` WHERE c.`guid` = 9150016; -- Sickly Refugee
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 17925 AND b.`id` = c.`id` WHERE c.`guid` = 9150017; -- Sickly Refugee
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 17927 AND b.`id` = c.`id` WHERE c.`guid` = 9150003; -- Haggard Refugee
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 17928 AND b.`id` = c.`id` WHERE c.`guid` = 9150004; -- Haggard Refugee
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 17929 AND b.`id` = c.`id` WHERE c.`guid` = 9150005; -- Haggard Refugee
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 18025 AND b.`id` = c.`id` WHERE c.`guid` = 9150006; -- Haggard Refugee
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 18026 AND b.`id` = c.`id` WHERE c.`guid` = 9150018; -- Sickly Refugee
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 18028 AND b.`id` = c.`id` WHERE c.`guid` = 9150007; -- Haggard Refugee
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 18081 AND b.`id` = c.`id` WHERE c.`guid` = 9150008; -- Haggard Refugee
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 18082 AND b.`id` = c.`id` WHERE c.`guid` = 9150019; -- Sickly Refugee
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 18163 AND b.`id` = c.`id` WHERE c.`guid` = 9150009; -- Haggard Refugee
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 18164 AND b.`id` = c.`id` WHERE c.`guid` = 9150020; -- Sickly Refugee
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 18165 AND b.`id` = c.`id` WHERE c.`guid` = 9150010; -- Haggard Refugee
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 18166 AND b.`id` = c.`id` WHERE c.`guid` = 9150011; -- Haggard Refugee
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 19149 AND b.`id` = c.`id` WHERE c.`guid` = 9150021; -- Sickly Refugee
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 19150 AND b.`id` = c.`id` WHERE c.`guid` = 9150022; -- Valdred Moray
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 19151 AND b.`id` = c.`id` WHERE c.`guid` = 9150171; -- Dalin Forgewright
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 19152 AND b.`id` = c.`id` WHERE c.`guid` = 9150012; -- Haggard Refugee
UPDATE `creature` SET `position_x` = -8493.97, `position_y` = -4432.87, `position_z` = -215.604, `orientation` = 4.45243, `spawntimesecs` = 300, `wander_distance` = 0, `MovementType` = 0 WHERE `guid` = 23098 AND `id` = 15192; -- Anachronos
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 23098 AND b.`id` = c.`id` WHERE c.`guid` = 10070237; -- Anachronos
UPDATE `creature` SET `position_x` = -4344.57, `position_y` = 3320.39, `position_z` = 10.0076, `orientation` = 3.83158, `spawntimesecs` = 300, `wander_distance` = 0, `MovementType` = 0 WHERE `guid` = 50057 AND `id` = 11826; -- Kristy Grant
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 50057 AND b.`id` = c.`id` WHERE c.`guid` = 10070693; -- Kristy Grant
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 53996 AND b.`id` = c.`id` WHERE c.`guid` = 9130223; -- Rogue Black Drake
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 53997 AND b.`id` = c.`id` WHERE c.`guid` = 9130224; -- Rogue Black Drake
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 53998 AND b.`id` = c.`id` WHERE c.`guid` = 9130225; -- Rogue Black Drake
UPDATE `creature` SET `position_x` = -8188.22, `position_y` = -484.749, `position_z` = 199.298, `orientation` = 2.81442, `spawntimesecs` = 5, `wander_distance` = 5, `MovementType` = 1 WHERE `guid` = 54000 AND `id` = 14390; -- Expeditionary Mountaineer
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 54000 AND b.`id` = c.`id` WHERE c.`guid` = 9130226; -- Expeditionary Mountaineer
UPDATE `creature` SET `position_x` = -8175.28, `position_y` = -593.809, `position_z` = 200.007, `orientation` = 1.81698, `spawntimesecs` = 5, `wander_distance` = 5, `MovementType` = 1 WHERE `guid` = 54001 AND `id` = 14390; -- Expeditionary Mountaineer
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 54001 AND b.`id` = c.`id` WHERE c.`guid` = 9130227; -- Expeditionary Mountaineer
UPDATE `creature` SET `position_x` = 213.697, `position_y` = -2741.46, `position_z` = 123.369, `orientation` = 5.4626, `spawntimesecs` = 27000, `wander_distance` = 5, `MovementType` = 1 WHERE `guid` = 72002 AND `id` = 8214; -- Jalinde Summerdrake
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 72002 AND b.`id` = c.`id` WHERE c.`guid` = 9710080; -- Jalinde Summerdrake
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 79927 AND b.`id` = c.`id` WHERE c.`guid` = 9710027; -- Northshire Guard
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 80119 AND b.`id` = c.`id` WHERE c.`guid` = 9710091; -- Northshire Peasant
UPDATE `creature` SET `position_x` = -9463.59, `position_y` = 69.4229, `position_z` = 57.2076, `orientation` = 0.523575, `spawntimesecs` = 285, `wander_distance` = 0, `MovementType` = 0 WHERE `guid` = 80335 AND `id` = 1423; -- Stormwind Guard
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 80335 AND b.`id` = c.`id` WHERE c.`guid` = 9710026; -- Stormwind Guard
UPDATE `creature` SET `position_x` = -9466.37, `position_y` = 21.4192, `position_z` = 56.3401, `orientation` = 1.49663, `spawntimesecs` = 30, `wander_distance` = 0, `MovementType` = 0 WHERE `guid` = 80346 AND `id` = 295; -- Innkeeper Farley
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 80346 AND b.`id` = c.`id` WHERE c.`guid` = 9710005; -- Innkeeper Farley
UPDATE `creature` SET `position_x` = -9287.6, `position_y` = 513.214, `position_z` = 82.3325, `orientation` = 6.13866, `spawntimesecs` = 270, `wander_distance` = 0, `MovementType` = 0 WHERE `guid` = 80390 AND `id` = 474; -- Defias Rogue Wizard
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 80390 AND b.`id` = c.`id` WHERE c.`guid` = 9710008; -- Defias Rogue Wizard
UPDATE `creature` SET `position_x` = -10026.1, `position_y` = 650.97, `position_z` = 38.2308, `orientation` = 3.91402, `spawntimesecs` = 270, `wander_distance` = 5, `MovementType` = 1 WHERE `guid` = 80511 AND `id` = 478; -- Riverpaw Outrunner
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 80511 AND b.`id` = c.`id` WHERE c.`guid` = 9710010; -- Riverpaw Outrunner
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 80599 AND b.`id` = c.`id` WHERE c.`guid` = 9710009; -- Kobold Tunneler
UPDATE `creature` SET `position_x` = -9594.19, `position_y` = -416.763, `position_z` = 61.5487, `orientation` = 1.81893, `spawntimesecs` = 270, `wander_distance` = 10, `MovementType` = 1 WHERE `guid` = 80810 AND `id` = 525; -- Mangy Wolf
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 80810 AND b.`id` = c.`id` WHERE c.`guid` = 9710011; -- Mangy Wolf
UPDATE `creature` SET `position_x` = -9771.52, `position_y` = -880.772, `position_z` = 39.5726, `orientation` = 3.7601, `spawntimesecs` = 120, `wander_distance` = 0, `MovementType` = 0 WHERE `guid` = 80848 AND `id` = 390; -- Porcine Entourage
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 80848 AND b.`id` = c.`id` WHERE c.`guid` = 9710007; -- Porcine Entourage
UPDATE `creature` SET `position_x` = -9405.73, `position_y` = -1108.87, `position_z` = 60.9782, `orientation` = 4.77802, `spawntimesecs` = 270, `wander_distance` = 12, `MovementType` = 1 WHERE `guid` = 80888 AND `id` = 118; -- Prowler
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 80888 AND b.`id` = c.`id` WHERE c.`guid` = 9710004; -- Prowler
UPDATE `creature` SET `position_x` = -9561.02, `position_y` = -431.938, `position_z` = 62.3957, `orientation` = 1.49299, `spawntimesecs` = 270, `wander_distance` = 10, `MovementType` = 1 WHERE `guid` = 81031 AND `id` = 525; -- Mangy Wolf
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 81031 AND b.`id` = c.`id` WHERE c.`guid` = 9710012; -- Mangy Wolf
UPDATE `creature` SET `position_x` = -9585.88, `position_y` = -369.136, `position_z` = 62.2819, `orientation` = 0.165671, `spawntimesecs` = 270, `wander_distance` = 10, `MovementType` = 1 WHERE `guid` = 81042 AND `id` = 525; -- Mangy Wolf
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 81042 AND b.`id` = c.`id` WHERE c.`guid` = 9710013; -- Mangy Wolf
UPDATE `creature` SET `position_x` = -9368.2, `position_y` = -229.018, `position_z` = 65.965, `orientation` = 5.77753, `spawntimesecs` = 270, `wander_distance` = 10, `MovementType` = 1 WHERE `guid` = 81096 AND `id` = 525; -- Mangy Wolf
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 81096 AND b.`id` = c.`id` WHERE c.`guid` = 9710014; -- Mangy Wolf
UPDATE `creature` SET `position_x` = -9356.6, `position_y` = -217.255, `position_z` = 66.484, `orientation` = 2.5182, `spawntimesecs` = 270, `wander_distance` = 10, `MovementType` = 1 WHERE `guid` = 81097 AND `id` = 525; -- Mangy Wolf
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 81097 AND b.`id` = c.`id` WHERE c.`guid` = 9710015; -- Mangy Wolf
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 92898 AND b.`id` = c.`id` WHERE c.`guid` = 9710103; -- Revantusk Watcher
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 92899 AND b.`id` = c.`id` WHERE c.`guid` = 9710104; -- Revantusk Watcher
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 92903 AND b.`id` = c.`id` WHERE c.`guid` = 9710105; -- Revantusk Watcher
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 92904 AND b.`id` = c.`id` WHERE c.`guid` = 9710106; -- Revantusk Watcher
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 92946 AND b.`id` = c.`id` WHERE c.`guid` = 9710107; -- Revantusk Watcher
UPDATE `creature` SET `position_x` = -8064.79, `position_y` = -772.433, `position_z` = 131.14, `orientation` = 3.4796, `spawntimesecs` = 180000, `wander_distance` = 5, `MovementType` = 1 WHERE `guid` = 134515 AND `id` = 8976; -- Hematos
UPDATE `creature_addon` SET `path_id` = 0 WHERE `guid` = 134515;
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 134515 AND b.`id` = c.`id` WHERE c.`guid` = 10070017; -- Hematos
UPDATE `creature` SET `position_x` = -2592.01, `position_y` = -3498.18, `position_z` = 33.5195, `orientation` = 3.04692, `spawntimesecs` = 27000, `wander_distance` = 5, `MovementType` = 1 WHERE `guid` = 200145 AND `id` = 14232; -- Dart
UPDATE `creature_addon` SET `path_id` = 0 WHERE `guid` = 200145;
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 200145 AND b.`id` = c.`id` WHERE c.`guid` = 10070019; -- Dart
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 203494 AND b.`id` = c.`id` WHERE c.`guid` = 9700008; -- Orgrimmar Grunt
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 203495 AND b.`id` = c.`id` WHERE c.`guid` = 9700007; -- Orgrimmar Grunt
UPDATE `creature` SET `position_x` = -1405.74, `position_y` = 2982.12, `position_z` = 130.002, `orientation` = 4.55409, `spawntimesecs` = 27000, `wander_distance` = 5, `MovementType` = 1 WHERE `guid` = 300768 AND `id` = 11688; -- Cursed Centaur
UPDATE `creature_addon` SET `path_id` = 0 WHERE `guid` = 300768;
DELETE c FROM `creature` c JOIN `creature` b ON b.`guid` = 300768 AND b.`id` = c.`id` WHERE c.`guid` = 10070018; -- Cursed Centaur
DELETE a FROM `creature_addon` a LEFT JOIN `creature` c ON c.`guid` = a.`guid` WHERE a.`guid` IN (10070639,10070640,10070642,10070643,10070641,9700033,9130214,9130203,9130204,9130215,9130216,9130217,9130218,9130219,9130220,9130199,9130200,9130201,9130205,9130206,9130202,10070115,10070117,10070114,10070116,10070975,9150023,9150001,9150013,9150002,9150014,9150015,9150016,9150017,9150003,9150004,9150005,9150006,9150018,9150007,9150008,9150019,9150009,9150020,9150010,9150011,9150021,9150022,9150171,9150012,10070237,10070693,9130223,9130224,9130225,9130226,9130227,9710080,9710027,9710091,9710026,9710005,9710008,9710010,9710009,9710011,9710007,9710004,9710012,9710013,9710014,9710015,9710103,9710104,9710105,9710106,9710107,10070017,10070019,9700008,9700007,10070018) AND c.`guid` IS NULL;
DELETE c FROM `gameobject` c JOIN `gameobject` b ON b.`guid` = 33312 AND b.`id` = c.`id` WHERE c.`guid` = 9150044; -- Campfire
DELETE c FROM `gameobject` c JOIN `gameobject` b ON b.`guid` = 33314 AND b.`id` = c.`id` WHERE c.`guid` = 9150045; -- Smoldering Fire
DELETE c FROM `gameobject` c JOIN `gameobject` b ON b.`guid` = 35452 AND b.`id` = c.`id` WHERE c.`guid` = 9150156; -- Barrel of Milk
DELETE c FROM `gameobject` c JOIN `gameobject` b ON b.`guid` = 35419 AND b.`id` = c.`id` WHERE c.`guid` = 9150225; -- Inconspicuous Crate
-- Searing Gorge: two veins could stand on the same spot
DELETE FROM `pool_gameobject` WHERE `guid` IN (205473,205489,205505);
DELETE FROM `gameobject` WHERE `guid` IN (205473,205489,205505);
DELETE FROM `pool_pool` WHERE `pool_id` IN (14214);
DELETE FROM `pool_template` WHERE `entry` IN (14214);
-- Apple Bob: the tubs of Hallow's End are already in the base game, these stood there all year long
DELETE FROM `gameobject` WHERE `id` = 300203 AND `guid` BETWEEN 10040010 AND 10040051;
-- people Turtle moved to another place
UPDATE `creature` SET `position_x` = -8796.8, `position_y` = 364.211, `position_z` = 101.019, `orientation` = 5.40097 WHERE `guid` = 79788 AND `id` = 918; -- Osborne the Night Man
UPDATE `creature` SET `position_x` = -13047.6, `position_y` = -839.071, `position_z` = 70.8275, `orientation` = 1.02841 WHERE `guid` = 764 AND `id` = 1060; -- Mogh the Undying
UPDATE `creature` SET `position_x` = -6201.48, `position_y` = -3903.23, `position_z` = -60.287, `orientation` = 3.14062 WHERE `guid` = 21681 AND `id` = 4507; -- Daisy
UPDATE `creature` SET `position_x` = -3919.62, `position_y` = -2834.91, `position_z` = 43.1518, `orientation` = 4.67061 WHERE `guid` = 30445 AND `id` = 5089; -- Balos Jacken
UPDATE `creature` SET `position_x` = -4851.31, `position_y` = 609.855, `position_z` = 386.639, `orientation` = 3.70577 WHERE `guid` = 34 AND `id` = 7937; -- High Tinker Mekkatorque
UPDATE `creature` SET `position_x` = -4855.51, `position_y` = 599.108, `position_z` = 386.64, `orientation` = 1.41044 WHERE `guid` = 36 AND `id` = 7944; -- Tinkmaster Overspark
UPDATE `creature` SET `position_x` = -4856.9, `position_y` = 616.819, `position_z` = 386.64, `orientation` = 5.30572 WHERE `guid` = 35 AND `id` = 7950; -- Master Mechanic Castpipe
UPDATE `creature` SET `position_x` = -7183.05, `position_y` = -3827.46, `position_z` = 8.79927, `orientation` = 0.286499 WHERE `guid` = 21772 AND `id` = 9985; -- Laziphus
UPDATE `creature` SET `position_x` = -10119.3, `position_y` = -2788.98, `position_z` = 27.9884, `orientation` = 4.90754 WHERE `guid` = 31846 AND `id` = 11874; -- Masat T'andr
UPDATE `creature` SET `position_x` = -8788.66, `position_y` = 642.61, `position_z` = 94.9254, `orientation` = 3.48755 WHERE `guid` = 86292 AND `id` = 14481; -- Emmithue Smails
