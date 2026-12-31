-- undo of mod_turtle_992_b_timbermaw_hold_looks.sql
SET NAMES utf8mb4;
DELETE FROM `creature_model_info` WHERE `DisplayID` BETWEEN 41110 AND 41199;
DELETE FROM `creaturedisplayinfo_dbc` WHERE `ID` BETWEEN 41110 AND 41199;
DELETE FROM `creaturemodeldata_dbc` WHERE `ID` BETWEEN 7410 AND 7449;
