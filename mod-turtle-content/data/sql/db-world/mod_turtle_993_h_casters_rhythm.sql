-- mod-turtle-content : casters whose main spell came back without a pause and kept their other spells from being cast. Safe to run again.
SET NAMES utf8mb4;
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND ((`entryorguid`=51280 AND `id`=1) OR (`entryorguid`=60467 AND `id`=2) OR (`entryorguid`=61891 AND `id`=1) OR (`entryorguid`=91291 AND `id`=3) OR (`entryorguid`=91717 AND `id`=2) OR (`entryorguid`=91719 AND `id`=1) OR (`entryorguid`=91738 AND `id`=1) OR (`entryorguid`=91811 AND `id`=2) OR (`entryorguid`=91823 AND `id`=1) OR (`entryorguid`=91852 AND `id`=1) OR (`entryorguid`=91856 AND `id`=2) OR (`entryorguid`=92125 AND `id`=2));
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param6`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(51280,0,1,0,0,0,100,0,0,1000,3600,4200,0,0,11,20297,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Lady Janira - In Combat - Cast 20297 (Turtle spell list 122050)'),
(60467,0,2,0,0,0,100,0,0,0,3600,4200,0,0,11,15242,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Arch Hydromancer Lapidis - In Combat - Cast 15242 (Turtle spell list 94510)'),
(61891,0,1,0,0,0,100,0,0,0,2800,3400,0,0,11,9574,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Ember Talon Drake - In Combat - Cast 9574 (Turtle spell list 180294)'),
(91291,0,3,0,0,0,100,0,0,0,3600,4200,0,0,11,9613,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Sagepaw - In Combat - Cast 9613 (Turtle spell list 4360)'),
(91717,0,2,0,0,0,100,0,0,0,3600,4200,0,0,11,9532,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Belgar - In Combat - Cast 9532 (Turtle spell list 10130)'),
(91719,0,1,0,0,0,100,0,0,0,3600,4200,0,0,11,9672,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Magister Salorn - In Combat - Cast 9672 (Turtle spell list 48020)'),
(91738,0,1,0,0,0,100,0,0,0,3600,4200,0,0,11,20802,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Pesterhide Mystic - In Combat - Cast 20802 (Turtle spell list 4300)'),
(91811,0,2,0,0,0,100,0,0,0,3600,4200,0,0,11,20295,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Hazzuri Hexxer - In Combat - Cast 20295 (Turtle spell list 61880)'),
(91823,0,1,0,0,0,100,0,0,0,3600,4200,0,0,11,20825,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Hazzuri Darkpriest - In Combat - Cast 20825 (Turtle spell list 85260)'),
(91852,0,1,0,0,0,100,0,2000,2000,3600,4200,0,0,11,20793,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Gor''dosh Firethrower - In Combat - Cast 20793 (Turtle spell list 918520)'),
(91856,0,2,0,0,0,100,0,0,0,3600,4200,0,0,11,20295,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Hazzuri Speaker - In Combat - Cast 20295 (Turtle spell list 61880)'),
(92125,0,2,0,0,0,100,0,1000,1000,3600,4200,0,0,11,9053,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Blacktalon Flamecaller - In Combat - Cast 9053 (Turtle spell list 201077)');
