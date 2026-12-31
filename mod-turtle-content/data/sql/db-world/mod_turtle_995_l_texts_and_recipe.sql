-- mod-turtle-content : five damaged texts, and an old pair of pants that dropped in place of the Honeycomb Delight recipe (62936). Safe to run again.
SET NAMES utf8mb4;
UPDATE `page_text` SET `Text`='Before you reap your harvest you sowing seeds and foster them with care.\n\nFirst and perhaps an easiest one to start with will be Pumpkins. You will need some of those Pumpkin Seeds from ripe enough Pumpkin you can find. Nearly every farmer in the fields gather only ripe Pumpkins and extract new grown seeds for the next harvest.' WHERE `ID`=50100;
UPDATE `item_template` SET `description`='I wish … I wish Patricia would always be near me!' WHERE `entry`=1051609;
UPDATE `item_template` SET `description`='I know how it will all end… I only wish I knew how to lessen the burden.' WHERE `entry`=1051614;
UPDATE `item_template` SET `description`='By the power of the Lich… err, Light, burn!' WHERE `entry`=1051629;
UPDATE `item_template` SET `description`='I wish a certain paladin would learn how to heal finally…' WHERE `entry`=1051630;
DELETE FROM `creature_loot_template` WHERE `Entry`=62936 AND `Item`=135;
