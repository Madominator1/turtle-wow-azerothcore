-- undo of mod_turtle_994_h_zeppelin_orgrimmar_kargath.sql
SET NAMES utf8mb4;
DELETE FROM `transports` WHERE `guid`=9504;
DELETE FROM `gameobject_template_addon` WHERE `entry`=3009504;
DELETE FROM `gameobject_template` WHERE `entry`=3009504;
DELETE FROM `taxipathnode_dbc` WHERE `PathID`=2053;
DELETE FROM `taxipath_dbc` WHERE `ID`=2053;
