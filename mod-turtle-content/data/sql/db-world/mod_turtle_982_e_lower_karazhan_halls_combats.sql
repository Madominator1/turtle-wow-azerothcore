-- mod-turtle-content : combats de la Lower Karazhan Halls
SET NAMES utf8mb4;
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (61191,61192,61193,61194,61195,61196,61197,61198,61199,61200,61201,61202,61203,61204,61205,61206,61207,61208,61209,61210,61211,61220,61221,61222,61223,61224,61225,9995203);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param6`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(61221,0,0,0,4,0,100,0,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Araxxna engage'),
(61221,0,1,0,0,0,100,0,9000,11000,9000,12000,0,0,11,665206,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Brood Venom Volley'),
(61221,0,2,0,0,0,100,0,11000,11000,12000,15000,0,0,11,665200,0,0,0,0,0,5,5,1,0,0,0,0,0,0,'Lower Karazhan Halls - Leeching Bite'),
(61221,0,3,4,0,0,100,0,30000,30000,28000,34000,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - pond 2 oeufs'),
(61221,0,4,0,61,0,100,0,0,0,0,0,0,0,12,9995203,6,2000,0,0,0,202,15,2,1,0,0,0,0,0,'Lower Karazhan Halls - 2 Skitterweb Egg'),
(61221,0,5,0,38,0,100,0,1,1,0,0,0,0,12,61206,6,5000,0,0,0,7,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - un oeuf eclot'),
(61221,0,6,0,38,0,100,0,1,2,0,0,0,0,12,61207,6,5000,0,0,0,7,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - un oeuf eclot'),
(61221,0,7,0,38,0,100,0,1,3,0,0,0,0,12,61209,6,5000,0,0,0,7,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - un oeuf eclot'),
(61221,0,8,0,7,0,100,0,0,0,0,0,0,0,41,0,0,0,0,0,0,204,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - renvoie oeufs et araignees'),
(61221,0,9,10,6,0,100,0,0,0,0,0,0,0,1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - mort'),
(61221,0,10,0,61,0,100,0,0,0,0,0,0,0,45,2,1,0,0,0,0,204,9995203,0,0,0,0,0,0,0,'Lower Karazhan Halls - les oeufs restants eclosent seuls'),
(9995203,0,0,1,54,0,100,0,0,0,0,0,0,0,8,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - oeuf immobile'),
(9995203,0,1,2,61,0,100,0,0,0,0,0,0,0,20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - oeuf immobile'),
(9995203,0,2,3,61,0,100,0,0,0,0,0,0,0,103,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - oeuf immobile'),
(9995203,0,3,0,61,0,100,0,0,0,0,0,0,0,22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - oeuf'),
(9995203,0,4,0,38,0,100,0,2,1,0,0,0,0,22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - la reine est morte'),
(9995203,0,5,0,60,1,100,1,20000,20000,0,0,0,0,125,999520300,999520302,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - 20 s : eclosion'),
(9995203,0,6,0,60,2,100,1,20000,20000,0,0,0,0,125,999520303,999520305,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - 20 s : eclosion'),
(9995203,0,7,8,59,0,100,0,999520300,0,0,0,0,0,45,1,1,0,0,0,0,23,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - araignee 61206'),
(9995203,0,8,0,61,0,100,0,0,0,0,0,0,0,37,100,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - oeuf ouvert'),
(9995203,0,9,10,59,0,100,0,999520303,0,0,0,0,0,12,61206,6,5000,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - araignee 61206'),
(9995203,0,10,0,61,0,100,0,0,0,0,0,0,0,37,100,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - oeuf ouvert'),
(9995203,0,11,12,59,0,100,0,999520301,0,0,0,0,0,45,1,2,0,0,0,0,23,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - araignee 61207'),
(9995203,0,12,0,61,0,100,0,0,0,0,0,0,0,37,100,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - oeuf ouvert'),
(9995203,0,13,14,59,0,100,0,999520304,0,0,0,0,0,12,61207,6,5000,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - araignee 61207'),
(9995203,0,14,0,61,0,100,0,0,0,0,0,0,0,37,100,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - oeuf ouvert'),
(9995203,0,15,16,59,0,100,0,999520302,0,0,0,0,0,45,1,3,0,0,0,0,23,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - araignee 61209'),
(9995203,0,16,0,61,0,100,0,0,0,0,0,0,0,37,100,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - oeuf ouvert'),
(9995203,0,17,18,59,0,100,0,999520305,0,0,0,0,0,12,61209,6,5000,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - araignee 61209'),
(9995203,0,18,0,61,0,100,0,0,0,0,0,0,0,37,100,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - oeuf ouvert'),
(61206,0,0,0,54,0,100,0,0,0,0,0,0,0,38,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - ajoute au combat'),
(61207,0,0,0,54,0,100,0,0,0,0,0,0,0,38,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - ajoute au combat'),
(61209,0,0,0,54,0,100,0,0,0,0,0,0,0,38,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - ajoute au combat'),
(61192,0,0,0,54,0,100,0,0,0,0,0,0,0,38,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - ajoute au combat'),
(61193,0,0,0,54,0,100,0,0,0,0,0,0,0,38,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - ajoute au combat'),
(61194,0,0,0,54,0,100,0,0,0,0,0,0,0,38,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - ajoute au combat'),
(61211,0,0,0,54,0,100,0,0,0,0,0,0,0,38,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - ajoute au combat'),
(61222,0,0,1,37,0,100,0,0,0,0,0,0,0,47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - cache'),
(61222,0,1,2,61,0,100,0,0,0,0,0,0,0,18,33554434,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - cache'),
(61222,0,2,0,61,0,100,0,0,0,0,0,0,0,8,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - cache'),
(61222,0,3,4,60,0,100,257,8000,8000,1000,1000,0,0,47,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - le champion est mort : Blackwald arrive'),
(61222,0,4,5,61,0,100,0,0,0,0,0,0,0,19,33554434,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - arrive'),
(61222,0,5,6,61,0,100,0,0,0,0,0,0,0,8,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - arrive'),
(61222,0,6,0,61,0,100,0,0,0,0,0,0,0,1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - arrive'),
(61222,0,7,0,4,0,100,0,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Blackwald engage'),
(61222,0,8,0,0,0,100,0,6000,11000,6000,12000,0,0,11,665208,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Reaver Storm'),
(61222,0,9,10,0,0,100,0,20000,20000,22000,22000,0,0,11,665213,0,0,0,0,0,5,35,1,0,0,0,0,0,0,'Lower Karazhan Halls - Blackwalds Boon'),
(61222,0,10,0,61,0,100,0,0,0,0,0,0,0,11,665214,2,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Blackwald s Blessing'),
(61222,0,11,0,0,0,100,0,27000,40000,26000,42000,0,0,11,665215,0,0,0,0,0,5,45,1,0,0,0,0,0,0,'Lower Karazhan Halls - Empowered Soul'),
(61222,0,12,13,0,0,100,0,31000,31000,44000,51000,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - appelle de l aide'),
(61222,0,13,0,61,0,100,0,0,0,0,0,0,0,125,6122200,6122203,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - un worgen au hasard'),
(61222,0,14,0,59,0,100,0,6122200,0,0,0,0,0,12,61192,6,5000,0,0,0,202,15,1,1,0,0,0,0,0,'Lower Karazhan Halls - renfort 61192'),
(61222,0,15,0,59,0,100,0,6122201,0,0,0,0,0,12,61193,6,5000,0,0,0,202,15,1,1,0,0,0,0,0,'Lower Karazhan Halls - renfort 61193'),
(61222,0,16,0,59,0,100,0,6122202,0,0,0,0,0,12,61194,6,5000,0,0,0,202,15,1,1,0,0,0,0,0,'Lower Karazhan Halls - renfort 61194'),
(61222,0,17,0,59,0,100,0,6122203,0,0,0,0,0,12,61211,6,5000,0,0,0,202,15,1,1,0,0,0,0,0,'Lower Karazhan Halls - renfort 61211'),
(61222,0,18,0,7,0,100,0,0,0,0,0,0,0,41,0,0,0,0,0,0,204,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - renvoie ses renforts'),
(61222,0,19,0,6,0,100,0,0,0,0,0,0,0,1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - mort'),
(61204,0,0,1,25,0,100,0,0,0,0,0,0,0,41,0,0,0,0,0,0,204,61203,0,0,0,0,0,0,0,'Lower Karazhan Halls - apprentis refaits'),
(61204,0,1,2,61,0,100,0,0,0,0,0,0,0,12,61203,7,60000,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - apprenti 1'),
(61204,0,2,3,61,0,100,0,0,0,0,0,0,0,45,1,1,0,0,0,0,204,61203,0,0,0,0,0,0,0,'Lower Karazhan Halls - place de l apprenti 1'),
(61204,0,3,4,61,0,100,0,0,0,0,0,0,0,12,61203,7,60000,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - apprenti 2'),
(61204,0,4,0,61,0,100,0,0,0,0,0,0,0,45,1,2,0,0,0,0,204,61203,0,0,0,0,0,0,0,'Lower Karazhan Halls - place de l apprenti 2'),
(61204,0,5,0,0,0,100,0,3000,5000,7000,7000,0,0,11,665208,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Reaver Storm'),
(61204,0,6,0,0,0,100,0,15000,20000,20000,24000,0,0,11,665209,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Scream of the Dark Rider'),
(61204,0,7,0,0,0,100,0,8000,12000,11000,14000,0,0,11,26211,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Hamstring'),
(61203,0,0,0,54,0,100,0,0,0,0,0,0,0,22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - apprenti'),
(61203,0,1,2,38,1,100,0,1,1,0,0,0,0,29,1,90,0,0,0,0,23,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - suit le champion'),
(61203,0,2,0,61,0,100,0,0,0,0,0,0,0,22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - place prise'),
(61203,0,3,4,38,1,100,0,1,2,0,0,0,0,29,1,270,0,0,0,0,23,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - suit le champion'),
(61203,0,4,0,61,0,100,0,0,0,0,0,0,0,22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - place prise'),
(61203,0,5,0,0,0,100,0,7000,14000,7000,14000,0,0,11,665207,0,0,0,0,0,23,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Soul Exchange'),
(61223,0,0,0,4,0,100,0,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Howlfang engage'),
(61223,0,1,0,2,0,100,1,0,50,0,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - 50 %'),
(61223,0,2,0,2,0,100,1,0,30,0,0,0,0,11,665222,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - 30 % : Bloodfrenzy'),
(61223,0,3,0,0,0,100,0,2000,2000,1000,1000,0,0,11,665223,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Terrifying Presence'),
(61223,0,4,0,0,0,100,0,8000,10000,8000,11000,0,0,11,665216,0,0,0,0,0,5,5,1,0,0,0,0,0,0,'Lower Karazhan Halls - Slavering Bite'),
(61223,0,5,0,0,0,100,0,50000,50000,48000,48000,0,0,11,665224,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Shadowbane Curse'),
(61223,0,6,0,6,0,100,0,0,0,0,0,0,0,1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - mort'),
(61224,0,0,1,4,0,100,0,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Grizikil engage'),
(61224,0,1,2,61,0,100,0,0,0,0,0,0,0,38,0,0,0,0,0,0,9,61195,0,190,1,0,0,0,0,'Lower Karazhan Halls - tous les Grellkin a 190 m attaquent'),
(61224,0,2,3,61,0,100,0,0,0,0,0,0,0,38,0,0,0,0,0,0,9,61196,0,190,1,0,0,0,0,'Lower Karazhan Halls - tous les Grellkin a 190 m attaquent'),
(61224,0,3,0,61,0,100,0,0,0,0,0,0,0,38,0,0,0,0,0,0,9,61197,0,190,1,0,0,0,0,'Lower Karazhan Halls - tous les Grellkin a 190 m attaquent'),
(61224,0,4,0,2,0,100,1,0,50,0,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - 50 %'),
(61224,0,5,0,0,0,100,0,2000,2000,4000,6000,0,0,11,665232,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Grellkin Fireball'),
(61224,0,6,0,0,0,100,0,15000,15000,11000,14000,0,0,11,665231,0,0,0,0,0,5,30,1,0,0,0,0,0,0,'Lower Karazhan Halls - Grellkin Rain of Fire'),
(61224,0,7,0,0,0,100,0,30000,30000,25000,34000,0,0,11,665229,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Flamewave'),
(61224,0,8,0,6,0,100,0,0,0,0,0,0,0,1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - mort'),
(61225,0,0,1,25,0,100,0,0,0,0,0,0,0,2,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - amical'),
(61225,0,1,0,61,0,100,0,0,0,0,0,0,0,82,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - on peut lui parler'),
(61225,0,2,3,62,0,100,0,92100300,0,0,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - defi'),
(61225,0,3,4,61,0,100,0,0,0,0,0,0,0,83,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - defi'),
(61225,0,4,5,61,0,100,0,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - defi'),
(61225,0,5,6,61,0,100,0,0,0,0,0,0,0,2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - hostile'),
(61225,0,6,7,61,0,100,0,0,0,0,0,0,0,38,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - combat'),
(61225,0,7,0,61,0,100,0,0,0,0,0,0,0,216,60418,1,1,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - son theme'),
(61225,0,8,0,4,0,100,0,0,0,0,0,0,0,22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - phase 1'),
(61225,0,9,10,0,0,100,0,20000,26000,20000,26000,0,0,11,665233,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Glittering Dust'),
(61225,0,10,0,61,0,100,0,0,0,0,0,0,0,13,0,100,0,0,0,0,2,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - oublie sa cible'),
(61225,0,11,0,0,0,100,0,15000,18000,15000,18000,0,0,11,665234,0,0,0,0,0,5,30,1,0,0,0,0,0,0,'Lower Karazhan Halls - Smoke Bomb'),
(61225,0,12,13,0,1,100,0,7000,13000,7000,13000,0,0,64,1,0,0,0,0,0,5,5,1,0,0,0,0,0,0,'Lower Karazhan Halls - choisit une cible au corps a corps'),
(61225,0,13,14,61,0,100,0,0,0,0,0,0,0,11,665235,0,0,0,0,0,12,1,0,0,0,0,0,0,0,'Lower Karazhan Halls - Shuffle Kick'),
(61225,0,14,0,61,0,100,0,0,0,0,0,0,0,11,665236,2,0,0,0,0,12,1,0,0,0,0,0,0,0,'Lower Karazhan Halls - Agonizing Concussion'),
(61225,0,15,16,0,2,100,0,1000,13000,9000,15000,0,0,64,1,0,0,0,0,0,5,5,1,0,0,0,0,0,0,'Lower Karazhan Halls - choisit une cible au corps a corps'),
(61225,0,16,17,61,0,100,0,0,0,0,0,0,0,11,665235,0,0,0,0,0,12,1,0,0,0,0,0,0,0,'Lower Karazhan Halls - Shuffle Kick'),
(61225,0,17,0,61,0,100,0,0,0,0,0,0,0,11,665236,2,0,0,0,0,12,1,0,0,0,0,0,0,0,'Lower Karazhan Halls - Agonizing Concussion'),
(61225,0,18,19,2,1,100,0,0,50,0,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - 50 %'),
(61225,0,19,0,61,0,100,0,0,0,0,0,0,0,22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - phase 2'),
(61225,0,20,0,0,2,100,0,10000,16000,8000,15000,0,0,11,665237,0,0,0,0,0,5,30,1,0,0,0,0,0,0,'Lower Karazhan Halls - Shadow Blast'),
(61225,0,21,0,0,2,100,0,35000,48000,43000,49000,0,0,11,665238,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Moroes Curse'),
(61225,0,22,0,0,2,100,0,25000,25000,33000,45000,0,0,11,27564,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Reflection'),
(61225,0,23,0,6,0,100,0,0,0,0,0,0,0,1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - mort'),
(61211,0,1,0,0,0,100,0,12000,15000,12000,15000,0,0,11,665216,0,0,0,0,0,5,5,1,0,0,0,0,0,0,'Lower Karazhan Halls - Slavering Bite'),
(61211,0,2,0,0,0,100,0,15000,25000,15000,25000,0,0,11,665217,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Devouring Hunger'),
(61210,0,0,0,0,0,100,0,15000,30000,15000,30000,0,0,11,20623,0,0,0,0,0,5,30,1,0,0,0,0,0,0,'Lower Karazhan Halls - Fire Blast'),
(61191,0,0,0,25,0,100,0,0,0,0,0,0,0,11,665218,34,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Alpha Presence'),
(61191,0,1,0,0,0,100,0,14000,20000,14000,20000,0,0,11,665219,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Shadowbane Roar'),
(61192,0,1,0,0,0,100,0,8000,8000,8000,8000,0,0,11,665220,0,0,0,0,0,5,30,1,0,0,0,0,0,0,'Lower Karazhan Halls - Darkbolt'),
(61194,0,1,0,2,0,100,1,0,30,0,0,0,0,11,665222,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - 30 % : Bloodfrenzy'),
(61194,0,2,0,0,0,100,0,11000,14000,11000,14000,0,0,11,665221,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Claw Flurry'),
(61202,0,0,0,4,0,100,0,0,0,0,0,0,0,67,1,6000,9000,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Spectral Armor'),
(61202,0,1,0,59,0,100,0,1,0,0,0,0,0,22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Spectral Armor'),
(61202,0,2,0,16,1,100,0,665210,20,6000,9000,1,0,11,665210,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Spectral Armor'),
(61196,0,0,0,4,0,100,0,0,0,0,0,0,0,67,1,1000,2000,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Grellkin Earthshield'),
(61196,0,1,0,59,0,100,0,1,0,0,0,0,0,22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Grellkin Earthshield'),
(61196,0,2,0,16,1,100,0,665225,50,12000,17000,1,0,11,665225,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Grellkin Earthshield'),
(61200,0,0,0,0,0,100,0,5000,5000,5000,5000,0,0,11,665400,2,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Shield Block'),
(61200,0,1,0,0,0,100,0,14000,20000,14000,20000,0,0,11,12493,2,0,0,0,0,5,30,1,0,0,0,0,0,0,'Lower Karazhan Halls - Curse of Weakness'),
(61201,0,0,0,0,0,100,0,14000,18000,14000,18000,0,0,11,665211,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Call Spectral Steed'),
(61201,0,1,0,8,0,100,0,665211,0,0,0,0,0,12,61220,2,60000,0,0,0,1,0,0,0,0,3,0,0,0,'Lower Karazhan Halls - Spectral Steed'),
(61201,0,2,0,7,0,100,0,0,0,0,0,0,0,41,0,0,0,0,0,0,204,61220,0,0,0,0,0,0,0,'Lower Karazhan Halls - renvoie la monture'),
(61220,0,0,0,54,0,100,0,0,0,0,0,0,0,38,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - ajoute au combat'),
(61198,0,0,0,0,0,100,0,10000,12000,10000,12000,0,0,11,665212,0,0,0,0,0,5,20,1,0,0,0,0,0,0,'Lower Karazhan Halls - Shattercage Impale'),
(61199,0,0,0,0,0,100,0,8000,12000,8000,12000,0,0,11,25679,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Arcane Explosion'),
(61206,0,1,0,0,0,100,0,2000,5000,15000,15000,0,0,11,665200,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Leeching Bite'),
(61207,0,1,0,0,0,100,0,1000,1000,5000,7000,0,0,11,665201,0,0,0,0,0,5,35,1,0,0,0,0,0,0,'Lower Karazhan Halls - Darkfang Venom'),
(61207,0,2,0,0,0,100,0,5000,5000,12000,14000,0,0,11,665202,0,0,0,0,0,5,10,1,0,0,0,0,0,0,'Lower Karazhan Halls - Venom Influx'),
(61208,0,0,0,0,0,100,0,14000,18000,23000,26000,0,0,11,665206,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Brood Venom Volley'),
(61208,0,1,0,0,0,100,0,2000,2000,6000,8000,0,0,11,665239,0,0,0,0,0,5,30,1,0,0,0,0,0,0,'Lower Karazhan Halls - Corrosive Bolt'),
(61209,0,1,0,0,0,100,1,15000,22000,0,0,0,0,11,665203,0,0,0,0,0,28,40,1,0,0,0,0,0,0,'Lower Karazhan Halls - Skitter Leap'),
(61205,0,0,0,0,0,100,1,25000,35000,0,0,0,0,11,665204,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - The Servant s Curse'),
(61205,0,1,0,0,0,100,0,7000,12000,11000,11000,0,0,11,665205,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Phantom Scream'),
(61193,0,1,0,0,0,100,0,1000,1000,7000,13000,0,0,11,18106,0,0,0,0,0,5,5,1,0,0,0,0,0,0,'Lower Karazhan Halls - Rend'),
(61195,0,0,0,0,0,100,0,6000,9000,8000,11000,0,0,11,17682,0,0,0,0,0,5,30,1,1,0,0,0,0,0,'Lower Karazhan Halls - Drain Mana'),
(61195,0,1,0,0,0,100,0,2000,4000,5000,7000,0,0,11,665220,0,0,0,0,0,5,30,1,0,0,0,0,0,0,'Lower Karazhan Halls - Darkbolt'),
(61196,0,3,0,0,0,100,0,3000,5000,5000,7000,0,0,11,23115,0,0,0,0,0,5,20,1,0,0,0,0,0,0,'Lower Karazhan Halls - Frost Shock'),
(61196,0,4,0,0,0,100,0,25000,25000,28000,36000,0,0,11,665226,0,0,0,0,0,5,30,1,0,0,0,0,0,0,'Lower Karazhan Halls - Lightning Storm'),
(61197,0,0,0,74,0,100,0,9000,11000,9000,11000,70,50,11,665228,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Grellkin Heal'),
(61197,0,1,0,0,0,100,0,1000,3000,8000,14000,0,0,11,665227,0,0,0,0,0,5,30,1,0,0,0,0,0,0,'Lower Karazhan Halls - Grellfire'),
(61197,0,2,0,2,0,100,1,0,50,0,0,0,0,11,13874,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - 50 % : Divine Shield');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceId`=0 AND `SourceEntry` IN (61191,61192,61193,61194,61195,61196,61197,61198,61199,61200,61201,61202,61203,61204,61205,61206,61207,61208,61209,61210,61211,61220,61221,61222,61223,61224,61225,9995203);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,4,61222,0,0,29,1,61204,250,0,1,0,0,'','Lower Karazhan Halls - le champion est mort : Blackwald arrive');
DELETE FROM `creature_text` WHERE `CreatureID` IN (61221,61222,61223,61224,61225);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(61221,0,0,'What goes there, new prey to be entangled?',14,0,100,0,0,60421,0,2,'Lower Karazhan Halls'),
(61221,1,0,'My minions shall consume you!',14,0,100,0,0,60420,0,2,'Lower Karazhan Halls'),
(61221,2,0,'My Brood... Destroyed.',14,0,100,0,0,60419,0,2,'Lower Karazhan Halls'),
(61222,0,0,'You dare disturb the Dark Rider Lord?',14,0,100,0,0,60412,0,2,'Lower Karazhan Halls'),
(61222,1,0,'I call upon the Scythe of Elune, grant me your power!',14,0,100,0,0,60413,0,2,'Lower Karazhan Halls'),
(61222,2,0,'Master, this was not fortold, this was not supposed to be my fate...',14,0,100,0,0,60414,0,2,'Lower Karazhan Halls'),
(61222,3,0,'I sense a disturbance here, who dares intrude?!',14,0,100,0,0,0,0,2,'Lower Karazhan Halls'),
(61223,0,0,'So it was you I smelled! Such a foul taint.',14,0,100,0,0,60415,0,2,'Lower Karazhan Halls'),
(61223,1,0,'My pack shall tear you apart, bone by bone!',14,0,100,0,0,60416,0,2,'Lower Karazhan Halls'),
(61223,2,0,'You vile, disgusting creatures, how could I lose to you?',14,0,100,0,0,60417,0,2,'Lower Karazhan Halls'),
(61224,0,0,'Whats this? You''re here for the orb?! ITS MINE, Grellkin, get them!',14,0,100,0,0,60409,0,2,'Lower Karazhan Halls'),
(61224,1,0,'You-you-you no defeat me, I am strong!',14,0,100,0,0,60410,0,2,'Lower Karazhan Halls'),
(61224,2,0,'Orb is mine, no take orb...',14,0,100,0,0,60411,0,2,'Lower Karazhan Halls'),
(61225,0,0,'New guests? It has been a while since we have had those. I assume your arrival has taken -some- effort even if you were uninvited!',14,0,100,0,0,60402,0,2,'Lower Karazhan Halls'),
(61225,1,0,'Most impressive, it would appear your skills do match your bravery.',14,0,100,0,0,60403,0,2,'Lower Karazhan Halls'),
(61225,2,0,'Medivh, I have failed you...',14,0,100,0,0,60408,0,2,'Lower Karazhan Halls');
DELETE FROM `creature_template` WHERE `entry`=9995203;
INSERT INTO `creature_template` (`entry`,`difficulty_entry_1`,`difficulty_entry_2`,`difficulty_entry_3`,`KillCredit1`,`KillCredit2`,`name`,`subname`,`IconName`,`gossip_menu_id`,`minlevel`,`maxlevel`,`exp`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`speed_swim`,`speed_flight`,`detection_range`,`rank`,`dmgschool`,`DamageModifier`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`dynamicflags`,`family`,`type`,`type_flags`,`lootid`,`pickpocketloot`,`skinloot`,`PetSpellDataId`,`VehicleId`,`mingold`,`maxgold`,`AIName`,`MovementType`,`HoverHeight`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`ExperienceModifier`,`RacialLeader`,`movementId`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`VerifiedBuild`) SELECT 9995203,`difficulty_entry_1`,`difficulty_entry_2`,`difficulty_entry_3`,`KillCredit1`,`KillCredit2`,`name`,`subname`,`IconName`,`gossip_menu_id`,`minlevel`,`maxlevel`,`exp`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`speed_swim`,`speed_flight`,`detection_range`,`rank`,`dmgschool`,`DamageModifier`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`dynamicflags`,`family`,`type`,`type_flags`,`lootid`,`pickpocketloot`,`skinloot`,`PetSpellDataId`,`VehicleId`,`mingold`,`maxgold`,`AIName`,`MovementType`,`HoverHeight`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`ExperienceModifier`,`RacialLeader`,`movementId`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`VerifiedBuild` FROM `creature_template` WHERE `entry`=61206;
DELETE FROM `creature_template_model` WHERE `CreatureID`=9995203;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) SELECT 9995203,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild` FROM `creature_template_model` WHERE `CreatureID`=61206;
DELETE FROM `creature_template_movement` WHERE `CreatureId`=9995203;
INSERT INTO `creature_template_movement` (`CreatureId`,`Ground`,`Swim`,`Flight`,`Rooted`,`Chase`,`Random`,`InteractionPauseTimer`) SELECT 9995203,`Ground`,`Swim`,`Flight`,`Rooted`,`Chase`,`Random`,`InteractionPauseTimer` FROM `creature_template_movement` WHERE `CreatureId`=61206;
UPDATE `creature_template` SET `name`='Skitterweb Egg',`minlevel`=63,`maxlevel`=63,`rank`=0,`faction`=7,`lootid`=0,`skinloot`=0,`mingold`=0,`maxgold`=0,`speed_walk`=1,`HealthModifier`=2.5830,`ArmorModifier`=1,`DamageModifier`=1 WHERE `entry`=9995203;
UPDATE `creature_template_model` SET `CreatureDisplayID`=15512,`DisplayScale`=0.5000 WHERE `CreatureID`=9995203;
UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='' WHERE `entry` IN (61191,61192,61193,61194,61195,61196,61197,61198,61199,61200,61201,61202,61203,61204,61205,61206,61207,61208,61209,61210,61211,61220,61221,61222,61223,61224,61225,9995203);
UPDATE `creature_template` SET `flags_extra`=`flags_extra`|1 WHERE `entry` IN (61221,61222,61223,61224,61225);
UPDATE `creature_template_model` SET `DisplayScale`=0.1667 WHERE `CreatureID`=40026 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=2.4000 WHERE `CreatureID`=61191 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.1538 WHERE `CreatureID`=61192 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.3043 WHERE `CreatureID`=61193 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.9000 WHERE `CreatureID`=61194 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=2.6000 WHERE `CreatureID`=61195 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0435 WHERE `CreatureID`=61196 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=2.2000 WHERE `CreatureID`=61197 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.3043 WHERE `CreatureID`=61198 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.3333 WHERE `CreatureID`=61199 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=61200 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=61201 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=61202 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.1000 WHERE `CreatureID`=61203 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=0.8667 WHERE `CreatureID`=61204 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=61205 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.8571 WHERE `CreatureID`=61206 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=2.5455 WHERE `CreatureID`=61207 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=0.9500 WHERE `CreatureID`=61208 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=0.6923 WHERE `CreatureID`=61209 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=61210 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.4783 WHERE `CreatureID`=61211 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=61220 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=2.5000 WHERE `CreatureID`=61221 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.5000 WHERE `CreatureID`=61222 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=2.7000 WHERE `CreatureID`=61223 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=2.6087 WHERE `CreatureID`=61224 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.2000 WHERE `CreatureID`=61225 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=61254 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=61255 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=61256 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=61319 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=61320 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=61321 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=61322 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=61323 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=61324 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=61324 AND `Idx`=1;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=61328 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=61571 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=93210 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=93210 AND `Idx`=1;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=93210 AND `Idx`=2;
DELETE FROM `creature` WHERE `guid`=10019001;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnMask`,`phaseMask`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`dynamicflags`,`ScriptName`,`VerifiedBuild`,`Comment`) VALUES
(10019001,61222,832,0,0,1,1,1,-11088.2,-1995.74,76.1774,1.72157,604800,0,0,1,0,0,0,0,0,'',0,'Lower Karazhan Halls - Lord Blackwald II, cache jusqu a la mort du Dark Rider Champion');
UPDATE `creature` SET `spawntimesecs`=604800 WHERE `map`=832 AND `id`=61225;
DELETE FROM `creature_equip_template` WHERE `CreatureID`=61222;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`ItemID2`,`ItemID3`,`VerifiedBuild`) VALUES
(61222,1,61247,0,0,0);
DELETE FROM `creature_template_addon` WHERE `entry` IN (61193,61207);
INSERT INTO `creature_template_addon` (`entry`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`visibilityDistanceType`,`auras`) VALUES
(61193,0,0,0,1,0,0,'665240'),
(61207,0,0,0,1,0,0,'665240');
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=60608;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=60631;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=60644;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=60658;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=60709;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=60856;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=60912;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=60913;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=60914;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=60915;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=60916;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=60917;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=60953;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=60984;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=60985;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=60986;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61019;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61066;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61067;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61068;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61094;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61241;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61258;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61329;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61545;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61546;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61547;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61567;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61568;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61594;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61595;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61601;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61610;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61847;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61886;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61934;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61954;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61955;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61956;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61957;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61958;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61969;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61970;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61984;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61988;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61992;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61996;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61997;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61998;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=61999;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=62000;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=62001;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=62002;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=62003;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=62889;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=62890;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=62891;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=62997;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=63035;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=63156;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=63157;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=63158;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=63159;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=63164;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=63202;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=92108;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=92132;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=92133;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=92165;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=92166;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `entry`=92167;
UPDATE `creature_template_addon` SET `auras`='22650' WHERE `auras`='9617' AND `entry` BETWEEN 61191 AND 61571;
DELETE FROM `npc_text` WHERE `ID` IN (30131,30132,30133,61225,61226);
INSERT INTO `npc_text` (`ID`,`text0_0`,`Probability0`) VALUES
(30131,'Hmm, now that you mention it, I do have something to share.$B$BDuring the festivities some time ago, Medivh paid the guests a visit, on a few occasions actually. Though, one time something seemed off. He was carrying what looked to be a long and dark object, and inspected what looked to be a marble statue in the dining hall. I remember seeing him walk away a few seconds later without the dark object.$B$BIt may be nothing, but it stood out to me for some reason. I suspect he and his magic to be behind such trickery, of course.',1),
(30132,'<This marble statue seems oddly out of place.>',1),
(30133,'<The orb glows with an intensity of dark energy. Fire can be seen tracing along its surface. Any attempt to get close to the orb causes it to fade away, becoming translucent, making material objects pass through it. It would appear powerful magic is present here.>',1),
(61225,'Oh my, new arrivals in Karazhan. Ah, what a pleasure it is to welcome fresh souls here. Fear not, for I shall attend to your needs with all due haste. Alas, at this moment, I find myself preoccupied with the task of preparing the place for arrival of my master.
\nHowever, in the interim, I humbly implore you to seek solace in the company of my fellow hosts.',1),
(61226,'It seems all preparations are in order, I believe its time for a proper introduction.',1);
DELETE FROM `gossip_menu` WHERE `MenuID` BETWEEN 92100300 AND 92100309;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`) VALUES
(92100300,61225),
(92100300,61226),
(92100301,30131),
(92100302,30132),
(92100303,30133);
DELETE FROM `gossip_menu_option` WHERE `MenuID` IN (41392,92100300,92100302);
INSERT INTO `gossip_menu_option` (`MenuID`,`OptionID`,`OptionIcon`,`OptionText`,`OptionBroadcastTextID`,`OptionType`,`OptionNpcFlag`,`ActionMenuID`,`ActionPoiID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`VerifiedBuild`) VALUES
(92100300,0,0,'I am here to challenge you.',0,1,1,0,0,0,0,'',0,0),
(41392,0,0,'Have you seen, or heard anything unusual in Karazhan?',0,1,1,92100301,0,0,0,'',0,0),
(92100302,0,0,'Inspect the Marble Bust closely.',0,1,1,0,0,0,0,'',0,0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` IN (14,15) AND `SourceGroup` IN (41392,92100300,92100302);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(14,92100300,61226,0,0,29,0,61221,450,0,1,0,0,'','Lower Karazhan Halls - Moroes : les 4 autres boss sont morts'),
(14,92100300,61226,0,0,29,0,61222,450,0,1,0,0,'','Lower Karazhan Halls - Moroes : les 4 autres boss sont morts'),
(14,92100300,61226,0,0,29,0,61223,450,0,1,0,0,'','Lower Karazhan Halls - Moroes : les 4 autres boss sont morts'),
(14,92100300,61226,0,0,29,0,61224,450,0,1,0,0,'','Lower Karazhan Halls - Moroes : les 4 autres boss sont morts'),
(15,92100300,0,0,0,29,0,61221,450,0,1,0,0,'','Lower Karazhan Halls - Moroes : les 4 autres boss sont morts'),
(15,92100300,0,0,0,29,0,61222,450,0,1,0,0,'','Lower Karazhan Halls - Moroes : les 4 autres boss sont morts'),
(15,92100300,0,0,0,29,0,61223,450,0,1,0,0,'','Lower Karazhan Halls - Moroes : les 4 autres boss sont morts'),
(15,92100300,0,0,0,29,0,61224,450,0,1,0,0,'','Lower Karazhan Halls - Moroes : les 4 autres boss sont morts'),
(14,92100300,61225,0,0,29,0,61221,450,0,0,0,0,'','Lower Karazhan Halls - Moroes : un boss vit encore'),
(14,92100300,61225,0,1,29,0,61222,450,0,0,0,0,'','Lower Karazhan Halls - Moroes : un boss vit encore'),
(14,92100300,61225,0,2,29,0,61223,450,0,0,0,0,'','Lower Karazhan Halls - Moroes : un boss vit encore'),
(14,92100300,61225,0,3,29,0,61224,450,0,0,0,0,'','Lower Karazhan Halls - Moroes : un boss vit encore'),
(15,41392,0,0,0,8,0,41086,0,0,0,0,0,'','Lower Karazhan Halls - Kyleson : apres Wine for Kyleson'),
(15,92100302,0,0,0,8,0,41086,0,0,0,0,0,'','Lower Karazhan Halls - buste : apres Wine for Kyleson'),
(15,92100302,0,0,0,2,0,61771,1,1,1,0,0,'','Lower Karazhan Halls - buste : une seule Obsidian Rod');
UPDATE `creature_template` SET `gossip_menu_id`=92100300 WHERE `entry`=61225;
UPDATE `gameobject_template` SET `Data3`=92100302,`AIName`='SmartGameObjectAI' WHERE `entry`=2020051;
UPDATE `gameobject_template` SET `Data3`=92100303 WHERE `entry`=2020052;
DELETE FROM `smart_scripts` WHERE `source_type`=1 AND `entryorguid`=2020051;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param6`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2020051,1,0,1,62,0,100,0,92100302,0,0,0,0,0,56,61771,1,0,0,0,0,7,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Strange Marble Bust : Obsidian Rod'),
(2020051,1,1,0,61,0,100,0,0,0,0,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'Lower Karazhan Halls - Strange Marble Bust : Obsidian Rod');
DELETE FROM `gameobject_template` WHERE `entry`=2020041;
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data3`,`Data4`,`Data5`,`Data6`,`Data7`,`Data8`,`Data9`,`Data10`,`Data11`,`Data12`,`Data13`,`Data14`,`Data15`,`Data16`,`Data17`,`Data18`,`Data19`,`Data20`,`Data21`,`Data22`,`Data23`,`AIName`,`ScriptName`,`VerifiedBuild`) VALUES
(2020041,3,10,'Rothlen Chest','','','',1,43,2020041,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',0);
DELETE FROM `gameobject_template_addon` WHERE `entry`=2020041;
INSERT INTO `gameobject_template_addon` (`entry`,`faction`,`flags`) VALUES
(2020041,0,4);
DELETE FROM `gameobject_loot_template` WHERE `Entry`=2020041;
INSERT INTO `gameobject_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(2020041,61664,0,100,1,1,0,1,1,'Rothlen Family Brooch');
DELETE FROM `gameobject` WHERE `guid`=10019001;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnMask`,`phaseMask`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`VerifiedBuild`,`Comment`) VALUES
(10019001,2020041,329,0,0,1,1,3710.21,-3383.27,132.844,2.80145,0,0,0.985572,0.169254,5,100,1,'',0,'Lower Karazhan Halls - Rothlen Chest');
