-- undo of mod_turtle_shop_002_spells.sql
SET NAMES utf8mb4;
DELETE FROM `spell_script_names` WHERE `spell_id` BETWEEN 668000 AND 668999;
DELETE FROM `skilllineability_dbc` WHERE `ID` BETWEEN 23700 AND 23999;
DELETE FROM `spell_dbc` WHERE `ID` BETWEEN 668000 AND 668999;
