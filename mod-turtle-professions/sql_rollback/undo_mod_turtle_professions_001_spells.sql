-- undo of mod_turtle_professions_001_spells.sql
SET NAMES utf8mb4;
DELETE FROM `lock_dbc` WHERE `ID` BETWEEN 2100 AND 2119;
DELETE FROM `spell_script_names` WHERE `spell_id` BETWEEN 667000 AND 667999;
DELETE FROM `spellitemenchantment_dbc` WHERE `ID` BETWEEN 4108 AND 4119;
DELETE FROM `spell_ranks` WHERE `first_spell_id` BETWEEN 667000 AND 667999;
DELETE FROM `skilllineability_dbc` WHERE `ID` BETWEEN 23300 AND 23699;
DELETE FROM `spell_proc` WHERE `SpellId` BETWEEN 667000 AND 667999;
DELETE FROM `spell_dbc` WHERE `ID` BETWEEN 667000 AND 667999 AND `ID`<>667428;
