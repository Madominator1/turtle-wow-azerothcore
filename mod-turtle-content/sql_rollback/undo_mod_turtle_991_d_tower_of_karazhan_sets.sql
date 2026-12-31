-- undo of mod_turtle_991_d_tower_of_karazhan_sets.sql
SET NAMES utf8mb4;
-- item 92008 goes away with 991_c
-- item 92007 goes away with 991_c
-- item 92006 goes away with 991_c
-- item 92005 goes away with 991_c
DELETE FROM `spellitemenchantment_dbc` WHERE `ID` IN (4104,4105,4106,4107);
DELETE FROM `itemset_dbc` WHERE `ID` IN (910,911,912,913,914,915,916,917,918,919,920,921,922,923,924,925,926,927,928);
DELETE FROM `spell_proc` WHERE `SpellId` BETWEEN 666040 AND 666072;
DELETE FROM `spell_dbc` WHERE `ID` BETWEEN 666040 AND 666072;
