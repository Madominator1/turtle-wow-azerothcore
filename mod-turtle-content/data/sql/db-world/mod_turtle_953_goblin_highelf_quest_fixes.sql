-- mod-turtle-content 953: quest fixes found while testing the goblin / high elf start zones.
-- Gazzik (61748, Blackstone Island): Turtle npc_gazzik adds an extra gossip line while quest 41166 is in the log
-- (tortoise-wow random_scripts_3.cpp GossipHello_npc_gazzik: option text 30147 -> menu 30148). Re-running is safe.
DELETE FROM `npc_text` WHERE `ID` = 6174801;
INSERT INTO `npc_text` (`ID`, `text0_0`, `text0_1`, `BroadcastTextID0`, `lang0`, `Probability0`) VALUES
(6174801, 'Oh, those... Yes, they''re in the warehouse. It''s the building opposite of this one. We had to deal with... a few shortages in the workforce, so we weren''t able to send ''em over to Rustgate.$B$BJust tell that to Maxlo and he''s gonna understand, alright?$B$B<The goblin winks at you deviously.>', '', 0, 0, 1);
DELETE FROM `gossip_menu` WHERE `MenuID` = 6174801;
INSERT INTO `gossip_menu` (`MenuID`, `TextID`) VALUES (6174801, 6174801);
DELETE FROM `gossip_menu_option` WHERE `MenuID` = 41564 AND `OptionID` = 1;
INSERT INTO `gossip_menu_option` (`MenuID`, `OptionID`, `OptionIcon`, `OptionText`, `OptionBroadcastTextID`, `OptionType`, `OptionNpcFlag`, `ActionMenuID`, `ActionPoiID`, `BoxCoded`, `BoxMoney`, `BoxText`, `BoxBroadcastTextID`, `VerifiedBuild`) VALUES
(41564, 1, 0, 'I am here for the overdue shipment of frameworks.', 0, 1, 1, 6174801, 0, 0, 0, '', 0, 0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` = 41564 AND `SourceEntry` = 1;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(15, 41564, 1, 0, 0, 9, 0, 41166, 0, 0, 0, 0, 0, '', 'Gazzik: frameworks line only while quest 41166 is taken (Turtle npc_gazzik)');
