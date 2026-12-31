-- Annule le lot 10 dans la base acore_world
UPDATE `quest_template_addon` SET `ProvidedItemCount`=1 WHERE `ID`=41796 AND `ProvidedItemCount`=2;
DELETE FROM `creature_queststarter` WHERE `id`=62719 AND `quest`=41796;
DELETE FROM `creature` WHERE `guid`=9998951;
DELETE FROM `creature_template_model` WHERE `CreatureID`=62719;
DELETE FROM `creature_template` WHERE `entry`=62719;
DELETE FROM `updates` WHERE `name` IN ('mod_turtle_972_markus_farwind.sql');
