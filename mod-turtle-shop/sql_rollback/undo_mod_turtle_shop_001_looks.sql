-- undo of mod_turtle_shop_001_looks.sql
SET NAMES utf8mb4;
DELETE FROM `creature_model_info` WHERE `DisplayID` BETWEEN 41400 AND 41499;
DELETE FROM `creaturedisplayinfo_dbc` WHERE `ID` BETWEEN 41400 AND 41499;
DELETE FROM `creaturemodeldata_dbc` WHERE `ID` BETWEEN 7510 AND 7549;
