-- mod-turtle-content : the mage spells to Alah'Thalas have Turtle's own icons, and the portal shows Alah'Thalas instead of Darnassus. Safe to run again.
SET NAMES utf8mb4;
DELETE FROM `gameobjectdisplayinfo_dbc` WHERE `ID`=33277;
INSERT INTO `gameobjectdisplayinfo_dbc` (`ID`,`ModelName`,`Sound_1`,`Sound_2`,`Sound_3`,`Sound_4`,`Sound_5`,`Sound_6`,`Sound_7`,`Sound_8`,`Sound_9`,`Sound_10`,`GeoBoxMinX`,`GeoBoxMinY`,`GeoBoxMinZ`,`GeoBoxMaxX`,`GeoBoxMaxY`,`GeoBoxMaxZ`,`ObjectEffectPackageID`) VALUES
(33277,'World\\Generic\\ActiveDoodads\\SpellPortals\\MagePortal_Alahthalas.mdx',0,0,9869,0,0,0,0,0,0,0,0,-1.56141,0.175986,0,1.56141,3.64843,0);
UPDATE `gameobject_template` SET `displayId`=33277 WHERE `entry`=9995001 AND `displayId`=4393;
UPDATE `spell_dbc` SET `SpellIconID`=60001 WHERE `ID`=664679 AND `SpellIconID`=1486;
UPDATE `spell_dbc` SET `SpellIconID`=60002,`SpellVisualID_1`=2186 WHERE `ID`=664681 AND `SpellIconID`=1479;
