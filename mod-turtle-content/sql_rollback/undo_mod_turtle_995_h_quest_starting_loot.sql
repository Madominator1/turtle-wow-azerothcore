-- Undo mod_turtle_995_h_quest_starting_loot
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=5808 AND `Item`=60521 AND `QuestRequired`=0;
