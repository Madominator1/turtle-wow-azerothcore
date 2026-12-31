-- undo of mod_turtle_991_a_tower_of_karazhan_spells.sql
SET NAMES utf8mb4;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry` BETWEEN 665914 AND 666030;
DELETE FROM `spell_dbc` WHERE `ID` BETWEEN 665914 AND 666030;
