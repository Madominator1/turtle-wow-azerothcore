-- Turtle buttons that stayed blocked after one click (Alah'Thalas orbs and six quest objects).
-- Data2 is the time in ms before a used button is ready again; 0 meant "never". Safe to run again.
UPDATE `gameobject_template` SET `Data2`=1000 WHERE `entry` IN (2010824,2010918,2010919,3000224,3000225,3000246,3000284,3000510);

-- Now that they work again and again, the two Mysterious Glittering Objects follow Turtle's rules (go_kheyna_wormhole):
-- never two Kheynas or two Chromies, and each of them only at the right moment of the quests.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=3000246 AND `SourceId`=1 AND `SourceGroup` IN (902,903);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=3000284 AND `SourceId`=1 AND `SourceGroup`=2 AND `ConditionTypeOrReference`=47;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,902,3000246,1,0,29,0,81041,15,0,1,0,0,'','Kheyna comes only if she is not already here'),
(22,902,3000246,1,0,47,0,80409,2,0,1,0,0,'','Kheyna does not come when Return to Kheyna (80409) is ready: Chromie does'),
(22,903,3000246,1,0,29,0,65019,15,0,1,0,0,'','Chromie comes only if she is not already here'),
(22,903,3000246,1,0,47,0,80409,2,0,0,0,0,'','Chromie comes when Return to Kheyna (80409) is ready'),
(22,2,3000284,1,0,47,0,80395,10,0,0,0,0,'','Kheyna comes only while A Glittering Opportunity (80395) is in progress or ready');
