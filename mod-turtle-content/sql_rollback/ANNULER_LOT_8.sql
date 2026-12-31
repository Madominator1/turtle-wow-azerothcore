UPDATE `item_template` SET `maxcount`=0 WHERE `entry` IN (61215,61444) AND `maxcount`=1;

UPDATE `smart_scripts` SET `target_type`=1,`action_param2`=0 WHERE `source_type`=9 AND `entryorguid`=6074702 AND `id`=5 AND `action_type`=50;
DELETE FROM `smart_scripts` WHERE `source_type`=9 AND `entryorguid`=6074702 AND `id`=7;
UPDATE `smart_scripts` SET `action_type`=41,`comment`='Emerald Sanctum - Leaves' WHERE `source_type`=9 AND `entryorguid`=6074702 AND `id`=6;

DELETE FROM `updates` WHERE `name` IN ('mod_turtle_969_emerald_sanctum_coffre.sql','mod_turtle_970_objets_de_quete.sql');
