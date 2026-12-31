-- rollback 953: removes what 953 added
DELETE FROM `npc_text` WHERE `ID` = 6174801;
DELETE FROM `gossip_menu` WHERE `MenuID` = 6174801;
DELETE FROM `gossip_menu_option` WHERE `MenuID` = 41564 AND `OptionID` = 1;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` = 41564 AND `SourceEntry` = 1;
