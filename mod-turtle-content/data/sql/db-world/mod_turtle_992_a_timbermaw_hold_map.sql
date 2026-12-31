-- mod-turtle-content : Timbermaw Hold, map 819: the raid itself. Safe to run again.
SET NAMES utf8mb4;
DELETE FROM `map_dbc` WHERE `ID`=819;
INSERT INTO `map_dbc` (`ID`,`Directory`,`InstanceType`,`Flags`,`PVP`,`MapName_Lang_enUS`,`MapName_Lang_enGB`,`MapName_Lang_koKR`,`MapName_Lang_frFR`,`MapName_Lang_deDE`,`MapName_Lang_enCN`,`MapName_Lang_zhCN`,`MapName_Lang_enTW`,`MapName_Lang_zhTW`,`MapName_Lang_esES`,`MapName_Lang_esMX`,`MapName_Lang_ruRU`,`MapName_Lang_ptPT`,`MapName_Lang_ptBR`,`MapName_Lang_itIT`,`MapName_Lang_Unk`,`MapName_Lang_Mask`,`AreaTableID`,`MapDescription0_Lang_enUS`,`MapDescription0_Lang_enGB`,`MapDescription0_Lang_koKR`,`MapDescription0_Lang_frFR`,`MapDescription0_Lang_deDE`,`MapDescription0_Lang_enCN`,`MapDescription0_Lang_zhCN`,`MapDescription0_Lang_enTW`,`MapDescription0_Lang_zhTW`,`MapDescription0_Lang_esES`,`MapDescription0_Lang_esMX`,`MapDescription0_Lang_ruRU`,`MapDescription0_Lang_ptPT`,`MapDescription0_Lang_ptBR`,`MapDescription0_Lang_itIT`,`MapDescription0_Lang_Unk`,`MapDescription0_Lang_Mask`,`MapDescription1_Lang_enUS`,`MapDescription1_Lang_enGB`,`MapDescription1_Lang_koKR`,`MapDescription1_Lang_frFR`,`MapDescription1_Lang_deDE`,`MapDescription1_Lang_enCN`,`MapDescription1_Lang_zhCN`,`MapDescription1_Lang_enTW`,`MapDescription1_Lang_zhTW`,`MapDescription1_Lang_esES`,`MapDescription1_Lang_esMX`,`MapDescription1_Lang_ruRU`,`MapDescription1_Lang_ptPT`,`MapDescription1_Lang_ptBR`,`MapDescription1_Lang_itIT`,`MapDescription1_Lang_Unk`,`MapDescription1_Lang_Mask`,`LoadingScreenID`,`MinimapIconScale`,`CorpseMapID`,`CorpseX`,`CorpseY`,`TimeOfDayOverride`,`ExpansionID`,`RaidOffset`,`MaxPlayers`) VALUES
(819,'Timbermaw',2,0,0,'Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold',16712190,5640,'','','','','','','','','','','','','','','','',16712188,'','','','','','','','','','','','','','','','',16712188,910,1,1,4728.6,-4906.7,-1,0,0,20);
DELETE FROM `mapdifficulty_dbc` WHERE `ID`=1011;
INSERT INTO `mapdifficulty_dbc` (`ID`,`MapID`,`Difficulty`,`Message_Lang_enUS`,`Message_Lang_enGB`,`Message_Lang_koKR`,`Message_Lang_frFR`,`Message_Lang_deDE`,`Message_Lang_enCN`,`Message_Lang_zhCN`,`Message_Lang_enTW`,`Message_Lang_zhTW`,`Message_Lang_esES`,`Message_Lang_esMX`,`Message_Lang_ruRU`,`Message_Lang_ptPT`,`Message_Lang_ptBR`,`Message_Lang_itIT`,`Message_Lang_Unk`,`Message_Lang_Mask`,`RaidDuration`,`MaxPlayers`,`Difficultystring`) VALUES
(1011,819,0,'','','','','','','','','','','','','','','','',16712188,604800,20,'');
DELETE FROM `areatable_dbc` WHERE `ID`=5640;
INSERT INTO `areatable_dbc` (`ID`,`ContinentID`,`ParentAreaID`,`AreaBit`,`Flags`,`SoundProviderPref`,`SoundProviderPrefUnderwater`,`AmbienceID`,`ZoneMusic`,`IntroSound`,`ExplorationLevel`,`AreaName_Lang_enUS`,`AreaName_Lang_enGB`,`AreaName_Lang_koKR`,`AreaName_Lang_frFR`,`AreaName_Lang_deDE`,`AreaName_Lang_enCN`,`AreaName_Lang_zhCN`,`AreaName_Lang_enTW`,`AreaName_Lang_zhTW`,`AreaName_Lang_esES`,`AreaName_Lang_esMX`,`AreaName_Lang_ruRU`,`AreaName_Lang_ptPT`,`AreaName_Lang_ptBR`,`AreaName_Lang_itIT`,`AreaName_Lang_Unk`,`AreaName_Lang_Mask`,`FactionGroupMask`,`LiquidTypeID_1`,`LiquidTypeID_2`,`LiquidTypeID_3`,`LiquidTypeID_4`,`MinElevation`,`Ambient_Multiplier`,`Lightid`) VALUES
(5640,819,0,3904,64,75,0,2445,2580,629,60,'Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold',16712190,0,0,0,0,0,-500,0,0);
DELETE FROM `wmoareatable_dbc` WHERE `WMOID`=7078;
INSERT INTO `wmoareatable_dbc` (`ID`,`WMOID`,`NameSetID`,`WMOGroupID`,`SoundProviderPref`,`SoundProviderPrefUnderwater`,`AmbienceID`,`ZoneMusic`,`IntroSound`,`Flags`,`AreaTableID`,`AreaName_Lang_enUS`,`AreaName_Lang_enGB`,`AreaName_Lang_koKR`,`AreaName_Lang_frFR`,`AreaName_Lang_deDE`,`AreaName_Lang_enCN`,`AreaName_Lang_zhCN`,`AreaName_Lang_enTW`,`AreaName_Lang_zhTW`,`AreaName_Lang_esES`,`AreaName_Lang_esMX`,`AreaName_Lang_ruRU`,`AreaName_Lang_ptPT`,`AreaName_Lang_ptBR`,`AreaName_Lang_itIT`,`AreaName_Lang_Unk`,`AreaName_Lang_Mask`) VALUES
(203751,7078,0,-1,75,0,2445,2580,629,0,5640,'Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold','Timbermaw Hold',16712190),
(203752,7078,0,30534,0,0,0,0,0,0,5640,'','','','','','','','','','','','','','','','',16712190),
(203753,7078,0,30535,0,0,0,0,0,0,5640,'','','','','','','','','','','','','','','','',16712190),
(203754,7078,0,30536,0,0,0,0,0,0,5640,'','','','','','','','','','','','','','','','',16712190),
(203755,7078,0,30537,0,0,0,0,0,0,5640,'','','','','','','','','','','','','','','','',16712190),
(203756,7078,0,30538,0,0,0,2581,0,0,5640,'Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village',16712190),
(203757,7078,0,30539,0,0,0,2581,0,0,5640,'Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village','Timbermaw Village',16712190),
(203758,7078,0,30540,0,0,0,0,0,0,5640,'','','','','','','','','','','','','','','','',16712190),
(203759,7078,0,30541,0,0,0,0,0,0,5640,'','','','','','','','','','','','','','','','',16712190),
(203760,7078,0,30542,0,0,0,0,0,0,5640,'','','','','','','','','','','','','','','','',16712190),
(203761,7078,0,30543,0,0,0,0,0,0,5640,'','','','','','','','','','','','','','','','',16712190),
(203762,7078,0,30544,0,0,0,2581,0,0,5640,'Seat of the Chieftain','Seat of the Chieftain','Seat of the Chieftain','Seat of the Chieftain','Seat of the Chieftain','Seat of the Chieftain','Seat of the Chieftain','Seat of the Chieftain','Seat of the Chieftain','Seat of the Chieftain','Seat of the Chieftain','Seat of the Chieftain','Seat of the Chieftain','Seat of the Chieftain','Seat of the Chieftain','Seat of the Chieftain',16712190),
(203763,7078,0,30545,0,0,0,2581,0,0,5640,'Grotto of Dreams','Grotto of Dreams','Grotto of Dreams','Grotto of Dreams','Grotto of Dreams','Grotto of Dreams','Grotto of Dreams','Grotto of Dreams','Grotto of Dreams','Grotto of Dreams','Grotto of Dreams','Grotto of Dreams','Grotto of Dreams','Grotto of Dreams','Grotto of Dreams','Grotto of Dreams',16712190),
(203764,7078,0,30546,0,0,0,0,0,0,5640,'','','','','','','','','','','','','','','','',16712190),
(203765,7078,0,30547,0,0,0,0,0,0,5640,'','','','','','','','','','','','','','','','',16712190),
(203766,7078,0,30548,0,0,0,2581,0,0,5640,'Foulheart Coven','Foulheart Coven','Foulheart Coven','Foulheart Coven','Foulheart Coven','Foulheart Coven','Foulheart Coven','Foulheart Coven','Foulheart Coven','Foulheart Coven','Foulheart Coven','Foulheart Coven','Foulheart Coven','Foulheart Coven','Foulheart Coven','Foulheart Coven',16712190),
(203767,7078,0,30549,0,0,0,0,0,0,5640,'','','','','','','','','','','','','','','','',16712190),
(203768,7078,0,30550,0,0,0,2582,0,0,5640,'Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare',16712190),
(203769,7078,0,30551,0,0,0,2582,0,0,5640,'Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare',16712190),
(203770,7078,0,30552,0,0,0,2582,0,0,5640,'Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare','Heart of the Nightmare',16712190),
(203771,7078,0,30553,0,0,0,0,0,0,5640,'','','','','','','','','','','','','','','','',16712190);
DELETE FROM `areatrigger` WHERE `entry` in(5957,5958,5959);
INSERT INTO `areatrigger` (`entry`,`map`,`x`,`y`,`z`,`radius`,`length`,`width`,`height`,`orientation`) VALUES
(5957,1,4728.6,-4906.7,135.6,5.0,0,0,0,0),
(5958,819,-8140.4,-3451.4,224.2,5.0,0,0,0,0),
(5959,819,-7681.0,-3015.0,308.3,3.0,0,0,0,0);
DELETE FROM `areatrigger_teleport` WHERE `ID` in(5957,5958,5959);
INSERT INTO `areatrigger_teleport` (`ID`,`Name`,`target_map`,`target_position_x`,`target_position_y`,`target_position_z`,`target_orientation`) VALUES
(5957,'Timbermaw Hold - Entrance',819,-8133.95,-3450.47,224.748,0.31096),
(5958,'Timbermaw Hold - Front Exit',1,4724.58,-4911.79,134.967,4.2285),
(5959,'Timbermaw Hold - Back Exit',1,4724.58,-4911.79,134.967,4.2285);
DELETE FROM `dungeon_access_template` WHERE `id`=243;
INSERT INTO `dungeon_access_template` (`id`,`map_id`,`difficulty`,`min_level`,`max_level`,`min_avg_item_level`,`comment`) VALUES
(243,819,0,60,0,0,'Timbermaw Hold - 20man');
DELETE FROM `graveyard_zone` WHERE `GhostZone`=5640;
INSERT INTO `graveyard_zone` (`ID`,`GhostZone`,`Faction`,`Comment`) VALUES
(1419,5640,0,'Timbermaw Hold (raid) - Azshara, Ursolan');
DELETE FROM `instance_template` WHERE `map`=819;
INSERT INTO `instance_template` (`map`,`parent`,`script`,`allowMount`) VALUES
(819,1,'turtle_instance_timbermaw_hold',0);
