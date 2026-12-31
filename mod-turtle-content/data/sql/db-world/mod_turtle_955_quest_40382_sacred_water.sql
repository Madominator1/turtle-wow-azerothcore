-- mod-turtle-content 955: quest 40382 "Sacred Waters of Eldre'thalas" (Feralas)
-- Port of Turtle's C++ script go_sacred_water (alahthalas.cpp) to SmartAI.
-- Before: creature 60318 (credit) did not exist, so the objective was ignored and the
-- quest could be turned in without doing anything. Now the event works like Turtle:
-- use the Bowl of Sacred Water -> Vestia comes and channels -> 3 Furious Ogres and
-- Tu'whak attack -> after ~103 s the player (and group) gets the credit.
-- New IDs: creatures 60318/60430/60431/60666, npc_text + gossip_menu 100304,
-- smart_scripts 2010815 / 60666 / 60431 / 201081500 / 6066600.

-- creatures (cloned from stock 3.3.5 creatures, then renamed like Turtle)
DELETE FROM `creature_template` WHERE `entry` IN (60318, 60430, 60431, 60666);
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (60318, 60430, 60431, 60666);

DROP TEMPORARY TABLE IF EXISTS `tmp_ct955`;
CREATE TEMPORARY TABLE `tmp_ct955` SELECT * FROM `creature_template` WHERE `entry` IN (7878, 5238, 5241, 1352);
UPDATE `tmp_ct955` SET `entry` = 60666, `npcflag` = 0, `gossip_menu_id` = 0, `AIName` = 'SmartAI', `ScriptName` = '' WHERE `entry` = 7878;
UPDATE `tmp_ct955` SET `entry` = 60430, `name` = 'Furious Ogre', `subname` = NULL, `minlevel` = 40, `maxlevel` = 40, `AIName` = '', `ScriptName` = '' WHERE `entry` = 5238;
UPDATE `tmp_ct955` SET `entry` = 60431, `name` = 'Tu''whak', `subname` = NULL, `minlevel` = 45, `maxlevel` = 45, `AIName` = 'SmartAI', `ScriptName` = '' WHERE `entry` = 5241;
UPDATE `tmp_ct955` SET `entry` = 60318, `name` = 'quest_40382_dummy_trigger', `subname` = NULL, `npcflag` = 0, `faction` = 35, `AIName` = '', `ScriptName` = '', `flags_extra` = 128, `lootid` = 0 WHERE `entry` = 1352;
INSERT INTO `creature_template` SELECT * FROM `tmp_ct955`;
DROP TEMPORARY TABLE `tmp_ct955`;

INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`, `VerifiedBuild`) VALUES
(60666, 0, 6986, 1, 1, 0),
(60430, 0, 11533, 1, 1, 0),
(60431, 0, 11561, 1, 1, 0),
(60318, 0, 328, 1, 1, 0);

-- gossip on the Bowl of Sacred Water (only while 40382 is in progress and no event is running)
DELETE FROM `npc_text` WHERE `ID` = 100304;
INSERT INTO `npc_text` (`ID`, `text0_0`, `text0_1`, `Probability0`) VALUES
(100304, 'The water in the bowl is murky and defiled.', 'The water in the bowl is murky and defiled.', 1);
DELETE FROM `gossip_menu` WHERE `MenuID` = 100304;
INSERT INTO `gossip_menu` (`MenuID`, `TextID`) VALUES (100304, 100304);
DELETE FROM `gossip_menu_option` WHERE `MenuID` = 100304;
INSERT INTO `gossip_menu_option` (`MenuID`, `OptionID`, `OptionIcon`, `OptionText`, `OptionBroadcastTextID`, `OptionType`, `OptionNpcFlag`, `ActionMenuID`, `ActionPoiID`, `BoxCoded`, `BoxMoney`, `BoxText`, `BoxBroadcastTextID`, `VerifiedBuild`) VALUES
(100304, 0, 0, 'Use Bowl of Sacred Water.', 0, 1, 1, 0, 0, 0, 0, NULL, 0, 0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` = 100304;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(15, 100304, 0, 0, 0, 9, 0, 40382, 0, 0, 0, 0, 0, '', 'Bowl of Sacred Water - quest 40382 taken'),
(15, 100304, 0, 0, 0, 29, 0, 60666, 40, 0, 1, 0, 0, '', 'Bowl of Sacred Water - event not already running');

UPDATE `gameobject_template` SET `Data3` = 100304, `AIName` = 'SmartGameObjectAI', `ScriptName` = '' WHERE `entry` = 2010815;

-- texts
DELETE FROM `creature_text` WHERE `CreatureID` IN (60666, 60431);
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(60666, 0, 0, 'This is it, keep me safe!', 12, 0, 100, 0, 0, 0, 0, 0, 'Vestia Moonspear - 40382'),
(60666, 1, 0, 'Mother moon, I call upon you to restore this sacred water, our negligence caused this defilement to happen and we humbly beg your giveness.', 12, 0, 100, 0, 0, 0, 0, 0, 'Vestia Moonspear - 40382'),
(60666, 2, 0, 'Bless us with the light of the moon and restore these waters to their former glory so that your love can be shared even to our wayward kin!', 12, 0, 100, 0, 0, 0, 0, 0, 'Vestia Moonspear - 40382'),
(60666, 3, 0, 'It is done. Please go back to Feathermoon Stronghold. I shall meet you there.', 12, 0, 100, 0, 0, 0, 0, 0, 'Vestia Moonspear - 40382'),
(60431, 0, 0, 'Tu''whak smack tiny people! Leave Tu''whak toilet alone!', 14, 0, 100, 0, 0, 0, 0, 0, 'Tu''whak - 40382');

-- SmartAI
DELETE FROM `smart_scripts` WHERE (`entryorguid` = 2010815 AND `source_type` = 1) OR (`entryorguid` IN (60666, 60431) AND `source_type` = 0) OR (`entryorguid` IN (201081500, 6066600) AND `source_type` = 9);
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param6`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
-- Bowl of Sacred Water
(2010815, 1, 0, 0, 62, 0, 100, 0, 100304, 0, 0, 0, 0, 0, 72, 0, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 0, 'Bowl of Sacred Water - On gossip select - Close gossip'),
(2010815, 1, 1, 0, 62, 0, 100, 0, 100304, 0, 0, 0, 0, 0, 64, 1, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 0, 'Bowl of Sacred Water - On gossip select - Store player'),
(2010815, 1, 2, 0, 62, 0, 100, 0, 100304, 0, 0, 0, 0, 0, 80, 201081500, 2, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Bowl of Sacred Water - On gossip select - Start event'),
(201081500, 9, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 12, 60666, 3, 180000, 0, 0, 0, 8, 0, 0, 0, 0, -4496.34, 1281.63, 127.91, 4.25, 'Sacred Water event - Summon Vestia'),
(201081500, 9, 1, 0, 0, 0, 100, 0, 15000, 15000, 0, 0, 0, 0, 12, 60430, 2, 120000, 1, 0, 0, 8, 0, 0, 0, 0, -4496.34, 1281.63, 127.91, 4.25, 'Sacred Water event - Furious Ogre 1'),
(201081500, 9, 2, 0, 0, 0, 100, 0, 15000, 15000, 0, 0, 0, 0, 12, 60430, 2, 120000, 1, 0, 0, 8, 0, 0, 0, 0, -4496.34, 1281.63, 127.91, 4.25, 'Sacred Water event - Furious Ogre 2'),
(201081500, 9, 3, 0, 0, 0, 100, 0, 15000, 15000, 0, 0, 0, 0, 12, 60430, 2, 120000, 1, 0, 0, 8, 0, 0, 0, 0, -4496.34, 1281.63, 127.91, 4.25, 'Sacred Water event - Furious Ogre 3'),
(201081500, 9, 4, 0, 0, 0, 100, 0, 15000, 15000, 0, 0, 0, 0, 12, 60431, 2, 120000, 1, 0, 0, 8, 0, 0, 0, 0, -4496.34, 1281.63, 127.91, 4.25, 'Sacred Water event - Tu''whak'),
(201081500, 9, 5, 0, 0, 0, 100, 0, 43000, 43000, 0, 0, 0, 0, 33, 60318, 0, 0, 0, 0, 0, 12, 1, 0, 0, 0, 0, 0, 0, 0, 'Sacred Water event - Credit the player'),
(201081500, 9, 6, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 33, 60318, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 'Sacred Water event - ... and the group'),
-- Vestia Moonspear (event)
(60666, 0, 0, 0, 54, 0, 100, 0, 0, 0, 0, 0, 0, 0, 80, 6066600, 2, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Vestia Moonspear - Just summoned - Start event'),
(6066600, 9, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 59, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Vestia - Walk'),
(6066600, 9, 1, 0, 0, 0, 100, 0, 5000, 5000, 0, 0, 0, 0, 69, 1, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, -4505.66, 1265.37, 127.57, 0, 'Vestia - Move to the bowl'),
(6066600, 9, 2, 0, 0, 0, 100, 0, 8000, 8000, 0, 0, 0, 0, 11, 23017, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Vestia - Arcane Channeling'),
(6066600, 9, 3, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Vestia - Say 0'),
(6066600, 9, 4, 0, 0, 0, 100, 0, 18000, 18000, 0, 0, 0, 0, 11, 23017, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Vestia - Arcane Channeling'),
(6066600, 9, 5, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Vestia - Say 1'),
(6066600, 9, 6, 0, 0, 0, 100, 0, 15000, 15000, 0, 0, 0, 0, 11, 23017, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Vestia - Arcane Channeling'),
(6066600, 9, 7, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 1, 2, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Vestia - Say 2'),
(6066600, 9, 8, 0, 0, 0, 100, 0, 54000, 54000, 0, 0, 0, 0, 11, 1449, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Vestia - Arcane Explosion'),
(6066600, 9, 9, 0, 0, 0, 100, 0, 3000, 3000, 0, 0, 0, 0, 5, 16, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Vestia - Kneel'),
(6066600, 9, 10, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 1, 3, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Vestia - Say 3'),
-- Tu'whak
(60431, 0, 0, 0, 54, 0, 100, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Tu''whak - Just summoned - Yell');
