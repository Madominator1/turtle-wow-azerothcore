-- undo of mod_turtle_993_b_karazhan_crypt_looks.sql
SET NAMES utf8mb4;
DELETE FROM `creature_model_info` WHERE `DisplayID` BETWEEN 41200 AND 41299;
DELETE FROM `creaturedisplayinfo_dbc` WHERE `ID` BETWEEN 41200 AND 41299;
DELETE FROM `creaturemodeldata_dbc` WHERE `ID` BETWEEN 7450 AND 7499;
