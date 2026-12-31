-- undo of mod_turtle_995_e_scythe_and_scenes.sql
SET NAMES utf8mb4;
UPDATE `spell_proc` SET `SpellPhaseMask`=2 WHERE `SpellId` IN (665010,666366,666368,666521);
UPDATE `creature_template` SET `npcflag`=`npcflag`&~1 WHERE `entry` IN (2818,3026,3028,3175,3184,3185,3555,3604,3965,4204,4898,5690,5938,5941,6287,6288,6290,6292,6295,6297,6387,7087,7088,7089,7946,8128,8144,8306,10993,12025,12030,12032,12961,17637,28706);
-- rotations kept
UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID`=80313;
UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID`=41848;
UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID`=41350;
UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID`=41136;
UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID`=41064;
UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID`=40906;
UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID`=40823;
UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID`=40352;
DELETE FROM `gameobject_questender` WHERE `quest` IN (41065,41066,41067,41087,41377,41378,41379,41380,41381,41382,80290,80291,80292);
DELETE FROM `gameobject_queststarter` WHERE `quest` IN (41065,41066,41067,41087,41377,41378,41379,41380,41381,41382,80290,80291,80292);
DELETE FROM `creature_questender` WHERE `quest` IN (41065,41066,41067,41087,41377,41378,41379,41380,41381,41382,80290,80291,80292);
DELETE FROM `creature_queststarter` WHERE `quest` IN (41065,41066,41067,41087,41377,41378,41379,41380,41381,41382,80290,80291,80292);
DELETE FROM `quest_request_items` WHERE `ID` IN (41065,41066,41067,41087,41377,41378,41379,41380,41381,41382,80290,80291,80292);
DELETE FROM `quest_offer_reward` WHERE `ID` IN (41065,41066,41067,41087,41377,41378,41379,41380,41381,41382,80290,80291,80292);
DELETE FROM `quest_template_addon` WHERE `ID` IN (41065,41066,41067,41087,41377,41378,41379,41380,41381,41382,80290,80291,80292);
DELETE FROM `quest_template` WHERE `ID` IN (41065,41066,41067,41087,41377,41378,41379,41380,41381,41382,80290,80291,80292);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=1242 AND `SourceEntry`=0;
DELETE FROM `gossip_menu_option` WHERE `MenuID`=4519 AND `OptionID`=3;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=4519 AND `SourceEntry`=3;
DELETE FROM `gossip_menu_option` WHERE `MenuID`=1242 AND `OptionID`=0;
DELETE FROM `npc_text` WHERE `ID` IN (9070000,9070001,9070002);
DELETE FROM `gameobject` WHERE `guid` BETWEEN 10080360 AND 10080362;
UPDATE `gameobject_template` SET `ScriptName`='' WHERE `entry`=31511;
DELETE FROM `gameobject_template` WHERE `entry` IN (1000312,1181583,1181584,3000240,3000241);
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data3`,`Data4`,`Data5`,`Data6`,`Data7`,`Data8`,`Data9`,`Data10`,`Data11`,`Data12`,`Data13`,`Data14`,`Data15`,`Data16`,`Data17`,`Data18`,`Data19`,`Data20`,`Data21`,`Data22`,`Data23`,`AIName`,`ScriptName`,`VerifiedBuild`) VALUES
(1000312,2,6291,'Something sparkling in the bottom...','','','',1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',0),
(1181583,2,2652,'Ancient Thalassian Tablet','','','',1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',0),
(1181584,2,9209,'Thalo''s Skeleton','','','',1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',0);
DELETE FROM `item_loot_template` WHERE `Entry`=1041423;
DELETE FROM `creature_loot_template` WHERE `Entry`=2000239 AND `Item`=1041419;
DELETE FROM `creature_loot_template` WHERE `Entry`=61191 AND `Item`=1041419;
DELETE FROM `creature_loot_template` WHERE `Entry`=11583 AND `Item`=1061760;
DELETE FROM `creature_loot_template` WHERE `Entry`=2000131;
DELETE FROM `creature_loot_template` WHERE `Entry`=91808;
DELETE FROM `creature_text` WHERE `CreatureID` IN (5885,61608,91808);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(61608,0,0,'Give up the Scythe, and you may yet be spared.',12,0,100,0,0,0,0,0,'Dark Rider'),
(61608,1,0,'We will find you...',12,0,100,0,0,0,0,0,'Dark Rider'),
(91808,0,0,'Leave this place! Leave! It took us, it will take you!',14,0,100,0,0,0,0,0,'Highborne Wraith');
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (3387,5885,61608,91808,70891);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param6`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3387,0,0,1,62,0,100,0,1242,0,0,0,0,0,11,16618,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'Jorn Skyseer - another Blessing of the Wind'),
(3387,0,1,0,61,0,100,0,0,0,0,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'Jorn Skyseer - closes the window'),
(61608,0,0,0,0,0,100,0,0,0,24000,24000,0,0,11,11713,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Dark Rider - Curse of Agony'),
(61608,0,1,0,0,0,100,0,3000,3000,17000,17000,0,0,11,25309,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Dark Rider - Immolate'),
(61608,0,2,0,4,0,100,0,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Dark Rider - speaks on aggro'),
(61608,0,3,0,6,0,100,0,0,0,0,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Dark Rider - speaks on death'),
(70891,0,0,0,0,0,100,0,2000,18000,120000,125000,0,0,11,7102,0,0,0,0,0,5,0,1,0,0,0,0,0,0,'Blood of Shalla''Aran - Contagion of Rot'),
(91808,0,0,0,0,0,100,0,2000,18000,120000,125000,0,0,11,7102,0,0,0,0,0,5,0,1,0,0,0,0,0,0,'Highborne Wraith - Contagion of Rot'),
(91808,0,1,0,4,0,100,0,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Highborne Wraith - speaks on aggro');
DELETE FROM `creature_immunities` WHERE `ID` IN (61608,91808,70891,51599);
DELETE FROM `creature_equip_template` WHERE `CreatureID` IN (61608,91808,70891,51599);
DELETE FROM `creature_template_movement` WHERE `CreatureId` IN (61608,91808,70891,51599);
DELETE FROM `creature_template_resistance` WHERE `CreatureID` IN (61608,91808,70891,51599);
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (61608,91808,70891,51599);
DELETE FROM `creature_template` WHERE `entry` IN (61608,91808,70891,51599);
UPDATE `creature_template` SET `AIName`='' WHERE `entry`=3387;
UPDATE `creature_template` SET `AIName`='' WHERE `entry`=5885;
