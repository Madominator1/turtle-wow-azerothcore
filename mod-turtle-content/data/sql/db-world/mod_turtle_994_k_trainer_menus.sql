-- mod-turtle-content : trainers of a trade offer their lessons and goods, not talents. Safe to run again.
SET NAMES utf8mb4;
DELETE FROM `gossip_menu` WHERE `MenuID`=9063900;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`) VALUES
(9063900,68);
DELETE FROM `gossip_menu_option` WHERE `MenuID` IN (9063900,41609,41610,62864);
INSERT INTO `gossip_menu_option` (`MenuID`,`OptionID`,`OptionIcon`,`OptionText`,`OptionBroadcastTextID`,`OptionType`,`OptionNpcFlag`,`ActionMenuID`,`ActionPoiID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`VerifiedBuild`) VALUES
(9063900,0,3,'Train me.',3266,5,16,0,0,0,0,'',0,0),
(9063900,1,1,'I want to browse your goods.',3370,3,128,0,0,0,0,'',0,0),
(41609,0,3,'Train me.',3266,5,16,0,0,0,0,'',0,0),
(41609,1,1,'I want to browse your goods.',3370,3,128,0,0,0,0,'',0,0),
(41610,0,3,'Train me.',3266,5,16,0,0,0,0,'',0,0),
(41610,1,1,'I want to browse your goods.',3370,3,128,0,0,0,0,'',0,0),
(62864,0,3,'Train me.',3266,5,16,0,0,0,0,'',0,0),
(62864,1,1,'I want to browse your goods.',3370,3,128,0,0,0,0,'',0,0);
UPDATE `creature_template` SET `gossip_menu_id`=9063900 WHERE `gossip_menu_id`=0 AND `entry` IN (2818,3026,3028,3175,3184,3185,3555,3604,3965,4204,4898,5690,5938,5941,6287,6288,6290,6292,6295,6297,6387,7087,7088,7089,7946,8128,8144,8306,10993,12025,12030,12032,12961,17637,28706,33631,33636,62962);
