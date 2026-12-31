-- undo of mod_turtle_992_g_timbermaw_hold_scripts.sql
SET NAMES utf8mb4;
UPDATE `spell_dbc` SET `ImplicitTargetA_1`=18 WHERE `ID`=666240;
DELETE FROM `spell_proc` WHERE `SpellId`=666378;
DELETE FROM `spell_script_names` WHERE `ScriptName`='spell_turtle_ancient_rites_feral_spirit';
DELETE FROM `spell_script_names` WHERE `ScriptName`='spell_turtle_glyph_of_the_tainted_wild_god';
DELETE FROM `spell_script_names` WHERE `spell_id` BETWEEN 666100 AND 666399;
