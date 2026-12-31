-- undo of mod_turtle_987_c_flight_points.sql
DELETE FROM `taxinodes_dbc` WHERE `ID` IN (420,421,422);
DELETE FROM `taxipath_dbc` WHERE `ID` BETWEEN 2070 AND 2077;
DELETE FROM `taxipathnode_dbc` WHERE `ID` BETWEEN 62000 AND 62145;
