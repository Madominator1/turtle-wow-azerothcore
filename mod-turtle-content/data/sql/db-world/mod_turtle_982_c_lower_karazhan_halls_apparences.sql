-- mod-turtle-content : apparences de la Lower Karazhan Halls
SET NAMES utf8mb4;
DELETE FROM `creaturemodeldata_dbc` WHERE `ID` BETWEEN 3890 AND 3890;
INSERT INTO `creaturemodeldata_dbc` (`ID`,`Flags`,`ModelName`,`SizeClass`,`ModelScale`,`BloodID`,`FootprintTextureID`,`FootprintTextureLength`,`FootprintTextureWidth`,`FootprintParticleScale`,`FoleyMaterialID`,`FootstepShakeSize`,`DeathThudShakeSize`,`SoundID`,`CollisionWidth`,`CollisionHeight`,`MountHeight`,`GeoBoxMinX`,`GeoBoxMinY`,`GeoBoxMinZ`,`GeoBoxMaxX`,`GeoBoxMaxY`,`GeoBoxMaxZ`,`WorldEffectScale`,`AttachedEffectScale`,`MissileCollisionRadius`,`MissileCollisionPush`,`MissileCollisionRaise`) VALUES
(3890,0,'Creature\\MountedDeathKnight\\UnMountedDeathKnight3.mdx',1,1,1,1,18,12,1,0,0,0,0,0.5097,2.031,0,-1.462335,-1.219341,-0.8550163,1.674659,1.304879,2.986452,1,1,0,0,0);
DELETE FROM `creaturedisplayinfoextra_dbc` WHERE `ID` BETWEEN 25262 AND 25263;
INSERT INTO `creaturedisplayinfoextra_dbc` (`ID`,`DisplayRaceID`,`DisplaySexID`,`SkinID`,`FaceID`,`HairStyleID`,`HairColorID`,`FacialHairID`,`NPCItemDisplay1`,`NPCItemDisplay2`,`NPCItemDisplay3`,`NPCItemDisplay4`,`NPCItemDisplay5`,`NPCItemDisplay6`,`NPCItemDisplay7`,`NPCItemDisplay8`,`NPCItemDisplay9`,`NPCItemDisplay10`,`NPCItemDisplay11`,`Flags`,`BakeName`) VALUES
(25262,1,0,3,1,5,9,4,17754,0,0,8832,25213,23473,21147,0,24333,0,0,0,'CreatureDisplayExtra-15759.blp'),
(25263,1,0,0,9,3,7,5,0,0,0,0,0,0,29038,0,0,0,0,0,'Moroes.blp');
DELETE FROM `creaturedisplayinfo_dbc` WHERE `ID` BETWEEN 41084 AND 41087;
INSERT INTO `creaturedisplayinfo_dbc` (`ID`,`ModelID`,`SoundID`,`ExtendedDisplayInfoID`,`CreatureModelScale`,`CreatureModelAlpha`,`TextureVariation_1`,`TextureVariation_2`,`TextureVariation_3`,`PortraitTextureName`,`BloodLevel`,`BloodID`,`NPCSoundID`,`ParticleColorID`,`CreatureGeosetData`,`ObjectEffectPackageID`) VALUES
(41084,49,0,25262,1,255,'','','','',0,0,0,0,0,0),
(41085,2888,0,0,1,255,'NorthrendWorgenRed','','','',1,0,0,0,0,0),
(41086,3890,0,0,1,255,'','','','',1,0,0,0,0,0),
(41087,49,0,25263,1,255,'','','','',0,0,0,0,0,0);
DELETE FROM `creature_model_info` WHERE `DisplayID` IN (41084,41085,41086,41087);
INSERT INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`Gender`,`DisplayID_Other_Gender`) VALUES
(41084,0.5,1.5,0,0),
(41085,0.5,1.5,0,0),
(41086,0.5,1.5,0,0),
(41087,0.5,1.5,0,0);
