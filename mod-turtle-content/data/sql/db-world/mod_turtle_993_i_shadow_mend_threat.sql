-- mod-turtle-content : Shadow Mend generates 25% reduced threat, as on Turtle. Safe to run again.
SET NAMES utf8mb4;
DELETE FROM `spell_threat` WHERE `entry`=666405;
INSERT INTO `spell_threat` (`entry`,`flatMod`,`pctMod`,`apPctMod`) VALUES
(666405,0,0.75,0);
