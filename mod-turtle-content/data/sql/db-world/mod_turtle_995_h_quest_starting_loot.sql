-- mod-turtle-content 995_h: quest-starting loot that could never drop
-- Warlord Kolkanis' Head (60521) starts the quest Aggression's End (40390).
-- It was marked "only with the quest", while the core hides a quest-starting item from
-- a player who already has its quest: nobody could ever loot it. Turtle WoW drops it freely (100%).
UPDATE `creature_loot_template` SET `QuestRequired`=0 WHERE `Entry`=5808 AND `Item`=60521 AND `QuestRequired`=1;
