-- Quest 41796 "Far From Home": its giver Markus Farwind, a father living in Theramore, had no template and no place (forgotten in the Turtle files too)
DELETE FROM `creature_template` WHERE `entry`=62719;
INSERT INTO `creature_template` (`entry`,`name`,`subname`,`gossip_menu_id`,`minlevel`,`maxlevel`,`exp`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`unit_class`,`unit_flags`,`unit_flags2`,`type`,`AIName`,`MovementType`,`HoverHeight`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`RegenHealth`,`flags_extra`,`ScriptName`) VALUES
(62719,'Markus Farwind',NULL,0,40,40,0,150,2,1,1.14286,1,33280,2048,7,'',0,1,1,1,1,1,1,0,'');
DELETE FROM `creature_template_model` WHERE `CreatureID`=62719;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`) VALUES (62719,0,4336,1,1);
DELETE FROM `creature` WHERE `guid`=9998951;
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnMask`,`phaseMask`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`MovementType`,`Comment`) VALUES (9998951,62719,1,1,1,0,-3636.5,-4439.5,13.86,3.9,300,0,0,'turtle: Markus Farwind, giver of quest 41796');
DELETE FROM `creature_queststarter` WHERE `id`=62719 AND `quest`=41796;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (62719,41796);
-- ... and it gave one scarf while two are asked for
UPDATE `quest_template_addon` SET `ProvidedItemCount`=2 WHERE `ID`=41796 AND `ProvidedItemCount`=1;
