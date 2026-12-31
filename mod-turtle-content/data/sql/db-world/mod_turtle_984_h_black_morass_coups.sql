-- Black Morass (833) : coups exacts de Turtle (mini, maxi, puissance d'attaque), lus par le module. Peut etre repasse sans danger.
CREATE TABLE IF NOT EXISTS `mod_turtle_creature_damage` (
  `map` SMALLINT UNSIGNED NOT NULL,
  `entry` INT UNSIGNED NOT NULL,
  `damage_min` FLOAT NOT NULL,
  `damage_max` FLOAT NOT NULL,
  `attack_power` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`map`,`entry`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
DELETE FROM `mod_turtle_creature_damage` WHERE `map`=833;
INSERT INTO `mod_turtle_creature_damage` (`map`,`entry`,`damage_min`,`damage_max`,`attack_power`) VALUES
(833,2914,2.2,2.2,44) /* Snake */,
(833,50106,155.1,178.2,286) /* Time Anomaly */,
(833,61316,1177.8,1536.6,284) /* Drifting Avatar of Sand */,
(833,61317,778.8,1030.7,278) /* Temporal Dust */,
(833,61318,970,1284,284) /* Echo of Time */,
(833,61575,711,769,250) /* Epidamu */,
(833,65100,1002,1129,290) /* Infinite Dragonspawn */,
(833,65101,853,923,260) /* Infinite Riftguard */,
(833,65102,940,1020,290) /* Infinite Riftweaver */,
(833,65103,584,642,290) /* Infinite Whelp */,
(833,65105,711,769,250) /* Infinite Rift-Lord */,
(833,65110,281.6,332.2,290) /* Darkwater Python */,
(833,65111,281.6,332.2,290) /* Murkwater Crocolisk */,
(833,65112,281.6,332.2,290) /* Blackfang Tarantula */,
(833,65113,1009,1258,290) /* Chronar */,
(833,65116,684,802.8,290) /* Time-Lord Epochronos */,
(833,65117,756,832,290) /* Echo of the Lich King */,
(833,65118,756,832,290) /* Echo of Kael'thas Sunstrider */,
(833,65119,756,832,290) /* Echo of Lady Vashj */,
(833,65122,1189,1539,290) /* Rotmaw */,
(833,65124,621,682,290) /* Mossheart */,
(833,65125,2132.2,2723,290) /* Antnormi */,
(833,65126,2305.6,2961.2,272) /* Bronze Defender */,
(833,65128,2305.6,2961.2,272) /* Injured Bronze Defender */,
(833,65130,102,131,258) /* Neto The Time Weaver */;
