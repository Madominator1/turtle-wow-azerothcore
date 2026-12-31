-- Quests of the last lots that goblins and high elves could not take, chains that had lost a link, and the three
-- librams Lorekeeper Lydros offered twice.
-- Goblin = 256, High Elf = 2097152: the lots loaded after mod_turtle_950 missed the two new races.
UPDATE `quest_template` SET `AllowableRaces`=2098253 WHERE `AllowableRaces`=1101 AND `ID` IN (40106,40107,40273,40316,40317,40428,40432,40819,41148,41149,41377,41378,41379,41859,80290,80291,80292);
UPDATE `quest_template` SET `AllowableRaces`=946 WHERE `AllowableRaces`=690 AND `ID` IN (39999,40114,40115,40309,40310,40822,41380,41381,41382,41941,41942,41987,42009,55049,80304);
-- Tome of Portals: Theramore / Stonard
UPDATE `item_template` SET `AllowableRace`=2098253 WHERE `entry`=92002 AND `AllowableRace`=1101;
UPDATE `item_template` SET `AllowableRace`=946 WHERE `entry`=92004 AND `AllowableRace`=690;
-- Chains: the next quest did not exist yet when these were loaded.
UPDATE `quest_template_addon` SET `NextQuestID`=39999 WHERE `ID`=39998;
UPDATE `quest_template_addon` SET `NextQuestID`=41369 WHERE `ID`=41015;
UPDATE `quest_template_addon` SET `NextQuestID`=41370 WHERE `ID`=41369;
UPDATE `quest_template` SET `RewardNextQuest`=41369 WHERE `ID`=41015;
UPDATE `quest_template` SET `RewardNextQuest`=41324 WHERE `ID`=41323;
UPDATE `quest_template` SET `RewardNextQuest`=41351 WHERE `ID`=41350;
UPDATE `quest_template` SET `RewardNextQuest`=41366 WHERE `ID`=41365;
UPDATE `quest_template` SET `RewardNextQuest`=41370 WHERE `ID`=41369;
UPDATE `quest_template` SET `RewardNextQuest`=41374 WHERE `ID`=41373;
UPDATE `quest_template` SET `RewardNextQuest`=41384 WHERE `ID`=41383;
UPDATE `quest_template` SET `RewardNextQuest`=60116 WHERE `ID`=60117;
UPDATE `quest_template` SET `RewardNextQuest`=80411 WHERE `ID`=80410;
-- Libram of Rapidity / Focus / Protection: AzerothCore already offers 7483-7485 to both sides.
DELETE FROM `creature_queststarter` WHERE `quest` IN (7478,7479,7480);
DELETE FROM `creature_questender` WHERE `quest` IN (7478,7479,7480);
DELETE FROM `quest_offer_reward` WHERE `ID` IN (7478,7479,7480);
DELETE FROM `quest_request_items` WHERE `ID` IN (7478,7479,7480);
DELETE FROM `quest_template_addon` WHERE `ID` IN (7478,7479,7480);
DELETE FROM `quest_template` WHERE `ID` IN (7478,7479,7480);
