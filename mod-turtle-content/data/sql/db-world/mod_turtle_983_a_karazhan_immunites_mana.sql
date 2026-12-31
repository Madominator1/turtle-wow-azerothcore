-- Tower of Karazhan (814) et Lower Karazhan Halls (832) : immunites et mana de Turtle.
-- A passer avec le module compile. Peut etre repasse sans danger.
DELETE FROM `creature_immunities` WHERE `ID` IN (59957,59958,59959,59960,59961,59967,59968,59969,59970,59971,59972,59973,59974,59975,59976,59977,59978,59979,59980,59981,59982,59983,59984,59985,59986,59987,59989,59991,59994,59995,61191,61192,61193,61194,61195,61196,61197,61198,61199,61200,61201,61202,61203,61204,61205,61206,61207,61208,61209,61210,61211,61221,61222,61223,61224,61225,61319,61932,61933,61934,61935,61936,61937,61938,61939,61940,61942,61943,61944,61945,61946,61947,61948,61949,61950,61951,61954,61955,61956,61957,61958,62020,62025,9995201);
INSERT INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES
(59957,0,0,1301708470,'','29,137',0,0,'Turtle Karazhan - Fragment of Rupturan'),
(59958,0,0,1301708470,'','29,137',0,0,'Turtle Karazhan - Living Fragment'),
(59959,0,0,1301708470,'','29,137',0,0,'Turtle Karazhan - Living Stone'),
(59960,0,0,1301708470,'','29,137',0,0,'Turtle Karazhan - Crumbling Exile'),
(59961,0,0,1301708470,'','29,137',0,0,'Turtle Karazhan - Rupturan the Broken'),
(59967,0,0,1301708470,'','29,137',0,0,'Turtle Karazhan - King'),
(59968,0,0,1301708470,'','29,137',0,0,'Turtle Karazhan - Knight'),
(59969,93,0,1292271286,'','29,137',0,0,'Turtle Karazhan - Ghastly Horseman'),
(59970,0,0,1301708470,'','29,137',0,0,'Turtle Karazhan - Rook'),
(59971,0,0,1301708470,'','29,137',0,0,'Turtle Karazhan - Bishop'),
(59972,0,0,1301708470,'','29,137',0,0,'Turtle Karazhan - Pawn'),
(59973,0,0,1301708470,'','29,137',0,0,'Turtle Karazhan - Rift Portal'),
(59974,63,0,1301708470,'','29,137',0,0,'Turtle Karazhan - Rift Elemental'),
(59975,0,0,1301708470,'','29,137',0,0,'Turtle Karazhan - Rift-Lost Draenei'),
(59976,0,0,1301708470,'','29,137',0,0,'Turtle Karazhan - Draenei Riftstalker'),
(59977,126,0,1301708470,'','29,137',0,0,'Turtle Karazhan - Draenei Riftwalker'),
(59978,0,0,1301708470,'','29,137',0,0,'Turtle Karazhan - Draenei Netherwalker'),
(59979,95,0,1301708470,'','29,137',0,0,'Turtle Karazhan - Shadow-Lost Draenei'),
(59980,0,0,1301708470,'','29,137',0,0,'Turtle Karazhan - Draenei Truthseeker'),
(59981,0,0,1301708470,'','29,137',0,0,'Turtle Karazhan - Sanv Tas''dal'),
(59982,63,0,1091961918,'','',0,0,'Turtle Karazhan - Mana Affinity'),
(59983,95,0,1091961918,'','',0,0,'Turtle Karazhan - Black Affinity'),
(59984,111,0,1091961918,'','',0,0,'Turtle Karazhan - Blue Affinity'),
(59985,119,0,1091961918,'','',0,0,'Turtle Karazhan - Green Affinity'),
(59986,123,0,1091961918,'','',0,0,'Turtle Karazhan - Red Affinity'),
(59987,126,0,1091961918,'','',0,0,'Turtle Karazhan - Crystal Affinity'),
(59989,0,0,2093472974,'','',0,0,'Turtle Karazhan - Manascale Ley-Seeker'),
(59991,0,0,1301708470,'','29,137',0,0,'Turtle Karazhan - Kruul'),
(59994,125,0,0,'','',0,0,'Turtle Karazhan - Shade of Medivh'),
(59995,127,0,0,'','',0,0,'Turtle Karazhan - Unstoppable Infernal'),
(61191,0,0,138402,'','',0,0,'Turtle Karazhan - Shadowbane Alpha'),
(61192,0,0,2,'','',0,0,'Turtle Karazhan - Shadowbane Darkcaster'),
(61193,0,0,2,'','',0,0,'Turtle Karazhan - Shadowbane Ambusher'),
(61194,0,0,2,'','',0,0,'Turtle Karazhan - Shadowbane Ragefang'),
(61195,0,0,2,'','',0,0,'Turtle Karazhan - Grellkin Shadow Weaver'),
(61196,0,0,2,'','',0,0,'Turtle Karazhan - Grellkin Primalist'),
(61197,0,0,2,'','',0,0,'Turtle Karazhan - Grellkin Channeler'),
(61198,0,0,131106,'','',0,0,'Turtle Karazhan - Shattercage Spearman'),
(61199,0,0,131106,'','',0,0,'Turtle Karazhan - Shattercage Magiskull'),
(61200,0,0,163874,'','',0,0,'Turtle Karazhan - Phantom Guardsman'),
(61201,0,0,163874,'','',0,0,'Turtle Karazhan - Haunted Stable Tender'),
(61202,0,0,163874,'','',0,0,'Turtle Karazhan - Haunted Blacksmith'),
(61203,0,0,138402,'','',0,0,'Turtle Karazhan - Dark Rider Apprentice'),
(61204,0,0,138402,'','',0,0,'Turtle Karazhan - Dark Rider Champion'),
(61205,0,0,163874,'','',0,0,'Turtle Karazhan - Phantom Servant'),
(61206,0,0,2,'','',0,0,'Turtle Karazhan - Skitterweb Crawler'),
(61207,0,0,2,'','',0,0,'Turtle Karazhan - Skitterweb Darkfang'),
(61208,0,0,138402,'','',0,0,'Turtle Karazhan - Skitterweb Venomfang'),
(61209,0,0,2,'','',0,0,'Turtle Karazhan - Skitterweb Leaper'),
(61210,0,0,163874,'','',0,0,'Turtle Karazhan - Phantom Cook'),
(61211,0,0,2,'','',0,0,'Turtle Karazhan - Shadowbane Glutton'),
(61221,0,0,16915622,'','',0,0,'Turtle Karazhan - Brood Queen Araxxna'),
(61222,0,0,16915622,'','',0,0,'Turtle Karazhan - Lord Blackwald II'),
(61223,0,0,16915622,'','',0,0,'Turtle Karazhan - Clawlord Howlfang'),
(61224,0,0,16915622,'','',0,0,'Turtle Karazhan - Grizikil'),
(61225,0,0,16948390,'','',0,0,'Turtle Karazhan - Moroes'),
(61319,0,0,4,'','',0,0,'Turtle Karazhan - Master Blacksmith Rolfen'),
(61932,0,0,68582916,'','',0,0,'Turtle Karazhan - Vampiric Gloomwing'),
(61933,0,0,68582916,'','',0,0,'Turtle Karazhan - Greater Gloomwing'),
(61934,0,16,85388836,'','',0,0,'Turtle Karazhan - Spectral Worker'),
(61935,0,16,85229092,'','',0,0,'Turtle Karazhan - Duskfang Creeper'),
(61936,0,16,18267300,'','',0,0,'Turtle Karazhan - Shadowclaw Darkbringer'),
(61937,0,16,85249700,'','',0,0,'Turtle Karazhan - Shadowclaw Worgen'),
(61938,0,0,18248736,'','',0,0,'Turtle Karazhan - Shadowclaw Rager'),
(61939,0,0,85360292,'','',0,0,'Turtle Karazhan - Keeper Gnarlmoon'),
(61940,0,0,85360292,'','',0,0,'Turtle Karazhan - Manascale Drake'),
(61942,0,0,85360292,'','',0,0,'Turtle Karazhan - Manascale Dragon Guard'),
(61943,0,0,85355172,'','',0,0,'Turtle Karazhan - Manascale Suppressor'),
(61944,0,0,2093472974,'','',0,0,'Turtle Karazhan - Manascale Mageweaver'),
(61945,0,0,85360292,'','',0,0,'Turtle Karazhan - Manascale Overseer'),
(61946,0,0,85360292,'','',0,0,'Turtle Karazhan - Ley-Watcher Incantagos'),
(61947,0,0,85360164,'','',0,0,'Turtle Karazhan - Arcane Overflow'),
(61948,0,0,85100196,'','',0,0,'Turtle Karazhan - Unstable Arcane Elemental'),
(61949,0,0,18250916,'','',0,0,'Turtle Karazhan - Disrupted Arcane Elemental'),
(61950,0,16,18022052,'','',0,0,'Turtle Karazhan - Arcane Anomaly'),
(61951,0,0,85360292,'','',0,0,'Turtle Karazhan - Anomalus'),
(61954,0,16,2111208614,'','',0,0,'Turtle Karazhan - Lingering Magus'),
(61955,0,0,85360292,'','',0,0,'Turtle Karazhan - Lingering Arcanist'),
(61956,0,0,84311716,'','',0,0,'Turtle Karazhan - Lingering Astrologist'),
(61957,0,0,18250916,'','',0,0,'Turtle Karazhan - Lingering Enchanter'),
(61958,0,0,85360292,'','',0,0,'Turtle Karazhan - Echo of Medivh'),
(62020,0,0,18113696,'','',0,0,'Turtle Karazhan - Outcast Souleater'),
(62025,0,0,10368,'','',0,0,'Turtle Karazhan - Draenei Waterseeker'),
(9995201,0,0,2093472974,'','',0,0,'Turtle Karazhan - Manascale Ley-Seeker');

UPDATE `creature_template` SET `CreatureImmunitiesId`=59957 WHERE `entry`=59957;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59958 WHERE `entry`=59958;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59959 WHERE `entry`=59959;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59960 WHERE `entry`=59960;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59961 WHERE `entry`=59961;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59967,`ManaModifier`=19.84714 WHERE `entry`=59967;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59968,`ManaModifier`=222.5628 WHERE `entry`=59968;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59969,`ManaModifier`=8.184542 WHERE `entry`=59969;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59970,`ManaModifier`=21.45439 WHERE `entry`=59970;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59971,`ManaModifier`=148.5641 WHERE `entry`=59971;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59972,`ManaModifier`=15.72805 WHERE `entry`=59972;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59973 WHERE `entry`=59973;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59974 WHERE `entry`=59974;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59975 WHERE `entry`=59975;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59976 WHERE `entry`=59976;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59977,`ManaModifier`=1.28127 WHERE `entry`=59977;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59978,`ManaModifier`=3.071456 WHERE `entry`=59978;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59979 WHERE `entry`=59979;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59980,`ManaModifier`=14.95102 WHERE `entry`=59980;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59981,`ManaModifier`=685.3469 WHERE `entry`=59981;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59982 WHERE `entry`=59982;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59983 WHERE `entry`=59983;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59984 WHERE `entry`=59984;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59985 WHERE `entry`=59985;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59986 WHERE `entry`=59986;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59987 WHERE `entry`=59987;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59989,`ManaModifier`=53.51226 WHERE `entry`=59989;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59991 WHERE `entry`=59991;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59994,`ManaModifier`=1.908206 WHERE `entry`=59994;
UPDATE `creature_template` SET `CreatureImmunitiesId`=59995 WHERE `entry`=59995;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61191 WHERE `entry`=61191;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61192,`ManaModifier`=2.258372 WHERE `entry`=61192;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61193 WHERE `entry`=61193;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61194 WHERE `entry`=61194;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61195,`ManaModifier`=2.411303 WHERE `entry`=61195;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61196,`ManaModifier`=2.369067 WHERE `entry`=61196;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61197,`ManaModifier`=2.332864 WHERE `entry`=61197;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61198 WHERE `entry`=61198;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61199,`ManaModifier`=3.514213 WHERE `entry`=61199;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61200 WHERE `entry`=61200;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61201 WHERE `entry`=61201;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61202 WHERE `entry`=61202;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61203,`ManaModifier`=3.127921 WHERE `entry`=61203;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61204,`ManaModifier`=4.592557 WHERE `entry`=61204;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61205 WHERE `entry`=61205;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61206 WHERE `entry`=61206;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61207 WHERE `entry`=61207;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61208 WHERE `entry`=61208;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61209 WHERE `entry`=61209;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61210 WHERE `entry`=61210;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61211 WHERE `entry`=61211;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61221,`ManaModifier`=34.73263 WHERE `entry`=61221;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61222,`ManaModifier`=34.73263 WHERE `entry`=61222;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61223 WHERE `entry`=61223;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61224,`ManaModifier`=39.05019 WHERE `entry`=61224;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61225,`ManaModifier`=31.03836 WHERE `entry`=61225;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61319 WHERE `entry`=61319;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61932 WHERE `entry`=61932;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61933 WHERE `entry`=61933;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61934 WHERE `entry`=61934;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61935 WHERE `entry`=61935;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61936,`ManaModifier`=73.28225 WHERE `entry`=61936;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61937 WHERE `entry`=61937;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61938 WHERE `entry`=61938;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61939 WHERE `entry`=61939;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61940 WHERE `entry`=61940;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61942 WHERE `entry`=61942;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61943,`ManaModifier`=36.23345 WHERE `entry`=61943;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61944,`ManaModifier`=34.26772 WHERE `entry`=61944;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61945,`ManaModifier`=33.60019 WHERE `entry`=61945;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61946,`ManaModifier`=1108.058 WHERE `entry`=61946;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61947 WHERE `entry`=61947;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61948 WHERE `entry`=61948;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61949 WHERE `entry`=61949;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61950 WHERE `entry`=61950;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61951 WHERE `entry`=61951;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61954,`ManaModifier`=9.801336 WHERE `entry`=61954;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61955,`ManaModifier`=19.20113 WHERE `entry`=61955;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61956,`ManaModifier`=41.32424 WHERE `entry`=61956;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61957,`ManaModifier`=9.801336 WHERE `entry`=61957;
UPDATE `creature_template` SET `CreatureImmunitiesId`=61958,`ManaModifier`=340.4704 WHERE `entry`=61958;
UPDATE `creature_template` SET `CreatureImmunitiesId`=62020 WHERE `entry`=62020;
UPDATE `creature_template` SET `ManaModifier`=7.782868 WHERE `entry`=62022;
UPDATE `creature_template` SET `CreatureImmunitiesId`=62025,`ManaModifier`=20.98405 WHERE `entry`=62025;
UPDATE `creature_template` SET `ManaModifier`=3.068207 WHERE `entry`=62027;
UPDATE `creature_template` SET `CreatureImmunitiesId`=9995201,`ManaModifier`=53.51226 WHERE `entry`=9995201;

UPDATE `instance_template` SET `script`='instance_turtle_lower_karazhan_exact' WHERE `map`=832;

DELETE FROM `spell_script_names` WHERE `ScriptName` LIKE 'spell\_kit01\_%';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(664722,'spell_kit01_arcane_bomb'),
(664723,'spell_kit01_arcane_overload'),
(664870,'spell_kit01_arcane_ring_fallback'),
(664871,'spell_kit01_arcane_ring_fallback'),
(664872,'spell_kit01_arcane_ring_fallback'),
(664873,'spell_kit01_arcane_ring_fallback'),
(664874,'spell_kit01_arcane_ring_fallback'),
(664875,'spell_kit01_arcane_ring_fallback'),
(664876,'spell_kit01_arcane_ring_fallback'),
(664877,'spell_kit01_arcane_ring_fallback'),
(664878,'spell_kit01_arcane_ring_fallback'),
(664879,'spell_kit01_arcane_ring_fallback'),
(664880,'spell_kit01_arcane_ring_fallback'),
(664881,'spell_kit01_arcane_ring_fallback'),
(664882,'spell_kit01_arcane_ring_fallback'),
(664883,'spell_kit01_arcane_ring_fallback'),
(664884,'spell_kit01_arcane_ring_fallback'),
(664885,'spell_kit01_arcane_ring_fallback'),
(664886,'spell_kit01_arcane_ring_fallback'),
(664887,'spell_kit01_arcane_ring_fallback'),
(664888,'spell_kit01_arcane_ring_fallback'),
(664889,'spell_kit01_arcane_ring_fallback'),
(664787,'spell_kit01_sanv_damage'),
(664789,'spell_kit01_sanv_damage'),
(664752,'spell_kit01_kruul_mark'),
(664707,'spell_kit01_blood_siphon');

-- Blood Siphon etourdit aussi les joueurs Red Moon, comme sur Turtle (sans drain : script).
UPDATE `spell_dbc` SET `AttributesEx2`=67108868 WHERE `ID`=664707;
