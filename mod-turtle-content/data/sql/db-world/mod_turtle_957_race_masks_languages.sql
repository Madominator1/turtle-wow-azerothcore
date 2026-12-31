-- mod-turtle-content 957: race masks for goblins (race 9) and high elves (race 22) in stock 3.3.5 data.
-- Found in game tests: high elves and goblins had NO language spell (Common/Thalassian, Orcish), so a real
-- player could not /say ("You cannot speak that language"); high elves could not use dual spec; mage
-- teleports/portals, paladin mounts and Seal of Vengeance, engineering bikes and the warlock/paladin epic
-- mount quests excluded the new races. skilllineability_dbc rows override the DBC rows with the same ID.
DELETE FROM `skilllineability_dbc` WHERE `ID` IN (590, 592, 727, 3269, 3270, 3271, 3272, 3273, 3274, 5989, 5990, 5991, 5992, 5993, 5994, 7594, 12518, 14779, 14787, 14788, 14815, 14816, 14817, 14818, 15040, 15041, 15606, 15607, 16999, 17000, 17003, 17004, 18299, 20089, 20091, 20110, 20283, 20289, 20290, 20867, 20868, 21723);
INSERT INTO `skilllineability_dbc` (`ID`, `SkillLine`, `Spell`, `RaceMask`, `ClassMask`, `ExcludeRace`, `ExcludeClass`, `MinSkillLineRank`, `SupercededBySpell`, `AcquireMethod`, `TrivialSkillLineRankHigh`, `TrivialSkillLineRankLow`, `CharacterPoints_1`, `CharacterPoints_2`) VALUES
(590, 98, 668, 2098253, 0, 0, 0, 1, 0, 2, 0, 0, 0, 0),
(592, 109, 669, 946, 0, 0, 0, 1, 0, 2, 0, 0, 0, 0),
(727, 137, 813, 2097664, 0, 0, 0, 1, 0, 2, 0, 0, 0, 0),
(3269, 237, 3565, 2098253, 128, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(3270, 237, 3562, 2098253, 128, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(3271, 237, 3567, 946, 128, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(3272, 237, 3561, 2098253, 128, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(3273, 237, 3566, 946, 128, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(3274, 237, 3563, 946, 128, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(5989, 237, 11419, 2098253, 128, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(5990, 237, 11416, 2098253, 128, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(5991, 237, 11417, 946, 128, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(5992, 237, 10059, 2098253, 128, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(5993, 237, 11420, 946, 128, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(5994, 237, 11418, 946, 128, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(7594, 594, 13819, 2098181, 2, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(12518, 594, 23214, 2098181, 2, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(14779, 184, 31801, 2098181, 2, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(14787, 184, 31803, 2098181, 2, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(14788, 184, 31804, 2098181, 2, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(14815, 237, 32271, 2098253, 128, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(14816, 237, 32272, 946, 128, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(14817, 237, 32266, 2098253, 128, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(14818, 237, 32267, 946, 128, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(15040, 237, 33690, 2098253, 128, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(15041, 237, 33691, 2098253, 128, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(15606, 237, 35715, 946, 128, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(15607, 237, 35717, 946, 128, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(16999, 237, 49359, 2098253, 128, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(17000, 237, 49358, 946, 128, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(17003, 237, 49361, 946, 128, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(17004, 237, 49360, 2098253, 128, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(18299, 184, 53726, 2098181, 2, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(20089, 777, 23214, 2098181, 2, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(20091, 777, 13819, 2098181, 2, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(20110, 777, 55531, 946, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(20283, 777, 60424, 2098253, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0),
(20289, 202, 60867, 2098253, 0, 0, 0, 1, 0, 0, 490, 480, 0, 0),
(20290, 202, 60866, 946, 0, 0, 0, 1, 0, 0, 490, 480, 0, 0),
(20867, 183, 63645, 2101247, 1535, 0, 0, 1, 0, 2, 0, 0, 0, 0),
(20868, 183, 63644, 2101247, 1535, 0, 0, 1, 0, 2, 0, 0, 0, 0),
(21723, 253, 75460, 2047, 8, 0, 0, 1, 0, 2, 0, 0, 0, 0);
-- quests: warlock Dreadsteed chain (595) + goblin, paladin Charger chain (1029) + high elf,
-- Horde-except-blood-elf quests (178) + goblin, Orgrimmar version of the Un'Goro hatchling quests (514) + goblin
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 256 WHERE `AllowableRaces` IN (595, 178, 514);
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 2097152 WHERE `AllowableRaces` = 1029;
-- racial leader gossip texts "player is not a <race>": the new races are not that race either
UPDATE `conditions` SET `ConditionValue1` = `ConditionValue1` | 2097152 WHERE `ConditionTypeOrReference` = 16 AND `NegativeCondition` = 0 AND `SourceTypeOrReferenceId` = 14 AND `ConditionValue1` IN (2043, 1983, 2046, 2039, 1023);
