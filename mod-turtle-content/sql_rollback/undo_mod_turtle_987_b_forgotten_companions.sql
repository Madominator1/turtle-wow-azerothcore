-- undo of mod_turtle_987_b_forgotten_companions.sql
SET NAMES utf8mb4;
DELETE FROM `spell_dbc` WHERE `ID` IN (665912,665913);
DELETE FROM `creature_template` WHERE `entry` IN (9995204,9995205);
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (9995204,9995205);
DELETE FROM `item_template` WHERE `entry` IN (1037006,1037011);
DELETE FROM `item_dbc` WHERE `ID` IN (1037006,1037011);
DELETE FROM `skilllineability_dbc` WHERE `ID` IN (23289,23290);
DELETE FROM `creature_loot_template` WHERE `Item` IN (1037006,1037011) AND `Entry` IN (61206,61208,61221);
