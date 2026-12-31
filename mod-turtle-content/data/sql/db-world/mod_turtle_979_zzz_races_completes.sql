-- mod-turtle-content : Gobelins (race 9) et Hauts-elfes (race 22), derniers ecarts avec Turtle WoW. Peut etre rejoue sans danger.
SET NAMES utf8mb4;

-- 1. Guerrier haut-elfe : haches, haches a deux mains et dagues (Turtle les permet).
UPDATE `skillraceclassinfo_dbc` SET `RaceMask` = `RaceMask` | 2097152 WHERE `ID` IN (621,629,634) AND `ClassMask` = 1;

-- 2. Haut-elfe guerrier et paladin : masses a deux mains au depart. Langues de depart de Turtle : troll (mage gobelin), darnassien (chasseur haut-elfe).
UPDATE IGNORE `playercreateinfo_skills` SET `raceMask` = `raceMask` | 2097152 WHERE `skill` = 160 AND `raceMask` & 1 AND `classMask` & 3;
DELETE FROM `playercreateinfo_skills` WHERE (`raceMask`,`classMask`,`skill`) IN ((256,128,315),(2097152,4,113));
INSERT INTO `playercreateinfo_skills` (`raceMask`,`classMask`,`skill`,`rank`,`comment`) VALUES
(256,128,315,0,'Goblin mage - Language: Troll (Turtle)'),
(2097152,4,113,0,'High elf hunter - Language: Darnassian (Turtle)');
DELETE FROM `skillraceclassinfo_dbc` WHERE `ID` IN (42,43,52,53);
INSERT INTO `skillraceclassinfo_dbc` (`ID`,`SkillID`,`RaceMask`,`ClassMask`,`Flags`,`MinLevel`,`SkillTierID`,`SkillCostIndex`) VALUES
(42,113,2097160,1535,128,0,0,0),
(43,113,2039,1503,160,0,21,0),
(52,315,384,1535,128,0,0,0),
(53,315,2098815,1503,160,0,21,0);
DELETE FROM `skilllineability_dbc` WHERE `ID` IN (596,4247);
INSERT INTO `skilllineability_dbc` (`ID`,`SkillLine`,`Spell`,`RaceMask`,`ClassMask`,`ExcludeRace`,`ExcludeClass`,`MinSkillLineRank`,`SupercededBySpell`,`AcquireMethod`,`TrivialSkillLineRankHigh`,`TrivialSkillLineRankLow`,`CharacterPoints_1`,`CharacterPoints_2`) VALUES
(596,113,671,2097160,0,0,0,1,0,2,0,0,0,0),
(4247,315,7341,384,0,0,0,1,0,2,0,0,0,0);

-- 3. Reputations de depart comme chez Turtle (memes valeurs dans le Faction.dbc du patch client).
UPDATE `faction_dbc` SET `ReputationRaceMask_1`=2098943,`ReputationRaceMask_2`=256,`ReputationRaceMask_3`=0,`ReputationRaceMask_4`=0,`ReputationBase_1`=500,`ReputationBase_2`=3500,`ReputationBase_3`=0,`ReputationBase_4`=0,`ReputationFlags_1`=64,`ReputationFlags_2`=64,`ReputationFlags_3`=0,`ReputationFlags_4`=0 WHERE `ID`=21; -- Booty Bay
UPDATE `faction_dbc` SET `ReputationRaceMask_1`=1093,`ReputationRaceMask_2`=946,`ReputationRaceMask_3`=8,`ReputationRaceMask_4`=2097152,`ReputationBase_1`=3100,`ReputationBase_2`=-42000,`ReputationBase_3`=4000,`ReputationBase_4`=500,`ReputationFlags_1`=273,`ReputationFlags_2`=6,`ReputationFlags_3`=17,`ReputationFlags_4`=17 WHERE `ID`=69; -- Darnassus
UPDATE `faction_dbc` SET `ReputationRaceMask_1`=2098252,`ReputationRaceMask_2`=946,`ReputationRaceMask_3`=1,`ReputationRaceMask_4`=0,`ReputationBase_1`=3100,`ReputationBase_2`=-42000,`ReputationBase_3`=4000,`ReputationBase_4`=0,`ReputationFlags_1`=273,`ReputationFlags_2`=6,`ReputationFlags_3`=17,`ReputationFlags_4`=0 WHERE `ID`=72; -- Stormwind
UPDATE `faction_dbc` SET `ReputationRaceMask_1`=416,`ReputationRaceMask_2`=2098253,`ReputationRaceMask_3`=2,`ReputationRaceMask_4`=528,`ReputationBase_1`=3100,`ReputationBase_2`=-42000,`ReputationBase_3`=4000,`ReputationBase_4`=500,`ReputationFlags_1`=273,`ReputationFlags_2`=6,`ReputationFlags_3`=17,`ReputationFlags_4`=17 WHERE `ID`=76; -- Orgrimmar
UPDATE `faction_dbc` SET `ReputationRaceMask_1`=2098943,`ReputationRaceMask_2`=256,`ReputationRaceMask_3`=0,`ReputationRaceMask_4`=0,`ReputationBase_1`=500,`ReputationBase_2`=3500,`ReputationBase_3`=0,`ReputationBase_4`=0,`ReputationFlags_1`=12,`ReputationFlags_2`=12,`ReputationFlags_3`=0,`ReputationFlags_4`=0 WHERE `ID`=169; -- Steamwheedle Cartel
UPDATE `faction_dbc` SET `ReputationRaceMask_1`=1101,`ReputationRaceMask_2`=946,`ReputationRaceMask_3`=2097408,`ReputationRaceMask_4`=0,`ReputationBase_1`=2500,`ReputationBase_2`=-42000,`ReputationBase_3`=5500,`ReputationBase_4`=0,`ReputationFlags_1`=17,`ReputationFlags_2`=2,`ReputationFlags_3`=17,`ReputationFlags_4`=0 WHERE `ID`=269; -- Silvermoon Remnant
UPDATE `faction_dbc` SET `ReputationRaceMask_1`=2098943,`ReputationRaceMask_2`=256,`ReputationRaceMask_3`=0,`ReputationRaceMask_4`=0,`ReputationBase_1`=500,`ReputationBase_2`=3500,`ReputationBase_3`=0,`ReputationBase_4`=0,`ReputationFlags_1`=64,`ReputationFlags_2`=64,`ReputationFlags_3`=0,`ReputationFlags_4`=0 WHERE `ID`=369; -- Gadgetzan
UPDATE `faction_dbc` SET `ReputationRaceMask_1`=2098943,`ReputationRaceMask_2`=256,`ReputationRaceMask_3`=0,`ReputationRaceMask_4`=0,`ReputationBase_1`=500,`ReputationBase_2`=3500,`ReputationBase_3`=0,`ReputationBase_4`=0,`ReputationFlags_1`=64,`ReputationFlags_2`=64,`ReputationFlags_3`=0,`ReputationFlags_4`=0 WHERE `ID`=470; -- Ratchet
UPDATE `faction_dbc` SET `ReputationRaceMask_1`=690,`ReputationRaceMask_2`=2098253,`ReputationRaceMask_3`=256,`ReputationRaceMask_4`=0,`ReputationBase_1`=0,`ReputationBase_2`=-42000,`ReputationBase_3`=3500,`ReputationBase_4`=0,`ReputationFlags_1`=17,`ReputationFlags_2`=2,`ReputationFlags_3`=17,`ReputationFlags_4`=0 WHERE `ID`=2002; -- Durotar Labor Union

-- 4. Quetes que Turtle ouvre a ces races et qui leur etaient fermees (le depart des chevaliers de la mort et le Tournoi d Argent, propres a 3.3.5, suivent les orcs et les humains).
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 256 WHERE `AllowableRaces` > 0 AND `ID` IN (754,758,760,1049,1471,1473,1478,1501,1504,1506,3086,3090,5843,6321,6322,6323,6324,6363,6364,10790,12748,12811,12812,13691,13736,14175,40388,40389,40390,40391,40419,40420,40421,40422,40423,40424,40513,40583,40638,40665,40666,40667,40668,40669,40670,40671,40672,40673,40674,40675,40678,40689,40690,40722,40723,41758,41767,50305,55000,55002,55003,55005,55006,55007,55008,55009,55010,55014,55015,55016,55017,55018,55019,55020,55021,55022,55023,55026,55027,55028,55029,55030,55031,55036,55037,55038,55041,55042,55043,55044,55045,55046,55047,55048,55051,60112,60115,60116,60119,60131,60133,60134,60139,60147,60148,60150,70052,80219,80384,80386,80399);
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 2097152 WHERE `AllowableRaces` > 0 AND `ID` IN (1641,1642,1643,1644,1646,1647,1648,1678,1679,1700,1778,1779,1780,1781,1783,1784,1785,1786,1787,1788,1789,1790,1861,2998,3100,3101,3102,3103,3104,3681,5805,6341,6342,6343,6344,6387,6388,6391,6392,12742,12774,12775,13684,13702,13952,40510,40565,40664,40687,40688,40789,40790,40791,40792,40793,40794,40841,41733,41895,60042,60108,60109,60110,60130,60141,70053,70054,70055,70056,70057,70058,80397);
-- Filet de securite : tout ce qui est ouvert a toute la Horde / toute l Alliance.
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 256 WHERE `AllowableRaces` > 0 AND `AllowableRaces` & 690 = 690;
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 2097152 WHERE `AllowableRaces` > 0 AND `AllowableRaces` & 1101 = 1101;
UPDATE `item_template` SET `AllowableRace` = `AllowableRace` | 256 WHERE `AllowableRace` > 0 AND `entry` IN (1133,1134,5411,5415,5416,5663,8583,8589,8590,8627,16339);
UPDATE `item_template` SET `AllowableRace` = `AllowableRace` | 2097152 WHERE `AllowableRace` > 0 AND `entry` IN (1029,1057,1134,2413,2556,3144,4143,4273,5150,5657,5660,5663,6516,6544,6623,8589,16339);

-- Lettres des maitres de monte (niveaux 20, 40, 60, 70) et griffon spectral de Norfendre, propres a 3.3.5.
UPDATE `mail_level_reward` SET `raceMask` = `raceMask` | 256 WHERE `raceMask` IN (2,690);
UPDATE `mail_level_reward` SET `raceMask` = `raceMask` | 2097152 WHERE `raceMask` IN (1,1101);
UPDATE `spell_area` SET `racemask` = `racemask` | 2097152 WHERE `spell` = 55164 AND `racemask` = 65527;

-- 5. Icone de Swiftness of the Rangers (carquois, comme Turtle ; l image est affichee par le client).
UPDATE `spell_dbc` SET `SpellIconID` = 60000 WHERE `ID` = 652523;
