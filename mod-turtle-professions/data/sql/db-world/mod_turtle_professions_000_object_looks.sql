-- mod-turtle-professions : looks of the survival tents (server side). Safe to run again.
SET NAMES utf8mb4;
DELETE FROM `gameobjectdisplayinfo_dbc` WHERE `ID` BETWEEN 63257 AND 63258;
INSERT INTO `gameobjectdisplayinfo_dbc` (`ID`,`ModelName`,`Sound_1`,`Sound_2`,`Sound_3`,`Sound_4`,`Sound_5`,`Sound_6`,`Sound_7`,`Sound_8`,`Sound_9`,`Sound_10`,`GeoBoxMinX`,`GeoBoxMinY`,`GeoBoxMinZ`,`GeoBoxMaxX`,`GeoBoxMaxY`,`GeoBoxMaxZ`,`ObjectEffectPackageID`) VALUES
(63257,'world\\wmo\\azeroth\\buildings\\Survival\\survivaltent01.wmo',0,0,0,0,0,0,0,0,0,0,-2.5234663486480713,-2.4969277381896973,-0.09081064909696579,2.5554568767547607,2.4009201526641846,3.641660451889038,0),
(63258,'world\\wmo\\azeroth\\buildings\\Survival\\survivaltent02.wmo',0,0,0,0,0,0,0,0,0,0,-2.39241099357605,-2.668992757797241,-0.12886656820774078,3.235290050506592,2.391061544418335,5.019080638885498,0);
