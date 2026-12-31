-- undo of mod_turtle_shop_003_creatures.sql
SET NAMES utf8mb4;
DELETE FROM `gameobject_template` WHERE `entry` IN (1000333,3000684,3000685);
DELETE FROM `npc_vendor` WHERE `entry` BETWEEN 9996001 AND 9996999;
DELETE FROM `creature_template_model` WHERE `CreatureID` BETWEEN 9996001 AND 9996999;
DELETE FROM `creature_template` WHERE `entry` BETWEEN 9996001 AND 9996999;
