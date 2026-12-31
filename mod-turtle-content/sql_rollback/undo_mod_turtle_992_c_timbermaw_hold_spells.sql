-- undo of mod_turtle_992_c_timbermaw_hold_spells.sql
SET NAMES utf8mb4;
UPDATE `spell_dbc` SET `SpellVisualID_1`=7938 WHERE `ID`=665987;
UPDATE `spell_dbc` SET `SpellVisualID_1`=7964 WHERE `ID`=665939;
UPDATE `spell_dbc` SET `SpellVisualID_1`=7965 WHERE `ID`=665932;
UPDATE `spell_dbc` SET `SpellVisualID_1`=7968 WHERE `ID`=665924;
UPDATE `spell_dbc` SET `SpellVisualID_1`=7967 WHERE `ID`=665923;
UPDATE `spell_dbc` SET `SpellVisualID_1`=7937 WHERE `ID`=664738;
UPDATE `spell_dbc` SET `SpellVisualID_1`=7983 WHERE `ID`=664735;
UPDATE `spell_dbc` SET `SpellVisualID_1`=7969 WHERE `ID`=664730;
UPDATE `spell_dbc` SET `SpellVisualID_1`=7970 WHERE `ID`=664726;
UPDATE `spell_dbc` SET `SpellVisualID_1`=7966 WHERE `ID`=664725;
DELETE FROM `spell_proc` WHERE `SpellId` BETWEEN 666100 AND 666399;
DELETE FROM `spell_dbc` WHERE `ID` BETWEEN 666100 AND 666399;
