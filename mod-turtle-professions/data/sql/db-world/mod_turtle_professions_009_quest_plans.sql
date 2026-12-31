-- mod-turtle-professions : two quests give their plan again. Safe to run again.
SET NAMES utf8mb4;
UPDATE `quest_template` SET `RewardItem1`=1070181 WHERE `ID`=41309 AND `RewardItem1`=0;
UPDATE `quest_template` SET `RewardAmount1`=1 WHERE `ID`=41309 AND `RewardItem1`=1070181 AND `RewardAmount1`=0;
UPDATE `quest_template` SET `RewardItem1`=1070182 WHERE `ID`=41315 AND `RewardItem1`=0;
UPDATE `quest_template` SET `RewardAmount1`=1 WHERE `ID`=41315 AND `RewardItem1`=1070182 AND `RewardAmount1`=0;
