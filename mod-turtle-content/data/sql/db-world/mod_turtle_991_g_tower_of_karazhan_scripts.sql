-- mod-turtle-content : links between the Tower of Karazhan data and its scripts. Safe to run again.
SET NAMES utf8mb4;
DELETE FROM `spell_script_names` WHERE `spell_id` IN (665918,665932,665934,665935,665936,665952);
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(665918,'spell_turtle_doom_of_medivh'),
(665932,'spell_turtle_waking_nightmare'),
(665934,'spell_turtle_vampiric_aura'),
(665935,'spell_turtle_curse_of_outland'),
(665936,'spell_turtle_curse_of_outland'),
(665952,'spell_turtle_rain_of_outland');
-- who is dead, and the way to Outland
DELETE FROM `instance_template` WHERE `map`=814;
INSERT INTO `instance_template` (`map`,`parent`,`script`,`allowMount`) VALUES
(814,0,'turtle_instance_tower_of_karazhan',0);
-- the entrance asks for the Upper Karazhan Tower Key (TurtleContent.KarazhanTowerKey)
DELETE FROM `areatrigger_scripts` WHERE `entry`=5940;
INSERT INTO `areatrigger_scripts` (`entry`,`ScriptName`) VALUES
(5940,'turtle_at_tower_of_karazhan');
-- Arcane Missiles of Incantagos: each missile flies to the player she channels on, not to herself
UPDATE `spell_dbc` SET `ImplicitTargetA_1`=77 WHERE `ID`=664767;
UPDATE `creature_template` SET `flags_extra`=`flags_extra`|1 WHERE `entry`=93333;
-- the Gate of Desolation
DELETE FROM `gameobject` WHERE `guid`=10009030;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnMask`,`phaseMask`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`VerifiedBuild`,`Comment`) VALUES
(10009030,5000241,814,0,0,1,1,-7234.0,-2881.8,12.6,0,0,0,0,1,180,100,1,'',0,'turtle Tower of Karazhan: seen once Kruul is dead');
DELETE FROM `npc_text` WHERE `ID`=98301321;
INSERT INTO `npc_text` (`ID`,`text0_0`,`text0_1`,`BroadcastTextID0`,`lang0`,`Probability0`,`em0_0`,`em0_1`,`em0_2`,`em0_3`,`em0_4`,`em0_5`,`text1_0`,`text1_1`,`BroadcastTextID1`,`lang1`,`Probability1`,`em1_0`,`em1_1`,`em1_2`,`em1_3`,`em1_4`,`em1_5`,`text2_0`,`text2_1`,`BroadcastTextID2`,`lang2`,`Probability2`,`em2_0`,`em2_1`,`em2_2`,`em2_3`,`em2_4`,`em2_5`,`text3_0`,`text3_1`,`BroadcastTextID3`,`lang3`,`Probability3`,`em3_0`,`em3_1`,`em3_2`,`em3_3`,`em3_4`,`em3_5`,`text4_0`,`text4_1`,`BroadcastTextID4`,`lang4`,`Probability4`,`em4_0`,`em4_1`,`em4_2`,`em4_3`,`em4_4`,`em4_5`,`text5_0`,`text5_1`,`BroadcastTextID5`,`lang5`,`Probability5`,`em5_0`,`em5_1`,`em5_2`,`em5_3`,`em5_4`,`em5_5`,`text6_0`,`text6_1`,`BroadcastTextID6`,`lang6`,`Probability6`,`em6_0`,`em6_1`,`em6_2`,`em6_3`,`em6_4`,`em6_5`,`text7_0`,`text7_1`,`BroadcastTextID7`,`lang7`,`Probability7`,`em7_0`,`em7_1`,`em7_2`,`em7_3`,`em7_4`,`em7_5`,`VerifiedBuild`) VALUES
(98301321,'The orb swirls with dark and foul magic. All around the fabric of reality is being broken. It is obvious the power of this artifact has been left to linger far too long.','The orb swirls with dark and foul magic. All around the fabric of reality is being broken. It is obvious the power of this artifact has been left to linger far too long.',0,0,1,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,0,0);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `id`=20 AND `entryorguid` IN (93332,93336,93337,59958,59959);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param6`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(93332,0,20,0,54,0,100,0,0,0,0,0,0,0,38,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Tower of Karazhan - joins the fight'),
(93336,0,20,0,54,0,100,0,0,0,0,0,0,0,38,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Tower of Karazhan - joins the fight'),
(93337,0,20,0,54,0,100,0,0,0,0,0,0,0,38,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Tower of Karazhan - joins the fight'),
(59958,0,20,0,54,0,100,0,0,0,0,0,0,0,11,665964,2,0,0,0,0,1,0,0,0,0,0,0,0,0,'Tower of Karazhan - Crash Landing'),
(59959,0,20,0,54,0,100,0,0,0,0,0,0,0,11,665964,2,0,0,0,0,1,0,0,0,0,0,0,0,0,'Tower of Karazhan - Crash Landing');
-- Moroes carries the Key to the Upper Chambers
DELETE FROM `creature_loot_template` WHERE `Entry`=2000244 AND `Item`=61231;
INSERT INTO `creature_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(2000244,61231,0,100,1,1,0,1,1,'Moroes - Key to the Upper Chambers (quest 40818)');
