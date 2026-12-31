-- undo of mod_turtle_994_j_world_cleanup.sql
SET NAMES utf8mb4;
UPDATE `spell_proc` SET `SpellTypeMask`=1,`SpellPhaseMask`=2 WHERE `SpellId`=666053;
-- its only weapon could not be held
-- item 4294 cannot be held
UPDATE `creature_template` SET `family`=36 WHERE `entry`=61717;
-- menus never shown
DELETE FROM `page_text` WHERE `ID`=50722;
DELETE FROM `reference_loot_template` WHERE `Entry` IN (10000087,10000384,10000501,10000606,10000607,10000617,10001019,10001370,10001397);
