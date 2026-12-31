-- undo of mod_turtle_994_i_world_odds_and_ends.sql
SET NAMES utf8mb4;
DELETE FROM `game_event_creature` WHERE `guid` BETWEEN 10040330 AND 10040339;
DELETE FROM `creature` WHERE `guid` BETWEEN 10040330 AND 10040339;
UPDATE `item_template` SET `spellid_2`=0,`spelltrigger_2`=0 WHERE `entry`=1033091;
