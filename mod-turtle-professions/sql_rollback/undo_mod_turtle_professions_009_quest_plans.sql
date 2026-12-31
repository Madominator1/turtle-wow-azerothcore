-- undo of mod_turtle_professions_009_quest_plans.sql
SET NAMES utf8mb4;
UPDATE `quest_template` SET `RewardItem1`=0,`RewardAmount1`=0 WHERE `ID`=41309 AND `RewardItem1`=1070181;
UPDATE `quest_template` SET `RewardItem1`=0,`RewardAmount1`=0 WHERE `ID`=41315 AND `RewardItem1`=1070182;
