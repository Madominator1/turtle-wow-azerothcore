-- undo of mod_turtle_994_a_world_looks.sql
SET NAMES utf8mb4;
DELETE FROM `creature_model_info` WHERE `DisplayID` BETWEEN 41300 AND 41399;
DELETE FROM `gameobjectdisplayinfo_dbc` WHERE `ID` IN (53739,56497,56956,56107,53133,52894,57113,57428,53713,63182);
DELETE FROM `creaturedisplayinfoextra_dbc` WHERE `ID` BETWEEN 26320 AND 26399;
DELETE FROM `creaturedisplayinfo_dbc` WHERE `ID` BETWEEN 41300 AND 41399;
DELETE FROM `creaturemodeldata_dbc` WHERE `ID` BETWEEN 7500 AND 7549;
