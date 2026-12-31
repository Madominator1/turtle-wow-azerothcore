-- mod-turtle-professions : rations bags hold meat, fishing bags hold fish. 3.3.5 has no such bags: the server uses two
-- categories it knows (inscription for meat, gems for fish) and the module tells the game client "Meat Bag" and "Fish Bag".
-- Safe to run again.
UPDATE `item_template` SET `subclass`=8,`BagFamily`=16 WHERE `entry` IN (1033370,1033373,1033374,1033379);
UPDATE `item_dbc` SET `SubclassID`=8 WHERE `ID` IN (1033370,1033373,1033374,1033379);
UPDATE `item_template` SET `subclass`=5,`BagFamily`=512 WHERE `entry` IN (1033371,1033377);
UPDATE `item_dbc` SET `SubclassID`=5 WHERE `ID` IN (1033371,1033377);
UPDATE `item_template` SET `BagFamily`=`BagFamily`|16 WHERE `entry` IN (723,729,731,769,1080,1081,2251,2672,2673,2674,2675,2924,3173,3404,3667,3685,3712,3730,3731,4655,5465,5468,5469,5471,5503,5504,6889,7974,12037,12184,12202,12203,12204,12205,12206,12207,12208,12223,20424,21024,1042010);
UPDATE `item_template` SET `BagFamily`=`BagFamily`|512 WHERE `entry` IN (787,1467,4592,4593,4594,4603,5095,6289,6290,6291,6303,6308,6317,6358,6359,6361,6362,6522,6643,6645,6887,8364,8365,8366,12238,13422,13754,13755,13756,13757,13758,13759,13760,13881,13888,13889,13890,13893,13930,16967,16968,16969,16970,19803,19805,19806,19807,19975,21071,21153,21162,21164,21243,1055509);
-- the other trade bags say what they hold, like the ones of 3.3.5
UPDATE `item_template` SET `BagFamily`=32 WHERE `entry` IN (1033369,1033376);
UPDATE `item_template` SET `BagFamily`=1024 WHERE `entry` IN (1033375,1042294);
UPDATE `item_template` SET `BagFamily`=8 WHERE `entry` IN (1033372,1033378);
-- Imperial Topaz goes in mining bags like the other gemstones
UPDATE `item_template` SET `BagFamily`=1024 WHERE `entry`=1055252;
