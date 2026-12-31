-- mod-turtle-content : apparences de la Black Morass (Turtle)
SET NAMES utf8mb4;
DELETE FROM `creaturedisplayinfoextra_dbc` WHERE `ID` BETWEEN 26264 AND 26264;
INSERT INTO `creaturedisplayinfoextra_dbc` (`ID`,`DisplayRaceID`,`DisplaySexID`,`SkinID`,`FaceID`,`HairStyleID`,`HairColorID`,`FacialHairID`,`NPCItemDisplay1`,`NPCItemDisplay2`,`NPCItemDisplay3`,`NPCItemDisplay4`,`NPCItemDisplay5`,`NPCItemDisplay6`,`NPCItemDisplay7`,`NPCItemDisplay8`,`NPCItemDisplay9`,`NPCItemDisplay10`,`NPCItemDisplay11`,`Flags`,`BakeName`) VALUES
(26264,7,1,0,0,4,8,0,169630,0,0,0,0,0,16981,0,28428,6255,0,0,'kheyna.blp');
DELETE FROM `creaturedisplayinfo_dbc` WHERE `ID` BETWEEN 41088 AND 41091;
INSERT INTO `creaturedisplayinfo_dbc` (`ID`,`ModelID`,`SoundID`,`ExtendedDisplayInfoID`,`CreatureModelScale`,`CreatureModelAlpha`,`TextureVariation_1`,`TextureVariation_2`,`TextureVariation_3`,`PortraitTextureName`,`BloodLevel`,`BloodID`,`NPCSoundID`,`ParticleColorID`,`CreatureGeosetData`,`ObjectEffectPackageID`) VALUES
(41088,2521,0,0,1,255,'DRAGONFOOTSOLDIERSKINDARKSHADE','DRAGONFOOTSOLDIERSKINDARKSHADEGLOW','','',1,0,0,0,0,0),
(41089,1031,0,0,1,255,'DragonSpawnSkinBronze','DragonSpawnBodySkinBronze','','',0,0,0,0,0,0),
(41090,183,0,26264,1,255,'','','','',0,0,0,0,0,0),
(41091,2480,0,0,2,255,'DragonSpawnOverlordSkinDarkshade_1','DragonSpawnOverlordSkinDarkshade_2','DragonSpawnOverlordSkinDarkshade_3','',2,0,0,0,0,0);
DELETE FROM `creature_model_info` WHERE `DisplayID` IN (41088,41089,41090,41091);
INSERT INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`Gender`,`DisplayID_Other_Gender`) VALUES
(41088,2,2,0,0),
(41089,2,2,0,0),
(41090,2,2,1,0),
(41091,2,2,0,0);
