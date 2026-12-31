-- Lot 6: the new ships are announced at the docks
SET NAMES utf8mb4;
UPDATE `npc_text` SET `text0_0`=REPLACE(`text0_0`,' Safe journeys to you!',' The Windrunner, moored along the side of that same pier, sails to Alah''Thalas in the Thalassian Highlands. Safe journeys to you!') WHERE `ID`=5480 AND `text0_0` NOT LIKE '%Alah''Thalas%';
UPDATE `broadcast_text` SET `MaleText`=REPLACE(`MaleText`,' Safe journeys to you!',' The Windrunner, moored along the side of that same pier, sails to Alah''Thalas in the Thalassian Highlands. Safe journeys to you!') WHERE `ID`=8106 AND `MaleText` NOT LIKE '%Alah''Thalas%';
DELETE FROM `gameobject_template` WHERE `entry` IN (3009511,3009512,3009513);
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`size`,`Data0`) VALUES (3009511,5,308,'Boat to Moonhoof Village',1,1),(3009512,5,308,'Boat to Shadowprey Village',1,1),(3009513,5,55529,'Dock Signpost',1,0);
DELETE FROM `gameobject` WHERE `guid` BETWEEN 9795011 AND 9795014;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`spawnMask`,`phaseMask`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`) VALUES
(9795011,3009511,1,1,1,-1745,3240,7.1,0.61,0.3003,0.9539,120,100,1),(9795012,3009512,1,1,1,8195,-6741,7.5,3.163,0.9999,-0.0107,120,100,1),
(9795013,3009513,1,1,1,-1745,3240,4.75,0.61,0.3003,0.9539,120,100,1),(9795014,3009513,1,1,1,8195,-6741,5.17,3.163,0.9999,-0.0107,120,100,1);
