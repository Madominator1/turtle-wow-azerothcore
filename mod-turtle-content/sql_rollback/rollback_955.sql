DELETE FROM `creature_template` WHERE `entry` IN (60318, 60430, 60431, 60666);
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (60318, 60430, 60431, 60666);
DELETE FROM `npc_text` WHERE `ID` = 100304;
DELETE FROM `gossip_menu` WHERE `MenuID` = 100304;
DELETE FROM `gossip_menu_option` WHERE `MenuID` = 100304;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` = 100304;
UPDATE `gameobject_template` SET `Data3` = 0, `AIName` = '' WHERE `entry` = 2010815;
DELETE FROM `creature_text` WHERE `CreatureID` IN (60666, 60431);
DELETE FROM `smart_scripts` WHERE (`entryorguid` = 2010815 AND `source_type` = 1) OR (`entryorguid` IN (60666, 60431) AND `source_type` = 0) OR (`entryorguid` IN (201081500, 6066600) AND `source_type` = 9);
