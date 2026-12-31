-- Emerald Sanctum: the chest given when Erennius is freed appeared far outside the raid, and vanished with him 20 seconds later.
-- He now fades out after 20 seconds and is only removed two hours later, so the chest stays.
UPDATE `smart_scripts` SET `target_type`=8,`action_param2`=7200 WHERE `source_type`=9 AND `entryorguid`=6074702 AND `id`=5 AND `action_type`=50;
DELETE FROM `smart_scripts` WHERE `source_type`=9 AND `entryorguid`=6074702 AND `id`=7;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`action_type`,`action_param1`,`target_type`,`comment`) VALUES (6074702,9,7,0,0,0,100,0,7100000,7100000,41,0,1,'Emerald Sanctum - Removed much later');
UPDATE `smart_scripts` SET `action_type`=47,`comment`='Emerald Sanctum - Fades out' WHERE `source_type`=9 AND `entryorguid`=6074702 AND `id`=6;
