-- undo of mod_turtle_993_a_karazhan_crypt_map.sql
SET NAMES utf8mb4;
DELETE FROM `instance_template` WHERE `map`=800;
DELETE FROM `graveyard_zone` WHERE `GhostZone`=5086;
DELETE FROM `dungeon_access_template` WHERE `id`=242;
DELETE FROM `areatrigger_teleport` WHERE `ID` in(5960,5961);
DELETE FROM `areatrigger` WHERE `entry` in(5960,5961);
DELETE FROM `areatable_dbc` WHERE `ID`=5086;
DELETE FROM `mapdifficulty_dbc` WHERE `ID`=1012;
DELETE FROM `map_dbc` WHERE `ID`=800;
DELETE FROM `gameobjectdisplayinfo_dbc` WHERE `ID` IN (53048,53049,53168,55710,57541,59942,62144);
