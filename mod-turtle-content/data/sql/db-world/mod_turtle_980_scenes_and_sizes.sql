-- mod-turtle-content : scenes which never started, and creatures too tall for the ceiling above them. Safe to run again.
SET NAMES utf8mb4;

-- 1. Scarlet quests: three scenes called their action list without a target, so nothing happened.
-- Thandol Span (80703): the ambush, with Vladeus Springriver
UPDATE `smart_scripts` SET `action_param2`=2,`action_param3`=0,`target_type`=1 WHERE `entryorguid`=90974 AND `source_type`=0 AND `id`=0 AND `action_type`=80 AND `action_param1`=9097400;
-- To Catch a Rat... (80722): Deathguard Maverick's trap
UPDATE `smart_scripts` SET `action_param2`=2,`action_param3`=0,`target_type`=1 WHERE `entryorguid`=51567 AND `source_type`=0 AND `id`=13 AND `action_type`=80 AND `action_param1`=5156700;
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=5156700 AND `source_type`=9 AND `id`=3 AND `action_type`=59;
-- Scarlet Aid (80708): what Brother Crowley says about Abbendis
UPDATE `smart_scripts` SET `action_param2`=2,`action_param3`=0,`target_type`=1 WHERE `entryorguid`=12336 AND `source_type`=0 AND `id`=100 AND `action_type`=80 AND `action_param1`=1233600;
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=1233600 AND `source_type`=9 AND `id`=4 AND `action_type`=5;

-- 2. On Turtle the size of a creature replaces the size of its model; AzerothCore multiplies them.
--    These were so tall that a ceiling hid the player from them.
UPDATE `creature_template_model` SET `DisplayScale`=0.68 WHERE `CreatureID`=61246 AND `CreatureDisplayID`=10709;
UPDATE `creature_template_model` SET `DisplayScale`=1 WHERE `CreatureID`=61249 AND `CreatureDisplayID`=10795;
UPDATE `creature_template_model` SET `DisplayScale`=0.866667 WHERE `CreatureID`=61250 AND `CreatureDisplayID`=10794;
UPDATE `creature_template_model` SET `DisplayScale`=0.8 WHERE `CreatureID`=61339 AND `CreatureDisplayID`=2879;
UPDATE `creature_template_model` SET `DisplayScale`=1.066667 WHERE `CreatureID`=61339 AND `CreatureDisplayID`=41013;
UPDATE `creature_template_model` SET `DisplayScale`=0.971429 WHERE `CreatureID`=61402 AND `CreatureDisplayID`=11266;
UPDATE `creature_template_model` SET `DisplayScale`=0.65 WHERE `CreatureID`=62246 AND `CreatureDisplayID`=681;
UPDATE `creature_template_model` SET `DisplayScale`=0.933333 WHERE `CreatureID`=62349 AND `CreatureDisplayID`=4920;
UPDATE `creature_template_model` SET `DisplayScale`=0.7 WHERE `CreatureID`=62654 AND `CreatureDisplayID`=480;
UPDATE `creature_template_model` SET `DisplayScale`=0.75 WHERE `CreatureID`=63001 AND `CreatureDisplayID`=11262;
UPDATE `creature_template_model` SET `DisplayScale`=0.85 WHERE `CreatureID`=63002 AND `CreatureDisplayID`=11257;
UPDATE `creature_template_model` SET `DisplayScale`=0.8 WHERE `CreatureID`=63004 AND `CreatureDisplayID`=11293;
UPDATE `creature_template_model` SET `DisplayScale`=0.8 WHERE `CreatureID`=63009 AND `CreatureDisplayID`=11293;
UPDATE `creature_template_model` SET `DisplayScale`=0.8 WHERE `CreatureID`=63037 AND `CreatureDisplayID`=2078;
UPDATE `creature_template_model` SET `DisplayScale`=0.780488 WHERE `CreatureID`=91851 AND `CreatureDisplayID`=11545;
UPDATE `creature_template_model` SET `DisplayScale`=0.857143 WHERE `CreatureID`=92159 AND `CreatureDisplayID`=11293;
