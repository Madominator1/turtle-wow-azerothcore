-- mod-turtle-content : same picture and same size, normal melee reach for 4 creatures (their old display is a miniature: the reach grew with the scale).
SET NAMES utf8mb4;
UPDATE `creature_template_model` SET `CreatureDisplayID`=6302,`DisplayScale`=1 WHERE `CreatureID`=62531 AND `CreatureDisplayID`=7804 AND ABS(`DisplayScale`-100)<0.01;
UPDATE `creature_template_model` SET `CreatureDisplayID`=979,`DisplayScale`=1.4 WHERE `CreatureID`=63006 AND `CreatureDisplayID`=5559 AND ABS(`DisplayScale`-14)<0.01;
UPDATE `creature_template_model` SET `CreatureDisplayID`=979,`DisplayScale`=1 WHERE `CreatureID`=63192 AND `CreatureDisplayID`=5559 AND ABS(`DisplayScale`-10)<0.01;
UPDATE `creature_template_model` SET `CreatureDisplayID`=1557,`DisplayScale`=1 WHERE `CreatureID`=81006 AND `CreatureDisplayID`=15595 AND ABS(`DisplayScale`-5)<0.01;
