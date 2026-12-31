-- mod-turtle-content : undo : same picture and same size, normal melee reach for 4 creatures (their old display is a miniature: the reach grew with the scale).
SET NAMES utf8mb4;
UPDATE `creature_template_model` SET `CreatureDisplayID`=7804,`DisplayScale`=100 WHERE `CreatureID`=62531 AND `CreatureDisplayID`=6302 AND ABS(`DisplayScale`-1)<0.01;
UPDATE `creature_template_model` SET `CreatureDisplayID`=5559,`DisplayScale`=14 WHERE `CreatureID`=63006 AND `CreatureDisplayID`=979 AND ABS(`DisplayScale`-1.4)<0.01;
UPDATE `creature_template_model` SET `CreatureDisplayID`=5559,`DisplayScale`=10 WHERE `CreatureID`=63192 AND `CreatureDisplayID`=979 AND ABS(`DisplayScale`-1)<0.01;
UPDATE `creature_template_model` SET `CreatureDisplayID`=15595,`DisplayScale`=5 WHERE `CreatureID`=81006 AND `CreatureDisplayID`=1557 AND ABS(`DisplayScale`-1)<0.01;
