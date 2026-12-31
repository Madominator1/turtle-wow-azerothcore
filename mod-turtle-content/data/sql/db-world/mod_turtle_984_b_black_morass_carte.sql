-- mod-turtle-content : Black Morass (Turtle), carte 833
SET NAMES utf8mb4;
DELETE FROM `areatable_dbc` WHERE `ID` IN (5204,5737);
INSERT INTO `areatable_dbc` (`ID`,`ContinentID`,`ParentAreaID`,`AreaBit`,`Flags`,`SoundProviderPref`,`SoundProviderPrefUnderwater`,`AmbienceID`,`ZoneMusic`,`IntroSound`,`ExplorationLevel`,`AreaName_Lang_enUS`,`AreaName_Lang_enGB`,`AreaName_Lang_koKR`,`AreaName_Lang_frFR`,`AreaName_Lang_deDE`,`AreaName_Lang_enCN`,`AreaName_Lang_zhCN`,`AreaName_Lang_enTW`,`AreaName_Lang_zhTW`,`AreaName_Lang_esES`,`AreaName_Lang_esMX`,`AreaName_Lang_ruRU`,`AreaName_Lang_ptPT`,`AreaName_Lang_ptBR`,`AreaName_Lang_itIT`,`AreaName_Lang_Unk`,`AreaName_Lang_Mask`,`FactionGroupMask`,`LiquidTypeID_1`,`LiquidTypeID_2`,`LiquidTypeID_3`,`LiquidTypeID_4`,`MinElevation`,`Ambient_Multiplier`,`Lightid`) VALUES
(5204,833,0,3902,0,0,0,372,1521,1521,60,'The Black Morass','The Black Morass','The Black Morass','The Black Morass','The Black Morass','The Black Morass','The Black Morass','The Black Morass','The Black Morass','The Black Morass','The Black Morass','The Black Morass','The Black Morass','The Black Morass','The Black Morass','The Black Morass',16712190,0,0,0,0,0,-500,0,0),
(5737,833,0,3903,0,0,0,411,318,0,60,'The Black Morass','The Black Morass','The Black Morass','The Black Morass','The Black Morass','The Black Morass','The Black Morass','The Black Morass','The Black Morass','The Black Morass','The Black Morass','The Black Morass','The Black Morass','The Black Morass','The Black Morass','The Black Morass',16712190,0,0,0,0,0,-500,0,0);
DELETE FROM `wmoareatable_dbc` WHERE `WMOID`=7076;
INSERT INTO `wmoareatable_dbc` (`ID`,`WMOID`,`NameSetID`,`WMOGroupID`,`SoundProviderPref`,`SoundProviderPrefUnderwater`,`AmbienceID`,`ZoneMusic`,`IntroSound`,`Flags`,`AreaTableID`,`AreaName_Lang_enUS`,`AreaName_Lang_enGB`,`AreaName_Lang_koKR`,`AreaName_Lang_frFR`,`AreaName_Lang_deDE`,`AreaName_Lang_enCN`,`AreaName_Lang_zhCN`,`AreaName_Lang_enTW`,`AreaName_Lang_zhTW`,`AreaName_Lang_esES`,`AreaName_Lang_esMX`,`AreaName_Lang_ruRU`,`AreaName_Lang_ptPT`,`AreaName_Lang_ptBR`,`AreaName_Lang_itIT`,`AreaName_Lang_Unk`,`AreaName_Lang_Mask`) VALUES
(203730,7076,0,-1,0,0,372,1521,1521,0,5204,'','','','','','','','','','','','','','','','',16712190),
(203731,7076,0,14096,0,0,0,0,0,0,5204,'','','','','','','','','','','','','','','','',16712190),
(203732,7076,0,14248,0,0,0,0,0,0,5204,'','','','','','','','','','','','','','','','',16712190),
(203733,7076,0,14249,0,0,0,0,0,0,5204,'','','','','','','','','','','','','','','','',16712190),
(203734,7076,0,14250,0,0,0,0,0,0,5204,'','','','','','','','','','','','','','','','',16712190),
(203735,7076,0,14251,0,0,0,0,0,0,5204,'','','','','','','','','','','','','','','','',16712190),
(203736,7076,0,14252,0,0,0,0,0,0,5204,'','','','','','','','','','','','','','','','',16712190),
(203737,7076,0,14253,0,0,0,0,0,0,5204,'','','','','','','','','','','','','','','','',16712190),
(203738,7076,0,14254,0,0,0,0,0,0,5204,'','','','','','','','','','','','','','','','',16712190),
(203739,7076,0,14255,0,0,0,0,0,0,5204,'','','','','','','','','','','','','','','','',16712190),
(203740,7076,0,14256,0,0,0,0,0,0,5204,'','','','','','','','','','','','','','','','',16712190),
(203741,7076,0,14257,0,0,0,0,0,0,5204,'','','','','','','','','','','','','','','','',16712190),
(203742,7076,0,14258,0,0,0,0,0,0,5204,'','','','','','','','','','','','','','','','',16712190),
(203743,7076,0,14259,0,0,0,0,0,0,5204,'','','','','','','','','','','','','','','','',16712190),
(203744,7076,0,14260,0,0,0,0,0,0,5204,'','','','','','','','','','','','','','','','',16712190),
(203745,7076,0,14261,0,0,0,0,0,0,5204,'','','','','','','','','','','','','','','','',16712190),
(203746,7076,0,16276,0,0,0,0,0,0,5204,'','','','','','','','','','','','','','','','',16712190),
(203747,7076,0,19739,0,0,0,0,0,0,5204,'','','','','','','','','','','','','','','','',16712190),
(203748,7076,0,19740,0,0,0,0,0,0,5204,'','','','','','','','','','','','','','','','',16712190),
(203749,7076,0,19741,0,0,0,0,0,0,5204,'','','','','','','','','','','','','','','','',16712190),
(203750,7076,0,19742,0,0,0,0,0,0,5204,'','','','','','','','','','','','','','','','',16712190);
DELETE FROM `wmoareatable_dbc` WHERE `WMOID`=2553 AND `ID` BETWEEN 60000 AND 60020;
DELETE FROM `gameobjectdisplayinfo_dbc` WHERE `ID`=82830;
INSERT INTO `gameobjectdisplayinfo_dbc` (`ID`,`ModelName`,`GeoBoxMinX`,`GeoBoxMinY`,`GeoBoxMinZ`,`GeoBoxMaxX`,`GeoBoxMaxY`,`GeoBoxMaxZ`) VALUES
(82830,'World\\ENVIRONMENT\\DOODAD\\ANQUIRAJ\\Sandwaterfall\\Hive_SandWaterfall.mdx',-8.89,-6.33,-3.4,1.72,5.98,41.33);
DELETE FROM `areatrigger` WHERE `entry` IN (5954,5955,5956);
INSERT INTO `areatrigger` (`entry`,`map`,`x`,`y`,`z`,`radius`,`length`,`width`,`height`,`orientation`) VALUES
(5954,1,-8799.19,-4115.16,-199.999,70,0,0,0,0),
(5955,833,-2061.12,6635.97,-144.596,70,0,0,0,0),
(5956,833,-1960,6800,-342,0,1800,1600,122,0);
DELETE FROM `map_dbc` WHERE `ID`=833;
INSERT INTO `map_dbc` (`ID`,`Directory`,`InstanceType`,`Flags`,`PVP`,`MapName_Lang_enUS`,`MapName_Lang_enGB`,`MapName_Lang_koKR`,`MapName_Lang_frFR`,`MapName_Lang_deDE`,`MapName_Lang_enCN`,`MapName_Lang_zhCN`,`MapName_Lang_enTW`,`MapName_Lang_zhTW`,`MapName_Lang_esES`,`MapName_Lang_esMX`,`MapName_Lang_ruRU`,`MapName_Lang_ptPT`,`MapName_Lang_ptBR`,`MapName_Lang_itIT`,`MapName_Lang_Unk`,`MapName_Lang_Mask`,`AreaTableID`,`MapDescription0_Lang_enUS`,`MapDescription0_Lang_enGB`,`MapDescription0_Lang_koKR`,`MapDescription0_Lang_frFR`,`MapDescription0_Lang_deDE`,`MapDescription0_Lang_enCN`,`MapDescription0_Lang_zhCN`,`MapDescription0_Lang_enTW`,`MapDescription0_Lang_zhTW`,`MapDescription0_Lang_esES`,`MapDescription0_Lang_esMX`,`MapDescription0_Lang_ruRU`,`MapDescription0_Lang_ptPT`,`MapDescription0_Lang_ptBR`,`MapDescription0_Lang_itIT`,`MapDescription0_Lang_Unk`,`MapDescription0_Lang_Mask`,`MapDescription1_Lang_enUS`,`MapDescription1_Lang_enGB`,`MapDescription1_Lang_koKR`,`MapDescription1_Lang_frFR`,`MapDescription1_Lang_deDE`,`MapDescription1_Lang_enCN`,`MapDescription1_Lang_zhCN`,`MapDescription1_Lang_enTW`,`MapDescription1_Lang_zhTW`,`MapDescription1_Lang_esES`,`MapDescription1_Lang_esMX`,`MapDescription1_Lang_ruRU`,`MapDescription1_Lang_ptPT`,`MapDescription1_Lang_ptBR`,`MapDescription1_Lang_itIT`,`MapDescription1_Lang_Unk`,`MapDescription1_Lang_Mask`,`LoadingScreenID`,`MinimapIconScale`,`CorpseMapID`,`CorpseX`,`CorpseY`,`TimeOfDayOverride`,`ExpansionID`,`RaidOffset`,`MaxPlayers`) VALUES
(833,'BlackMorass',1,0,0,'Black Morass','Black Morass','Black Morass','Black Morass','Black Morass','Black Morass','Black Morass','Black Morass','Black Morass','Black Morass','Black Morass','Black Morass','Black Morass','Black Morass','Black Morass','Black Morass',16712190,5204,'','','','','','','','','','','','','','','','',16712188,'','','','','','','','','','','','','','','','',16712188,212,1,1,-8756.8,-4191.3,-1,0,0,5);
DELETE FROM `mapdifficulty_dbc` WHERE `ID`=1010;
INSERT INTO `mapdifficulty_dbc` (`ID`,`MapID`,`Difficulty`,`Message_Lang_enUS`,`Message_Lang_enGB`,`Message_Lang_koKR`,`Message_Lang_frFR`,`Message_Lang_deDE`,`Message_Lang_enCN`,`Message_Lang_zhCN`,`Message_Lang_enTW`,`Message_Lang_zhTW`,`Message_Lang_esES`,`Message_Lang_esMX`,`Message_Lang_ruRU`,`Message_Lang_ptPT`,`Message_Lang_ptBR`,`Message_Lang_itIT`,`Message_Lang_Unk`,`Message_Lang_Mask`,`RaidDuration`,`MaxPlayers`,`Difficultystring`) VALUES
(1010,833,0,'','','','','','','','','','','','','','','','',16712188,0,5,'');
DELETE FROM `instance_template` WHERE `map`=833;
INSERT INTO `instance_template` (`map`,`parent`,`script`,`allowMount`) VALUES
(833,1,'',0);
DELETE FROM `dungeon_access_template` WHERE `id`=244;
INSERT INTO `dungeon_access_template` (`id`,`map_id`,`difficulty`,`min_level`,`max_level`,`min_avg_item_level`,`comment`) VALUES
(244,833,0,58,0,0,'Black Morass (Turtle) - 5man');
DELETE FROM `areatrigger_teleport` WHERE `ID` IN (5954,5955,5956);
INSERT INTO `areatrigger_teleport` (`ID`,`Name`,`target_map`,`target_position_x`,`target_position_y`,`target_position_z`,`target_orientation`) VALUES
(5954,'Black Morass (Turtle) - Entrance',833,-2002.5,6575.3,-154.9,5.7),
(5955,'Black Morass (Turtle) - Exit',1,-8756.8,-4191.3,-209.4,5.5),
(5956,'Black Morass (Turtle) - chute dans le vide',833,-2002.5,6575.3,-154.9,5.7);
DELETE FROM `areatrigger_scripts` WHERE `entry`=5954;
INSERT INTO `areatrigger_scripts` (`entry`,`ScriptName`) VALUES
(5954,'SmartTrigger');
DELETE FROM `smart_scripts` WHERE `source_type`=2 AND `entryorguid`=5954;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param6`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5954,2,0,0,46,0,100,0,5954,0,0,0,0,0,62,833,0,0,0,0,0,7,0,0,0,0,-2002.5,6575.3,-154.9,5.7,'Black Morass (Turtle) - entree : niveau 58 a 65');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceId`=2 AND `SourceEntry`=5954;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,5954,2,0,27,0,65,4,0,0,0,0,'','Black Morass (Turtle) - entree : niveau 65 ou moins');
DELETE FROM `graveyard_zone` WHERE `GhostZone` IN (5204,5737);
INSERT INTO `graveyard_zone` (`ID`,`GhostZone`,`Faction`,`Comment`) VALUES
(1249,5204,0,'Tanaris, CoT GY (Black Morass de Turtle)'),
(1249,5737,0,'Tanaris, CoT GY (Black Morass de Turtle)');
