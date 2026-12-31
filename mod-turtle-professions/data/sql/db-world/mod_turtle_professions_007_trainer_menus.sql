-- mod-turtle-professions : trainers of a trade offer their lessons and goods, not talents. Safe to run again.
SET NAMES utf8mb4;
DELETE FROM `gossip_menu` WHERE `MenuID`=9063901;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`) VALUES
(9063901,68);
DELETE FROM `gossip_menu_option` WHERE `MenuID` IN (9063901,9041602,9041603,9041605,9041606,9041607,9041611,9041612,9041613,9041614,9041615,9062950,9062951,9062954,9062956,9062959,9062966,9063071,9063072);
INSERT INTO `gossip_menu_option` (`MenuID`,`OptionID`,`OptionIcon`,`OptionText`,`OptionBroadcastTextID`,`OptionType`,`OptionNpcFlag`,`ActionMenuID`,`ActionPoiID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`VerifiedBuild`) VALUES
(9063901,0,3,'Train me.',3266,5,16,0,0,0,0,'',0,0),
(9063901,1,1,'I want to browse your goods.',3370,3,128,0,0,0,0,'',0,0),
(9041602,0,3,'Train me.',3266,5,16,0,0,0,0,'',0,0),
(9041602,1,1,'I want to browse your goods.',3370,3,128,0,0,0,0,'',0,0),
(9041603,0,3,'Train me.',3266,5,16,0,0,0,0,'',0,0),
(9041603,1,1,'I want to browse your goods.',3370,3,128,0,0,0,0,'',0,0),
(9041605,0,3,'Train me.',3266,5,16,0,0,0,0,'',0,0),
(9041605,1,1,'I want to browse your goods.',3370,3,128,0,0,0,0,'',0,0),
(9041606,0,3,'Train me.',3266,5,16,0,0,0,0,'',0,0),
(9041606,1,1,'I want to browse your goods.',3370,3,128,0,0,0,0,'',0,0),
(9041607,0,3,'Train me.',3266,5,16,0,0,0,0,'',0,0),
(9041607,1,1,'I want to browse your goods.',3370,3,128,0,0,0,0,'',0,0),
(9041611,0,3,'Train me.',3266,5,16,0,0,0,0,'',0,0),
(9041611,1,1,'I want to browse your goods.',3370,3,128,0,0,0,0,'',0,0),
(9041612,0,3,'Train me.',3266,5,16,0,0,0,0,'',0,0),
(9041612,1,1,'I want to browse your goods.',3370,3,128,0,0,0,0,'',0,0),
(9041613,0,3,'Train me.',3266,5,16,0,0,0,0,'',0,0),
(9041613,1,1,'I want to browse your goods.',3370,3,128,0,0,0,0,'',0,0),
(9041614,0,3,'Train me.',3266,5,16,0,0,0,0,'',0,0),
(9041614,1,1,'I want to browse your goods.',3370,3,128,0,0,0,0,'',0,0),
(9041615,0,3,'Train me.',3266,5,16,0,0,0,0,'',0,0),
(9041615,1,1,'I want to browse your goods.',3370,3,128,0,0,0,0,'',0,0),
(9062950,0,3,'Train me.',3266,5,16,0,0,0,0,'',0,0),
(9062950,1,1,'I want to browse your goods.',3370,3,128,0,0,0,0,'',0,0),
(9062951,0,3,'Train me.',3266,5,16,0,0,0,0,'',0,0),
(9062951,1,1,'I want to browse your goods.',3370,3,128,0,0,0,0,'',0,0),
(9062954,0,3,'Train me.',3266,5,16,0,0,0,0,'',0,0),
(9062954,1,1,'I want to browse your goods.',3370,3,128,0,0,0,0,'',0,0),
(9062956,0,3,'Train me.',3266,5,16,0,0,0,0,'',0,0),
(9062956,1,1,'I want to browse your goods.',3370,3,128,0,0,0,0,'',0,0),
(9062959,0,3,'Train me.',3266,5,16,0,0,0,0,'',0,0),
(9062959,1,1,'I want to browse your goods.',3370,3,128,0,0,0,0,'',0,0),
(9062966,0,3,'Train me.',3266,5,16,0,0,0,0,'',0,0),
(9062966,1,1,'I want to browse your goods.',3370,3,128,0,0,0,0,'',0,0),
(9063071,0,3,'Train me.',3266,5,16,0,0,0,0,'',0,0),
(9063071,1,1,'I want to browse your goods.',3370,3,128,0,0,0,0,'',0,0),
(9063072,0,3,'Train me.',3266,5,16,0,0,0,0,'',0,0),
(9063072,1,1,'I want to browse your goods.',3370,3,128,0,0,0,0,'',0,0);
UPDATE `creature_template` SET `gossip_menu_id`=9063901 WHERE `gossip_menu_id`=0 AND `entry` IN (50070,62961,62964,62965,62967);
