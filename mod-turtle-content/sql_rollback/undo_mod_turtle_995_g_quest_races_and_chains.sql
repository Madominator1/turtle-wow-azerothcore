-- Undo of mod_turtle_995_g_quest_races_and_chains.sql
UPDATE `quest_template` SET `AllowableRaces`=1101 WHERE `ID` IN (40106,40107,40273,40316,40317,40428,40432,40819,41148,41149,41377,41378,41379,41859,80290,80291,80292);
UPDATE `quest_template` SET `AllowableRaces`=690 WHERE `ID` IN (39999,40114,40115,40309,40310,40822,41380,41381,41382,41941,41942,41987,42009,55049,80304);
UPDATE `item_template` SET `AllowableRace`=1101 WHERE `entry`=92002;
UPDATE `item_template` SET `AllowableRace`=690 WHERE `entry`=92004;
UPDATE `quest_template_addon` SET `NextQuestID`=0 WHERE `ID`=39998;
UPDATE `quest_template_addon` SET `NextQuestID`=0 WHERE `ID`=41015;
UPDATE `quest_template_addon` SET `NextQuestID`=0 WHERE `ID`=41369;
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=41015;
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=41323;
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=41350;
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=41365;
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=41369;
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=41373;
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=41383;
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=60117;
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=80410;
DELETE FROM `creature_queststarter` WHERE `quest` IN (7478,7479,7480);
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES
('14368','7478'),
('14368','7479'),
('14368','7480');
DELETE FROM `creature_questender` WHERE `quest` IN (7478,7479,7480);
INSERT INTO `creature_questender` (`id`,`quest`) VALUES
('14368','7478'),
('14368','7479'),
('14368','7480');
DELETE FROM `quest_offer_reward` WHERE `ID` IN (7478,7479,7480);
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES
('7478','0','0','0','0','0','0','0','0','<Lydros yawns.>$B$BAs promised, the Arcanum of Rapidity. Don''t spend it all in once place.$B$B<Lydros snickers.>','0'),
('7479','0','0','0','0','0','0','0','0','Don''t hurt yourself when applying the enchantment, $R.','0'),
('7480','0','0','0','0','0','0','0','0','Yes, yes... Calm yourself. As promised, here is your Arcanum.','0');
DELETE FROM `quest_request_items` WHERE `ID` IN (7478,7479,7480);
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`CompletionText`,`VerifiedBuild`) VALUES
('7478','1','0','What is it? I have much cataloguing to do!','0'),
('7479','1','0','You again? What could you possibly want now?','0'),
('7480','1','0','My patience prevents your suffering.','0');
DELETE FROM `quest_template_addon` WHERE `ID` IN (7478,7479,7480);
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`SourceSpellID`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`BreadcrumbForQuestId`,`RewardMailTemplateID`,`RewardMailDelay`,`RequiredSkillID`,`RequiredSkillPoints`,`RequiredMinRepFaction`,`RequiredMaxRepFaction`,`RequiredMinRepValue`,`RequiredMaxRepValue`,`ProvidedItemCount`,`SpecialFlags`) VALUES
('7478','0','0','0','7481','0','0','0','0','0','0','0','0','0','0','0','0','1'),
('7479','0','0','0','7481','0','0','0','0','0','0','0','0','0','0','0','0','1'),
('7480','0','0','0','7481','0','0','0','0','0','0','0','0','0','0','0','0','1');
DELETE FROM `quest_template` WHERE `ID` IN (7478,7479,7480);
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestLevel`,`MinLevel`,`QuestSortID`,`QuestInfoID`,`SuggestedGroupNum`,`RequiredFactionId1`,`RequiredFactionId2`,`RequiredFactionValue1`,`RequiredFactionValue2`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardMoney`,`RewardMoneyDifficulty`,`RewardDisplaySpell`,`RewardSpell`,`RewardHonor`,`RewardKillHonor`,`StartItem`,`Flags`,`RequiredPlayerKills`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`POIContinent`,`POIx`,`POIy`,`POIPriority`,`RewardTitle`,`RewardTalents`,`RewardArenaPoints`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`TimeAllowed`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`RequiredNpcOrGo1`,`RequiredNpcOrGo2`,`RequiredNpcOrGo3`,`RequiredNpcOrGo4`,`RequiredNpcOrGoCount1`,`RequiredNpcOrGoCount2`,`RequiredNpcOrGoCount3`,`RequiredNpcOrGoCount4`,`RequiredItemId1`,`RequiredItemId2`,`RequiredItemId3`,`RequiredItemId4`,`RequiredItemId5`,`RequiredItemId6`,`RequiredItemCount1`,`RequiredItemCount2`,`RequiredItemCount3`,`RequiredItemCount4`,`RequiredItemCount5`,`RequiredItemCount6`,`Unknown0`,`ObjectiveText1`,`ObjectiveText2`,`ObjectiveText3`,`ObjectiveText4`,`VerifiedBuild`) VALUES
('7478','2','60','57','2557','81','0','0','0','0','0','0','0','0','0','0','0','0','0','0','264','0','18329','1','0','0','0','0','0','0','12938','2','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','809','0','20000','0','0','0','0','0','0','0','0','0','0','0','0','0','690','Libram of Rapidity','Bring a Libram of Rapidity, 1 Pristine Black Diamond, 2 Large Brilliant Shards, and 2 Blood of Heroes to Lorekeeper Lydros in Dire Maul to receive an Arcanum of Rapidity.','Master Winthalus lost the Libram of Rapidity in the east wing. The Libram will allow for a minor haste cantrip to be placed upon your equipment. Parlor tricks, really...$B$BRegardless, if you are interested, you will need to present the Libram along with some basic reagents.$B$BHrm... I believe it also requires blood of heroes, a pristine black diamond, and large brilliant shards. I could be wrong!$B$B<Lydros shrugs.>','','','0','0','0','0','0','0','0','0','18332','18335','14344','12938','0','0','1','1','2','2','0','0','0','','','','','0'),
('7479','2','60','57','2557','81','0','0','0','0','0','0','0','0','0','0','0','0','0','0','264','0','18330','1','0','0','0','0','0','0','12753','2','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','809','0','20000','0','0','0','0','0','0','0','0','0','0','0','0','0','690','Libram of Focus','Bring a Libram of Focus, 1 Pristine Black Diamond, 4 Large Brilliant Shards, and 2 Skin of Shadow to Lorekeeper Lydros in Dire Maul to receive an Arcanum of Focus.','This libram almost aroused interest in one of the younger Lorekeeper''s familiars. Poor thing, it was only a few weeks old.$B$BThose among you who are more magically inclined might find this item interesting.$B$BThe Libram of Focus was lost in this wing. I can only assume one of the Highborne spirits holds it in their possession.$B$BBring the Libram along with some large brilliant shards, skin of shadow, and a pristine black diamond and I shall conjure the Arcanum.','','','0','0','0','0','0','0','0','0','18333','18335','14344','12753','0','0','1','1','4','2','0','0','0','','','','','0'),
('7480','2','60','57','2557','81','0','0','0','0','0','0','0','0','0','0','0','0','0','0','264','0','18331','1','0','0','0','0','0','0','12735','1','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','809','0','20000','0','0','0','0','0','0','0','0','0','0','0','0','0','690','Libram of Protection','Bring a Libram of Protection, 1 Pristine Black Diamond, 2 Large Brilliant Shards, and 1 Frayed Abomination Stitching to Lorekeeper Lydros in Dire Maul to receive an Arcanum of Protection.','He wept like an infant at the loss of this libram. Mind you, I myself have wept over texts - there is no greater loss than that of knowledge and history - but to cry over this nearly useless jumbling of incantations? Preposterous! It left me to believe that the Prince was doing him a favor in flaying the flesh from his bones.$B$BBring the Libram along with a pristine black diamond, large brilliant shards, and a frayed abomination stitching and I shall recreate the Arcanum.$B$BOh, and check the north wing.','','','0','0','0','0','0','0','0','0','18334','18335','14344','12735','0','0','1','1','2','1','0','0','0','','','','','0');
