-- mod-turtle-content : three casters of the original world whose main spell kept their other spells from being cast. Safe to run again.
SET NAMES utf8mb4;
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND ((`entryorguid`=1789 AND `id`=0) OR (`entryorguid`=2120 AND `id`=0) OR (`entryorguid`=11663 AND `id`=1));
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param6`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1789,0,0,0,0,0,100,0,0,0,3600,4200,0,0,11,20825,64,0,0,0,0,2,0,0,0,0,0,0,0,0,'Skeletal Acolyte - In Combat CMC - Cast ''Shadow Bolt'''),
(2120,0,0,0,0,0,100,0,0,0,3600,4200,0,0,11,20793,64,0,0,0,0,2,0,0,0,0,0,0,0,0,'Archmage Ataeric - In Combat CMC - Cast ''Fireball'''),
(11663,0,1,0,0,0,100,2,2000,2000,2600,3200,0,0,11,22677,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Flamewaker Healer - In Combat - Cast ''Shadow Bolt'' (Normal Dungeon)');
