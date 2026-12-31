-- Karazhan (814 et 832) : coups exacts de Turtle (mini, maxi, puissance d'attaque), lus par le module.
-- Le modele du monstre garde la bonne moyenne si le script est eteint. Peut etre repasse sans danger.
CREATE TABLE IF NOT EXISTS `mod_turtle_creature_damage` (
  `map` SMALLINT UNSIGNED NOT NULL,
  `entry` INT UNSIGNED NOT NULL,
  `damage_min` FLOAT NOT NULL,
  `damage_max` FLOAT NOT NULL,
  `attack_power` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`map`,`entry`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
DELETE FROM `mod_turtle_creature_damage` WHERE `map` IN (814,832);
INSERT INTO `mod_turtle_creature_damage` (`map`,`entry`,`damage_min`,`damage_max`,`attack_power`) VALUES
(814,59955,343.2,455.4,212) /* Manascale Whelp */,
(814,59957,5411,7211,290) /* Fragment of Rupturan */,
(814,59958,3108,3891,290) /* Living Fragment */,
(814,59959,3891,4697,290) /* Living Stone */,
(814,59960,4100,4988,290) /* Crumbling Exile */,
(814,59961,7811,9201,290) /* Rupturan the Broken */,
(814,59967,1033,2058,290) /* King */,
(814,59968,5144,6287,290) /* Knight */,
(814,59969,1300,1400,290) /* Ghastly Horseman */,
(814,59970,7319,7892,290) /* Rook */,
(814,59971,4312,5221,290) /* Bishop */,
(814,59972,1311,2133,290) /* Pawn */,
(814,59973,1.1,2.2,290) /* Rift Portal */,
(814,59974,893.2,1686.3,290) /* Rift Elemental */,
(814,59975,504.9,674.3,290) /* Rift-Lost Draenei */,
(814,59976,4214,5603,290) /* Draenei Riftstalker */,
(814,59977,812,1533,290) /* Draenei Riftwalker */,
(814,59978,988,1412,290) /* Draenei Netherwalker */,
(814,59979,454.3,866.8,290) /* Shadow-Lost Draenei */,
(814,59980,2800,3604,290) /* Draenei Truthseeker */,
(814,59981,6814,8188,290) /* Sanv Tas'dal */,
(814,59982,1.1,1.1,272) /* Mana Affinity */,
(814,59983,1.1,1.1,272) /* Black Affinity */,
(814,59984,1.1,1.1,272) /* Blue Affinity */,
(814,59985,1.1,1.1,272) /* Green Affinity */,
(814,59986,1.1,1.1,272) /* Red Affinity */,
(814,59987,1.1,1.1,272) /* Crystal Affinity */,
(814,59988,312,414,272) /* Manascale Whelp */,
(814,59989,1745,1815,278) /* Manascale Ley-Seeker */,
(814,59990,1386,1562,212) /* Nether Infernal */,
(814,59991,18850,20245,290) /* Kruul */,
(814,59994,465,613,272) /* Shade of Medivh */,
(814,59995,865,913,272) /* Unstoppable Infernal */,
(814,59996,2,2,44) /* Unstable Magic Zone */,
(814,59997,666,777,220) /* Red Owl */,
(814,59998,666,777,220) /* Blue Owl */,
(814,59999,492.8,541.2,84) /* Blood Raven */,
(814,61203,769.807,1003.05,246) /* Dark Rider Apprentice */,
(814,61932,2745,2815,278) /* Vampiric Gloomwing */,
(814,61933,3050,3680,278) /* Greater Gloomwing */,
(814,61934,2745,2815,278) /* Spectral Worker */,
(814,61935,1609,2600,278) /* Duskfang Creeper */,
(814,61936,3968,5261,278) /* Shadowclaw Darkbringer */,
(814,61937,2745,2815,278) /* Shadowclaw Worgen */,
(814,61938,3500,4250,278) /* Shadowclaw Rager */,
(814,61939,6419,8273,290) /* Keeper Gnarlmoon */,
(814,61940,6933,8122,290) /* Manascale Drake */,
(814,61942,3500,4250,278) /* Manascale Dragon Guard */,
(814,61943,2745,2815,278) /* Manascale Suppressor */,
(814,61944,2745,2815,278) /* Manascale Mageweaver */,
(814,61945,8319,8923,290) /* Manascale Overseer */,
(814,61946,4393,5824,290) /* Ley-Watcher Incantagos */,
(814,61947,2745,2815,278) /* Arcane Overflow */,
(814,61948,3050,3680,278) /* Unstable Arcane Elemental */,
(814,61949,3695,4889,278) /* Disrupted Arcane Elemental */,
(814,61950,3704,4911,278) /* Arcane Anomaly */,
(814,61951,2500,2500,290) /* Anomalus */,
(814,61954,2400,3900,284) /* Lingering Magus */,
(814,61955,2745,2815,278) /* Lingering Arcanist */,
(814,61956,2045,2704,284) /* Lingering Astrologist */,
(814,61957,2400,3900,284) /* Lingering Enchanter */,
(814,61958,4393,5824,290) /* Echo of Medivh */,
(814,61990,74,96,208) /* Big Whiskers */,
(814,61997,85,104,220) /* Amaldea Clotilde */,
(814,61998,106,136,234) /* Dominique MacDowell */,
(814,61999,96,125,248) /* Stewardess Arseid */,
(814,62000,154,184,262) /* Filius Crosner */,
(814,62001,106,136,234) /* Horatio Millstein */,
(814,62002,78,95,204) /* Wilbert Astray */,
(814,62003,61,78,156) /* Winston Selnate */,
(814,62020,2800,3491,278) /* Outcast Souleater */,
(814,62022,2551,3301,278) /* Draenei Worshipper */,
(814,62023,1019,1703,262) /* Draenei Villager */,
(814,62024,459.552,677.531,234) /* Starving Draenei */,
(814,62025,2099,3017,262) /* Draenei Waterseeker */,
(814,62027,2077,2709,278) /* Na'va D'at */,
(814,62028,891,1499,278) /* Kasat T'andr */,
(814,62029,705,1103,262) /* Rud'an Malas */,
(814,62030,412,808,234) /* Pa'dal */,
(814,9995201,1745,1815,278) /* Manascale Ley-Seeker */,
(832,4075,2,2,44) /* Rat */,
(832,14261,2254.74,2895.88,252) /* Blue Drakonid */,
(832,14881,2,2,44) /* Spider */,
(832,40026,10.45,10.45,24) /* Arcane Elemental */,
(832,61191,1158.09,1511.02,268) /* Shadowbane Alpha */,
(832,61192,776.526,1027.05,246) /* Shadowbane Darkcaster */,
(832,61193,549.916,752.106,262) /* Shadowbane Ambusher */,
(832,61194,783.362,1020.71,262) /* Shadowbane Ragefang */,
(832,61195,750.225,992.883,244) /* Grellkin Shadow Weaver */,
(832,61196,750.225,992.883,244) /* Grellkin Primalist */,
(832,61197,750.225,992.883,244) /* Grellkin Channeler */,
(832,61198,870.693,1151.6,258) /* Shattercage Spearman */,
(832,61199,813.889,1076.5,246) /* Shattercage Magiskull */,
(832,61200,515.528,552.121,258) /* Phantom Guardsman */,
(832,61201,418.665,551.045,258) /* Haunted Stable Tender */,
(832,61202,418.665,551.045,258) /* Haunted Blacksmith */,
(832,61203,769.807,1003.05,246) /* Dark Rider Apprentice */,
(832,61204,1138.18,1484.08,252) /* Dark Rider Champion */,
(832,61205,489.665,1048.82,252) /* Phantom Servant */,
(832,61206,723.97,874.573,252) /* Skitterweb Crawler */,
(832,61207,841.5,1016.4,272) /* Skitterweb Darkfang */,
(832,61208,896.007,1168.96,262) /* Skitterweb Venomfang */,
(832,61209,762.442,920.562,258) /* Skitterweb Leaper */,
(832,61210,489.665,524.946,252) /* Phantom Cook */,
(832,61211,576.616,789.504,258) /* Shadowbane Glutton */,
(832,61220,566.5,585.2,278) /* Spectral Steed */,
(832,61221,2121.77,2643.52,252) /* Brood Queen Araxxna */,
(832,61222,2680.8,3238.8,284) /* Lord Blackwald II */,
(832,61223,2350,2844.3,268) /* Clawlord Howlfang */,
(832,61224,2228.44,2692.21,252) /* Grizikil */,
(832,61225,2636.46,3558.41,252) /* Moroes */,
(832,61254,978.26,1048.82,252) /* "Legalbrow" */,
(832,61255,519.073,635.362,228) /* Lord Ebonlocke */,
(832,61256,90.95,111.28,200) /* Magistrate Burton */,
(832,61319,1474.91,1957.43,262) /* Master Blacksmith Rolfen */,
(832,61320,91.1429,111.516,218) /* Duke Rothlen */,
(832,61321,286.748,368.829,174) /* Judge Freelan Carlisle */,
(832,61322,113.93,146.174,242) /* Councilman Kyleson */,
(832,61323,93.2035,114.63,210) /* Countess Tillia Earlwake */,
(832,61324,100.235,130.514,206) /* Spectral Noble */,
(832,61328,113.733,145.921,224) /* The Cook */,
(832,61571,113.93,146.174,242) /* Doorman Montigue */;

UPDATE `creature_template` SET `DamageModifier`=3.025786,`BaseVariance`=1.307208 WHERE `entry`=59955;
UPDATE `creature_template` SET `DamageModifier`=51.00019,`BaseVariance`=0.8960818 WHERE `entry`=59957;
UPDATE `creature_template` SET `DamageModifier`=28.28001,`BaseVariance`=0.8960818 WHERE `entry`=59958;
UPDATE `creature_template` SET `DamageModifier`=34.70049,`BaseVariance`=0.8960818 WHERE `entry`=59959;
UPDATE `creature_template` SET `DamageModifier`=36.72078,`BaseVariance`=0.8960818 WHERE `entry`=59960;
UPDATE `creature_template` SET `DamageModifier`=68.73833,`BaseVariance`=0.8960818 WHERE `entry`=59961;
UPDATE `creature_template` SET `DamageModifier`=13.80407,`BaseVariance`=0.810743 WHERE `entry`=59967;
UPDATE `creature_template` SET `DamageModifier`=78.53784,`BaseVariance`=0.810743 WHERE `entry`=59968;
UPDATE `creature_template` SET `DamageModifier`=12.0579,`BaseVariance`=0.810743 WHERE `entry`=59969;
UPDATE `creature_template` SET `DamageModifier`=48.5219,`BaseVariance`=0.810743 WHERE `entry`=59970;
UPDATE `creature_template` SET `DamageModifier`=54.87979,`BaseVariance`=0.6289389 WHERE `entry`=59971;
UPDATE `creature_template` SET `DamageModifier`=15.38053,`BaseVariance`=0.810743 WHERE `entry`=59972;
UPDATE `creature_template` SET `DamageModifier`=0.01436716,`BaseVariance`=0.8316377 WHERE `entry`=59973;
UPDATE `creature_template` SET `DamageModifier`=12.39101,`BaseVariance`=0.7537376 WHERE `entry`=59974;
UPDATE `creature_template` SET `DamageModifier`=5.133867,`BaseVariance`=0.8316377 WHERE `entry`=59975;
UPDATE `creature_template` SET `DamageModifier`=39.66637,`BaseVariance`=0.8960818 WHERE `entry`=59976;
UPDATE `creature_template` SET `DamageModifier`=13.49975,`BaseVariance`=0.6289389 WHERE `entry`=59977;
UPDATE `creature_template` SET `DamageModifier`=10.97018,`BaseVariance`=0.7921162 WHERE `entry`=59978;
UPDATE `creature_template` SET `DamageModifier`=5.602914,`BaseVariance`=0.8537152 WHERE `entry`=59979;
UPDATE `creature_template` SET `DamageModifier`=36.86669,`BaseVariance`=0.6289389 WHERE `entry`=59980;
UPDATE `creature_template` SET `DamageModifier`=86.36386,`BaseVariance`=0.6289389 WHERE `entry`=59981;
UPDATE `creature_template` SET `DamageModifier`=0.009354608,`BaseVariance`=0.9078571 WHERE `entry`=59982;
UPDATE `creature_template` SET `DamageModifier`=0.009354608,`BaseVariance`=0.9078571 WHERE `entry`=59983;
UPDATE `creature_template` SET `DamageModifier`=0.009354608,`BaseVariance`=0.9078571 WHERE `entry`=59984;
UPDATE `creature_template` SET `DamageModifier`=0.009354608,`BaseVariance`=0.9078571 WHERE `entry`=59985;
UPDATE `creature_template` SET `DamageModifier`=0.009354608,`BaseVariance`=0.9078571 WHERE `entry`=59986;
UPDATE `creature_template` SET `DamageModifier`=0.009354608,`BaseVariance`=0.9078571 WHERE `entry`=59987;
UPDATE `creature_template` SET `DamageModifier`=3.087021,`BaseVariance`=0.9078571 WHERE `entry`=59988;
UPDATE `creature_template` SET `DamageModifier`=20.3701,`BaseVariance`=0.6600873 WHERE `entry`=59989;
UPDATE `creature_template` SET `DamageModifier`=11.16957,`BaseVariance`=1.307208 WHERE `entry`=59990;
UPDATE `creature_template` SET `DamageModifier`=157.9664,`BaseVariance`=0.8960818 WHERE `entry`=59991;
UPDATE `creature_template` SET `DamageModifier`=4.701892,`BaseVariance`=0.8850474 WHERE `entry`=59994;
UPDATE `creature_template` SET `DamageModifier`=7.001784,`BaseVariance`=0.9802649 WHERE `entry`=59995;
UPDATE `creature_template` SET `DamageModifier`=5.118933,`BaseVariance`=1.345407 WHERE `entry`=59997;
UPDATE `creature_template` SET `DamageModifier`=5.118933,`BaseVariance`=1.345407 WHERE `entry`=59998;
UPDATE `creature_template` SET `DamageModifier`=0.8118758,`BaseVariance`=21.22656 WHERE `entry`=59999;
UPDATE `creature_template` SET `DamageModifier`=14.62907,`BaseVariance`=1.001166 WHERE `entry`=61191;
UPDATE `creature_template` SET `DamageModifier`=7.740646,`BaseVariance`=0.9945152 WHERE `entry`=61192;
UPDATE `creature_template` SET `DamageModifier`=5.172898,`BaseVariance`=1.008724 WHERE `entry`=61193;
UPDATE `creature_template` SET `DamageModifier`=7.167528,`BaseVariance`=1.008724 WHERE `entry`=61194;
UPDATE `creature_template` SET `DamageModifier`=7.665142,`BaseVariance`=0.9785963 WHERE `entry`=61195;
UPDATE `creature_template` SET `DamageModifier`=7.665142,`BaseVariance`=0.9785963 WHERE `entry`=61196;
UPDATE `creature_template` SET `DamageModifier`=7.665142,`BaseVariance`=0.9785963 WHERE `entry`=61197;
UPDATE `creature_template` SET `DamageModifier`=8.189458,`BaseVariance`=1.004983 WHERE `entry`=61198;
UPDATE `creature_template` SET `DamageModifier`=8.113233,`BaseVariance`=0.9945152 WHERE `entry`=61199;
UPDATE `creature_template` SET `DamageModifier`=4.323541,`BaseVariance`=1.004983 WHERE `entry`=61200;
UPDATE `creature_template` SET `DamageModifier`=3.926928,`BaseVariance`=1.004983 WHERE `entry`=61201;
UPDATE `creature_template` SET `DamageModifier`=3.926928,`BaseVariance`=1.004983 WHERE `entry`=61202;
UPDATE `creature_template` SET `DamageModifier`=7.608805,`BaseVariance`=0.9945152 WHERE `entry`=61203;
UPDATE `creature_template` SET `DamageModifier`=11.08805,`BaseVariance`=0.9853929 WHERE `entry`=61204;
UPDATE `creature_template` SET `DamageModifier`=6.341933,`BaseVariance`=1.010789 WHERE `entry`=61205;
UPDATE `creature_template` SET `DamageModifier`=6.589504,`BaseVariance`=1.010789 WHERE `entry`=61206;
UPDATE `creature_template` SET `DamageModifier`=7.689698,`BaseVariance`=0.9326817 WHERE `entry`=61207;
UPDATE `creature_template` SET `DamageModifier`=8.204057,`BaseVariance`=1.008724 WHERE `entry`=61208;
UPDATE `creature_template` SET `DamageModifier`=6.815476,`BaseVariance`=1.004983 WHERE `entry`=61209;
UPDATE `creature_template` SET `DamageModifier`=4.182423,`BaseVariance`=1.010789 WHERE `entry`=61210;
UPDATE `creature_template` SET `DamageModifier`=5.532226,`BaseVariance`=1.004983 WHERE `entry`=61211;
UPDATE `creature_template` SET `DamageModifier`=4.807713,`BaseVariance`=0.9047849 WHERE `entry`=61220;
UPDATE `creature_template` SET `DamageModifier`=20.1497,`BaseVariance`=0.9853929 WHERE `entry`=61221;
UPDATE `creature_template` SET `DamageModifier`=26.23935,`BaseVariance`=0.8340849 WHERE `entry`=61222;
UPDATE `creature_template` SET `DamageModifier`=27.1028,`BaseVariance`=1.001166 WHERE `entry`=61223;
UPDATE `creature_template` SET `DamageModifier`=23.11848,`BaseVariance`=0.9853929 WHERE `entry`=61224;
UPDATE `creature_template` SET `DamageModifier`=29.1051,`BaseVariance`=0.9853929 WHERE `entry`=61225;
UPDATE `creature_template` SET `DamageModifier`=8.356016,`BaseVariance`=1.010789 WHERE `entry`=61254;
UPDATE `creature_template` SET `DamageModifier`=8.094601,`BaseVariance`=1.010451 WHERE `entry`=61255;
UPDATE `creature_template` SET `DamageModifier`=1.048786,`BaseVariance`=1.01232 WHERE `entry`=61256;
UPDATE `creature_template` SET `DamageModifier`=13.63659,`BaseVariance`=1.008724 WHERE `entry`=61319;
UPDATE `creature_template` SET `DamageModifier`=0.9637934,`BaseVariance`=1.012779 WHERE `entry`=61320;
UPDATE `creature_template` SET `DamageModifier`=3.890978,`BaseVariance`=1.016728 WHERE `entry`=61321;
UPDATE `creature_template` SET `DamageModifier`=1.117124,`BaseVariance`=1.010228 WHERE `entry`=61322;
UPDATE `creature_template` SET `DamageModifier`=1.034439,`BaseVariance`=1.004571 WHERE `entry`=61323;
UPDATE `creature_template` SET `DamageModifier`=1.170894,`BaseVariance`=1.004487 WHERE `entry`=61324;
UPDATE `creature_template` SET `DamageModifier`=1.209698,`BaseVariance`=1.006142 WHERE `entry`=61328;
UPDATE `creature_template` SET `DamageModifier`=1.117124,`BaseVariance`=1.010228 WHERE `entry`=61571;
UPDATE `creature_template` SET `DamageModifier`=38.42372,`BaseVariance`=0.9504997 WHERE `entry`=61932;
UPDATE `creature_template` SET `DamageModifier`=37.02382,`BaseVariance`=0.9277835 WHERE `entry`=61933;
UPDATE `creature_template` SET `DamageModifier`=24.33827,`BaseVariance`=0.9277835 WHERE `entry`=61934;
UPDATE `creature_template` SET `DamageModifier`=29.08731,`BaseVariance`=0.9504997 WHERE `entry`=61935;
UPDATE `creature_template` SET `DamageModifier`=54.84916,`BaseVariance`=0.8588108 WHERE `entry`=61936;
UPDATE `creature_template` SET `DamageModifier`=39.36451,`BaseVariance`=0.9277835 WHERE `entry`=61937;
UPDATE `creature_template` SET `DamageModifier`=24.63679,`BaseVariance`=0.9504997 WHERE `entry`=61938;
UPDATE `creature_template` SET `DamageModifier`=59.36419,`BaseVariance`=0.8960818 WHERE `entry`=61939;
UPDATE `creature_template` SET `DamageModifier`=82.20395,`BaseVariance`=0.8960818 WHERE `entry`=61940;
UPDATE `creature_template` SET `DamageModifier`=25.24001,`BaseVariance`=0.9277835 WHERE `entry`=61942;
UPDATE `creature_template` SET `DamageModifier`=43.54744,`BaseVariance`=0.8386656 WHERE `entry`=61943;
UPDATE `creature_template` SET `DamageModifier`=43.54744,`BaseVariance`=0.8386656 WHERE `entry`=61944;
UPDATE `creature_template` SET `DamageModifier`=102.6679,`BaseVariance`=0.810743 WHERE `entry`=61945;
UPDATE `creature_template` SET `DamageModifier`=61.65947,`BaseVariance`=0.810743 WHERE `entry`=61946;
UPDATE `creature_template` SET `DamageModifier`=39.36451,`BaseVariance`=0.9277835 WHERE `entry`=61947;
UPDATE `creature_template` SET `DamageModifier`=46.50929,`BaseVariance`=0.9504997 WHERE `entry`=61948;
UPDATE `creature_template` SET `DamageModifier`=59.32181,`BaseVariance`=0.9504997 WHERE `entry`=61949;
UPDATE `creature_template` SET `DamageModifier`=46.26111,`BaseVariance`=0.9504997 WHERE `entry`=61950;
UPDATE `creature_template` SET `DamageModifier`=27.30121,`BaseVariance`=0.8960818 WHERE `entry`=61951;
UPDATE `creature_template` SET `DamageModifier`=48.56612,`BaseVariance`=0.8340849 WHERE `entry`=61954;
UPDATE `creature_template` SET `DamageModifier`=43.54744,`BaseVariance`=0.8386656 WHERE `entry`=61955;
UPDATE `creature_template` SET `DamageModifier`=35.0842,`BaseVariance`=0.8340849 WHERE `entry`=61956;
UPDATE `creature_template` SET `DamageModifier`=48.56612,`BaseVariance`=0.8340849 WHERE `entry`=61957;
UPDATE `creature_template` SET `DamageModifier`=61.65947,`BaseVariance`=0.810743 WHERE `entry`=61958;
UPDATE `creature_template` SET `DamageModifier`=0.9305377,`BaseVariance`=0.9222336 WHERE `entry`=61990;
UPDATE `creature_template` SET `DamageModifier`=1.018363,`BaseVariance`=0.88578 WHERE `entry`=61997;
UPDATE `creature_template` SET `DamageModifier`=1.216123,`BaseVariance`=0.8929174 WHERE `entry`=61998;
UPDATE `creature_template` SET `DamageModifier`=1.202819,`BaseVariance`=0.7779107 WHERE `entry`=61999;
UPDATE `creature_template` SET `DamageModifier`=1.499173,`BaseVariance`=0.9035516 WHERE `entry`=62000;
UPDATE `creature_template` SET `DamageModifier`=1.216123,`BaseVariance`=0.8929174 WHERE `entry`=62001;
UPDATE `creature_template` SET `DamageModifier`=1.022608,`BaseVariance`=0.8707555 WHERE `entry`=62002;
UPDATE `creature_template` SET `DamageModifier`=1.121994,`BaseVariance`=0.8338522 WHERE `entry`=62003;
UPDATE `creature_template` SET `DamageModifier`=23.29124,`BaseVariance`=0.816134 WHERE `entry`=62020;
UPDATE `creature_template` SET `DamageModifier`=36.95281,`BaseVariance`=0.7975172 WHERE `entry`=62022;
UPDATE `creature_template` SET `DamageModifier`=16.09763,`BaseVariance`=0.9035516 WHERE `entry`=62023;
UPDATE `creature_template` SET `DamageModifier`=3.809457,`BaseVariance`=0.8929174 WHERE `entry`=62024;
UPDATE `creature_template` SET `DamageModifier`=33.43957,`BaseVariance`=0.8175167 WHERE `entry`=62025;
UPDATE `creature_template` SET `DamageModifier`=20.5481,`BaseVariance`=0.879722 WHERE `entry`=62027;
UPDATE `creature_template` SET `DamageModifier`=11.31885,`BaseVariance`=0.7975172 WHERE `entry`=62028;
UPDATE `creature_template` SET `DamageModifier`=8.019245,`BaseVariance`=0.9035516 WHERE `entry`=62029;
UPDATE `creature_template` SET `DamageModifier`=6.130868,`BaseVariance`=0.8929174 WHERE `entry`=62030;
UPDATE `creature_template` SET `DamageModifier`=20.3701,`BaseVariance`=0.6600873 WHERE `entry`=9995201;

-- Pion : le vrai bonus (nombre de pions) est calcule par le module ; l'aura ne garde que son image.
UPDATE `spell_dbc` SET `EffectAura_1`=4,`EffectAuraPeriod_1`=0,`EffectTriggerSpell_1`=0,`EffectAura_2`=4,`EffectAuraPeriod_2`=0,`EffectTriggerSpell_2`=0 WHERE `ID`=664794;
