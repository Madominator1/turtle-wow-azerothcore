-- Annule mod_turtle_979_zz_corrections_v1.sql (serveur sans Individual Progression pour la partie 1).
INSERT IGNORE INTO `trainer_spell` (`TrainerId`,`SpellId`,`MoneyCost`,`ReqSkillLine`,`ReqSkillRank`,`ReqAbility1`,`ReqAbility2`,`ReqAbility3`,`ReqLevel`,`VerifiedBuild`)
SELECT CASE WHEN `TrainerId`=61 THEN 633 WHEN `TrainerId`=74 THEN 638 WHEN `SpellId` BETWEEN 82118 AND 82120 THEN 616 ELSE 618 END,`SpellId`,`MoneyCost`,`ReqSkillLine`,`ReqSkillRank`,`ReqAbility1`,`ReqAbility2`,`ReqAbility3`,`ReqLevel`,`VerifiedBuild`
FROM `trainer_spell` WHERE `TrainerId` IN (60,61,74) AND `SpellId` BETWEEN 82000 AND 82999;
DELETE FROM `trainer_spell` WHERE `TrainerId` IN (60,61,74) AND `SpellId` BETWEEN 82000 AND 82999;
DELETE FROM `npc_vendor` WHERE `entry`=12944 AND `item` BETWEEN 62003 AND 62007;
DELETE FROM `npc_vendor` WHERE `entry`=61915 AND `item` IN (55245,55246);
UPDATE `trainer` SET `Requirement`=0 WHERE `Id`=80213;
UPDATE `trainer` SET `Type`=0 WHERE `Id` IN (62859,62861,62864,63056);
UPDATE `creature_template_model` SET `DisplayScale`=1.5 WHERE `CreatureID`=80852 AND `CreatureDisplayID`=18058;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=23951 AND `ConditionValue2`=80851;
-- Les points 4 a 7 (menus vides, creatures jamais apparues, butin orphelin, rotations) n'ont pas besoin d'etre annules.
DELETE FROM `updates` WHERE `name`='mod_turtle_979_zz_corrections_v1.sql';
