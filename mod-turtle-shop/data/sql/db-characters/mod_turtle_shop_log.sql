-- mod-turtle-shop : what was bought, by whom, for how much. Safe to run again.
CREATE TABLE IF NOT EXISTS `turtle_shop_log` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `guid` INT UNSIGNED NOT NULL COMMENT 'characters.guid',
  `item` INT UNSIGNED NOT NULL,
  `price` INT UNSIGNED NOT NULL COMMENT 'copper',
  PRIMARY KEY (`id`),
  KEY `guid` (`guid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='mod-turtle-shop';