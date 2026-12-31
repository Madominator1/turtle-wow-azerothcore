-- mod-turtle-content : looks of the creatures of Timbermaw Hold (server side). Safe to run again.
SET NAMES utf8mb4;
DELETE FROM `creaturemodeldata_dbc` WHERE `ID` BETWEEN 7410 AND 7449;
INSERT INTO `creaturemodeldata_dbc` (`ID`,`Flags`,`ModelName`,`SizeClass`,`ModelScale`,`BloodID`,`FootprintTextureID`,`FootprintTextureLength`,`FootprintTextureWidth`,`FootprintParticleScale`,`FoleyMaterialID`,`FootstepShakeSize`,`DeathThudShakeSize`,`SoundID`,`CollisionWidth`,`CollisionHeight`,`MountHeight`,`GeoBoxMinX`,`GeoBoxMinY`,`GeoBoxMinZ`,`GeoBoxMaxX`,`GeoBoxMaxY`,`GeoBoxMaxZ`,`WorldEffectScale`,`AttachedEffectScale`,`MissileCollisionRadius`,`MissileCollisionPush`,`MissileCollisionRaise`) VALUES
(7410,0,'Creature\\Imp\\FireImp.mdx',0,1.0,3,5,0.0,0.0,0.0,0,0,0,1688,0.4722000062465668,1.527999997138977,0.0,-4.175631046295166,-2.598787784576416,-1.3320794105529785,2.8690943717956543,2.8104119300842285,5.231788635253906,1.0,1.0,0.0,0.0,0.0),
(7411,8,'Creature\\bear\\Ursol.mdx',1,1.0,1,7,18.0,12.0,1.0,0,0,0,83,0.6944000124931335,1.8140000104904175,0.0,-1.6695059537887573,-0.8704254627227783,-0.002444607438519597,1.9202985763549805,0.8704254627227783,2.579726457595825,1.0,1.0,0.0,0.0,0.0),
(7412,0,'Creature\\furbolg\\furbolg_boss01.mdx',1,1.0,1,7,18.0,12.0,1.0,0,0,0,8,0.6944000124931335,2.0829999446868896,0.0,-0.6073338985443115,-0.8932526707649231,-0.0007605546852573752,0.9743391871452332,0.8932520747184753,2.566856622695923,1.0,1.0,0.0,0.0,0.0),
(7413,0,'Creature\\furbolg\\furbolg_highChieftain.mdx',1,1.0,1,7,18.0,12.0,1.0,0,0,0,8,0.6944000124931335,2.0829999446868896,0.0,-0.7283062934875488,-1.0518580675125122,-0.0007605534628964961,0.8208538889884949,1.0518580675125122,2.9371674060821533,1.0,1.0,0.0,0.0,0.0),
(7414,0,'World\\Expansion01\\doodads\\bloodmyst\\crystals\\bloodmystcrystalbig02_corrupted.mdx',2,1.0,0,-1,18.0,12.0,1.0,0,0,0,1208,0.6944000124931335,2.0829999446868896,0.0,-2.3235843181610107,-2.2821152210235596,-2.467719316482544,2.5586092472076416,2.570418119430542,14.224702835083008,1.0,1.0,0.0,0.0,0.0),
(7415,0,'Creature\\MountainGiant\\MountainGiantBoss.mdx',3,1.0,0,1,18.0,12.0,1.0,0,2,11,193,0.6944000124931335,2.0829999446868896,0.0,-3.7607622146606445,-3.566108226776123,-0.00981608685106039,2.027444362640381,3.645659923553467,10.827495574951172,1.0,1.0,0.0,0.0,0.0),
(7416,8,'Creature\\Hydra\\HydraMulti.mdx',3,1.0,1,1,18.0,12.0,1.0,0,0,10,62,0.6944000124931335,2.0829999446868896,0.0,-6.300836086273193,-1.8060640096664429,-0.010201947763562202,1.6320476531982422,1.8059536218643188,5.0597052574157715,1.0,1.0,0.0,0.0,0.0),
(7417,2,'Creature\\BogBeast\\BogBeastFlower.mdx',1,1.0,1,-1,18.0,12.0,1.0,0,0,0,2,0.6944000124931335,2.0829999446868896,0.0,-0.867285430431366,-2.071852207183838,-0.14495205879211426,1.707118272781372,1.964254379272461,3.036378860473633,1.0,1.0,0.0,0.0,0.0),
(7418,0,'Creature\\Satyr\\Perotharn.mdx',1,1.0,1,3,18.0,12.0,1.0,0,0,0,78,0.6944000124931335,2.0829999446868896,0.0,-1.9273021221160889,-1.0216089487075806,-0.005471702199429274,0.47786128520965576,0.9289669990539551,2.736741065979004,1.0,1.0,0.0,0.0,0.0);
DELETE FROM `creaturedisplayinfo_dbc` WHERE `ID` BETWEEN 41110 AND 41199;
INSERT INTO `creaturedisplayinfo_dbc` (`ID`,`ModelID`,`SoundID`,`ExtendedDisplayInfoID`,`CreatureModelScale`,`CreatureModelAlpha`,`TextureVariation_1`,`TextureVariation_2`,`TextureVariation_3`,`PortraitTextureName`,`BloodLevel`,`BloodID`,`NPCSoundID`,`ParticleColorID`,`CreatureGeosetData`,`ObjectEffectPackageID`) VALUES
(41110,7410,0,0,1.5,255,'ImpSkinRed','','','',0,0,0,0,0,0),
(41111,7411,0,0,2.0,255,'UrsolSkinTexture','UrsolStuffTexture','','',0,0,0,0,0,0),
(41112,3563,0,0,1.0,255,'FurbolgSkinCorrupted03Mage','FurbolgStuffBrown','FurbolgArmorFel','',0,0,0,0,0,0),
(41113,3563,0,0,1.0,255,'FurbolgSkinCorrupted04Mage','FurbolgStuffBrown','FurbolgArmorFel','',0,0,0,0,0,0),
(41114,3564,0,0,1.0,255,'FurbolgSkinCorrupted01Mage','FurbolgStuffBrown','FurbolgArmorFel','',0,0,0,0,0,0),
(41115,3564,0,0,1.0,255,'FurbolgSkinCorrupted02Mage','FurbolgStuffBrown','FurbolgArmorFel','',0,0,0,0,0,0),
(41116,3565,0,0,1.0,255,'FurbolgSkinCorrupted01Warr','FurbolgStuffBrown','FurbolgArmorFel','',0,0,0,0,0,0),
(41117,3566,0,0,1.0,255,'FurbolgSkinCorrupted02Warr','FurbolgStuffBrown','FurbolgArmorFel','',0,0,0,0,0,0),
(41118,3566,0,0,1.0,255,'FurbolgSkinCorrupted03Warr','FurbolgStuffBrown','FurbolgArmorFel','',0,0,0,0,0,0),
(41119,3567,0,0,1.0,255,'FurbolgSkinCorrupted01Warr','FurbolgStuffBrown','FurbolgArmorFel','',0,0,0,0,0,0),
(41120,3567,0,0,1.0,255,'FurbolgSkinCorrupted02Warr','FurbolgStuffBrown','FurbolgArmorFel','',0,0,0,0,0,0),
(41121,7412,0,0,1.0,255,'FurbolgSkinCorrupted01Mage','FurbolgStuffBrown','FurbolgArmorFel','',0,0,0,0,0,0),
(41122,3568,0,0,1.0,255,'FurbolgSkinCorrupted01Mage','FurbolgStuffBrown','FurbolgArmorFel','',0,0,0,0,0,0),
(41123,7413,0,0,1.0,255,'FurbolgSkinChieftain','FurbolgStuffChieftain','FurbolgChieftainArmor','',0,0,0,0,0,0),
(41124,7414,0,0,1.0,255,'','','','',0,0,0,0,0,0),
(41125,7415,0,0,1.0,255,'CorruptedGiantSolid','CorruptedGiantAlpha','','',0,0,0,0,0,0),
(41126,7416,0,0,1.0,255,'hydraskincombined','','','',0,0,0,0,0,0),
(41127,7417,0,0,1.0,255,'BogBeastSkinCorrupted','BogBeastSkinCorruptedAlpha','BogBeastFlower_03','',0,0,0,0,0,0),
(41128,2962,0,0,1.0,255,'CrystalSatyrRed','SatyrSkinCrimsonAlpha','CRYSTALSATYRGLOW','',0,0,0,0,0,0),
(41129,7418,0,0,2.0,255,'satyrskin_perotharn','satyrskin_perotharn-alpha','perotharnExtra','',0,0,0,0,0,0),
(41130,205,0,0,1.0,255,'CorruptedGiantSolid','CorruptedGiantAlpha','','',0,0,0,0,0,0);
DELETE FROM `creature_model_info` WHERE `DisplayID` BETWEEN 41110 AND 41199;
INSERT INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`Gender`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(41110,0.75,2.25,2,0,NULL),
(41111,1.5,1.5,2,0,NULL),
(41112,1.5,1.5,2,0,NULL),
(41113,1.5,1.5,2,0,NULL),
(41114,1.5,1.5,2,0,NULL),
(41115,1.5,1.5,2,0,NULL),
(41116,1.5,1.5,2,0,NULL),
(41117,1.5,1.5,2,0,NULL),
(41118,1.5,1.5,2,0,NULL),
(41119,1.5,1.5,2,0,NULL),
(41120,1.5,1.5,2,0,NULL),
(41121,1.5,1.5,2,0,NULL),
(41122,1.5,1.5,2,0,NULL),
(41123,1.5,1.5,2,0,NULL),
(41124,1.5,1.5,2,0,NULL),
(41125,1.5,1.5,2,0,NULL),
(41126,1.5,1.5,2,0,NULL),
(41127,1.5,1.5,2,0,NULL),
(41128,1.5,1.5,2,0,NULL),
(41129,1.5,1.5,2,0,NULL),
(41130,1.5,1.5,2,0,NULL);
