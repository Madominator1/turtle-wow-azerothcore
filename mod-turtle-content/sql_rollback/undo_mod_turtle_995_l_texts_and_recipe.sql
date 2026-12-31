-- undo of mod_turtle_995_l_texts_and_recipe.sql
SET NAMES utf8mb4;
UPDATE `page_text` SET `Text`='Before you reap your harvest you sowing seeds and foster them with care.\\n\\nFirst and perhaps an easiest one to start with will be Pumpkins. You will need some of those Pumpkin Seeds from ripe enough Pumpkin you can find. Nearly every farmer in the fields gather only ripe Pumpkins and extract new grown seeds for the next harvest.' WHERE `ID`=50100;
UPDATE `item_template` SET `description`='I wish â€¦ I wish Patricia would always be near me!' WHERE `entry`=1051609;
UPDATE `item_template` SET `description`='I know how it will all endâ€¦ I only wish I knew how to lessen the burden.' WHERE `entry`=1051614;
UPDATE `item_template` SET `description`='By the power of the Lichâ€¦ err, Light, burn!' WHERE `entry`=1051629;
UPDATE `item_template` SET `description`='I wish a certain paladin would learn how to heal finallyâ€¦' WHERE `entry`=1051630;
DELETE FROM `creature_loot_template` WHERE `Entry`=62936 AND `Item`=135;
INSERT INTO `creature_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (62936,135,0,2,0,1,1,1,1,'Turtle');
