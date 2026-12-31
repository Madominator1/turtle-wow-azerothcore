-- undo of mod_turtle_992_a_timbermaw_hold_map.sql
SET NAMES utf8mb4;
DELETE FROM `instance_template` WHERE `map`=819;
DELETE FROM `graveyard_zone` WHERE `GhostZone`=5640;
DELETE FROM `dungeon_access_template` WHERE `id`=243;
DELETE FROM `areatrigger_teleport` WHERE `ID` in(5957,5958,5959);
DELETE FROM `areatrigger` WHERE `entry` in(5957,5958,5959);
DELETE FROM `wmoareatable_dbc` WHERE `WMOID`=7078;
DELETE FROM `areatable_dbc` WHERE `ID`=5640;
DELETE FROM `mapdifficulty_dbc` WHERE `ID`=1011;
DELETE FROM `map_dbc` WHERE `ID`=819;
