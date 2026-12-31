-- mod-turtle-content 958: Grunt Zuul (5546, Stonard) gives and takes the Sparkwater quests
-- 55019, 55020, 55022, 55023 (SQL 939), but the 3.3.5 NPC has no quest-giver flag, so players
-- could not hand them in. Add the quest-giver flag (Turtle has it). Nothing else changes.
UPDATE `creature_template` SET `npcflag` = `npcflag` | 2 WHERE `entry` = 5546;
