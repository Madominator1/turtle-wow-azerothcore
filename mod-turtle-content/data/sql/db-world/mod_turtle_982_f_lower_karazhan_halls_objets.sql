-- mod-turtle-content : objets de la Lower Karazhan Halls
SET NAMES utf8mb4;
DELETE FROM `item_template` WHERE `entry` IN (58275,61231,61739,1037006,1037011,1041419);
DELETE FROM `item_dbc` WHERE `ID` IN (58275,61231,61739,1037006,1037011,1041419);
DELETE FROM `creature_loot_template` WHERE `Item` IN (58275,61231,61739,1037006,1037011,1041419) AND (`Entry` BETWEEN 61191 AND 61225 OR `Entry` BETWEEN 2000239 AND 2000244);
UPDATE `item_template` SET `itemset`=902 WHERE `entry`=61251;
UPDATE `item_template` SET `spellid_1`=483,`spelltrigger_1`=0,`spellcharges_1`=-1,`spellid_2`=665318,`spelltrigger_2`=6 WHERE `entry`=92025;
UPDATE `item_template` SET `spellid_1`=483,`spelltrigger_1`=0,`spellcharges_1`=-1,`spellid_2`=49360,`spelltrigger_2`=6 WHERE `entry`=92002;
UPDATE `item_template` SET `spellid_1`=483,`spelltrigger_1`=0,`spellcharges_1`=-1,`spellid_2`=49361,`spelltrigger_2`=6 WHERE `entry`=92004;
UPDATE `item_template` SET `maxcount`=1 WHERE `entry`=1051326;
