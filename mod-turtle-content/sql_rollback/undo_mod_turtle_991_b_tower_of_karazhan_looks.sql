-- undo of mod_turtle_991_b_tower_of_karazhan_looks.sql
SET NAMES utf8mb4;
DELETE FROM `creature_model_info` WHERE `DisplayID` IN (41100,41101,41104,41102,41103);
DELETE FROM `gameobjectdisplayinfo_dbc` WHERE `ID` IN (82831);
DELETE FROM `creaturedisplayinfoextra_dbc` WHERE `ID` IN (26300,26301);
DELETE FROM `creaturedisplayinfo_dbc` WHERE `ID` IN (41100,41101,41104,41102,41103);
DELETE FROM `creaturemodeldata_dbc` WHERE `ID` IN (7400,7401,7402);
