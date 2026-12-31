-- mod-turtle-content : looks of the creatures of Karazhan Crypt (server side). Safe to run again.
SET NAMES utf8mb4;
DELETE FROM `creaturemodeldata_dbc` WHERE `ID` BETWEEN 7450 AND 7499;
INSERT INTO `creaturemodeldata_dbc` (`ID`,`Flags`,`ModelName`,`SizeClass`,`ModelScale`,`BloodID`,`FootprintTextureID`,`FootprintTextureLength`,`FootprintTextureWidth`,`FootprintParticleScale`,`FoleyMaterialID`,`FootstepShakeSize`,`DeathThudShakeSize`,`SoundID`,`CollisionWidth`,`CollisionHeight`,`MountHeight`,`GeoBoxMinX`,`GeoBoxMinY`,`GeoBoxMinZ`,`GeoBoxMaxX`,`GeoBoxMaxY`,`GeoBoxMaxZ`,`WorldEffectScale`,`AttachedEffectScale`,`MissileCollisionRadius`,`MissileCollisionPush`,`MissileCollisionRaise`) VALUES
(7450,0,'Creature\\TempScourgeMaleNPC\\ScourgeMaleNPC.mdx',1,1.0,1,1,18.0,12.0,1.0,0,0,0,148,0.6944000124931335,2.0829999446868896,0.0,-2.135319948196411,-1.406506061553955,-0.7149603366851807,2.1025338172912598,1.7332916259765625,2.7050328254699707,1.0,1.0,0.0,0.0,0.0);
DELETE FROM `creaturedisplayinfo_dbc` WHERE `ID` BETWEEN 41200 AND 41299;
INSERT INTO `creaturedisplayinfo_dbc` (`ID`,`ModelID`,`SoundID`,`ExtendedDisplayInfoID`,`CreatureModelScale`,`CreatureModelAlpha`,`TextureVariation_1`,`TextureVariation_2`,`TextureVariation_3`,`PortraitTextureName`,`BloodLevel`,`BloodID`,`NPCSoundID`,`ParticleColorID`,`CreatureGeosetData`,`ObjectEffectPackageID`) VALUES
(41200,7450,0,0,1.0,255,'','','','',0,0,0,0,0,0),
(41201,45,0,0,1.0,255,'ghoulskinwhitehands','','','',0,0,0,0,0,0),
(41202,70,0,0,1.0,255,'armorSkeletonSkinlich','','','',0,0,0,0,0,0),
(41203,3552,0,0,1.0,255,'Bombay','','','',0,0,0,0,0,0);
DELETE FROM `creature_model_info` WHERE `DisplayID` BETWEEN 41200 AND 41299;
INSERT INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`Gender`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(41200,2.0,2.0,2,0,NULL),
(41201,2.0,2.0,2,0,NULL),
(41202,2.0,2.0,2,0,NULL),
(41203,0.0,0.0,2,0,NULL);
