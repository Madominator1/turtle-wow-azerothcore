-- mod-turtle-content : Turtle items which could not be obtained, or were replaced by a level 70-80 item of 3.3.5 with the same name. Safe to run again.
SET NAMES utf8mb4;

-- 1. items
DELETE FROM `spell_dbc` WHERE `ID`=667428;
INSERT INTO `spell_dbc` (`ID`,`Category`,`DispelType`,`Mechanic`,`Attributes`,`AttributesEx`,`AttributesEx2`,`AttributesEx3`,`AttributesEx4`,`AttributesEx5`,`AttributesEx6`,`AttributesEx7`,`ShapeshiftMask`,`unk_320_2`,`ShapeshiftExclude`,`unk_320_3`,`Targets`,`TargetCreatureType`,`RequiresSpellFocus`,`FacingCasterFlags`,`CasterAuraState`,`TargetAuraState`,`ExcludeCasterAuraState`,`ExcludeTargetAuraState`,`CasterAuraSpell`,`TargetAuraSpell`,`ExcludeCasterAuraSpell`,`ExcludeTargetAuraSpell`,`CastingTimeIndex`,`RecoveryTime`,`CategoryRecoveryTime`,`InterruptFlags`,`AuraInterruptFlags`,`ChannelInterruptFlags`,`ProcTypeMask`,`ProcChance`,`ProcCharges`,`MaxLevel`,`BaseLevel`,`SpellLevel`,`DurationIndex`,`PowerType`,`ManaCost`,`ManaCostPerLevel`,`ManaPerSecond`,`ManaPerSecondPerLevel`,`RangeIndex`,`Speed`,`ModalNextSpell`,`CumulativeAura`,`Totem_1`,`Totem_2`,`Reagent_1`,`Reagent_2`,`Reagent_3`,`Reagent_4`,`Reagent_5`,`Reagent_6`,`Reagent_7`,`Reagent_8`,`ReagentCount_1`,`ReagentCount_2`,`ReagentCount_3`,`ReagentCount_4`,`ReagentCount_5`,`ReagentCount_6`,`ReagentCount_7`,`ReagentCount_8`,`EquippedItemClass`,`EquippedItemSubclass`,`EquippedItemInvTypes`,`Effect_1`,`Effect_2`,`Effect_3`,`EffectDieSides_1`,`EffectDieSides_2`,`EffectDieSides_3`,`EffectRealPointsPerLevel_1`,`EffectRealPointsPerLevel_2`,`EffectRealPointsPerLevel_3`,`EffectBasePoints_1`,`EffectBasePoints_2`,`EffectBasePoints_3`,`EffectMechanic_1`,`EffectMechanic_2`,`EffectMechanic_3`,`ImplicitTargetA_1`,`ImplicitTargetA_2`,`ImplicitTargetA_3`,`ImplicitTargetB_1`,`ImplicitTargetB_2`,`ImplicitTargetB_3`,`EffectRadiusIndex_1`,`EffectRadiusIndex_2`,`EffectRadiusIndex_3`,`EffectAura_1`,`EffectAura_2`,`EffectAura_3`,`EffectAuraPeriod_1`,`EffectAuraPeriod_2`,`EffectAuraPeriod_3`,`EffectMultipleValue_1`,`EffectMultipleValue_2`,`EffectMultipleValue_3`,`EffectChainTargets_1`,`EffectChainTargets_2`,`EffectChainTargets_3`,`EffectItemType_1`,`EffectItemType_2`,`EffectItemType_3`,`EffectMiscValue_1`,`EffectMiscValue_2`,`EffectMiscValue_3`,`EffectMiscValueB_1`,`EffectMiscValueB_2`,`EffectMiscValueB_3`,`EffectTriggerSpell_1`,`EffectTriggerSpell_2`,`EffectTriggerSpell_3`,`EffectPointsPerCombo_1`,`EffectPointsPerCombo_2`,`EffectPointsPerCombo_3`,`EffectSpellClassMaskA_1`,`EffectSpellClassMaskA_2`,`EffectSpellClassMaskA_3`,`EffectSpellClassMaskB_1`,`EffectSpellClassMaskB_2`,`EffectSpellClassMaskB_3`,`EffectSpellClassMaskC_1`,`EffectSpellClassMaskC_2`,`EffectSpellClassMaskC_3`,`SpellVisualID_1`,`SpellVisualID_2`,`SpellIconID`,`ActiveIconID`,`SpellPriority`,`Name_Lang_enUS`,`Name_Lang_enGB`,`Name_Lang_koKR`,`Name_Lang_frFR`,`Name_Lang_deDE`,`Name_Lang_enCN`,`Name_Lang_zhCN`,`Name_Lang_enTW`,`Name_Lang_zhTW`,`Name_Lang_esES`,`Name_Lang_esMX`,`Name_Lang_ruRU`,`Name_Lang_ptPT`,`Name_Lang_ptBR`,`Name_Lang_itIT`,`Name_Lang_Unk`,`Name_Lang_Mask`,`NameSubtext_Lang_enUS`,`NameSubtext_Lang_enGB`,`NameSubtext_Lang_koKR`,`NameSubtext_Lang_frFR`,`NameSubtext_Lang_deDE`,`NameSubtext_Lang_enCN`,`NameSubtext_Lang_zhCN`,`NameSubtext_Lang_enTW`,`NameSubtext_Lang_zhTW`,`NameSubtext_Lang_esES`,`NameSubtext_Lang_esMX`,`NameSubtext_Lang_ruRU`,`NameSubtext_Lang_ptPT`,`NameSubtext_Lang_ptBR`,`NameSubtext_Lang_itIT`,`NameSubtext_Lang_Unk`,`NameSubtext_Lang_Mask`,`Description_Lang_enUS`,`Description_Lang_enGB`,`Description_Lang_koKR`,`Description_Lang_frFR`,`Description_Lang_deDE`,`Description_Lang_enCN`,`Description_Lang_zhCN`,`Description_Lang_enTW`,`Description_Lang_zhTW`,`Description_Lang_esES`,`Description_Lang_esMX`,`Description_Lang_ruRU`,`Description_Lang_ptPT`,`Description_Lang_ptBR`,`Description_Lang_itIT`,`Description_Lang_Unk`,`Description_Lang_Mask`,`AuraDescription_Lang_enUS`,`AuraDescription_Lang_enGB`,`AuraDescription_Lang_koKR`,`AuraDescription_Lang_frFR`,`AuraDescription_Lang_deDE`,`AuraDescription_Lang_enCN`,`AuraDescription_Lang_zhCN`,`AuraDescription_Lang_enTW`,`AuraDescription_Lang_zhTW`,`AuraDescription_Lang_esES`,`AuraDescription_Lang_esMX`,`AuraDescription_Lang_ruRU`,`AuraDescription_Lang_ptPT`,`AuraDescription_Lang_ptBR`,`AuraDescription_Lang_itIT`,`AuraDescription_Lang_Unk`,`AuraDescription_Lang_Mask`,`ManaCostPct`,`StartRecoveryCategory`,`StartRecoveryTime`,`MaxTargetLevel`,`SpellClassSet`,`SpellClassMask_1`,`SpellClassMask_2`,`SpellClassMask_3`,`MaxTargets`,`DefenseType`,`PreventionType`,`StanceBarOrder`,`EffectChainAmplitude_1`,`EffectChainAmplitude_2`,`EffectChainAmplitude_3`,`MinFactionID`,`MinReputation`,`RequiredAuraVision`,`RequiredTotemCategoryID_1`,`RequiredTotemCategoryID_2`,`RequiredAreasID`,`SchoolMask`,`RuneCostID`,`SpellMissileID`,`PowerDisplayID`,`EffectBonusMultiplier_1`,`EffectBonusMultiplier_2`,`EffectBonusMultiplier_3`,`SpellDescriptionVariableID`,`SpellDifficultyID`) VALUES
(667428,0,0,0,464,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,101,0,0,0,0,21,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,6,0,0,1,0,0,0,0,0,999,0,0,0,0,0,1,0,0,0,0,0,0,0,0,107,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,16,0,0,0,0,0,0,0,0,0,0,80,0,0,'Improved Hand of Freedom','','','','','','','','','','','','','','','',16712190,'','','','','','','','','','','','','','','','',16712190,'Increases the duration of your Hand of Freedom by $/1000;s1 sec.','','','','','','','','','','','','','','','',16712190,'','','','','','','','','','','','','','','','',16712190,0,0,0,0,10,0,0,0,0,0,0,0,1,1,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0);
DELETE FROM `item_template` WHERE `entry` IN (1026322,1047290,1047291,1051730,1051734,1051740,1051804,1051850,1056086);
INSERT INTO `item_template` (`entry`,`class`,`subclass`,`SoundOverrideSubclass`,`name`,`displayid`,`Quality`,`Flags`,`FlagsExtra`,`BuyCount`,`BuyPrice`,`SellPrice`,`InventoryType`,`AllowableClass`,`AllowableRace`,`ItemLevel`,`RequiredLevel`,`RequiredSkill`,`RequiredSkillRank`,`requiredspell`,`requiredhonorrank`,`RequiredCityRank`,`RequiredReputationFaction`,`RequiredReputationRank`,`maxcount`,`stackable`,`ContainerSlots`,`stat_type1`,`stat_value1`,`stat_type2`,`stat_value2`,`stat_type3`,`stat_value3`,`stat_type4`,`stat_value4`,`stat_type5`,`stat_value5`,`stat_type6`,`stat_value6`,`stat_type7`,`stat_value7`,`stat_type8`,`stat_value8`,`stat_type9`,`stat_value9`,`stat_type10`,`stat_value10`,`ScalingStatDistribution`,`ScalingStatValue`,`dmg_min1`,`dmg_max1`,`dmg_type1`,`dmg_min2`,`dmg_max2`,`dmg_type2`,`armor`,`holy_res`,`fire_res`,`nature_res`,`frost_res`,`shadow_res`,`arcane_res`,`delay`,`ammo_type`,`RangedModRange`,`spellid_1`,`spelltrigger_1`,`spellcharges_1`,`spellppmRate_1`,`spellcooldown_1`,`spellcategory_1`,`spellcategorycooldown_1`,`spellid_2`,`spelltrigger_2`,`spellcharges_2`,`spellppmRate_2`,`spellcooldown_2`,`spellcategory_2`,`spellcategorycooldown_2`,`spellid_3`,`spelltrigger_3`,`spellcharges_3`,`spellppmRate_3`,`spellcooldown_3`,`spellcategory_3`,`spellcategorycooldown_3`,`spellid_4`,`spelltrigger_4`,`spellcharges_4`,`spellppmRate_4`,`spellcooldown_4`,`spellcategory_4`,`spellcategorycooldown_4`,`spellid_5`,`spelltrigger_5`,`spellcharges_5`,`spellppmRate_5`,`spellcooldown_5`,`spellcategory_5`,`spellcategorycooldown_5`,`bonding`,`description`,`PageText`,`LanguageID`,`PageMaterial`,`startquest`,`lockid`,`Material`,`sheath`,`RandomProperty`,`RandomSuffix`,`block`,`itemset`,`MaxDurability`,`area`,`Map`,`BagFamily`,`TotemCategory`,`socketColor_1`,`socketContent_1`,`socketColor_2`,`socketContent_2`,`socketColor_3`,`socketContent_3`,`socketBonus`,`GemProperties`,`RequiredDisenchantSkill`,`ArmorDamageModifier`,`duration`,`ItemLimitCategory`,`HolidayId`,`ScriptName`,`DisenchantID`,`FoodType`,`minMoneyLoot`,`maxMoneyLoot`,`flagsCustom`,`VerifiedBuild`) VALUES
(1026322,4,2,-1,'Blackened Leather Spaulders',17195,1,0,0,1,615,113,3,-1,-1,5,1,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,29,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,1,'',0,0,0,0,0,8,0,0,0,0,0,25,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,'',0,0,0,0,0,0),
(1047290,4,1,-1,'Nemesis Leggings',166811,4,0,0,1,277879,55575,7,256,-1,76,60,0,0,0,0,0,0,0,0,1,0,5,25,7,17,36,10,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,101,0,10,0,0,0,10,0,0,0,0,0,0,0,-1,0,-1,18050,1,0,0,0,0,0,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,1,'',0,0,0,0,0,7,0,0,0,0,0,75,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,'',0,0,0,0,0,0),
(1047291,4,1,-1,'Nemesis Boots',166810,4,0,0,1,227758,45551,8,256,-1,76,60,0,0,0,0,0,0,0,0,1,0,5,21,7,14,36,10,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,80,0,10,0,0,0,0,0,0,0,0,0,0,0,-1,0,-1,15715,1,0,0,0,0,0,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,1,'',0,0,0,0,0,7,0,0,0,0,0,50,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,'',0,0,0,0,0,0),
(1051730,4,1,-1,'Shawl of Nerubian Silk',23042,4,0,0,1,54000,13500,16,-1,-1,75,60,0,0,0,0,0,0,0,0,1,0,5,12,7,11,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,65,0,0,0,0,15,0,0,0,0,14127,1,0,0,0,0,0,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,1,'',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,'',0,0,0,0,0,0),
(1051734,4,1,-1,'Shawl of Haunted Memories',30831,4,0,0,1,64000,16000,16,-1,-1,75,60,0,0,0,0,0,0,0,0,1,0,4,10,7,12,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,53,0,0,0,0,10,0,0,0,0,14049,1,0,0,0,0,0,648029,1,0,0,0,0,0,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,1,'',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,'',0,0,0,0,0,0),
(1051740,4,1,-1,'Crown of Skittering Shadows',34370,4,0,0,1,63000,15750,1,-1,-1,75,60,0,0,0,0,0,0,0,1,1,0,5,16,6,12,7,22,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,84,0,0,0,0,0,0,0,0,0,18384,1,0,0,0,0,0,18022,1,0,0,0,0,0,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,1,'',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,'',0,0,0,0,0,0),
(1051804,4,7,-1,'Libram of the Resolute',1134,3,0,0,1,9845,2461,28,-1,-1,44,39,0,0,0,0,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,667428,1,0,0,0,0,0,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,1,'',0,0,0,0,0,8,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,'',44,0,0,0,0,0),
(1051850,4,1,-1,'Greenweave Sash',27614,2,0,0,1,1648,412,6,-1,-1,23,0,0,0,0,0,0,0,0,0,1,0,5,4,7,2,6,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,21,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,1,'',0,0,0,0,0,7,0,0,0,0,0,20,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,'',3,0,0,0,0,0),
(1056086,15,0,-1,'Glowing Arctic Grayling',24698,3,4,0,1,1000,1000,0,-1,-1,60,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,1,'',0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,'',0,0,0,0,0,0);
DELETE FROM `item_dbc` WHERE `ID` IN (1026322,1047290,1047291,1051730,1051734,1051740,1051804,1051850,1056086);
INSERT INTO `item_dbc` (`ID`,`ClassID`,`SubclassID`,`Sound_Override_Subclassid`,`Material`,`DisplayInfoID`,`InventoryType`,`SheatheType`) VALUES
(1026322,4,2,-1,8,17195,3,0),
(1047290,4,1,-1,7,166811,7,0),
(1047291,4,1,-1,7,166810,8,0),
(1051730,4,1,-1,0,23042,16,0),
(1051734,4,1,-1,0,30831,16,0),
(1051740,4,1,-1,0,34370,1,0),
(1051804,4,7,-1,8,1134,28,1),
(1051850,4,1,-1,7,27614,6,0),
(1056086,15,0,-1,0,24698,0,1);

-- 2. right item instead of the 3.3.5 one
UPDATE `creature_loot_template` SET `Item`=1026322 WHERE `Entry`=1654 AND `Item`=29148;
UPDATE `creature_loot_template` SET `Item`=1051804 WHERE `Entry`=3976 AND `Item`=45436;
UPDATE `creature_loot_template` SET `Item`=1051730 WHERE `Entry`=16184 AND `Item`=50764;
UPDATE `creature_loot_template` SET `Item`=1051734 WHERE `Entry`=16184 AND `Item`=45529;
UPDATE `quest_template` SET `RewardItem1`=1047290 WHERE `ID`=41423 AND `RewardItem1`=16930;
UPDATE `quest_template` SET `RewardItem1`=1047291 WHERE `ID`=41424 AND `RewardItem1`=16927;
UPDATE `quest_template` SET `RewardChoiceItemID2`=1047024 WHERE `ID`=41485 AND `RewardChoiceItemID2`=16955;
UPDATE `quest_template` SET `RewardChoiceItemID1`=1051850 WHERE `ID`=60125 AND `RewardChoiceItemID1`=9766;
UPDATE `item_template` SET `name`='Grelda''s Poison Vial' WHERE `entry`=5438 AND `name`='OLDPlague Vials';

-- 3. loot which was missing
DELETE FROM `item_loot_template` WHERE `Entry`=21228 AND `Item`=53019;
INSERT INTO `item_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (21228,53019,0,10,0,1,0,1,1,'Turtle');
DELETE FROM `item_loot_template` WHERE `Entry`=21228 AND `Item`=53020;
INSERT INTO `item_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (21228,53020,0,10,0,1,0,1,1,'Turtle');
DELETE FROM `item_loot_template` WHERE `Entry`=21228 AND `Item`=55250;
INSERT INTO `item_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (21228,55250,0,0.4,0,1,0,1,1,'Turtle');
DELETE FROM `item_loot_template` WHERE `Entry`=21228 AND `Item`=55251;
INSERT INTO `item_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (21228,55251,0,0.3,0,1,0,1,1,'Turtle');
DELETE FROM `creature_loot_template` WHERE `Entry`=62936 AND `Item`=1000135;
INSERT INTO `creature_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (62936,1000135,0,2,0,1,0,1,1,'Turtle');
DELETE FROM `creature_loot_template` WHERE `Entry`=61964 AND `Item`=55381;
INSERT INTO `creature_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (61964,55381,0,0.02,0,1,0,1,1,'Turtle');
DELETE FROM `creature_loot_template` WHERE `Entry`=15114 AND `Item`=1056084;
INSERT INTO `creature_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (15114,1056084,0,30,0,1,0,1,1,'Turtle');
DELETE FROM `creature_loot_template` WHERE `Entry`=16184 AND `Item`=1051740;
INSERT INTO `creature_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (16184,1051740,0,20,0,1,55,1,1,'Turtle');
DELETE FROM `item_loot_template` WHERE `Entry`=1056086 AND `Item`=1056083;
INSERT INTO `item_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (1056086,1056083,0,100,0,1,0,1,1,'Turtle');
UPDATE `fishing_loot_template` SET `Chance`=0.533 WHERE `Entry`=5024 AND `Item`=13443;
UPDATE `fishing_loot_template` SET `Chance`=0.575 WHERE `Entry`=5024 AND `Item`=13446;
UPDATE `fishing_loot_template` SET `Chance`=13.848 WHERE `Entry`=5024 AND `Item`=13757;
UPDATE `fishing_loot_template` SET `Chance`=8.948 WHERE `Entry`=5024 AND `Item`=13758;
UPDATE `fishing_loot_template` SET `Chance`=22.988 WHERE `Entry`=5024 AND `Item`=13759;
UPDATE `fishing_loot_template` SET `Chance`=26.567 WHERE `Entry`=5024 AND `Item`=13760;
UPDATE `fishing_loot_template` SET `Chance`=22.029 WHERE `Entry`=5024 AND `Item`=13890;
UPDATE `fishing_loot_template` SET `Chance`=0.277 WHERE `Entry`=5024 AND `Item`=13901;
UPDATE `fishing_loot_template` SET `Chance`=0.234 WHERE `Entry`=5024 AND `Item`=13902;
DELETE FROM `fishing_loot_template` WHERE `Entry`=5024 AND `Item`=1056086;
INSERT INTO `fishing_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (5024,1056086,0,4,0,1,1,1,1,'Turtle');
UPDATE `quest_template` SET `RewardItem1`=1056085 WHERE `ID`=41346 AND `RewardItem1`=0;
UPDATE `quest_template` SET `RewardAmount1`=1 WHERE `ID`=41346 AND `RewardItem1` IN (0,1056085) AND `RewardAmount1`=0;

-- 4. Turtle draws ONE item of each series: each item was drawn alone, so a boss could give none or several
UPDATE `creature_loot_template` SET `GroupId`=57 WHERE `Entry`=1037 AND `Item`=80831 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=57 WHERE `Entry`=1037 AND `Item`=80832 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=54 WHERE `Entry`=1663 AND `Item`=80726 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=54 WHERE `Entry`=1663 AND `Item`=80727 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=54 WHERE `Entry`=1663 AND `Item`=80728 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=55 WHERE `Entry`=1696 AND `Item`=80721 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=55 WHERE `Entry`=1696 AND `Item`=80722 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=66 WHERE `Entry`=1716 AND `Item`=80729 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=66 WHERE `Entry`=1716 AND `Item`=80730 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=66 WHERE `Entry`=1716 AND `Item`=80731 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=62 WHERE `Entry`=1717 AND `Item`=80724 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=62 WHERE `Entry`=1717 AND `Item`=80725 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=54 WHERE `Entry`=1853 AND `Item`=1047413 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=54 WHERE `Entry`=1853 AND `Item`=1047415 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=56 WHERE `Entry`=2258 AND `Item`=80839 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=56 WHERE `Entry`=2258 AND `Item`=80840 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=58 WHERE `Entry`=2447 AND `Item`=80824 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=58 WHERE `Entry`=2447 AND `Item`=80825 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=58 WHERE `Entry`=2447 AND `Item`=80826 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=56 WHERE `Entry`=2744 AND `Item`=1051760 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=56 WHERE `Entry`=2744 AND `Item`=1051761 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=56 WHERE `Entry`=2749 AND `Item`=1051758 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=56 WHERE `Entry`=2749 AND `Item`=1051759 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=56 WHERE `Entry`=3773 AND `Item`=81266 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=56 WHERE `Entry`=3773 AND `Item`=81267 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=56 WHERE `Entry`=3773 AND `Item`=81268 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=51 WHERE `Entry`=3914 AND `Item`=80713 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=51 WHERE `Entry`=3914 AND `Item`=80714 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=1 WHERE `Entry`=3983 AND `Item`=80741 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=1 WHERE `Entry`=3983 AND `Item`=80742 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=58 WHERE `Entry`=4030 AND `Item`=80827 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=58 WHERE `Entry`=4030 AND `Item`=80828 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=56 WHERE `Entry`=4066 AND `Item`=80829 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=56 WHERE `Entry`=4066 AND `Item`=80830 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=1 WHERE `Entry`=4422 AND `Item`=80735 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=1 WHERE `Entry`=4422 AND `Item`=80736 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=51 WHERE `Entry`=4424 AND `Item`=80732 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=51 WHERE `Entry`=4424 AND `Item`=80733 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=56 WHERE `Entry`=5785 AND `Item`=80820 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=56 WHERE `Entry`=5785 AND `Item`=80821 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=57 WHERE `Entry`=5822 AND `Item`=80816 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=57 WHERE `Entry`=5822 AND `Item`=80817 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=56 WHERE `Entry`=5824 AND `Item`=80818 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=56 WHERE `Entry`=5824 AND `Item`=80819 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=55 WHERE `Entry`=5937 AND `Item`=80649 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=55 WHERE `Entry`=5937 AND `Item`=80837 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=54 WHERE `Entry`=8280 AND `Item`=1051762 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=54 WHERE `Entry`=8280 AND `Item`=1051763 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=56 WHERE `Entry`=8282 AND `Item`=1051764 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=56 WHERE `Entry`=8282 AND `Item`=1051765 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=55 WHERE `Entry`=9568 AND `Item`=1047413 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=55 WHERE `Entry`=9568 AND `Item`=1047415 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=57 WHERE `Entry`=10202 AND `Item`=80841 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=57 WHERE `Entry`=10202 AND `Item`=80842 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=54 WHERE `Entry`=10363 AND `Item`=1047413 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=54 WHERE `Entry`=10363 AND `Item`=1047415 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=54 WHERE `Entry`=10440 AND `Item`=1047413 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=54 WHERE `Entry`=10440 AND `Item`=1047415 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=59 WHERE `Entry`=10647 AND `Item`=80833 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=59 WHERE `Entry`=10647 AND `Item`=80834 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=53 WHERE `Entry`=10812 AND `Item`=1047413 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=53 WHERE `Entry`=10812 AND `Item`=1047415 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=58 WHERE `Entry`=10812 AND `Item`=83501 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=58 WHERE `Entry`=10812 AND `Item`=83502 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=58 WHERE `Entry`=10812 AND `Item`=83503 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=58 WHERE `Entry`=10812 AND `Item`=83504 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=58 WHERE `Entry`=10812 AND `Item`=83505 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=58 WHERE `Entry`=10812 AND `Item`=83506 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=66 WHERE `Entry`=11032 AND `Item`=81016 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=66 WHERE `Entry`=11032 AND `Item`=81017 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=66 WHERE `Entry`=11032 AND `Item`=81018 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=66 WHERE `Entry`=11032 AND `Item`=81019 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=66 WHERE `Entry`=11032 AND `Item`=81122 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=66 WHERE `Entry`=11032 AND `Item`=81123 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=66 WHERE `Entry`=11032 AND `Item`=81124 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=66 WHERE `Entry`=11032 AND `Item`=81125 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=66 WHERE `Entry`=11032 AND `Item`=81131 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=57 WHERE `Entry`=11492 AND `Item`=1047413 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=57 WHERE `Entry`=11492 AND `Item`=1047415 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=56 WHERE `Entry`=11496 AND `Item`=1047413 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=56 WHERE `Entry`=11496 AND `Item`=1047415 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=56 WHERE `Entry`=11501 AND `Item`=1047413 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=56 WHERE `Entry`=11501 AND `Item`=1047415 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=59 WHERE `Entry`=11517 AND `Item`=80700 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=59 WHERE `Entry`=11517 AND `Item`=80701 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=59 WHERE `Entry`=11517 AND `Item`=80702 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=60 WHERE `Entry`=11519 AND `Item`=80703 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=60 WHERE `Entry`=11519 AND `Item`=80704 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=60 WHERE `Entry`=11519 AND `Item`=80705 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=54 WHERE `Entry`=14222 AND `Item`=81269 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=54 WHERE `Entry`=14222 AND `Item`=81270 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=54 WHERE `Entry`=14269 AND `Item`=81020 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=54 WHERE `Entry`=14269 AND `Item`=81021 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=56 WHERE `Entry`=14275 AND `Item`=1051790 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=56 WHERE `Entry`=14275 AND `Item`=1051791 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=59 WHERE `Entry`=14277 AND `Item`=80835 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=59 WHERE `Entry`=14277 AND `Item`=80836 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=55 WHERE `Entry`=14454 AND `Item`=80853 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=55 WHERE `Entry`=14454 AND `Item`=80854 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=55 WHERE `Entry`=14457 AND `Item`=80843 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=55 WHERE `Entry`=14457 AND `Item`=80844 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=55 WHERE `Entry`=14461 AND `Item`=80849 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=55 WHERE `Entry`=14461 AND `Item`=80850 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=54 WHERE `Entry`=14464 AND `Item`=80851 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=54 WHERE `Entry`=14464 AND `Item`=80852 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=60 WHERE `Entry`=14887 AND `Item`=65103 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=60 WHERE `Entry`=14887 AND `Item`=65104 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=62 WHERE `Entry`=14889 AND `Item`=65100 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=62 WHERE `Entry`=14889 AND `Item`=65101 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=53 WHERE `Entry`=15727 AND `Item`=1041077 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=53 WHERE `Entry`=15727 AND `Item`=60003 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=52 WHERE `Entry`=15990 AND `Item`=55581 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=52 WHERE `Entry`=15990 AND `Item`=55582 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=52 WHERE `Entry`=15990 AND `Item`=55583 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=54 WHERE `Entry`=15990 AND `Item`=55581 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=54 WHERE `Entry`=15990 AND `Item`=55582 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=54 WHERE `Entry`=15990 AND `Item`=55583 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=54 WHERE `Entry`=16184 AND `Item`=1051731 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=54 WHERE `Entry`=16184 AND `Item`=1051732 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=54 WHERE `Entry`=16184 AND `Item`=1051733 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=55 WHERE `Entry`=16184 AND `Item`=1051735 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=55 WHERE `Entry`=16184 AND `Item`=1051736 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=55 WHERE `Entry`=16184 AND `Item`=1051737 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=55 WHERE `Entry`=16184 AND `Item`=1051738 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `Chance`=25 WHERE `Entry`=3983 AND `Item`=7682 AND `Chance`=10;
UPDATE `creature_loot_template` SET `Chance`=25 WHERE `Entry`=3983 AND `Item`=7683 AND `Chance`=90;
UPDATE `creature_loot_template` SET `Chance`=25 WHERE `Entry`=4422 AND `Item`=6690 AND `Chance`=60;
UPDATE `creature_loot_template` SET `Chance`=25 WHERE `Entry`=4422 AND `Item`=6691 AND `Chance`=40;
UPDATE `creature_loot_template` SET `GroupId`=54 WHERE `Entry`=16184 AND `Item`=1051730 AND `GroupId`=0;
UPDATE `creature_loot_template` SET `GroupId`=54 WHERE `Entry`=16184 AND `Item`=1051734 AND `GroupId`=0;
-- Kel'Thuzad draws twice
DELETE FROM `creature_loot_template` WHERE `Entry`=15990 AND `GroupId`=54;
INSERT INTO `creature_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(15990,55581,0,33.33,0,1,54,1,1,'Turtle'),
(15990,55582,0,33.33,0,1,54,1,1,'Turtle'),
(15990,55583,0,33.33,0,1,54,1,1,'Turtle');

-- 5. Pietro Paraveno, tailor at Karazhan, and his 5 quests (patterns of the Cosmic, Ethereal, Otherworldly and Reflective armors)
DELETE FROM `creature_template` WHERE `entry`=62209;
INSERT INTO `creature_template` (`entry`,`difficulty_entry_1`,`difficulty_entry_2`,`difficulty_entry_3`,`KillCredit1`,`KillCredit2`,`name`,`subname`,`IconName`,`gossip_menu_id`,`minlevel`,`maxlevel`,`exp`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`speed_swim`,`speed_flight`,`detection_range`,`rank`,`dmgschool`,`DamageModifier`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`dynamicflags`,`family`,`type`,`type_flags`,`lootid`,`pickpocketloot`,`skinloot`,`PetSpellDataId`,`VehicleId`,`mingold`,`maxgold`,`AIName`,`MovementType`,`HoverHeight`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`ExperienceModifier`,`RacialLeader`,`movementId`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`VerifiedBuild`) VALUES
(62209,0,0,0,0,0,'Pietro Paraveno','Manufacturer of Exquisite Clothing',NULL,0,60,60,0,35,2,1,1.14286,1,1,18,1,0,5.156,2000,2000,1,1,1,0,2048,0,0,6,0,0,0,0,0,0,0,0,'',0,1,5.5,1,0.995,1,0,0,1,0,0,'',0);
DELETE FROM `creature_template_model` WHERE `CreatureID`=62209;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(62209,0,1489,1,1,0);
DELETE FROM `creature_template_movement` WHERE `CreatureId`=62209;
INSERT INTO `creature_template_movement` (`CreatureId`,`Ground`,`Swim`,`Flight`,`Rooted`,`Chase`,`Random`,`InteractionPauseTimer`) VALUES
(62209,1,1,0,0,0,0,NULL);
DELETE FROM `creature` WHERE `guid`=9710901;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnMask`,`phaseMask`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`dynamicflags`,`ScriptName`,`VerifiedBuild`,`CreateObject`,`Comment`) VALUES
(9710901,62209,0,0,0,1,1,0,-11175.16,-1846.83,74.03,0,300,0,0,1,0,0,0,0,0,'',0,0,'Pietro Paraveno');
DELETE FROM `quest_template` WHERE `ID` IN (41572,41573,41574,41575,41576);
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestLevel`,`MinLevel`,`QuestSortID`,`QuestInfoID`,`SuggestedGroupNum`,`RequiredFactionId1`,`RequiredFactionId2`,`RequiredFactionValue1`,`RequiredFactionValue2`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardMoney`,`RewardMoneyDifficulty`,`RewardDisplaySpell`,`RewardSpell`,`RewardHonor`,`RewardKillHonor`,`StartItem`,`Flags`,`RequiredPlayerKills`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`POIContinent`,`POIx`,`POIy`,`POIPriority`,`RewardTitle`,`RewardTalents`,`RewardArenaPoints`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`TimeAllowed`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`RequiredNpcOrGo1`,`RequiredNpcOrGo2`,`RequiredNpcOrGo3`,`RequiredNpcOrGo4`,`RequiredNpcOrGoCount1`,`RequiredNpcOrGoCount2`,`RequiredNpcOrGoCount3`,`RequiredNpcOrGoCount4`,`RequiredItemId1`,`RequiredItemId2`,`RequiredItemId3`,`RequiredItemId4`,`RequiredItemId5`,`RequiredItemId6`,`RequiredItemCount1`,`RequiredItemCount2`,`RequiredItemCount3`,`RequiredItemCount4`,`RequiredItemCount5`,`RequiredItemCount6`,`Unknown0`,`ObjectiveText1`,`ObjectiveText2`,`ObjectiveText3`,`ObjectiveText4`,`VerifiedBuild`) VALUES
(41572,2,60,60,2562,0,0,0,0,0,0,0,0,-250000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,55535,1,55539,1,55543,1,55547,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'A Hat For The Occasion','Bring Pietro Paraveno the needed supplies, he awaits in the Tower of Karazhan.','Oh my, good gracious! Is this how you want to go see the Guardian? Bold, I must say, but perhaps a tad too bold. I cannot for the love of all that encompasses fashion allow you to ascend the tower in those rags. Harsh as it may sound, it is the truth!$B$BJust looking at that headdress you’re wearing gives me the creeps and shivers. Whoever designed this atrocity deserves to be put to trial. I can help you out and get you the designs of a new, more fashionable one - if you help me out with some of my own supplies. We have a deal?','','',0,0,0,0,0,0,0,0,61674,14048,20725,0,0,0,1,12,6,0,0,0,0,'','','','',0),
(41573,2,60,60,2562,0,0,0,0,0,0,0,0,-250000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,55538,1,55542,1,55546,1,55550,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Legs For Days','Bring Pietro Paraveno the needed supplies, he awaits in the Tower of Karazhan.','Oh my, good gracious! Is this how you want to go see the Guardian? Bold, I must say, but perhaps a tad too bold. I cannot for the love of all that encompasses fashion allow you to ascend the tower in those rags. Harsh as it may sound, it is the truth!$B$BJust looking at that legwear you’ve put on your body gives me the creeps and shivers. Whoever designed this atrocity deserves to be put to trial. I can help you out and get you the designs of a new, more fashionable one - if you help me out with some of my own supplies. We have a deal?','','',0,0,0,0,0,0,0,0,61674,14048,20725,0,0,0,1,12,6,0,0,0,0,'','','','',0),
(41574,2,60,60,2562,0,0,0,0,0,0,0,0,-250000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,55536,1,55540,1,55544,1,55548,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'The Weight Of Fashion On Their Shoulder','Bring Pietro Paraveno the needed supplies, he awaits in the Tower of Karazhan.','Oh my, good gracious! Is this how you want to go see the Guardian? Bold, I must say, but perhaps a tad too bold. I cannot for the love of all that encompasses fashion allow you to ascend the tower in those rags. Harsh as it may sound, it is the truth!$B$BJust looking at these pauldrons you’re wearing gives me the creeps and shivers. Whoever designed this atrocity deserves to be put to trial. I can help you out and get you the designs of a new, more fashionable one - if you help me out with some of my own supplies. We have a deal?','','',0,0,0,0,0,0,0,0,61674,14048,20725,0,0,0,1,12,6,0,0,0,0,'','','','',0),
(41575,2,60,60,2562,0,0,0,0,0,0,0,0,-250000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,55537,1,55541,1,55545,1,55549,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'The Embrace Of Good Taste','Bring Pietro Paraveno the needed supplies, he awaits in the Tower of Karazhan.','Oh my, good gracious! Is this how you want to go see the Guardian? Bold, I must say, but perhaps a tad too bold. I cannot for the love of all that encompasses fashion allow you to ascend the tower in those rags. Harsh as it may sound, it is the truth!$B$BJust looking at that chestpiece you’re wearing gives me the creeps and shivers. Whoever designed this atrocity deserves to be put to trial. I can help you out and get you the designs of a new, more fashionable one - if you help me out with some of my own supplies. We have a deal?','','',0,0,0,0,0,0,0,0,61674,14048,20725,0,0,0,1,12,6,0,0,0,0,'','','','',0),
(41576,2,60,60,2562,0,0,0,0,0,0,0,0,-250000,0,0,0,0,0,0,0,0,55551,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'A Cloak Of Immaculate Quality','Bring Pietro Paraveno the needed supplies, he awaits in the Tower of Karazhan.','Oh my, good gracious! Is this how you want to go see the Guardian? Bold, I must say, but perhaps a tad too bold. I cannot for the love of all that encompasses fashion allow you to ascend the tower in those rags. Harsh as it may sound, it is the truth!$B$BThat cloak you’ve draped around you gives me the creeps and shivers. Whoever designed this atrocity deserves to be put to trial. I can help you out and get you the designs of a new, more fashionable one - if you help me out with some of my own supplies. We have a deal?','','',0,0,0,0,0,0,0,0,61674,14048,20725,0,0,0,1,12,6,0,0,0,0,'','','','',0);
DELETE FROM `quest_template_addon` WHERE `ID` IN (41572,41573,41574,41575,41576);
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`SourceSpellID`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`BreadcrumbForQuestId`,`RewardMailTemplateID`,`RewardMailDelay`,`RequiredSkillID`,`RequiredSkillPoints`,`RequiredMinRepFaction`,`RequiredMaxRepFaction`,`RequiredMinRepValue`,`RequiredMaxRepValue`,`ProvidedItemCount`,`SpecialFlags`) VALUES
(41572,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(41573,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(41574,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(41575,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(41576,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
DELETE FROM `quest_offer_reward` WHERE `ID` IN (41572,41573,41574,41575,41576);
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES
(41572,0,0,0,0,0,0,0,0,'Excellent materials, truly magnificent. Now, take one of these and craft yourself something not as revolting to look at.',0),
(41573,0,0,0,0,0,0,0,0,'Excellent materials, truly magnificent. Now, take one of these and craft yourself something not as revolting to look at.',0),
(41574,0,0,0,0,0,0,0,0,'Excellent materials, truly magnificent. Now, take one of these and craft yourself something not as revolting to look at.',0),
(41575,0,0,0,0,0,0,0,0,'Excellent materials, truly magnificent. Now, take one of these and craft yourself something not as revolting to look at.',0),
(41576,0,0,0,0,0,0,0,0,'Excellent materials, truly magnificent. Now, take this and craft yourself something not as revolting to look at.',0);
DELETE FROM `quest_request_items` WHERE `ID` IN (41572,41573,41574,41575,41576);
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`CompletionText`,`VerifiedBuild`) VALUES
(41572,0,0,'Please, hurry up. Any moment longer of laying my eyes upon this hideous attire and I am going to puke.',0),
(41573,0,0,'Please, hurry up. Any moment longer of laying my eyes upon this hideous attire and I am going to puke.',0),
(41574,0,0,'Please, hurry up. Any moment longer of laying my eyes upon this hideous attire and I am going to puke.',0),
(41575,0,0,'Please, hurry up. Any moment longer of laying my eyes upon this hideous attire and I am going to puke.',0),
(41576,0,0,'Please, hurry up. Any moment longer of laying my eyes upon this hideous attire and I am going to puke.',0);
DELETE FROM `creature_queststarter` WHERE `quest` IN (41572,41573,41574,41575,41576);
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES
(62209,41572),
(62209,41573),
(62209,41574),
(62209,41575),
(62209,41576);
DELETE FROM `creature_questender` WHERE `quest` IN (41572,41573,41574,41575,41576);
INSERT INTO `creature_questender` (`id`,`quest`) VALUES
(62209,41572),
(62209,41573),
(62209,41574),
(62209,41575),
(62209,41576);
