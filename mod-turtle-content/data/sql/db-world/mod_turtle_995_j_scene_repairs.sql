-- mod-turtle-content : scenes which could not be finished. Safe to run again.
-- 1. After the scene of Fearoth (quest 40214), Insom'ni stayed 210 yards away for ever and nobody could take or hand in his quests.
-- He paces as on Turtle, then walks back to his post one minute later. Safe to run again.
DELETE FROM `smart_scripts` WHERE `source_type`=9 AND `entryorguid`=6044603;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param6`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(6044603,9,0,0,0,0,100,0,0,0,0,0,0,0,48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Insom''ni - Stays awake during the scene'),
(6044603,9,1,0,0,0,100,0,0,0,0,0,0,0,18,33554432,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Insom''ni - Not selectable'),
(6044603,9,2,0,0,0,100,0,1000,1000,0,0,0,0,59,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Insom''ni - Walk'),
(6044603,9,3,0,0,0,100,0,0,0,0,0,0,0,69,0,0,0,0,0,0,8,0,0,0,0,-12864.27,2809.63,-6.85,0,'Insom''ni - Move'),
(6044603,9,4,0,0,0,100,0,0,0,0,0,0,0,1,7,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'Insom''ni - Say Line 7'),
(6044603,9,5,0,0,0,100,0,38000,38000,0,0,0,0,1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Insom''ni - Say Line 4'),
(6044603,9,6,0,0,0,100,0,0,0,0,0,0,0,5,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Insom''ni - Emote Talk'),
(6044603,9,7,0,0,0,100,0,3000,3000,0,0,0,0,69,0,0,0,0,0,0,8,0,0,0,0,-12865.99,2821.96,-0.82,0,'Insom''ni - Move'),
(6044603,9,8,0,0,0,100,0,5000,5000,0,0,0,0,1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Insom''ni - Say Line 5'),
(6044603,9,9,0,0,0,100,0,0,0,0,0,0,0,5,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Insom''ni - Emote Talk'),
(6044603,9,10,0,0,0,100,0,1000,1000,0,0,0,0,69,0,0,0,0,0,0,8,0,0,0,0,-12864.54,2908.59,10.24,0,'Insom''ni - Move'),
(6044603,9,11,0,0,0,100,0,13000,13000,0,0,0,0,69,0,0,0,0,0,0,8,0,0,0,0,-12865.12,2873.97,1.67,0,'Insom''ni - Paces'),
(6044603,9,12,0,0,0,100,0,4000,4000,0,0,0,0,69,0,0,0,0,0,0,8,0,0,0,0,-12864.54,2908.59,10.24,0,'Insom''ni - Paces back'),
(6044603,9,13,0,0,0,100,0,13000,13000,0,0,0,0,1,6,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Insom''ni - Say Line 6'),
(6044603,9,14,0,0,0,100,0,0,0,0,0,0,0,5,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Insom''ni - Emote Talk'),
(6044603,9,15,0,0,0,100,0,4000,4000,0,0,0,0,11,13236,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Insom''ni - Cast 13236'),
(6044603,9,16,0,0,0,100,0,10000,10000,0,0,0,0,19,33554432,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Insom''ni - Selectable again'),
(6044603,9,17,0,0,0,100,0,0,0,0,0,0,0,12,60499,6,0,0,0,0,8,0,0,0,0,-12853.94,2915.04,10.81,3.83,'Insom''ni - Summon Fearoth (despawns as a corpse)'),
(6044603,9,18,0,0,0,100,0,60000,60000,0,0,0,0,24,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Insom''ni - Walks back to his post');

-- Deathguard Maverick (quest 80722) walks 108 yards: same thing
DELETE FROM `smart_scripts` WHERE `source_type`=9 AND `entryorguid`=5156700;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param6`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5156700,9,0,0,0,0,100,0,0,0,0,0,0,0,48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Maverick - Stays awake during the scene'),
(5156700,9,1,0,0,0,100,0,0,0,0,0,0,0,91,3,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Maverick - Stand up'),
(5156700,9,2,0,0,0,100,0,0,0,0,0,0,0,28,25148,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Maverick - Remove sleep visual'),
(5156700,9,3,0,0,0,100,0,0,0,0,0,0,0,18,33554944,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Maverick - Not selectable, immune to NPCs'),
(5156700,9,4,0,0,0,100,0,0,0,0,0,0,0,59,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Maverick - Walk'),
(5156700,9,5,0,0,0,100,0,0,0,0,0,0,0,69,1,0,0,0,0,0,8,0,0,0,0,2545.8,-651.11,78.8,0,'Maverick - Walk to the trap spot'),
(5156700,9,6,0,0,0,100,0,40000,40000,0,0,0,0,12,50680,2,60000,0,0,0,8,0,0,0,0,2552.95,-650.62,80.09,3.2,'Maverick - Summon Scarlet Magician'),
(5156700,9,7,0,0,0,100,0,0,0,0,0,0,0,50,2005011,100,0,1,0,0,8,0,0,0,0,2545.8,-651.11,78.8,0,'Maverick - Summon rune'),
(5156700,9,8,0,0,0,100,0,1000,1000,0,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Maverick - Say (trap)'),
(5156700,9,9,0,0,0,100,0,0,0,0,0,0,0,12,50680,2,60000,0,0,0,8,0,0,0,0,2544.84,-658.78,79.53,1.5,'Maverick - Summon Scarlet Magician'),
(5156700,9,10,0,0,0,100,0,3000,3000,0,0,0,0,1,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Maverick - Say (weird)'),
(5156700,9,11,0,0,0,100,0,0,0,0,0,0,0,11,25148,2,0,0,0,0,1,0,0,0,0,0,0,0,0,'Maverick - Sleep visual'),
(5156700,9,12,0,0,0,100,0,0,0,0,0,0,0,90,3,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Maverick - Fall asleep'),
(5156700,9,13,0,0,0,100,0,0,0,0,0,0,0,12,50682,2,120000,0,0,0,8,0,0,0,0,2558.14,-663.63,88.68,2.19,'Maverick - Summon Scarlet Alchemist'),
(5156700,9,14,0,0,0,100,0,9000,9000,0,0,0,0,12,50681,2,60000,0,0,0,8,0,0,0,0,2544.84,-658.78,79.53,1.5,'Maverick - Summon Scarlet Guard'),
(5156700,9,15,0,0,0,100,0,1000,1000,0,0,0,0,12,50681,2,60000,0,0,0,8,0,0,0,0,2546.42,-643.44,80.2,4.6,'Maverick - Summon Scarlet Guard'),
(5156700,9,16,0,0,0,100,0,0,0,0,0,0,0,19,33554432,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Maverick - Selectable again (to be inspected)'),
(5156700,9,17,0,0,0,100,0,180000,180000,0,0,0,0,91,3,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Maverick - Wake up after 3 minutes'),
(5156700,9,18,0,0,0,100,0,0,0,0,0,0,0,28,25148,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Maverick - Remove sleep visual'),
(5156700,9,19,0,0,0,100,0,0,0,0,0,0,0,19,512,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Maverick - Normal flags'),
(5156700,9,20,0,0,0,100,0,0,0,0,0,0,0,24,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Maverick - Walk back to his post');
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=60446 AND `id`=190;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param6`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(60446,0,190,0,21,0,100,0,0,0,0,0,0,0,48,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Insom''ni - Back at his post: normal again');
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=51567 AND `id`=190;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param6`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(51567,0,190,0,21,0,100,0,0,0,0,0,0,0,48,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Maverick - Back at his post: normal again');

-- 3. The server ignores a scene started while another one of the same character is still running.
-- Ralathius (quest 40961) could never be finished, Baxxil vanished while he was led away, Razjal's arena did not reset during the sands.
UPDATE `smart_scripts` SET `action_param3`=1 WHERE `source_type`=0 AND `action_type`=80 AND ((`entryorguid`=61326 AND `action_param1`=6132603) OR (`entryorguid`=91297 AND `action_param1` IN (9129701,9129702)) OR (`entryorguid`=62498 AND `action_param1`=6249804) OR (`entryorguid`=60858 AND `action_param1`=6085802) OR (`entryorguid`=61100 AND `action_param1`=6110002) OR (`entryorguid`=60770 AND `action_param1`=6077001));
