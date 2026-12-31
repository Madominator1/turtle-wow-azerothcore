-- undo of mod_turtle_990_a_alahthalas_portal.sql
UPDATE `gameobject_template` SET `displayId`=4393 WHERE `entry`=9995001 AND `displayId`=33277;
DELETE FROM `gameobjectdisplayinfo_dbc` WHERE `ID`=33277;
UPDATE `spell_dbc` SET `SpellIconID`=1486 WHERE `ID`=664679 AND `SpellIconID`=60001;
UPDATE `spell_dbc` SET `SpellIconID`=1479,`SpellVisualID_1`=2254 WHERE `ID`=664681 AND `SpellIconID`=60002;
