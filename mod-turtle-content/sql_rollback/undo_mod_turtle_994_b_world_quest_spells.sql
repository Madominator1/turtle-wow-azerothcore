-- undo of mod_turtle_994_b_world_quest_spells.sql
SET NAMES utf8mb4;
DELETE FROM `spell_script_names` WHERE `ScriptName`='spell_turtle_glyph_of_the_white_stag';
DELETE FROM `spell_script_names` WHERE `spell_id` BETWEEN 666500 AND 666599;
DELETE FROM `spell_proc` WHERE `SpellId` BETWEEN 666500 AND 666599;
DELETE FROM `spell_dbc` WHERE `ID` BETWEEN 666500 AND 666599;
