-- Undo of mod_turtle_985_*.sql
UPDATE `gameobject_template` SET `Data2`=0 WHERE `entry` IN (2010824,2010918,2010919,3000224,3000225,3000246,3000284,3000510);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=3000246 AND `SourceId`=1 AND `SourceGroup` IN (902,903);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=3000284 AND `SourceId`=1 AND `SourceGroup`=2 AND `ConditionTypeOrReference`=47;
DELETE FROM `gameobject` WHERE `guid`=9450245;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnMask`,`phaseMask`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`VerifiedBuild`,`Comment`) VALUES
(9450245,2006554,0,0,0,1,1,3417.48,-4449.04,130.5,1.62965,0,0,0.678847,-0.734279,25,100,1,'',0,'turtle 080_eastern_plaguelands: World LORDAERON PLAGUELAND PASSIVEDOODADS TreeBarrier TreeBa (tw guid 4005587)');
