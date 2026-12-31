-- mod-turtle-content : Karazhan Crypt, map 800: the dungeon itself. Safe to run again.
SET NAMES utf8mb4;
DELETE FROM `gameobjectdisplayinfo_dbc` WHERE `ID` IN (53048,53049,53168,55710,57541,59942,62144);
INSERT INTO `gameobjectdisplayinfo_dbc` (`ID`,`ModelName`,`Sound_1`,`Sound_2`,`Sound_3`,`Sound_4`,`Sound_5`,`Sound_6`,`Sound_7`,`Sound_8`,`Sound_9`,`Sound_10`,`GeoBoxMinX`,`GeoBoxMinY`,`GeoBoxMinZ`,`GeoBoxMaxX`,`GeoBoxMaxY`,`GeoBoxMaxZ`,`ObjectEffectPackageID`) VALUES
(53048,'World\\AZEROTH\\THEBLASTEDLANDS\\PASSIVEDOODADS\\RUINS\\BrokenGateWood02.mdx',0,0,0,0,0,0,0,0,0,0,-1.8459800481796265,-1.190659999847412,-0.1653289943933487,4.1378397941589355,1.8466399908065796,0.8309170007705688,0),
(53049,'World\\AZEROTH\\THEBLASTEDLANDS\\PASSIVEDOODADS\\RUINS\\BrokenGateWood03.mdx',0,0,0,0,0,0,0,0,0,0,-2.356339931488037,-1.3938100337982178,-0.12730899453163147,2.6048099994659424,0.7778859734535217,0.5712890028953552,0),
(53168,'World\\AZEROTH\\ZULGURUB\\PASSIVEDOODADS\\SPIDERAREA\\NastySpiderWeb03.mdx',0,0,0,0,0,0,0,0,0,0,-8.399975776672363,-3.3851985931396484,-0.44538578391075134,8.622925758361816,6.49626350402832,15.11249828338623,0),
(55710,'World\\GENERIC\\UNDEAD\\PASSIVE DOODADS\\UNDERCITYCHANDELIERS\\UnDeadChandelier01.mdx',0,0,0,0,0,0,0,0,0,0,-2.719963550567627,-3.0378293991088867,-1.402109146118164,2.805682897567749,2.033562421798706,84.43445587158203,0),
(57541,'World\\LORDAERON\\STRATHOLME\\PASSIVEDOODADS\\WEBS\\HallwayWeb_Doodad03.mdx',0,0,0,0,0,0,0,0,0,0,-24.852388381958008,-26.88465118408203,1.648297905921936,59.53157424926758,58.43854522705078,34.981903076171875,0),
(59942,'World\\EXPANSION01\\DOODADS\\GHOSTLANDS\\Webs\\GhostlandsWeb_01.mdx',0,0,0,0,0,0,0,0,0,0,-1.28520929813385,-1.9057960510253906,-3.012422800064087,7.413512229919434,2.2319459915161133,9.202913284301758,0),
(62144,'World\\EXPANSION01\\DOODADS\\GHOSTLANDS\\WEBS\\GhostlandsWebDangle_01.mdx',0,0,0,0,0,0,0,0,0,0,-0.7387130260467529,-1.774923324584961,-0.1163417175412178,0.6484466791152954,1.793978214263916,3.0404255390167236,0);
DELETE FROM `map_dbc` WHERE `ID`=800;
INSERT INTO `map_dbc` (`ID`,`Directory`,`InstanceType`,`Flags`,`PVP`,`MapName_Lang_enUS`,`MapName_Lang_enGB`,`MapName_Lang_koKR`,`MapName_Lang_frFR`,`MapName_Lang_deDE`,`MapName_Lang_enCN`,`MapName_Lang_zhCN`,`MapName_Lang_enTW`,`MapName_Lang_zhTW`,`MapName_Lang_esES`,`MapName_Lang_esMX`,`MapName_Lang_ruRU`,`MapName_Lang_ptPT`,`MapName_Lang_ptBR`,`MapName_Lang_itIT`,`MapName_Lang_Unk`,`MapName_Lang_Mask`,`AreaTableID`,`MapDescription0_Lang_enUS`,`MapDescription0_Lang_enGB`,`MapDescription0_Lang_koKR`,`MapDescription0_Lang_frFR`,`MapDescription0_Lang_deDE`,`MapDescription0_Lang_enCN`,`MapDescription0_Lang_zhCN`,`MapDescription0_Lang_enTW`,`MapDescription0_Lang_zhTW`,`MapDescription0_Lang_esES`,`MapDescription0_Lang_esMX`,`MapDescription0_Lang_ruRU`,`MapDescription0_Lang_ptPT`,`MapDescription0_Lang_ptBR`,`MapDescription0_Lang_itIT`,`MapDescription0_Lang_Unk`,`MapDescription0_Lang_Mask`,`MapDescription1_Lang_enUS`,`MapDescription1_Lang_enGB`,`MapDescription1_Lang_koKR`,`MapDescription1_Lang_frFR`,`MapDescription1_Lang_deDE`,`MapDescription1_Lang_enCN`,`MapDescription1_Lang_zhCN`,`MapDescription1_Lang_enTW`,`MapDescription1_Lang_zhTW`,`MapDescription1_Lang_esES`,`MapDescription1_Lang_esMX`,`MapDescription1_Lang_ruRU`,`MapDescription1_Lang_ptPT`,`MapDescription1_Lang_ptBR`,`MapDescription1_Lang_itIT`,`MapDescription1_Lang_Unk`,`MapDescription1_Lang_Mask`,`LoadingScreenID`,`MinimapIconScale`,`CorpseMapID`,`CorpseX`,`CorpseY`,`TimeOfDayOverride`,`ExpansionID`,`RaidOffset`,`MaxPlayers`) VALUES
(800,'KarazhanCrypt',1,0,0,'Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt',16712190,5086,'','','','','','','','','','','','','','','','',16712188,'','','','','','','','','','','','','','','','',16712188,911,1,0,-11068.9,-1828.6,-1,0,0,5);
DELETE FROM `mapdifficulty_dbc` WHERE `ID`=1012;
INSERT INTO `mapdifficulty_dbc` (`ID`,`MapID`,`Difficulty`,`Message_Lang_enUS`,`Message_Lang_enGB`,`Message_Lang_koKR`,`Message_Lang_frFR`,`Message_Lang_deDE`,`Message_Lang_enCN`,`Message_Lang_zhCN`,`Message_Lang_enTW`,`Message_Lang_zhTW`,`Message_Lang_esES`,`Message_Lang_esMX`,`Message_Lang_ruRU`,`Message_Lang_ptPT`,`Message_Lang_ptBR`,`Message_Lang_itIT`,`Message_Lang_Unk`,`Message_Lang_Mask`,`RaidDuration`,`MaxPlayers`,`Difficultystring`) VALUES
(1012,800,0,'','','','','','','','','','','','','','','','',16712188,0,5,'');
DELETE FROM `areatable_dbc` WHERE `ID`=5086;
INSERT INTO `areatable_dbc` (`ID`,`ContinentID`,`ParentAreaID`,`AreaBit`,`Flags`,`SoundProviderPref`,`SoundProviderPrefUnderwater`,`AmbienceID`,`ZoneMusic`,`IntroSound`,`ExplorationLevel`,`AreaName_Lang_enUS`,`AreaName_Lang_enGB`,`AreaName_Lang_koKR`,`AreaName_Lang_frFR`,`AreaName_Lang_deDE`,`AreaName_Lang_enCN`,`AreaName_Lang_zhCN`,`AreaName_Lang_enTW`,`AreaName_Lang_zhTW`,`AreaName_Lang_esES`,`AreaName_Lang_esMX`,`AreaName_Lang_ruRU`,`AreaName_Lang_ptPT`,`AreaName_Lang_ptBR`,`AreaName_Lang_itIT`,`AreaName_Lang_Unk`,`AreaName_Lang_Mask`,`FactionGroupMask`,`LiquidTypeID_1`,`LiquidTypeID_2`,`LiquidTypeID_3`,`LiquidTypeID_4`,`MinElevation`,`Ambient_Multiplier`,`Lightid`) VALUES
(5086,800,0,3905,0,0,0,0,0,0,58,'Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt','Karazhan Crypt',16712190,0,0,0,0,0,-500,0,0);
DELETE FROM `areatrigger` WHERE `entry` in(5960,5961);
INSERT INTO `areatrigger` (`entry`,`map`,`x`,`y`,`z`,`radius`,`length`,`width`,`height`,`orientation`) VALUES
(5960,0,-11068.3,-1811.69,53.0,3.0,0,0,0,0),
(5961,800,-11068.3,-1814.06,53.98,3.0,0,0,0,0);
DELETE FROM `areatrigger_teleport` WHERE `ID` in(5960,5961);
INSERT INTO `areatrigger_teleport` (`ID`,`Name`,`target_map`,`target_position_x`,`target_position_y`,`target_position_z`,`target_orientation`) VALUES
(5960,'Karazhan Crypt - Entrance',800,-11068.1,-1806.4,52.7,1.5),
(5961,'Karazhan Crypt - Exit',0,-11068.9,-1828.6,60.26,3.1);
DELETE FROM `dungeon_access_template` WHERE `id`=242;
INSERT INTO `dungeon_access_template` (`id`,`map_id`,`difficulty`,`min_level`,`max_level`,`min_avg_item_level`,`comment`) VALUES
(242,800,0,55,0,0,'Karazhan Crypt');
DELETE FROM `graveyard_zone` WHERE `GhostZone`=5086;
INSERT INTO `graveyard_zone` (`ID`,`GhostZone`,`Faction`,`Comment`) VALUES
(36,5086,0,'Karazhan Crypt - Deadwind Pass, Morgan''s Plot');
DELETE FROM `instance_template` WHERE `map`=800;
INSERT INTO `instance_template` (`map`,`parent`,`script`,`allowMount`) VALUES
(800,0,'turtle_instance_karazhan_crypt',0);
