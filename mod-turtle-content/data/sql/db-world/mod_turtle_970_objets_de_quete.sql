-- The server destroys a quest-starting item when the quest is accepted, unless the item is marked "unique": the head and the essence were lost and their quests impossible to finish
UPDATE `item_template` SET `maxcount`=1 WHERE `entry` IN (61215,61444) AND `maxcount`=0;
