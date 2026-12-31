-- mod-turtle-content : Kwee Q. Peddlefeet during Love is in the Air, the Totemic Slam bonus of the Totem of Ancient Rites. Safe to run again.
SET NAMES utf8mb4;
DELETE FROM `creature` WHERE `guid` BETWEEN 10040330 AND 10040339;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnMask`,`phaseMask`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`dynamicflags`,`ScriptName`,`VerifiedBuild`,`CreateObject`,`Comment`) VALUES
(10040330,16075,1,0,0,1,1,0,-1199.99,-118.787,163.882,3.10669,120,0,0,1,0,0,0,0,0,'',52237,1,'turtle 994: Kwee Q. Peddlefeet (tw guid 3485)'),
(10040331,16075,1,0,0,1,1,0,1929.58,-4137.4,40.4708,4.17134,120,0,0,1,0,0,0,0,0,'',52237,1,'turtle 994: Kwee Q. Peddlefeet (tw guid 3486)'),
(10040332,16075,1,0,0,1,1,0,9670.28,2534.94,1360.08,5.34071,120,0,0,1,0,0,0,0,0,'',52237,1,'turtle 994: Kwee Q. Peddlefeet (tw guid 3487)'),
(10040333,16075,0,0,0,1,1,0,-8435.29,323.431,121.829,1.7526,120,0,0,1,0,0,0,0,0,'',52237,1,'turtle 994: Kwee Q. Peddlefeet (tw guid 3488)'),
(10040334,16075,0,0,0,1,1,0,-4867.87,-1032.22,502.273,5.49779,120,0,0,1,0,0,0,0,0,'',52237,1,'turtle 994: Kwee Q. Peddlefeet (tw guid 3489)'),
(10040335,16075,0,0,0,1,1,0,1302.19,343.649,-64.944,1.55334,120,0,0,1,0,0,0,0,0,'',52237,1,'turtle 994: Kwee Q. Peddlefeet (tw guid 3490)');
DELETE FROM `game_event_creature` WHERE `guid` BETWEEN 10040330 AND 10040339;
INSERT INTO `game_event_creature` (`eventEntry`,`guid`) VALUES
(8,10040330),
(8,10040331),
(8,10040332),
(8,10040333),
(8,10040334),
(8,10040335);
UPDATE `item_template` SET `spellid_2`=666562,`spelltrigger_2`=1 WHERE `entry`=1033091 AND `spellid_2` IN (0,666562);
