-- undo of mod_turtle_991_g_tower_of_karazhan_scripts.sql
SET NAMES utf8mb4;
DELETE FROM `creature_loot_template` WHERE `Entry`=2000244 AND `Item`=61231;
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `id`=20 AND `entryorguid` IN (93332,93336,93337,59958,59959);
DELETE FROM `npc_text` WHERE `ID`=98301321;
DELETE FROM `gameobject` WHERE `guid`=10009030;
UPDATE `creature_template` SET `flags_extra`=`flags_extra`&~1 WHERE `entry`=93333;
UPDATE `spell_dbc` SET `ImplicitTargetA_1`=6 WHERE `ID`=664767;
DELETE FROM `areatrigger_scripts` WHERE `entry`=5940;
INSERT INTO `areatrigger_scripts` (`entry`,`ScriptName`) VALUES
(5940,'SmartTrigger');
DELETE FROM `instance_template` WHERE `map`=814;
INSERT INTO `instance_template` (`map`,`parent`,`script`,`allowMount`) VALUES
(814,0,'',0);
DELETE FROM `spell_script_names` WHERE `spell_id` IN (665918,665932,665934,665935,665936,665952);
