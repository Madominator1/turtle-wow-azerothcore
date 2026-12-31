-- mod-turtle-content : links between the Karazhan Crypt data and its scripts. Safe to run again.
SET NAMES utf8mb4;
DELETE FROM `spell_script_names` WHERE `spell_id` BETWEEN 666400 AND 666499;
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(666405,'spell_turtle_shadow_mend');
