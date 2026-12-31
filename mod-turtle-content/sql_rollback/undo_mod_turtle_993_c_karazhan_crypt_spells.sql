-- undo of mod_turtle_993_c_karazhan_crypt_spells.sql
SET NAMES utf8mb4;
DELETE FROM `spell_bonus_data` WHERE `entry`=666405;
DELETE FROM `skilllineability_dbc` WHERE `ID` IN (23291,23292);
DELETE FROM `spell_dbc` WHERE `ID` BETWEEN 666400 AND 666499;
