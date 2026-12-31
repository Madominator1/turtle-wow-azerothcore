-- mod-turtle-content : corrections de la version 1, trouvees en l'installant sur une base vide. Peut etre rejoue sans danger.
SET NAMES utf8mb4;

-- 1. Recettes de maitre : elles etaient donnees aux maitres 616, 618, 633 et 638, qui viennent d'Individual Progression.
--    Sans ce module, les maitres d'AzerothCore (60 forge, 61 cuir, 74 couture) les enseignent.
INSERT IGNORE INTO `trainer_spell` (`TrainerId`,`SpellId`,`MoneyCost`,`ReqSkillLine`,`ReqSkillRank`,`ReqAbility1`,`ReqAbility2`,`ReqAbility3`,`ReqLevel`,`VerifiedBuild`)
SELECT 60,s.`SpellId`,s.`MoneyCost`,s.`ReqSkillLine`,s.`ReqSkillRank`,s.`ReqAbility1`,s.`ReqAbility2`,s.`ReqAbility3`,s.`ReqLevel`,s.`VerifiedBuild` FROM `trainer_spell` s
WHERE s.`TrainerId` IN (616,618) AND s.`SpellId` BETWEEN 82000 AND 82999 AND NOT EXISTS (SELECT 1 FROM `trainer` t WHERE t.`Id`=s.`TrainerId`) AND EXISTS (SELECT 1 FROM `trainer` t WHERE t.`Id`=60);
INSERT IGNORE INTO `trainer_spell` (`TrainerId`,`SpellId`,`MoneyCost`,`ReqSkillLine`,`ReqSkillRank`,`ReqAbility1`,`ReqAbility2`,`ReqAbility3`,`ReqLevel`,`VerifiedBuild`)
SELECT 61,s.`SpellId`,s.`MoneyCost`,s.`ReqSkillLine`,s.`ReqSkillRank`,s.`ReqAbility1`,s.`ReqAbility2`,s.`ReqAbility3`,s.`ReqLevel`,s.`VerifiedBuild` FROM `trainer_spell` s
WHERE s.`TrainerId`=633 AND s.`SpellId` BETWEEN 82000 AND 82999 AND NOT EXISTS (SELECT 1 FROM `trainer` t WHERE t.`Id`=s.`TrainerId`) AND EXISTS (SELECT 1 FROM `trainer` t WHERE t.`Id`=61);
INSERT IGNORE INTO `trainer_spell` (`TrainerId`,`SpellId`,`MoneyCost`,`ReqSkillLine`,`ReqSkillRank`,`ReqAbility1`,`ReqAbility2`,`ReqAbility3`,`ReqLevel`,`VerifiedBuild`)
SELECT 74,s.`SpellId`,s.`MoneyCost`,s.`ReqSkillLine`,s.`ReqSkillRank`,s.`ReqAbility1`,s.`ReqAbility2`,s.`ReqAbility3`,s.`ReqLevel`,s.`VerifiedBuild` FROM `trainer_spell` s
WHERE s.`TrainerId`=638 AND s.`SpellId` BETWEEN 82000 AND 82999 AND NOT EXISTS (SELECT 1 FROM `trainer` t WHERE t.`Id`=s.`TrainerId`) AND EXISTS (SELECT 1 FROM `trainer` t WHERE t.`Id`=74);
DELETE FROM `trainer_spell` WHERE `TrainerId` IN (616,618,633,638) AND `SpellId` BETWEEN 82000 AND 82999 AND `TrainerId` NOT IN (SELECT `Id` FROM `trainer`);

-- 2. Lokhtos Darkbargainer (Blackrock Depths) vend 5 recettes de Turtle a la confrerie du Thorium exaltee (la reputation est sur l'objet).
DELETE FROM `npc_vendor` WHERE `entry`=12944 AND `item` BETWEEN 62003 AND 62007;
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`) VALUES (12944,0,62003,0,0,0),(12944,0,62004,0,0,0),(12944,0,62005,0,0,0),(12944,0,62006,0,0,0),(12944,0,62007,0,0,0);
-- Panella Evercrest vend aussi les deux huiles.
DELETE FROM `npc_vendor` WHERE `entry`=61915 AND `item` IN (55245,55246);
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`) VALUES (61915,0,55245,0,0,0),(61915,0,55246,0,0,0);

-- 3. Maitres mal ranges : la mage des portails est un maitre de mage, les autres sont des maitres de metier.
UPDATE `trainer` SET `Requirement`=8 WHERE `Id`=80213 AND `Type`=0;
UPDATE `trainer` SET `Type`=2 WHERE `Id` IN (62859,62861,62864,63056) AND `Type`=0;

-- 4. Menus de Lorekeeper Lydros : ses textes viennent d'Individual Progression. Sans eux, on ne garde pas un menu vide.
DELETE FROM `gossip_menu` WHERE `MenuID` BETWEEN 60041 AND 60046 AND `TextID`=`MenuID` AND `TextID` NOT IN (SELECT `ID` FROM `npc_text`);

-- 5. Thuros Lightfingers : AzerothCore a deja ses 8 emplacements. Les 2 en plus etaient dans un groupe brise et n'apparaissaient jamais.
DELETE FROM `pool_creature` WHERE `pool_entry`=9161001;
DELETE FROM `pool_template` WHERE `entry`=9161001;
DELETE FROM `creature_addon` WHERE `guid` IN (9710001,9710002);
DELETE FROM `creature` WHERE `guid` IN (9710001,9710002) AND `id`=61;

-- 6. Butin d'une creature d'Individual Progression : inutile sans ce module.
DELETE FROM `creature_loot_template` WHERE `Entry`=351010 AND `Item`=55250 AND NOT EXISTS (SELECT 1 FROM `creature_template` c WHERE c.`lootid`=351010);

-- 7. Objets du decor dont la rotation etait mal ecrite : meme direction, valeur propre.
UPDATE `gameobject` SET `rotation0`=0,`rotation1`=0,`rotation2`=SIN(`orientation`/2),`rotation3`=COS(`orientation`/2)
WHERE `guid` IN (9700029,9700053,9700410,9700445,9701048,9701117,9701139,9701220,9701249,9701544,9701545,9701546,9701682,9795011,9795012,9795013,9795014)
AND ABS(`rotation0`*`rotation0`+`rotation1`*`rotation1`+`rotation2`*`rotation2`+`rotation3`*`rotation3`-1)>0.00001;

-- 8. Tham'Grarr (Stormwind Vault) : chez Turtle, sa taille (1.5) remplace celle de l'image (3.5) au lieu de s'y multiplier.
-- Trop grand, il avait la tete dans le plafond : le serveur croyait qu'un mur le separait des joueurs et il ne frappait personne.
UPDATE `creature_template_model` SET `DisplayScale`=0.428571 WHERE `CreatureID`=80852 AND `CreatureDisplayID`=18058;

-- 9. Volkan Cruelblade (Stormwind Vault) : sa Furie sanguinaire (23951) touchait tout le monde autour de lui, joueurs compris.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=23951 AND `ConditionValue2`=80851;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`)
VALUES (13,1,23951,0,0,31,0,3,80851,0,0,0,0,'','Volkan Cruelblade - Bloodlust only on himself');

-- 10. En remplacant une version plus ancienne du module, les fichiers 924, 930 et 938 repassent et effacaient ces reglages de 953 a 963. On les remet.
UPDATE `creature_template` SET `DamageModifier`=12.957 WHERE `entry`=61984;
UPDATE `item_template` SET `spellid_1`=646775,`spelltrigger_1`=1 WHERE `entry`=58090 AND `spellid_1`=0;
UPDATE `item_template` SET `spellid_1`=13665,`spelltrigger_1`=1 WHERE `entry`=60610 AND `spellid_1`=0;
UPDATE `item_template` SET `maxcount`=1 WHERE `entry`=81275;
DELETE FROM `creature` WHERE `guid` IN (9997101,9997102,9997103,9997104,9997105) AND `id`=6491;
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnMask`,`phaseMask`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`curhealth`,`Comment`) VALUES
(9997101,6491,0,1,1,2163.39,2811.55,22.93,3.38,300,1,'turtle: Spirit Healer, Tirisfal Uplands'),
(9997102,6491,0,1,1,-5645.3,-4173.7,391.0,3.74,300,1,'turtle: Spirit Healer, Farstrider Lodge'),
(9997103,6491,1,1,1,2945.0,2559.7,139.4,5.54,300,1,'turtle: Spirit Healer, Amani''Alor'),
(9997104,6491,0,1,1,-8821.21,2900.45,135.492,0,300,1,'turtle: Spirit Healer, Stormwrought Ruins'),
(9997105,6491,0,1,1,-3588.13,-4628.86,188.857,0,300,1,'turtle: Spirit Healer, Grim Batol Memorial');
