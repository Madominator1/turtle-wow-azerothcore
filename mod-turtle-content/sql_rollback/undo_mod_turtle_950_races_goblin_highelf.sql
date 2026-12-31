-- Compatible avec les deux formes d'AzerothCore : colonnes race/class, ou raceMask/classMask (coeur du 8 decembre 2026 et plus).
SET @masques = (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'playercreateinfo' AND COLUMN_NAME = 'raceMask');
DROP TABLE IF EXISTS `turtle_tmp_n`;
CREATE TABLE `turtle_tmp_n` (`n` INT UNSIGNED NOT NULL PRIMARY KEY);
INSERT INTO `turtle_tmp_n` VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),(11),(12),(13),(14),(15),(16),(17),(18),(19),(20),(21),(22),(23),(24),(25),(26),(27),(28),(29),(30),(31),(32);
DROP TABLE IF EXISTS `turtle_tmp_playercreateinfo`;
CREATE TABLE `turtle_tmp_playercreateinfo` (`race` TINYINT UNSIGNED NOT NULL,`class` TINYINT UNSIGNED NOT NULL,`map` INT UNSIGNED NOT NULL,`zone` INT UNSIGNED NOT NULL,`position_x` FLOAT NOT NULL,`position_y` FLOAT NOT NULL,`position_z` FLOAT NOT NULL,`orientation` FLOAT NOT NULL,PRIMARY KEY (`race`,`class`)) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
SET @s = IF(@masques, 'INSERT IGNORE INTO `turtle_tmp_playercreateinfo` SELECT r.`n`,c.`n`,`map`,`zone`,`position_x`,`position_y`,`position_z`,`orientation` FROM `playercreateinfo` p JOIN `turtle_tmp_n` r ON p.`raceMask` & (1 << (r.`n`-1)) JOIN `turtle_tmp_n` c ON p.`classMask` & (1 << (c.`n`-1))', 'INSERT INTO `turtle_tmp_playercreateinfo` SELECT `race`,`class`,`map`,`zone`,`position_x`,`position_y`,`position_z`,`orientation` FROM `playercreateinfo` WHERE `race`>0 AND `class`>0');
PREPARE q FROM @s; EXECUTE q; DEALLOCATE PREPARE q;
DROP TABLE IF EXISTS `turtle_tmp_playercreateinfo_action`;
CREATE TABLE `turtle_tmp_playercreateinfo_action` (`race` TINYINT UNSIGNED NOT NULL,`class` TINYINT UNSIGNED NOT NULL,`button` SMALLINT UNSIGNED NOT NULL,`action` INT UNSIGNED NOT NULL DEFAULT 0,`type` SMALLINT UNSIGNED NOT NULL DEFAULT 0,PRIMARY KEY (`race`,`class`,`button`)) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
SET @s = IF(@masques, 'INSERT IGNORE INTO `turtle_tmp_playercreateinfo_action` SELECT r.`n`,c.`n`,`button`,`action`,`type` FROM `playercreateinfo_action` p JOIN `turtle_tmp_n` r ON p.`raceMask` & (1 << (r.`n`-1)) JOIN `turtle_tmp_n` c ON p.`classMask` & (1 << (c.`n`-1))', 'INSERT INTO `turtle_tmp_playercreateinfo_action` SELECT `race`,`class`,`button`,`action`,`type` FROM `playercreateinfo_action` WHERE `race`>0 AND `class`>0');
PREPARE q FROM @s; EXECUTE q; DEALLOCATE PREPARE q;
DROP TABLE IF EXISTS `turtle_tmp_playercreateinfo_item`;
CREATE TABLE `turtle_tmp_playercreateinfo_item` (`race` TINYINT UNSIGNED NOT NULL,`class` TINYINT UNSIGNED NOT NULL,`itemid` INT UNSIGNED NOT NULL,`amount` INT NOT NULL DEFAULT 1,`Note` VARCHAR(255) DEFAULT NULL,PRIMARY KEY (`race`,`class`,`itemid`)) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
SET @s = IF(@masques, 'INSERT IGNORE INTO `turtle_tmp_playercreateinfo_item` SELECT r.`n`,c.`n`,`itemid`,`amount`,`Note` FROM `playercreateinfo_item` p JOIN `turtle_tmp_n` r ON p.`raceMask` & (1 << (r.`n`-1)) JOIN `turtle_tmp_n` c ON p.`classMask` & (1 << (c.`n`-1))', 'INSERT INTO `turtle_tmp_playercreateinfo_item` SELECT `race`,`class`,`itemid`,`amount`,`Note` FROM `playercreateinfo_item` WHERE `race`>0 AND `class`>0');
PREPARE q FROM @s; EXECUTE q; DEALLOCATE PREPARE q;

-- Undo races_goblin_highelf.sql

DELETE FROM `chrraces_dbc` WHERE `ID` IN (9, 22);
DELETE FROM `charstartoutfit_dbc` WHERE `RaceID` IN (9, 22);
UPDATE `skillraceclassinfo_dbc` SET `RaceMask` = `RaceMask` & ~2097408 WHERE `RaceMask` <> -1;
-- rows only this file added (stock DBC rows) are left with their masks cleared of the two races
UPDATE `faction_dbc` SET `ReputationRaceMask_1` = `ReputationRaceMask_1` & ~2097408, `ReputationRaceMask_2` = `ReputationRaceMask_2` & ~2097408, `ReputationRaceMask_3` = `ReputationRaceMask_3` & ~2097408, `ReputationRaceMask_4` = `ReputationRaceMask_4` & ~2097408;
DELETE FROM `turtle_tmp_playercreateinfo` WHERE `race` = 9;
DELETE FROM `turtle_tmp_playercreateinfo_item` WHERE `race` = 9;
DELETE FROM `turtle_tmp_playercreateinfo_action` WHERE `race` = 9;
DELETE FROM `player_race_stats` WHERE `Race` = 9;
DELETE FROM `turtle_tmp_playercreateinfo` WHERE `race` = 22;
DELETE FROM `turtle_tmp_playercreateinfo_item` WHERE `race` = 22;
DELETE FROM `turtle_tmp_playercreateinfo_action` WHERE `race` = 22;
DELETE FROM `player_race_stats` WHERE `Race` = 22;
UPDATE IGNORE `playercreateinfo_skills` SET `raceMask` = `raceMask` & ~2097408 WHERE `raceMask` <> 0;
UPDATE IGNORE `playercreateinfo_spell_custom` SET `racemask` = `racemask` & ~2097408 WHERE `racemask` <> 0;
UPDATE IGNORE `quest_template` SET `AllowableRaces` = `AllowableRaces` & ~256 WHERE `AllowableRaces` > 0 AND `AllowableRaces` & 946 = 946;
UPDATE IGNORE `quest_template` SET `AllowableRaces` = `AllowableRaces` & ~2097152 WHERE `AllowableRaces` > 0 AND `AllowableRaces` & 2098253 = 2098253;
UPDATE IGNORE `item_template` SET `AllowableRace` = `AllowableRace` & ~256 WHERE `AllowableRace` > 0 AND `AllowableRace` & 946 = 946;
UPDATE IGNORE `item_template` SET `AllowableRace` = `AllowableRace` & ~2097152 WHERE `AllowableRace` > 0 AND `AllowableRace` & 2098253 = 2098253;
UPDATE IGNORE `spell_area` SET `racemask` = `racemask` & ~256 WHERE `racemask` > 0 AND `racemask` & 946 = 946;
UPDATE IGNORE `spell_area` SET `racemask` = `racemask` & ~2097152 WHERE `racemask` > 0 AND `racemask` & 2098253 = 2098253;
UPDATE IGNORE `conditions` SET `ConditionValue1` = `ConditionValue1` & ~256 WHERE `ConditionTypeOrReference` = 16 AND `ConditionValue1` & 946 = 946;
UPDATE IGNORE `conditions` SET `ConditionValue1` = `ConditionValue1` & ~2097152 WHERE `ConditionTypeOrReference` = 16 AND `ConditionValue1` & 2098253 = 2098253;

-- recopie des races 9 et 22 dans les vraies tables
SET @s = IF(@masques, 'DELETE FROM `playercreateinfo` WHERE `raceMask` IN (256,2097152)', 'DELETE FROM `playercreateinfo` WHERE `race` IN (9,22)');
PREPARE q FROM @s; EXECUTE q; DEALLOCATE PREPARE q;
SET @s = IF(@masques, 'INSERT INTO `playercreateinfo` (`raceMask`,`classMask`,`map`,`zone`,`position_x`,`position_y`,`position_z`,`orientation`) SELECT 1 << (`race`-1),1 << (`class`-1),`map`,`zone`,`position_x`,`position_y`,`position_z`,`orientation` FROM `turtle_tmp_playercreateinfo` WHERE `race` IN (9,22)', 'INSERT INTO `playercreateinfo` (`race`,`class`,`map`,`zone`,`position_x`,`position_y`,`position_z`,`orientation`) SELECT `race`,`class`,`map`,`zone`,`position_x`,`position_y`,`position_z`,`orientation` FROM `turtle_tmp_playercreateinfo` WHERE `race` IN (9,22)');
PREPARE q FROM @s; EXECUTE q; DEALLOCATE PREPARE q;
SET @s = IF(@masques, 'DELETE FROM `playercreateinfo_action` WHERE `raceMask` IN (256,2097152)', 'DELETE FROM `playercreateinfo_action` WHERE `race` IN (9,22)');
PREPARE q FROM @s; EXECUTE q; DEALLOCATE PREPARE q;
SET @s = IF(@masques, 'INSERT INTO `playercreateinfo_action` (`raceMask`,`classMask`,`button`,`action`,`type`) SELECT 1 << (`race`-1),1 << (`class`-1),`button`,`action`,`type` FROM `turtle_tmp_playercreateinfo_action` WHERE `race` IN (9,22)', 'INSERT INTO `playercreateinfo_action` (`race`,`class`,`button`,`action`,`type`) SELECT `race`,`class`,`button`,`action`,`type` FROM `turtle_tmp_playercreateinfo_action` WHERE `race` IN (9,22)');
PREPARE q FROM @s; EXECUTE q; DEALLOCATE PREPARE q;
SET @s = IF(@masques, 'DELETE FROM `playercreateinfo_item` WHERE `raceMask` IN (256,2097152)', 'DELETE FROM `playercreateinfo_item` WHERE `race` IN (9,22)');
PREPARE q FROM @s; EXECUTE q; DEALLOCATE PREPARE q;
SET @s = IF(@masques, 'INSERT INTO `playercreateinfo_item` (`raceMask`,`classMask`,`itemid`,`amount`,`Note`) SELECT 1 << (`race`-1),1 << (`class`-1),`itemid`,`amount`,`Note` FROM `turtle_tmp_playercreateinfo_item` WHERE `race` IN (9,22)', 'INSERT INTO `playercreateinfo_item` (`race`,`class`,`itemid`,`amount`,`Note`) SELECT `race`,`class`,`itemid`,`amount`,`Note` FROM `turtle_tmp_playercreateinfo_item` WHERE `race` IN (9,22)');
PREPARE q FROM @s; EXECUTE q; DEALLOCATE PREPARE q;
DROP TABLE `turtle_tmp_n`;
DROP TABLE `turtle_tmp_playercreateinfo`;
DROP TABLE `turtle_tmp_playercreateinfo_action`;
DROP TABLE `turtle_tmp_playercreateinfo_item`;
