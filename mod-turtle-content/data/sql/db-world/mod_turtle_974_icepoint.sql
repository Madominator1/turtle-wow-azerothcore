-- mod-turtle-content : Icepoint Rock (lot 12) : island, canoe with Inunquaq, 5 quests
SET NAMES utf8mb4;
DELETE FROM `quest_template` WHERE `ID` IN (40321,40322,40323,40324,40325);
INSERT INTO `quest_template` (`ID`, `QuestType`, `QuestLevel`, `MinLevel`, `QuestSortID`, `QuestInfoID`, `SuggestedGroupNum`, `RequiredFactionId1`, `RequiredFactionId2`, `RequiredFactionValue1`, `RequiredFactionValue2`, `RewardNextQuest`, `RewardXPDifficulty`, `RewardMoney`, `RewardMoneyDifficulty`, `RewardDisplaySpell`, `RewardSpell`, `RewardHonor`, `RewardKillHonor`, `StartItem`, `Flags`, `RequiredPlayerKills`, `RewardItem1`, `RewardAmount1`, `ItemDrop1`, `ItemDropQuantity1`, `RewardItem2`, `RewardAmount2`, `ItemDrop2`, `ItemDropQuantity2`, `RewardItem3`, `RewardAmount3`, `ItemDrop3`, `ItemDropQuantity3`, `RewardItem4`, `RewardAmount4`, `ItemDrop4`, `ItemDropQuantity4`, `RewardChoiceItemID1`, `RewardChoiceItemQuantity1`, `RewardChoiceItemID2`, `RewardChoiceItemQuantity2`, `RewardChoiceItemID3`, `RewardChoiceItemQuantity3`, `RewardChoiceItemID4`, `RewardChoiceItemQuantity4`, `RewardChoiceItemID5`, `RewardChoiceItemQuantity5`, `RewardChoiceItemID6`, `RewardChoiceItemQuantity6`, `POIContinent`, `POIx`, `POIy`, `POIPriority`, `RewardTitle`, `RewardTalents`, `RewardArenaPoints`, `RewardFactionID1`, `RewardFactionValue1`, `RewardFactionOverride1`, `RewardFactionID2`, `RewardFactionValue2`, `RewardFactionOverride2`, `RewardFactionID3`, `RewardFactionValue3`, `RewardFactionOverride3`, `RewardFactionID4`, `RewardFactionValue4`, `RewardFactionOverride4`, `RewardFactionID5`, `RewardFactionValue5`, `RewardFactionOverride5`, `TimeAllowed`, `AllowableRaces`, `LogTitle`, `LogDescription`, `QuestDescription`, `AreaDescription`, `QuestCompletionLog`, `RequiredNpcOrGo1`, `RequiredNpcOrGoCount1`, `RequiredNpcOrGo2`, `RequiredNpcOrGoCount2`, `RequiredNpcOrGo3`, `RequiredNpcOrGoCount3`, `RequiredNpcOrGo4`, `RequiredNpcOrGoCount4`, `RequiredItemId1`, `RequiredItemCount1`, `RequiredItemId2`, `RequiredItemCount2`, `RequiredItemId3`, `RequiredItemCount3`, `RequiredItemId4`, `RequiredItemCount4`, `RequiredItemId5`, `RequiredItemCount5`, `RequiredItemId6`, `RequiredItemCount6`, `Unknown0`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`) VALUES
(40321, 2, 45, 40, 148, 0, 0, 0, 0, 0, 0, 0, 2, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0.0, 0.0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Northeast Passage', 'Speak with Inunquaq and travel through the Northeast Passage to Kaneq\'nuun.', 'You have been incredibly helpful, and for that I am grateful. This land I have found myself on seems to be full of dangers, those that I am not ready to encounter just yet. I have done some repairs upon the canoe, and should be ready to set off soon, back to where I am from.$B$BThe Northeast Passage is quite trecherous, many jagged icebergs are out there which makes sailing quite difficult! I know a way through though, if you\'d like to come with me, I need to be stopping at Kaneq\'nuun, and I wouldn\'t mind showing you.$B$BWhen you\'re ready to go, let me know.', '', '', 91195, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Travel through the Northeast Passage', '', '', '', 0),
(40322, 2, 45, 40, 0, 0, 0, 0, 0, 0, 0, 0, 2, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0.0, 0.0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Kaneq\'nuun Elder', 'Speak with Panukuki in Kaneq\'nuun.', 'Kaneq\'nuun is a large rock floating out at sea, some of my people live here. It is a required stop both on the way south, and on the way north. If you wish to truly be welcomed, you must speak with the village elder, for they have much knowledge!$B$BThey can be found just up the road, their name is Panukuki.', '', '', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', '', '', '', 0),
(40323, 2, 45, 40, 0, 0, 0, 0, 0, 0, 0, 0, 5, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 60469, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0.0, 0.0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'An Offering for Kaneq\'nuun', 'Gather 6 Ice Crawler Claws for Panukuki in Kaneq\'nuun at Icepoint Rock.', 'Inunquaq has always been intrigued by the southlands, such a mysterious place, with many different peoples. In my long life, I have always wondered what lay beneath the shawl of wind and snow, perhaps you can tell me stories some time.$B$BIf you wish to truly be welcomed, you must make an offering to Kaneq\'nuun. Many of our strong hunters have headed north to Tarq\'un to search for larger beasts, and as a consequence, we have been rationing our food.$B$BAll along the coast are Ice Crawlers, they can be quite nasty if angered. Bring me 6 Ice Crawler Claws, they will go well with the food we have.', '', '', 0, 0, 0, 0, 0, 0, 0, 0, 60469, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', '', '', '', 0),
(40324, 2, 48, 40, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 512, 0, 60470, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0.0, 0.0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Legend of Tarqsiku', 'Find Tarqsiku deep beneath Kaneq\'nuun and slay him for Panukuki.', 'When my people first came to this island, we met a being named Tarqsiku. He was made of pure ice, and assisted us in our times of great need. Tarqsiku has long since fallen into a dark place, rumbling deep beneath the the ground, and sending the Whiteclaw into frenzy.$B$BAn evil has clouded his judgement, and his mind, already he has attacked our kind. Tarqsiku was a legend to my ancestors, but to me, Tarqsiku is a threat, and one that has me wondering what to do.$B$BI ask of you to venture deep into the earth, to find Tarqsiku, and to free him for his torment.', '', '', 60544, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', '', '', '', 0),
(40325, 2, 45, 40, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 60471, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0.0, 0.0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Icepoint Whiteclaws', 'Gather 5 Whiteclaw Pelt for Aputuq in Kaneq\'nuun at Icepoint Rock.', 'With our hunters gone away to gather food for the long winter, we have seen a growing amount of Whiteclaw Bears beginning to stalk the outside of their cave. Something has begun to stir them from hibernation, and we have seen them around.$B$BWe have lived in harmony with the Whiteclaw for some time, but now we must act to reduce their numbers. To the north is a deep cave the burrows into the mountain, go there, and gather 5 Whiteclaw Pelts.', '', '', 0, 0, 0, 0, 0, 0, 0, 0, 60471, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', '', '', '', 0);
DELETE FROM `quest_template_addon` WHERE `ID` IN (40321,40322,40323,40324,40325);
INSERT INTO `quest_template_addon` (`ID`, `MaxLevel`, `AllowableClasses`, `SourceSpellID`, `PrevQuestID`, `NextQuestID`, `ExclusiveGroup`, `BreadcrumbForQuestId`, `RewardMailTemplateID`, `RewardMailDelay`, `RequiredSkillID`, `RequiredSkillPoints`, `RequiredMinRepFaction`, `RequiredMaxRepFaction`, `RequiredMinRepValue`, `RequiredMaxRepValue`, `ProvidedItemCount`, `SpecialFlags`) VALUES
(40321, 0, 0, 0, 80391, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(40322, 0, 0, 0, 40321, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(40323, 0, 0, 0, 40322, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(40324, 0, 0, 0, 40323, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(40325, 0, 0, 0, 40323, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
DELETE FROM `quest_offer_reward` WHERE `ID` IN (40321,40322,40323,40324,40325);
INSERT INTO `quest_offer_reward` (`ID`, `Emote1`, `Emote2`, `Emote3`, `Emote4`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `EmoteDelay4`, `RewardText`, `VerifiedBuild`) VALUES
(40321, 0, 0, 0, 0, 0, 0, 0, 0, 'Ahh, that took a bit, I told you I knew the way through. Welcome to Kaneq\'nuun!', 0),
(40322, 0, 0, 0, 0, 0, 0, 0, 0, 'Ahh, hello there, so it was Inunquaq who brought you here? I must say, I worried for him when he did not return from his journey to the southlands, but I am pleased that he has returned.', 0),
(40323, 0, 0, 0, 0, 0, 0, 0, 0, 'My, these look tasty, they will go well with the food that we already have. You\'ve done a kindness for us in bringing this offering before my people, I welcome you to Kaneq\'nuun as family outsider.', 0),
(40324, 0, 0, 0, 0, 0, 0, 0, 0, 'You\'ve done it? Well, I do hope I made the correct decision, perhaps now he will watch over us favorably from wherever he is. For everything you\'ve done, I offer you this, as a thanks for my people, for freeing a most beloved spirit.', 0),
(40325, 0, 0, 0, 0, 0, 0, 0, 0, 'I must say, a southlander like yourself certainly is quite resourceful. These pelts you have gathered will be put to use, thanks again for keeping us safe.', 0);
DELETE FROM `quest_request_items` WHERE `ID` IN (40321,40322,40323,40324,40325);
INSERT INTO `quest_request_items` (`ID`, `EmoteOnComplete`, `EmoteOnIncomplete`, `CompletionText`, `VerifiedBuild`) VALUES
(40321, 0, 0, 'So, I take it you must be ready to go, yes?', 0),
(40322, 0, 0, 'Yes?', 0),
(40323, 0, 0, 'You\'re back, have you gotten the claws, or are you just seeking shelter from the cold?', 0),
(40324, 0, 0, 'Tarqsiku should not be underestimated, be cautious.', 0),
(40325, 0, 0, 'They are a ferocious beast, be careful when you are out there!', 0);
DELETE FROM `creature_queststarter` WHERE `quest` IN (40321,40322,40323,40324,40325);
INSERT INTO `creature_queststarter` (`id`, `quest`) VALUES
(60540, 40325),
(60542, 40323),
(60542, 40324),
(60611, 40322),
(81046, 40321);
DELETE FROM `creature_questender` WHERE `quest` IN (40321,40322,40323,40324,40325);
INSERT INTO `creature_questender` (`id`, `quest`) VALUES
(60540, 40325),
(60542, 40322),
(60542, 40323),
(60542, 40324),
(60611, 40321);
DELETE FROM `creature_template` WHERE `entry` IN (91195);
INSERT INTO `creature_template` (`entry`, `difficulty_entry_1`, `difficulty_entry_2`, `difficulty_entry_3`, `KillCredit1`, `KillCredit2`, `name`, `subname`, `IconName`, `gossip_menu_id`, `minlevel`, `maxlevel`, `exp`, `faction`, `npcflag`, `speed_walk`, `speed_run`, `speed_swim`, `speed_flight`, `detection_range`, `rank`, `dmgschool`, `DamageModifier`, `BaseAttackTime`, `RangeAttackTime`, `BaseVariance`, `RangeVariance`, `unit_class`, `unit_flags`, `unit_flags2`, `dynamicflags`, `family`, `type`, `type_flags`, `lootid`, `pickpocketloot`, `skinloot`, `PetSpellDataId`, `VehicleId`, `mingold`, `maxgold`, `AIName`, `MovementType`, `HoverHeight`, `HealthModifier`, `ManaModifier`, `ArmorModifier`, `ExperienceModifier`, `RacialLeader`, `movementId`, `RegenHealth`, `CreatureImmunitiesId`, `flags_extra`, `ScriptName`, `VerifiedBuild`) VALUES
(91195, 0, 0, 0, 0, 0, 'Travel through the Northeast Passage', NULL, NULL, 0, 1, 1, 0, 35, 3, 1.0, 1.14286, 1, 1, 20, 0, 0, 18.341, 2000, 2000, 1, 1, 1, 4608, 2048, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 0, '', 0, 1, 0.024, 1, 167.5, 1, 0, 0, 1, 0, 2, '', 0);
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (91195);
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`, `VerifiedBuild`) VALUES
(91195, 0, 11686, 1, 1, 0);
DELETE FROM `item_template` WHERE `entry` IN (60470);
INSERT INTO `item_template` (`entry`, `class`, `subclass`, `SoundOverrideSubclass`, `name`, `displayid`, `Quality`, `Flags`, `FlagsExtra`, `BuyCount`, `BuyPrice`, `SellPrice`, `InventoryType`, `AllowableClass`, `AllowableRace`, `ItemLevel`, `RequiredLevel`, `RequiredSkill`, `RequiredSkillRank`, `requiredspell`, `requiredhonorrank`, `RequiredCityRank`, `RequiredReputationFaction`, `RequiredReputationRank`, `maxcount`, `stackable`, `ContainerSlots`, `stat_type1`, `stat_value1`, `stat_type2`, `stat_value2`, `stat_type3`, `stat_value3`, `stat_type4`, `stat_value4`, `stat_type5`, `stat_value5`, `stat_type6`, `stat_value6`, `stat_type7`, `stat_value7`, `stat_type8`, `stat_value8`, `stat_type9`, `stat_value9`, `stat_type10`, `stat_value10`, `ScalingStatDistribution`, `ScalingStatValue`, `dmg_min1`, `dmg_max1`, `dmg_type1`, `dmg_min2`, `dmg_max2`, `dmg_type2`, `armor`, `holy_res`, `fire_res`, `nature_res`, `frost_res`, `shadow_res`, `arcane_res`, `delay`, `ammo_type`, `RangedModRange`, `spellid_1`, `spelltrigger_1`, `spellcharges_1`, `spellppmRate_1`, `spellcooldown_1`, `spellcategory_1`, `spellcategorycooldown_1`, `spellid_2`, `spelltrigger_2`, `spellcharges_2`, `spellppmRate_2`, `spellcooldown_2`, `spellcategory_2`, `spellcategorycooldown_2`, `spellid_3`, `spelltrigger_3`, `spellcharges_3`, `spellppmRate_3`, `spellcooldown_3`, `spellcategory_3`, `spellcategorycooldown_3`, `spellid_4`, `spelltrigger_4`, `spellcharges_4`, `spellppmRate_4`, `spellcooldown_4`, `spellcategory_4`, `spellcategorycooldown_4`, `spellid_5`, `spelltrigger_5`, `spellcharges_5`, `spellppmRate_5`, `spellcooldown_5`, `spellcategory_5`, `spellcategorycooldown_5`, `bonding`, `description`, `PageText`, `LanguageID`, `PageMaterial`, `startquest`, `lockid`, `Material`, `sheath`, `RandomProperty`, `RandomSuffix`, `block`, `itemset`, `MaxDurability`, `area`, `Map`, `BagFamily`, `TotemCategory`, `socketColor_1`, `socketContent_1`, `socketColor_2`, `socketContent_2`, `socketColor_3`, `socketContent_3`, `socketBonus`, `GemProperties`, `RequiredDisenchantSkill`, `ArmorDamageModifier`, `duration`, `ItemLimitCategory`, `HolidayId`, `ScriptName`, `DisenchantID`, `FoodType`, `minMoneyLoot`, `maxMoneyLoot`, `flagsCustom`, `VerifiedBuild`) VALUES
(60470, 4, 0, -1, 'Ice Pearl of Kaneq\'nuun', 12309, 2, 0, 0, 1, 54980, 13745, 12, -1, -1, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0.0, 0.0, 0, 0.0, 0.0, 0, 0, 0, 0, 0, 10, 0, 0, 0, 0, 0.0, 8747, 1, 0, 0.0, 0, 0, 0, 28766, 0, 0, 0.0, 1800000, 0, -1, 0, 0, 0, 0, -1, 0, -1, 0, 0, 0, 0, -1, 0, -1, 0, 0, 0, 0, -1, 0, -1, 1, 'A pearl of the far North Sea, glimmering with the essence of ice.', 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, '', 27, 0, 0, 0, 0, 0);
DELETE FROM `item_dbc` WHERE `ID` IN (60470);
INSERT INTO `item_dbc` (`ID`, `ClassID`, `SubclassID`, `Sound_Override_Subclassid`, `Material`, `DisplayInfoID`, `InventoryType`, `SheatheType`) VALUES
(60470, 4, 0, -1, 4, 12309, 12, 0);
DELETE FROM `areatable_dbc` WHERE `ID` IN (5024,5052);
INSERT INTO `areatable_dbc` (`ID`,`ContinentID`,`ParentAreaID`,`AreaBit`,`Flags`,`SoundProviderPrefUnderwater`,`AmbienceID`,`ZoneMusic`,`ExplorationLevel`,`AreaName_Lang_enUS`,`AreaName_Lang_Mask`,`MinElevation`) VALUES (5024,1,0,3892,65,11,42,0,42,'Icepoint Rock',16712190,-500);
INSERT INTO `areatable_dbc` (`ID`,`ContinentID`,`ParentAreaID`,`AreaBit`,`Flags`,`SoundProviderPrefUnderwater`,`AmbienceID`,`ZoneMusic`,`ExplorationLevel`,`AreaName_Lang_enUS`,`AreaName_Lang_Mask`,`MinElevation`) VALUES (5052,1,5024,3893,64,11,42,0,42,'Kaneq''nuun',16712190,-500);
DELETE FROM `taxinodes_dbc` WHERE `ID` IN (338,339);
DELETE FROM `taxipath_dbc` WHERE `ID` IN (2060,2061);
DELETE FROM `taxipathnode_dbc` WHERE `ID` BETWEEN 61400 AND 61499;
INSERT INTO `taxinodes_dbc` (`ID`,`ContinentID`,`X`,`Y`,`Z`,`Name_Lang_enUS`,`Name_Lang_Mask`,`MountCreatureID_1`,`MountCreatureID_2`) VALUES (338,1,7837.230,-768.380,-1.460,'Canoe: Darkshore',16712190,23518,23518);
INSERT INTO `taxinodes_dbc` (`ID`,`ContinentID`,`X`,`Y`,`Z`,`Name_Lang_enUS`,`Name_Lang_Mask`,`MountCreatureID_1`,`MountCreatureID_2`) VALUES (339,1,13651.500,-6591.200,-1.430,'Canoe: Icepoint Rock',16712190,23518,23518);
INSERT INTO `taxipath_dbc` (`ID`,`FromTaxiNode`,`ToTaxiNode`,`Cost`) VALUES (2060,338,339,0),(2061,339,338,0);
INSERT INTO `taxipathnode_dbc` (`ID`,`PathID`,`NodeIndex`,`ContinentID`,`LocX`,`LocY`,`LocZ`,`Flags`,`Delay`,`ArrivalEventID`,`DepartureEventID`) VALUES
(61400,2060,0,1,7837.230,-768.380,-0.300,0,0,0,0),
(61401,2060,1,1,7978.500,-778.020,-0.300,0,0,0,0),
(61402,2060,2,1,8187.240,-816.500,-0.200,0,0,0,0),
(61403,2060,3,1,8406.070,-914.290,-0.200,0,0,0,0),
(61404,2060,4,1,8573.650,-1044.100,-0.200,0,0,0,0),
(61405,2060,5,1,8863.510,-1425.600,-0.200,0,0,0,0),
(61406,2060,6,1,9230.110,-1947.200,-0.200,0,0,0,0),
(61407,2060,7,1,9551.310,-2413.900,-0.200,0,0,0,0),
(61408,2060,8,1,9844.790,-2979.400,-0.200,0,0,0,0),
(61409,2060,9,1,10021.400,-3366.000,-0.200,0,0,0,0),
(61410,2060,10,1,10188.050,-3756.900,-0.200,0,0,0,0),
(61411,2060,11,1,10402.700,-4281.300,-0.200,0,0,0,0),
(61412,2060,12,1,10494.540,-4549.300,-0.200,0,0,0,0),
(61413,2060,13,1,10541.360,-4795.900,-0.200,0,0,0,0),
(61414,2060,14,1,10559.590,-5078.700,-0.200,0,0,0,0),
(61415,2060,15,1,10584.210,-5249.000,-0.200,0,0,0,0),
(61416,2060,16,1,10641.600,-5376.300,-0.200,0,0,0,0),
(61417,2060,17,1,10904.530,-5554.000,-0.200,0,0,0,0),
(61418,2060,18,1,11422.380,-5783.100,-0.200,0,0,0,0),
(61419,2060,19,1,11773.820,-5929.600,-0.200,0,0,0,0),
(61420,2060,20,1,12161.730,-6086.000,-0.200,0,0,0,0),
(61421,2060,21,1,13091.200,-6431.600,-0.200,0,0,0,0),
(61422,2060,22,1,13358.540,-6525.100,-0.200,0,0,0,0),
(61423,2060,23,1,13495.630,-6560.800,-0.200,0,0,0,0),
(61424,2060,24,1,13651.520,-6591.200,-0.200,0,0,0,0),
(61425,2060,25,1,13651.200,-6583.200,1.100,0,0,0,0),
(61426,2061,0,1,13651.520,-6591.200,-0.200,0,0,0,0),
(61427,2061,1,1,13495.630,-6560.800,-0.200,0,0,0,0),
(61428,2061,2,1,13358.540,-6525.100,-0.200,0,0,0,0),
(61429,2061,3,1,13091.200,-6431.600,-0.200,0,0,0,0),
(61430,2061,4,1,12161.730,-6086.000,-0.200,0,0,0,0),
(61431,2061,5,1,11773.820,-5929.600,-0.200,0,0,0,0),
(61432,2061,6,1,11422.380,-5783.100,-0.200,0,0,0,0),
(61433,2061,7,1,10904.530,-5554.000,-0.200,0,0,0,0),
(61434,2061,8,1,10641.600,-5376.300,-0.200,0,0,0,0),
(61435,2061,9,1,10584.210,-5249.000,-0.200,0,0,0,0),
(61436,2061,10,1,10559.590,-5078.700,-0.200,0,0,0,0),
(61437,2061,11,1,10541.360,-4795.900,-0.200,0,0,0,0),
(61438,2061,12,1,10494.540,-4549.300,-0.200,0,0,0,0),
(61439,2061,13,1,10402.700,-4281.300,-0.200,0,0,0,0),
(61440,2061,14,1,10188.050,-3756.900,-0.200,0,0,0,0),
(61441,2061,15,1,10021.400,-3366.000,-0.200,0,0,0,0),
(61442,2061,16,1,9844.790,-2979.400,-0.200,0,0,0,0),
(61443,2061,17,1,9551.310,-2413.900,-0.200,0,0,0,0),
(61444,2061,18,1,9230.110,-1947.200,-0.200,0,0,0,0),
(61445,2061,19,1,8863.510,-1425.600,-0.200,0,0,0,0),
(61446,2061,20,1,8573.650,-1044.100,-0.200,0,0,0,0),
(61447,2061,21,1,8406.070,-914.290,-0.200,0,0,0,0),
(61448,2061,22,1,8187.240,-816.500,-0.200,0,0,0,0),
(61449,2061,23,1,7978.500,-778.020,-0.300,0,0,0,0),
(61450,2061,24,1,7837.230,-768.380,-0.300,0,0,0,0),
(61451,2061,25,1,7829.500,-775.000,1.950,0,0,0,0);
DELETE FROM `npc_text` WHERE `ID`=81046;
INSERT INTO `npc_text` (`ID`,`text0_0`,`Probability0`) VALUES (81046,'Greetings! Your company is welcome. When the canoe is ready I will head back to the north.',1);
DELETE FROM `gossip_menu` WHERE `MenuID`=81046;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`) VALUES (81046,81046);
DELETE FROM `gossip_menu_option` WHERE (`MenuID`=81046 AND `OptionID`=0) OR (`MenuID`=41054 AND `OptionID`=5);
INSERT INTO `gossip_menu_option` (`MenuID`,`OptionID`,`OptionIcon`,`OptionText`,`OptionType`,`OptionNpcFlag`) VALUES (81046,0,2,'I am ready. Take me through the Northeast Passage.',1,1),(41054,5,2,'Please take me back to Darkshore.',1,1);
UPDATE `creature_template` SET `gossip_menu_id`=81046,`AIName`='SmartAI' WHERE `entry`=81046;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=60611;
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (81046,60611) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`action_type`,`action_param1`,`target_type`,`comment`) VALUES
(81046,0,0,1,62,100,81046,0,72,0,7,'Inunquaq - Gossip - Close'),
(81046,0,1,2,61,100,0,0,33,91195,7,'Inunquaq - Linked - Credit Northeast Passage'),
(81046,0,2,0,61,100,0,0,52,2060,7,'Inunquaq - Linked - Canoe to Icepoint Rock'),
(60611,0,0,1,62,100,41054,5,72,0,7,'Inunquaq - Gossip - Close'),
(60611,0,1,0,61,100,0,0,52,2061,7,'Inunquaq - Linked - Canoe to Darkshore');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=81046;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionValue1`,`Comment`) VALUES (15,81046,0,0,9,40321,'Canoe - quest The Northeast Passage taken'),(15,81046,0,1,28,40321,'Canoe - quest complete'),(15,81046,0,2,8,40321,'Canoe - quest rewarded');
DELETE FROM `fishing_loot_template` WHERE `Entry`=5024;
INSERT INTO `fishing_loot_template` (`Entry`,`Item`,`Chance`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(5024,13443,0.555,1,1,1,1,'Icepoint Rock'),
(5024,13446,0.599,1,1,1,1,'Icepoint Rock'),
(5024,13757,14.425,1,1,1,1,'Icepoint Rock'),
(5024,13758,9.321,1,1,1,1,'Icepoint Rock'),
(5024,13759,23.946,1,1,1,1,'Icepoint Rock'),
(5024,13760,27.674,1,1,1,1,'Icepoint Rock'),
(5024,13890,22.947,1,1,1,1,'Icepoint Rock'),
(5024,13901,0.289,1,1,1,1,'Icepoint Rock'),
(5024,13902,0.244,1,1,1,1,'Icepoint Rock');
DELETE FROM `skill_fishing_base_level` WHERE `entry` IN (5024,5052);
INSERT INTO `skill_fishing_base_level` (`entry`,`skill`) VALUES (5024,205),(5052,205);
DELETE FROM `game_graveyard` WHERE `ID`=1930;
INSERT INTO `game_graveyard` (`ID`,`Map`,`X`,`Y`,`Z`,`Comment`) VALUES (1930,1,13645.00,-6560.00,2.93,'Icepoint Rock - Graveyard (mod-turtle-content)');
DELETE FROM `graveyard_zone` WHERE `ID`=1930;
INSERT INTO `graveyard_zone` (`ID`,`GhostZone`,`Faction`,`Comment`) VALUES (1930,5024,0,'Icepoint Rock');
DELETE FROM `creature` WHERE `guid`=9990974;
INSERT INTO `creature` (`guid`,`id`,`map`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`Comment`) VALUES (9990974,6491,1,13648.00,-6557.00,3.00,1.00,300,'Icepoint Rock - Spirit Healer');
