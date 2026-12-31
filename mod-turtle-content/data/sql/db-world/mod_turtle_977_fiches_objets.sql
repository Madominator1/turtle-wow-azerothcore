-- mod-turtle-content : item sheets and quest headers (lot 15)
SET NAMES utf8mb4;
DELETE FROM `item_dbc` WHERE `ID` IN (55532,58208,58210,58212,58215,58237,58242,58243,60470,60770,69170,80446,80457,80458,80459,80460,80461,80462,80480,81182,81185,81186,81190,81191,81224,81241,81242,81244,81245,81246,81247,81250,81251,81252,81253,1013334,1018248,1023800,1023803,1030005,1030017,1030018,1030022,1033021,1033022,1033029,1033030,1033033,1033035,1033037,1033180,1033181,1036550,1036666,1041076,1041104,1041183,1042057,1042058,1042059,1042060,1042061,1042062,1042063,1042064,1042065,1042275,1042276,1050072,1050073,1050426,1050535,1051736);
INSERT INTO `item_dbc` (`ID`,`ClassID`,`SubclassID`,`Sound_Override_Subclassid`,`Material`,`DisplayInfoID`,`InventoryType`,`SheatheType`) VALUES
(55532,4,4,-1,6,170022,5,0),
(58208,4,1,-1,7,170023,16,0),
(58210,4,4,-1,6,170024,10,0),
(58212,4,2,-1,8,170025,8,0),
(58215,4,4,-1,6,170026,8,0),
(58237,4,1,-1,7,170027,5,0),
(58242,4,6,-1,6,170028,14,4),
(58243,4,3,-1,5,170029,7,0),
(60470,4,0,-1,4,12309,12,0),
(60770,0,2,-1,0,18047,0,0),
(69170,15,5,-1,0,34379,0,0),
(80446,15,5,-1,0,17606,0,0),
(80457,15,5,-1,0,13108,0,0),
(80458,15,5,-1,0,13108,0,0),
(80459,15,5,-1,-1,13108,0,0),
(80460,15,5,-1,0,34281,0,0),
(80461,15,5,-1,0,34280,0,0),
(80462,15,5,-1,0,34279,0,0),
(80480,15,5,-1,0,31476,0,0),
(81182,15,5,-1,0,17494,0,0),
(81185,15,5,-1,0,37425,0,0),
(81186,15,5,-1,0,37425,0,0),
(81190,15,5,-1,0,8902,0,0),
(81191,15,5,-1,0,8951,0,0),
(81224,15,5,-1,0,25132,0,0),
(81241,15,5,-1,0,36431,0,0),
(81242,15,5,-1,-1,47934,0,0),
(81244,15,5,-1,0,17786,0,0),
(81245,15,5,-1,0,17786,0,0),
(81246,15,5,-1,0,17786,0,0),
(81247,15,5,-1,0,17786,0,0),
(81250,15,5,-1,-1,7841,0,0),
(81251,15,5,-1,-1,7841,0,0),
(81252,15,5,-1,-1,7841,0,0),
(81253,15,5,-1,-1,7841,0,0),
(1013334,15,5,-1,0,17786,0,0),
(1018248,15,5,-1,0,17786,0,0),
(1023800,15,5,-1,0,17494,0,0),
(1023803,15,5,-1,0,17494,0,0),
(1030005,15,5,-1,0,48388,0,0),
(1030017,15,5,-1,0,21632,0,0),
(1030018,15,5,-1,0,44666,0,0),
(1030022,15,5,-1,0,42828,0,0),
(1033021,4,1,-1,7,170030,10,0),
(1033022,4,3,-1,5,170031,5,0),
(1033029,4,1,-1,7,170032,8,0),
(1033030,4,3,-1,5,170033,10,0),
(1033033,4,2,-1,8,170034,8,0),
(1033035,4,1,-1,7,170035,7,0),
(1033037,4,1,-1,7,170036,5,0),
(1033180,4,3,-1,5,170037,7,0),
(1033181,4,3,-1,5,170038,8,0),
(1036550,15,5,-1,0,15798,0,0),
(1036666,15,5,-1,0,7368,0,0),
(1041076,2,5,-1,1,170039,17,1),
(1041104,4,2,-1,8,170040,10,0),
(1041183,4,1,-1,7,170040,10,0),
(1042057,4,1,-1,7,170041,5,0),
(1042058,4,1,-1,7,170042,5,0),
(1042059,4,1,-1,7,170043,5,0),
(1042060,4,1,-1,7,170044,5,0),
(1042061,4,1,-1,7,170045,5,0),
(1042062,4,1,-1,7,170046,5,0),
(1042063,4,1,-1,7,170047,5,0),
(1042064,4,1,-1,7,170048,5,0),
(1042065,4,1,-1,7,170049,5,0),
(1042275,4,2,-1,0,170050,10,1),
(1042276,4,2,-1,0,170051,7,0),
(1050072,15,5,-1,0,1294,0,0),
(1050073,15,5,-1,0,1294,0,0),
(1050426,15,5,-1,0,22037,0,0),
(1050535,15,5,-1,0,23358,0,0),
(1051736,4,1,-1,0,170052,20,0);
UPDATE `quest_template` SET `QuestSortID`=5024 WHERE `ID`=40322;
UPDATE `quest_template` SET `QuestSortID`=5024 WHERE `ID`=40323;
UPDATE `quest_template` SET `QuestSortID`=5024 WHERE `ID`=40324;
UPDATE `quest_template` SET `QuestSortID`=5024 WHERE `ID`=40325;
UPDATE `quest_template` SET `QuestSortID`=3456 WHERE `ID`=41633;
UPDATE `quest_template` SET `QuestSortID`=1769 WHERE `ID`=41956;
UPDATE `quest_template` SET `QuestSortID`=1769 WHERE `ID`=41957;
UPDATE `quest_template` SET `QuestSortID`=1769 WHERE `ID`=41958;
UPDATE `quest_template` SET `QuestSortID`=1769 WHERE `ID`=41959;
UPDATE `quest_template` SET `QuestSortID`=-22 WHERE `ID`=41269;
UPDATE `quest_template` SET `QuestDescription`='Lake Falathim was a place I spent much of my youth, a place of relaxation and fond memories. Now, it is overrun by the Saltspittle murlocs, who attacked with ferocity and without remorse. Some died during the attack, but I was lucky enough to escape.$B$BIn my haste to flee, I left behind an item of extreme value to me: a book left to me by my uncle who died during the Battle of Hyjal. In it he wrote about his technique in battle and his experiences regarding the war. I''ve found much knowledge and wisdom from that book, and I desire to know everything that he had jotted down before his passing.$BTravel to Lake Falathim to the southwest, and find my belongings. While you are there, I ask that you avenge my kin: Slay the Saltspittle and bring me their fins.' WHERE `ID`=40230;
UPDATE `quest_template` SET `QuestDescription`='It has been a long time since we did battle with the Kul Tiran''s in such a manner. Tiragarde never really posed such a major threat, but the news coming to my hall is worrying.$BLieutenant Alverold is the one who leads their Expedition Fleet, and it is he I wish to direct my attention to. In the past, Admiral Proudmoore was not willing to discuss in terms of diplomacy, and I do not think his loyal Lieutenant will either.$B$BMy concern is not with these foreigners, but with the Alliance, for I do not know their standing with Kul Tiras, the last I heard an embassy opened in Stormwind. The last thing we want is an all out war between our factions.$BBI must know more before I directly engage and I would trust you to speak with an agent in Ratchet that goes by the name ''Mally O''Flor'', he is a human.' WHERE `ID`=40668;
UPDATE `quest_template` SET `QuestDescription`='One might assume that traveling from Stormwind to Northwind would be a blissful endeavor, a mere walk in the park—anything but fleeing from a pack of bloodthirsty, drooling gnolls.$BSince the King embarked on his diplomatic mission, conditions have only worsened. It is inconceivable that we cannot rely upon our own guards! We were compelled to raise a militia from among the common folk. It is truly tragic.$B$BBah, yet those blasted, greedy swine from the House of Nobles still extend their hands to demand taxes. I—pardon my outburst. On my way here, my prized ring slipped from my finger as I fled from imminent peril!$B$BMy merchandise is lost, so be it. But I cannot, in good conscience, part with that ring; it is a treasured family heirloom. It must have fallen into one of the leaf piles on the Merchant''s Highroad. Would you be so kind as to retrieve it for me?' WHERE `ID`=41662;
