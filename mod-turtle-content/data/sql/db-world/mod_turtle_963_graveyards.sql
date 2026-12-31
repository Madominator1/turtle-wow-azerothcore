-- Graveyards: nobody is sent to Westfall, Outland or Northrend after dying in a Turtle zone.
-- 1) The seas and borders around the Turtle zones had no graveyard, so the server used its default one (Westfall / Crossroads).
-- 2) Caves reused from other zones report the zone they come from. The extra links only count on the map of the graveyard itself,
--    or for the dungeon that starts there, so players of Shadowmoon Valley, Dragonblight and Stonetalon see no change.
-- 3) Turtle graveyards that were missing, and spirit healers that were missing.
DELETE FROM `game_graveyard` WHERE `ID` IN (1926,1927);
INSERT INTO `game_graveyard` (`ID`,`Map`,`x`,`y`,`z`,`Comment`) VALUES
(1926,0,2163.39,2811.55,22.93,'Tirisfal Uplands (mod-turtle-content)'),
(1927,0,-5653.6,-4181.4,391.9,'Farstrider Lodge (mod-turtle-content)');
DELETE FROM `graveyard_zone` WHERE (`ID`=94 AND `GhostZone`=214) OR (`ID`=97 AND `GhostZone`=214) OR (`ID`=289 AND `GhostZone`=214) OR (`ID`=429 AND `GhostZone`=214) OR (`ID`=1256 AND `GhostZone`=214) OR (`ID`=1409 AND `GhostZone`=214) OR (`ID`=1463 AND `GhostZone`=214) OR (`ID`=1900 AND `GhostZone`=214) OR (`ID`=1901 AND `GhostZone`=214) OR (`ID`=1902 AND `GhostZone`=214) OR (`ID`=1903 AND `GhostZone`=214) OR (`ID`=1922 AND `GhostZone`=214) OR (`ID`=1923 AND `GhostZone`=214) OR (`ID`=1926 AND `GhostZone`=214) OR (`ID`=1922 AND `GhostZone`=2037) OR (`ID`=1923 AND `GhostZone`=2037) OR (`ID`=510 AND `GhostZone`=308) OR (`ID`=1448 AND `GhostZone`=308) OR (`ID`=609 AND `GhostZone`=332) OR (`ID`=1925 AND `GhostZone`=332) OR (`ID`=1919 AND `GhostZone`=3520) OR (`ID`=1904 AND `GhostZone`=65) OR (`ID`=1905 AND `GhostZone`=65) OR (`ID`=1906 AND `GhostZone`=65) OR (`ID`=1902 AND `GhostZone`=406) OR (`ID`=1903 AND `GhostZone`=406) OR (`ID`=1926 AND `GhostZone`=5028) OR (`ID`=1926 AND `GhostZone`=5029) OR (`ID`=1926 AND `GhostZone`=5030) OR (`ID`=1926 AND `GhostZone`=5031) OR (`ID`=1926 AND `GhostZone`=5032) OR (`ID`=1926 AND `GhostZone`=5033) OR (`ID`=1926 AND `GhostZone`=5034) OR (`ID`=1926 AND `GhostZone`=5035) OR (`ID`=1926 AND `GhostZone`=5036) OR (`ID`=1926 AND `GhostZone`=5037) OR (`ID`=1926 AND `GhostZone`=5038) OR (`ID`=1926 AND `GhostZone`=5039) OR (`ID`=1926 AND `GhostZone`=5040) OR (`ID`=1926 AND `GhostZone`=5041) OR (`ID`=1926 AND `GhostZone`=5042) OR (`ID`=1927 AND `GhostZone`=147);
INSERT INTO `graveyard_zone` (`ID`,`GhostZone`,`Faction`,`Comment`) VALUES
(94,214,67,'The Great Sea (mod-turtle-content)'),
(97,214,67,'The Great Sea (mod-turtle-content)'),
(289,214,67,'The Great Sea (mod-turtle-content)'),
(429,214,0,'The Great Sea (mod-turtle-content)'),
(1256,214,0,'The Great Sea (mod-turtle-content)'),
(1409,214,469,'The Great Sea (mod-turtle-content)'),
(1463,214,0,'The Great Sea (mod-turtle-content)'),
(1900,214,0,'The Great Sea (mod-turtle-content)'),
(1901,214,0,'The Great Sea (mod-turtle-content)'),
(1902,214,469,'The Great Sea (mod-turtle-content)'),
(1903,214,67,'The Great Sea (mod-turtle-content)'),
(1922,214,0,'The Great Sea (mod-turtle-content)'),
(1923,214,469,'The Great Sea (mod-turtle-content)'),
(1926,214,0,'The Great Sea (mod-turtle-content)'),
(1922,2037,0,'Quel''thalas (mod-turtle-content)'),
(1923,2037,469,'Quel''thalas (mod-turtle-content)'),
(510,308,0,'The Forbidding Sea (mod-turtle-content)'),
(1448,308,0,'The Forbidding Sea (mod-turtle-content)'),
(609,332,0,'The Great Sea (mod-turtle-content)'),
(1925,332,0,'The Great Sea (mod-turtle-content)'),
(1919,3520,0,'Hateforge Quarry (its lower halls carry the area The Deathforge) (mod-turtle-content)'),
(1904,65,0,'Grim Reaches and Gilneas mines (they carry the area Wintergarde Mine) (mod-turtle-content)'),
(1905,65,0,'Grim Reaches and Gilneas mines (they carry the area Wintergarde Mine) (mod-turtle-content)'),
(1906,65,0,'Grim Reaches and Gilneas mines (they carry the area Wintergarde Mine) (mod-turtle-content)'),
(1902,406,469,'Northwind building (carries the area Sun Rock Retreat) (mod-turtle-content)'),
(1903,406,67,'Northwind building (carries the area Sun Rock Retreat) (mod-turtle-content)'),
(1926,5028,0,'Tirisfal Uplands (mod-turtle-content)'),
(1926,5029,0,'Tirisfal Uplands (mod-turtle-content)'),
(1926,5030,0,'Tirisfal Uplands (mod-turtle-content)'),
(1926,5031,0,'Tirisfal Uplands (mod-turtle-content)'),
(1926,5032,0,'Tirisfal Uplands (mod-turtle-content)'),
(1926,5033,0,'Tirisfal Uplands (mod-turtle-content)'),
(1926,5034,0,'Tirisfal Uplands (mod-turtle-content)'),
(1926,5035,0,'Tirisfal Uplands (mod-turtle-content)'),
(1926,5036,0,'Tirisfal Uplands (mod-turtle-content)'),
(1926,5037,0,'Tirisfal Uplands (mod-turtle-content)'),
(1926,5038,0,'Tirisfal Uplands (mod-turtle-content)'),
(1926,5039,0,'Tirisfal Uplands (mod-turtle-content)'),
(1926,5040,0,'Tirisfal Uplands (mod-turtle-content)'),
(1926,5041,0,'Tirisfal Uplands (mod-turtle-content)'),
(1926,5042,0,'Tirisfal Uplands (mod-turtle-content)'),
(1927,147,0,'The Farstrider Lodge (mod-turtle-content)');
DELETE FROM `creature` WHERE `guid` IN (9997101,9997102,9997103,9997104,9997105) AND `id`=6491;
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnMask`,`phaseMask`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`curhealth`,`Comment`) VALUES
(9997101,6491,0,1,1,2163.39,2811.55,22.93,3.38,300,1,'turtle: Spirit Healer, Tirisfal Uplands'),
(9997102,6491,0,1,1,-5645.3,-4173.7,391.0,3.74,300,1,'turtle: Spirit Healer, Farstrider Lodge'),
(9997103,6491,1,1,1,2945.0,2559.7,139.4,5.54,300,1,'turtle: Spirit Healer, Amani''Alor'),
(9997104,6491,0,1,1,-8821.21,2900.45,135.492,0,300,1,'turtle: Spirit Healer, Stormwrought Ruins'),
(9997105,6491,0,1,1,-3588.13,-4628.86,188.857,0,300,1,'turtle: Spirit Healer, Grim Batol Memorial');
