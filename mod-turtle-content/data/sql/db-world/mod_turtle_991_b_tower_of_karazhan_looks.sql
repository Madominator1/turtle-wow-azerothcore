-- mod-turtle-content : looks of the new creatures and objects (server side). Safe to run again.
SET NAMES utf8mb4;
DELETE FROM `creaturemodeldata_dbc` WHERE `ID` IN (7400,7401,7402);
INSERT INTO `creaturemodeldata_dbc` (`ID`,`Flags`,`ModelName`,`SizeClass`,`ModelScale`,`BloodID`,`FootprintTextureID`,`FootprintTextureLength`,`FootprintTextureWidth`,`FootprintParticleScale`,`FoleyMaterialID`,`FootstepShakeSize`,`DeathThudShakeSize`,`SoundID`,`CollisionWidth`,`CollisionHeight`,`MountHeight`,`GeoBoxMinX`,`GeoBoxMinY`,`GeoBoxMinZ`,`GeoBoxMaxX`,`GeoBoxMaxY`,`GeoBoxMaxZ`,`WorldEffectScale`,`AttachedEffectScale`,`MissileCollisionRadius`,`MissileCollisionPush`,`MissileCollisionRaise`) VALUES
(7400,2,'Creature\\KarazhanChessBoss\\ChessBossQueen.mdx',2,1.0,3,4,18.0,12.0,1.0,0,0,0,1008,0.6944000124931335,2.0829999446868896,0.0,-0.35029345750808716,-0.3090578317642212,-0.0006099664606153965,0.2594904601573944,0.3249557912349701,2.029463529586792,1.0,1.0,0.0,0.0,0.0),
(7401,0,'Creature\\DreadlordBoss\\DreadlordBoss.mdx',2,4.5,3,3,18.0,12.0,1.0,0,0,10,130,0.6944000124931335,2.0829999446868896,0.0,-3.108903646469116,-0.9613239169120789,-0.2223651111125946,1.0653976202011108,1.0933692455291748,3.9520082473754883,1.0,1.0,0.0,0.0,0.0),
(7402,0,'Creature\\FelHoundMount\\FelHoundMount.mdx',0,1.0,3,5,18.0,12.0,1.0,0,0,0,138,0.6944000124931335,2.0829999446868896,0.0,-4.393538475036621,-1.0155152082443237,0.009893298149108887,2.235630750656128,1.0135902166366577,3.1434803009033203,1.0,1.0,0.0,0.0,0.0);
DELETE FROM `creaturedisplayinfo_dbc` WHERE `ID` IN (41100,41101,41104,41102,41103);
INSERT INTO `creaturedisplayinfo_dbc` (`ID`,`ModelID`,`SoundID`,`ExtendedDisplayInfoID`,`CreatureModelScale`,`CreatureModelAlpha`,`TextureVariation_1`,`TextureVariation_2`,`TextureVariation_3`,`PortraitTextureName`,`BloodLevel`,`BloodID`,`NPCSoundID`,`ParticleColorID`,`CreatureGeosetData`,`ObjectEffectPackageID`) VALUES
(41100,7400,0,0,1.0,255,'QueenBodyStone','ChessBossTextureStone','','',0,0,0,0,0,0),
(41101,7401,0,0,1.0,255,'DreadLordBossSkin','DreadLordBossWingSkin','','',0,0,0,0,0,0),
(41104,7402,0,0,1.149999976158142,255,'FelHoundSkin','','','',0,0,0,0,0,0),
(41102,49,0,26300,1.0,255,'','','','',0,0,0,0,0,0),
(41103,49,0,26301,1.0,255,'','','','',0,0,0,0,0,0);
DELETE FROM `creaturedisplayinfoextra_dbc` WHERE `ID` IN (26300,26301);
INSERT INTO `creaturedisplayinfoextra_dbc` (`ID`,`DisplayRaceID`,`DisplaySexID`,`SkinID`,`FaceID`,`HairStyleID`,`HairColorID`,`FacialHairID`,`NPCItemDisplay1`,`NPCItemDisplay2`,`NPCItemDisplay3`,`NPCItemDisplay4`,`NPCItemDisplay5`,`NPCItemDisplay6`,`NPCItemDisplay7`,`NPCItemDisplay8`,`NPCItemDisplay9`,`NPCItemDisplay10`,`NPCItemDisplay11`,`Flags`,`BakeName`) VALUES
(26300,1,0,0,0,5,1,4,37753,36458,0,0,0,24545,36705,0,29519,0,0,0,'llanewrynn.blp'),
(26301,1,0,0,3,10,9,4,0,28703,0,0,0,3530,36534,0,32953,0,0,0,'AnduinLothar.blp');
DELETE FROM `gameobjectdisplayinfo_dbc` WHERE `ID` IN (82831);
INSERT INTO `gameobjectdisplayinfo_dbc` (`ID`,`ModelName`,`Sound_1`,`Sound_2`,`Sound_3`,`Sound_4`,`Sound_5`,`Sound_6`,`Sound_7`,`Sound_8`,`Sound_9`,`Sound_10`,`GeoBoxMinX`,`GeoBoxMinY`,`GeoBoxMinZ`,`GeoBoxMaxX`,`GeoBoxMaxY`,`GeoBoxMaxZ`,`ObjectEffectPackageID`) VALUES
(82831,'World\\KALIMDOR\\SILITHUS\\PASSIVEDOODADS\\AhnQirajStairs\\AhnQiraj_Slab01.mdx',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
DELETE FROM `creature_model_info` WHERE `DisplayID` IN (41100,41101,41104,41102,41103);
INSERT INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`Gender`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(41100,1.5,1.5,2,0,NULL),
(41101,1.5,1.5,0,0,NULL),
(41102,0.306,1.5,0,0,NULL),
(41103,0.306,1.5,0,0,NULL),
(41104,1,1,2,0,NULL);
