-- mod-turtle-content : combats de la Black Morass (Turtle)
SET NAMES utf8mb4;
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (50106,61316,61317,61318,61575,65100,65101,65102,65103,65105,65110,65111,65112,65113,65116,65117,65118,65119,65122,65124,65125,65126,65128,65130,91000);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param6`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(65100,0,0,0,4,0,67,0,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - 1 fois sur 3 : silence'),
(65100,0,1,0,6,0,50,0,0,0,0,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - mort'),
(65100,0,2,0,0,0,100,0,1000,1000,10000,10000,0,0,67,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - capacite de melee'),
(65100,0,3,0,59,0,100,0,1,0,0,0,0,0,11,19642,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Cleave si Rend est deja la'),
(65100,0,4,0,59,0,100,0,1,0,0,0,0,0,11,665716,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Rend sinon'),
(65101,0,0,0,25,0,100,0,0,0,0,0,0,0,22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - charge prete'),
(65101,0,1,0,4,0,67,0,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - aggro'),
(65101,0,2,0,6,0,50,0,0,0,0,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - mort'),
(65101,0,3,0,105,1,100,0,5000,5000,200,200,0,50,11,22911,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Charge un joueur qui incante (50 m)'),
(65101,0,4,5,31,0,100,0,22911,0,0,0,0,0,1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - charge reussie'),
(65101,0,5,6,61,0,100,0,0,0,0,0,0,0,22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - charge : 15 s d attente'),
(65101,0,6,0,61,0,100,0,0,0,0,0,0,0,67,1,15000,15000,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - charge : 15 s d attente'),
(65101,0,7,0,59,0,100,0,1,0,0,0,0,0,22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - charge prete'),
(65101,0,8,0,0,0,100,0,5000,5000,30000,30000,0,0,11,665700,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Echoing Roar'),
(65102,0,0,0,4,0,67,0,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - aggro'),
(65102,0,1,0,6,0,50,0,0,0,0,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - mort'),
(65102,0,2,3,0,0,100,0,20000,20000,20000,20000,0,0,75,23171,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Time Stop (toujours reussi)'),
(65102,0,3,0,61,0,100,0,0,0,0,0,0,0,1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Time Stop'),
(65102,0,4,0,0,0,100,0,12000,12000,12000,12000,0,0,11,20603,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Shadow Shock'),
(65102,0,5,0,0,0,100,0,10000,10000,24000,24000,0,0,11,5514,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Darken Vision'),
(65102,0,6,0,0,0,100,0,12000,12000,12000,12000,0,0,11,10947,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Mind Blast'),
(65103,0,0,0,25,0,100,0,0,0,0,0,0,0,108,0,15,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - 1 % de mana'),
(65103,0,1,0,4,0,100,0,0,0,0,0,0,0,108,0,15,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - 1 % de mana'),
(65103,0,2,3,0,0,100,0,3000,3000,3000,3000,0,0,109,0,150,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - absorbe'),
(65103,0,3,0,61,0,100,0,0,0,0,0,0,0,11,665901,2,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - rend 5 % de mana aux joueurs a 20 m'),
(65103,0,4,0,0,0,100,0,24000,24000,30000,30000,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - plus de 75 %'),
(65103,0,5,6,0,0,100,0,30000,30000,30000,30000,0,0,11,665724,2,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Arcane Explosion'),
(65103,0,6,7,61,0,100,0,0,0,0,0,0,0,108,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - vide'),
(65103,0,7,0,61,0,100,0,0,0,0,0,0,0,67,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - perd la moitie de sa vie'),
(65103,0,8,0,59,0,100,0,1,0,0,0,0,0,142,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - moitie de sa vie (0 a 5 %)'),
(65103,0,9,0,59,0,100,0,1,0,0,0,0,0,142,4,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - moitie de sa vie (5 a 10 %)'),
(65103,0,10,0,59,0,100,0,1,0,0,0,0,0,142,6,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - moitie de sa vie (10 a 15 %)'),
(65103,0,11,0,59,0,100,0,1,0,0,0,0,0,142,9,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - moitie de sa vie (15 a 20 %)'),
(65103,0,12,0,59,0,100,0,1,0,0,0,0,0,142,11,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - moitie de sa vie (20 a 25 %)'),
(65103,0,13,0,59,0,100,0,1,0,0,0,0,0,142,14,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - moitie de sa vie (25 a 30 %)'),
(65103,0,14,0,59,0,100,0,1,0,0,0,0,0,142,16,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - moitie de sa vie (30 a 35 %)'),
(65103,0,15,0,59,0,100,0,1,0,0,0,0,0,142,19,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - moitie de sa vie (35 a 40 %)'),
(65103,0,16,0,59,0,100,0,1,0,0,0,0,0,142,21,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - moitie de sa vie (40 a 45 %)'),
(65103,0,17,0,59,0,100,0,1,0,0,0,0,0,142,24,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - moitie de sa vie (45 a 50 %)'),
(65103,0,18,0,59,0,100,0,1,0,0,0,0,0,142,26,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - moitie de sa vie (50 a 55 %)'),
(65103,0,19,0,59,0,100,0,1,0,0,0,0,0,142,29,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - moitie de sa vie (55 a 60 %)'),
(65103,0,20,0,59,0,100,0,1,0,0,0,0,0,142,31,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - moitie de sa vie (60 a 65 %)'),
(65103,0,21,0,59,0,100,0,1,0,0,0,0,0,142,34,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - moitie de sa vie (65 a 70 %)'),
(65103,0,22,0,59,0,100,0,1,0,0,0,0,0,142,36,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - moitie de sa vie (70 a 75 %)'),
(65103,0,23,0,59,0,100,0,1,0,0,0,0,0,142,39,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - moitie de sa vie (75 a 80 %)'),
(65103,0,24,0,59,0,100,0,1,0,0,0,0,0,142,41,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - moitie de sa vie (80 a 85 %)'),
(65103,0,25,0,59,0,100,0,1,0,0,0,0,0,142,44,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - moitie de sa vie (85 a 90 %)'),
(65103,0,26,0,59,0,100,0,1,0,0,0,0,0,142,46,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - moitie de sa vie (90 a 95 %)'),
(65103,0,27,0,59,0,100,0,1,0,0,0,0,0,142,49,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - moitie de sa vie (95 a 100 %)'),
(65105,0,0,0,4,0,100,0,0,0,0,0,0,0,11,19778,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Demoralizing Shout'),
(65105,0,1,0,4,0,50,0,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - aggro'),
(65105,0,2,0,6,0,50,0,0,0,0,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - mort'),
(65105,0,3,0,0,0,100,0,6000,6000,6000,6000,0,0,11,665701,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Whirlwind'),
(65105,0,4,5,0,0,100,0,16500,16500,16500,16500,0,0,11,19778,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Demoralizing Shout'),
(65105,0,5,0,61,0,100,0,0,0,0,0,0,0,1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Demoralizing Shout'),
(65105,0,6,0,0,0,100,0,15000,15000,15000,15000,0,0,11,665711,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Thunderclap'),
(65110,0,0,0,0,0,100,0,21000,21000,21000,21000,0,0,11,665722,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Poison'),
(65111,0,0,0,0,0,100,0,10000,10000,10000,10000,0,0,11,16549,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Wound'),
(65112,0,0,0,0,0,100,0,35000,35000,35000,35000,0,0,11,3609,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Paralyzing Poison'),
(50106,0,0,0,0,0,100,0,10000,10000,10000,10000,0,0,11,27989,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Arcane Explosion'),
(61317,0,0,0,0,0,100,0,0,0,8000,10000,0,0,11,665713,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Earth Shock'),
(61317,0,1,0,0,0,100,0,3000,3000,16000,18000,0,0,11,17207,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Whirlwind'),
(61317,0,2,0,0,0,100,0,25000,35000,25000,35000,0,0,11,665710,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Empowered Dust'),
(61318,0,0,0,0,0,100,0,0,0,10000,12000,0,0,11,665723,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Arcane Bolt'),
(61318,0,1,0,0,0,100,0,3000,3000,16000,16000,0,0,11,665715,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Arcane Explosion'),
(61318,0,2,0,0,0,100,0,16000,16000,16000,16000,0,0,11,665707,0,0,0,0,0,5,30,1,0,0,0,0,0,0,'Black Morass (Turtle) - Temporal Conflux'),
(65126,0,0,0,0,0,100,0,12000,12000,6000,8000,0,0,11,22642,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Brood Power: Bronze'),
(65128,0,0,0,0,0,100,0,12000,12000,6000,8000,0,0,11,22642,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Brood Power: Bronze'),
(91000,0,0,0,0,0,100,0,12000,12000,6000,8000,0,0,11,22642,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Brood Power: Bronze'),
(61316,0,0,0,0,0,100,0,10000,10000,10000,10000,0,0,11,665708,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Sand Blast'),
(61316,0,1,0,0,0,100,0,25000,35000,25000,35000,0,0,11,665709,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Blinding Sand'),
(61575,0,0,0,0,0,100,0,8000,8000,12000,12000,0,0,11,17682,0,0,0,0,0,5,20,1,1,0,0,0,0,0,'Black Morass (Turtle) - Drain Mana'),
(61575,0,1,0,0,0,100,0,3000,3000,11000,13000,0,0,11,665718,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Mind Blast'),
(61575,0,2,0,0,0,100,0,0,0,15000,18000,0,0,11,665707,0,0,0,0,0,5,30,1,0,0,0,0,0,0,'Black Morass (Turtle) - Temporal Conflux'),
(61575,0,3,0,0,0,100,0,6000,6000,5000,8000,0,0,11,9433,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Arcane Explosion'),
(65113,0,0,0,4,0,100,0,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Chronar engage'),
(65113,0,1,0,6,0,100,0,0,0,0,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - mort'),
(65113,0,2,0,0,0,100,0,5000,5000,60000,60000,0,0,11,665702,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Incapacitating Shout'),
(65113,0,3,0,0,0,100,0,18000,18000,18000,18000,0,0,11,13737,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Mortal Strike'),
(65113,0,4,5,0,0,100,0,25000,25000,25000,25000,0,0,11,12887,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Sweeping Slam'),
(65113,0,5,0,61,0,100,0,0,0,0,0,0,0,1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Sweeping Slam'),
(65113,0,6,7,0,0,100,0,17000,17000,10000,17000,0,0,11,22067,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Reflection'),
(65113,0,7,0,61,0,100,0,0,0,0,0,0,0,1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Reflection'),
(65113,0,8,9,2,0,100,1,0,34,0,0,0,0,1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - moins de 35 %'),
(65113,0,9,0,61,0,100,0,0,0,0,0,0,0,75,28131,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Enrage'),
(65116,0,0,0,25,0,100,0,0,0,0,0,0,0,22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - phase 1'),
(65116,0,1,0,4,0,100,0,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Epochronos engage'),
(65116,0,2,0,0,1,100,0,3000,3000,15000,15000,0,0,11,665720,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Sand Breath'),
(65116,0,3,0,0,1,100,0,12000,12000,12000,12000,0,0,11,23919,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Swoop'),
(65116,0,4,0,0,1,100,0,10000,10000,10000,10000,0,0,11,24857,0,0,0,0,0,5,25,1,0,0,0,0,0,0,'Black Morass (Turtle) - Arcane Blast'),
(65116,0,5,0,0,4,100,0,1,1,15000,15000,0,0,11,665720,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Sand Breath'),
(65116,0,6,0,0,4,100,0,1,1,12000,12000,0,0,11,23919,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Swoop'),
(65116,0,7,0,0,4,100,0,1,1,10000,10000,0,0,11,24857,0,0,0,0,0,5,25,1,0,0,0,0,0,0,'Black Morass (Turtle) - Arcane Blast'),
(65116,0,8,9,2,1,100,1,0,49,0,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - moins de 50 %'),
(65116,0,9,10,61,0,100,0,0,0,0,0,0,0,22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - banni'),
(65116,0,10,11,61,0,100,0,0,0,0,0,0,0,75,665703,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Banish'),
(65116,0,11,12,61,0,100,0,0,0,0,0,0,0,125,6511600,6511602,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - un echo au hasard'),
(65116,0,12,0,61,0,100,0,0,0,0,0,0,0,67,1,1000,1000,250,250,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - surveille l echo'),
(65116,0,13,0,59,0,100,0,6511600,0,0,0,0,0,12,65117,7,600000,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - echo 65117'),
(65116,0,14,0,59,0,100,0,6511601,0,0,0,0,0,12,65118,7,600000,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - echo 65118'),
(65116,0,15,0,59,0,100,0,6511602,0,0,0,0,0,12,65119,7,600000,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - echo 65119'),
(65116,0,16,0,59,2,100,0,1,0,0,0,0,0,75,665703,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - reste banni tant que l echo vit'),
(65116,0,17,18,59,2,100,0,1,0,0,0,0,0,22,3,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - le banissement est fini'),
(65116,0,18,0,61,0,100,0,0,0,0,0,0,0,74,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - fin de la surveillance'),
(65116,0,19,20,2,0,100,1,0,24,0,0,0,0,1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - moins de 25 %'),
(65116,0,20,0,61,0,100,0,0,0,0,0,0,0,75,665902,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - incante 25 % plus vite'),
(65116,0,21,0,7,0,100,0,0,0,0,0,0,0,41,0,0,0,0,0,0,204,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - renvoie l echo'),
(65116,0,22,23,6,0,100,0,0,0,0,0,0,0,1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - mort'),
(65116,0,23,24,61,0,100,0,0,0,0,0,0,0,41,0,0,0,0,0,0,15,2010865,100,0,0,0,0,0,0,'Black Morass (Turtle) - la cascade de sable s ouvre'),
(65116,0,24,0,61,0,100,0,0,0,0,0,0,0,45,1,1,0,0,0,0,11,65130,250,0,0,0,0,0,0,'Black Morass (Turtle) - Neto s en va'),
(65117,0,0,0,54,0,100,0,0,0,0,0,0,0,38,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - attaque'),
(65118,0,0,0,54,0,100,0,0,0,0,0,0,0,38,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - attaque'),
(65119,0,0,0,54,0,100,0,0,0,0,0,0,0,38,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - attaque'),
(65117,0,1,0,0,0,100,0,15000,15000,15000,15000,0,0,11,19280,32,0,2,0,0,17,0,30,0,0,0,0,0,0,'Black Morass (Turtle) - Devouring Plague, 2 joueurs'),
(65117,0,2,0,0,0,100,0,8000,8000,25000,25000,0,0,11,665712,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Death & Decay'),
(65117,0,3,0,0,0,100,0,5000,5000,10000,10000,0,0,11,28412,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Death Coil'),
(65117,0,4,0,0,0,100,0,6000,6000,6000,6000,0,0,11,19777,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Dark Strike'),
(65118,0,1,0,0,0,100,0,8000,8000,8000,8000,0,0,11,19630,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Cone of Fire'),
(65118,0,2,0,0,0,100,0,500,500,30000,30000,0,0,11,9482,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Amplify Flames'),
(65118,0,3,0,31,0,100,0,9482,0,0,0,0,0,75,9482,0,0,0,0,0,17,0,10,0,0,0,0,0,0,'Black Morass (Turtle) - Amplify Flames : tous les joueurs a 10 m'),
(65118,0,4,0,0,0,100,0,10000,10000,10000,10000,0,0,11,20228,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Pyroblast'),
(65119,0,1,0,54,0,100,0,0,0,0,0,0,0,20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - pas de melee'),
(65119,0,2,0,60,0,100,0,500,500,2000,2000,0,0,11,20545,34,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Lightning Shield'),
(65119,0,3,0,0,0,100,0,8000,8000,8000,8000,0,0,11,665721,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Chain Lightning'),
(65119,0,4,0,0,0,100,0,18000,18000,18000,18000,0,0,11,26550,0,0,0,0,0,5,30,1,0,0,0,0,0,0,'Black Morass (Turtle) - Lightning Cloud'),
(65119,0,5,0,0,0,100,0,1000,1000,1000,1000,0,0,11,665714,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Lightning Bolt'),
(65122,0,0,0,25,0,100,0,0,0,0,0,0,0,103,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - libre'),
(65122,0,1,0,7,0,100,0,0,0,0,0,0,0,74,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - libre'),
(65122,0,2,0,0,0,100,0,1000,1000,15000,15000,0,0,11,7102,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Contagion of Rot'),
(65122,0,3,4,0,0,100,0,10000,10000,25000,25000,0,0,64,1,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Consume : choisit sa cible'),
(65122,0,4,5,61,0,100,0,0,0,0,0,0,0,11,665704,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Consume'),
(65122,0,5,6,61,0,100,0,0,0,0,0,0,0,11,665900,2,0,0,0,0,12,1,0,0,0,0,0,0,0,'Black Morass (Turtle) - avale'),
(65122,0,6,7,61,0,100,0,0,0,0,0,0,0,103,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - ne bouge plus'),
(65122,0,7,8,61,0,100,0,0,0,0,0,0,0,1,0,0,0,0,0,0,12,1,0,0,0,0,0,0,0,'Black Morass (Turtle) - Consume'),
(65122,0,8,0,61,0,100,0,0,0,0,0,0,0,67,1,15500,15500,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - 15,5 s'),
(65122,0,9,10,59,0,100,0,1,0,0,0,0,0,11,10689,2,0,0,0,0,12,1,0,0,0,0,0,0,0,'Black Morass (Turtle) - recrache'),
(65122,0,10,11,61,0,100,0,0,0,0,0,0,0,28,665900,0,0,0,0,0,12,1,0,0,0,0,0,0,0,'Black Morass (Turtle) - recrache'),
(65122,0,11,0,61,0,100,0,0,0,0,0,0,0,103,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - libre'),
(65122,0,12,0,0,0,100,0,5000,5000,18000,18000,0,0,11,25051,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Sunder Armor'),
(65124,0,0,0,1,0,100,0,500,500,5000,5000,0,0,11,1787,34,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - camoufle hors combat'),
(65124,0,1,2,4,0,100,0,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Mossheart engage'),
(65124,0,2,0,61,0,100,0,0,0,0,0,0,0,28,1787,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - se montre'),
(65124,0,3,0,5,0,100,0,0,0,1,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - a tue un joueur'),
(65124,0,4,0,6,0,100,0,0,0,0,0,0,0,1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - mort'),
(65124,0,5,0,0,0,100,0,100,100,1000,1000,0,0,11,8148,34,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Thorns Aura'),
(65124,0,6,0,2,0,100,1,0,74,0,0,0,0,22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - moins de 75 %'),
(65124,0,7,0,25,0,100,0,0,0,0,0,0,0,22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - remis a neuf'),
(65124,0,8,0,0,1,100,0,500,500,20000,20000,0,0,11,665719,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Rejuvenation'),
(65124,0,9,0,2,0,100,1,0,49,0,0,0,0,75,14535,0,0,0,0,0,17,0,10,0,0,0,0,0,0,'Black Morass (Turtle) - 50 % : Dredge Sickness a 10 m'),
(65124,0,10,0,2,0,100,1,0,24,0,0,0,0,75,14535,0,0,0,0,0,17,0,10,0,0,0,0,0,0,'Black Morass (Turtle) - 25 % : Dredge Sickness a 10 m'),
(65124,0,11,12,0,0,100,0,25000,25000,25000,25000,0,0,11,665706,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Entangling Roots'),
(65124,0,12,0,61,0,100,0,0,0,0,0,0,0,1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Entangling Roots'),
(65124,0,13,0,0,0,100,0,18000,18000,18000,18000,0,0,67,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - mousse'),
(65124,0,14,0,59,0,100,0,1,0,0,0,0,0,11,6870,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - mains deja prises : les pieds'),
(65124,0,15,0,59,0,100,0,1,0,0,0,0,0,11,6866,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - les mains d abord'),
(65124,0,16,0,59,0,100,0,1,0,0,0,0,0,1,4,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - mousse'),
(65125,0,0,0,25,0,100,0,0,0,0,0,0,0,22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - pas enragee'),
(65125,0,1,2,4,0,100,0,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Antnormi engage'),
(65125,0,2,3,61,0,100,0,0,0,0,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Antnormi engage'),
(65125,0,3,0,61,0,100,0,0,0,0,0,0,0,216,30246,0,1,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - voix'),
(65125,0,4,5,6,0,100,0,0,0,0,0,0,0,1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - mort'),
(65125,0,5,0,61,0,100,0,0,0,0,0,0,0,216,30247,0,1,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - voix'),
(65125,0,6,0,0,0,100,0,12000,12000,12000,12000,0,0,11,21919,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Thrash'),
(65125,0,7,8,0,0,100,0,20000,20000,25000,25000,0,0,1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - prepare son cri'),
(65125,0,8,0,61,0,100,0,0,0,0,0,0,0,67,1,5000,5000,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - 5 s plus tard'),
(65125,0,9,0,59,0,100,0,1,0,0,0,0,0,11,16096,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - Cowering Roar'),
(65125,0,10,0,0,0,100,0,15000,15000,10000,10000,0,0,11,665717,0,0,0,0,0,5,30,1,1,0,0,0,0,0,'Black Morass (Turtle) - Shadow Shock sur un lanceur de sorts'),
(65125,0,11,12,0,1,100,1,300000,300000,0,0,0,0,11,28131,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - enrage'),
(65125,0,12,13,61,0,100,0,0,0,0,0,0,0,22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - enragee'),
(65125,0,13,14,61,0,100,0,0,0,0,0,0,0,1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - enragee'),
(65125,0,14,0,61,0,100,0,0,0,0,0,0,0,216,30248,0,1,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - voix'),
(65125,0,15,16,2,1,100,1,0,19,0,0,0,0,11,28131,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - enrage'),
(65125,0,16,17,61,0,100,0,0,0,0,0,0,0,22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - enragee'),
(65125,0,17,18,61,0,100,0,0,0,0,0,0,0,1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - enragee'),
(65125,0,18,0,61,0,100,0,0,0,0,0,0,0,216,30248,0,1,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - voix'),
(65130,0,0,1,38,0,100,0,1,1,0,0,0,0,47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - s en va'),
(65130,0,1,0,61,0,100,0,0,0,0,0,0,0,81,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - s en va'),
(65130,0,2,3,62,0,100,0,92100310,0,0,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - passage'),
(65130,0,3,4,61,0,100,0,0,0,0,0,0,0,1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'Black Morass (Turtle) - passage'),
(65130,0,4,0,61,0,100,0,0,0,0,0,0,0,62,833,0,0,0,0,0,7,0,0,0,0,-1557.8,7102.3,23.86,3.17,'Black Morass (Turtle) - passage');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceId`=0 AND `SourceEntry` IN (50106,61316,61317,61318,61575,65100,65101,65102,65103,65105,65110,65111,65112,65113,65116,65117,65118,65119,65122,65124,65125,65126,65128,65130,91000);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,4,65100,0,0,1,2,665716,0,0,0,0,0,'','Black Morass (Turtle) - Cleave si Rend est deja la'),
(22,5,65100,0,0,1,2,665716,0,0,1,0,0,'','Black Morass (Turtle) - Rend sinon'),
(22,9,65103,0,0,38,1,5,4,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (0 a 5 %)'),
(22,9,65103,0,0,38,1,0,3,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (0 a 5 %)'),
(22,10,65103,0,0,38,1,10,4,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (5 a 10 %)'),
(22,10,65103,0,0,38,1,5,1,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (5 a 10 %)'),
(22,11,65103,0,0,38,1,15,4,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (10 a 15 %)'),
(22,11,65103,0,0,38,1,10,1,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (10 a 15 %)'),
(22,12,65103,0,0,38,1,20,4,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (15 a 20 %)'),
(22,12,65103,0,0,38,1,15,1,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (15 a 20 %)'),
(22,13,65103,0,0,38,1,25,4,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (20 a 25 %)'),
(22,13,65103,0,0,38,1,20,1,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (20 a 25 %)'),
(22,14,65103,0,0,38,1,30,4,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (25 a 30 %)'),
(22,14,65103,0,0,38,1,25,1,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (25 a 30 %)'),
(22,15,65103,0,0,38,1,35,4,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (30 a 35 %)'),
(22,15,65103,0,0,38,1,30,1,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (30 a 35 %)'),
(22,16,65103,0,0,38,1,40,4,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (35 a 40 %)'),
(22,16,65103,0,0,38,1,35,1,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (35 a 40 %)'),
(22,17,65103,0,0,38,1,45,4,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (40 a 45 %)'),
(22,17,65103,0,0,38,1,40,1,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (40 a 45 %)'),
(22,18,65103,0,0,38,1,50,4,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (45 a 50 %)'),
(22,18,65103,0,0,38,1,45,1,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (45 a 50 %)'),
(22,19,65103,0,0,38,1,55,4,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (50 a 55 %)'),
(22,19,65103,0,0,38,1,50,1,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (50 a 55 %)'),
(22,20,65103,0,0,38,1,60,4,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (55 a 60 %)'),
(22,20,65103,0,0,38,1,55,1,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (55 a 60 %)'),
(22,21,65103,0,0,38,1,65,4,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (60 a 65 %)'),
(22,21,65103,0,0,38,1,60,1,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (60 a 65 %)'),
(22,22,65103,0,0,38,1,70,4,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (65 a 70 %)'),
(22,22,65103,0,0,38,1,65,1,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (65 a 70 %)'),
(22,23,65103,0,0,38,1,75,4,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (70 a 75 %)'),
(22,23,65103,0,0,38,1,70,1,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (70 a 75 %)'),
(22,24,65103,0,0,38,1,80,4,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (75 a 80 %)'),
(22,24,65103,0,0,38,1,75,1,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (75 a 80 %)'),
(22,25,65103,0,0,38,1,85,4,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (80 a 85 %)'),
(22,25,65103,0,0,38,1,80,1,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (80 a 85 %)'),
(22,26,65103,0,0,38,1,90,4,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (85 a 90 %)'),
(22,26,65103,0,0,38,1,85,1,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (85 a 90 %)'),
(22,27,65103,0,0,38,1,95,4,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (90 a 95 %)'),
(22,27,65103,0,0,38,1,90,1,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (90 a 95 %)'),
(22,28,65103,0,0,38,1,100,4,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (95 a 100 %)'),
(22,28,65103,0,0,38,1,95,1,0,0,0,0,'','Black Morass (Turtle) - moitie de sa vie (95 a 100 %)'),
(22,17,65116,0,0,1,1,665703,0,0,1,0,0,'','Black Morass (Turtle) - reste banni tant que l echo vit'),
(22,17,65116,0,1,1,1,665703,0,0,1,0,0,'','Black Morass (Turtle) - reste banni tant que l echo vit'),
(22,17,65116,0,2,1,1,665703,0,0,1,0,0,'','Black Morass (Turtle) - reste banni tant que l echo vit'),
(22,17,65116,0,0,29,1,65117,100,0,0,0,0,'','Black Morass (Turtle) - reste banni tant que l echo vit'),
(22,17,65116,0,1,29,1,65118,100,0,0,0,0,'','Black Morass (Turtle) - reste banni tant que l echo vit'),
(22,17,65116,0,2,29,1,65119,100,0,0,0,0,'','Black Morass (Turtle) - reste banni tant que l echo vit'),
(22,18,65116,0,0,1,1,665703,0,0,1,0,0,'','Black Morass (Turtle) - le banissement est fini'),
(22,18,65116,0,0,29,1,65117,100,0,1,0,0,'','Black Morass (Turtle) - le banissement est fini'),
(22,18,65116,0,0,29,1,65118,100,0,1,0,0,'','Black Morass (Turtle) - le banissement est fini'),
(22,18,65116,0,0,29,1,65119,100,0,1,0,0,'','Black Morass (Turtle) - le banissement est fini'),
(22,3,65122,0,0,1,2,7102,0,0,1,0,0,'','Black Morass (Turtle) - Contagion of Rot'),
(22,15,65124,0,0,1,2,6866,0,0,0,0,0,'','Black Morass (Turtle) - mains deja prises : les pieds'),
(22,16,65124,0,0,1,2,6866,0,0,1,0,0,'','Black Morass (Turtle) - les mains d abord');
DELETE FROM `creature_text` WHERE `CreatureID` IN (65100,65101,65102,65103,65105,65113,65116,65122,65124,65125,65130);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(65100,0,0,'Our numbers are endless!',12,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65100,0,1,'Our mission cannot be compromised!',12,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65100,1,0,'You''re too late, we are infinite...',14,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65101,0,0,'The sands flow in our favor, we cannot be stopped!',12,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65101,0,1,'Our mission cannot be compromised! Stop them!',12,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65101,1,0,'You''re only delaying the inevitable... ',14,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65101,2,0,'Your pathetic magic means nothing!',12,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65102,0,0,'Our rifts must be preserved!',12,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65102,0,1,'Our time has come!',12,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65102,1,0,'You''ve merely removed a grain from the hourglass... ',14,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65102,2,0,'The timeways are ours to command!',12,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65103,0,0,'The whelp begins vibrating with the energy it''s absorbed!',16,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65105,0,0,'The sands of time shall be scattered to the winds!',12,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65105,1,0,'Impossible... ',12,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65105,2,0,'Your courage fails!',14,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65113,0,0,'It seems we have visitors. You should not have come here mortals, now I will ensure that you will not leave.',14,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65113,1,0,'Too soon...',12,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65113,2,0,'You''re nothing compared to my might!',14,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65113,3,0,'Your magic turns against you!',14,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65113,4,0,'Enough playing around, this ends now!',14,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65116,0,0,'Time moves in our favor, your intrusion ends here!',14,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65116,1,0,'Face the consequences of your actions!',14,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65116,2,0,'Time for a change of pace!',14,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65116,3,0,'We are infinite...',14,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65122,0,0,'|cffff8040Rotmaw is consuming $n and cannot move!|r',41,0,100,0,0,0,0,3,'Black Morass (Turtle)'),
(65124,0,0,'Who dares defile the sanctity of the morass...',14,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65124,1,0,'You belong to the bog now...',12,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65124,2,0,'I failed...',12,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65124,3,0,'The very earth rises in defiance...',14,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65124,4,0,'|cffff8040Mossheart covers $n with moss!|r',41,0,100,0,0,0,0,3,'Black Morass (Turtle)'),
(65125,0,0,'You again?! So the others have failed to stop the lapdogs of the Bronze, pathetic. Know that I am not like them, I have spent centuries in a paradox to attain this form.',14,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65125,1,0,'We are Infinite!Your journey ends here now, time will belong to US!',14,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65125,2,0,'Let time undo you!',14,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65125,3,0,'My death changes nothing, YOU HEAR ME? NOTHING!',12,0,100,0,0,0,0,0,'Black Morass (Turtle)'),
(65125,4,0,'|cffff8040Antnormi is preparing for a bellowing roar!|r',41,0,100,0,0,0,0,3,'Black Morass (Turtle)'),
(65130,0,0,'Good luck with the challenges ahead.',15,0,100,0,0,0,0,0,'Black Morass (Turtle)');
UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='' WHERE `entry` IN (50106,61316,61317,61318,61575,65100,65101,65102,65103,65105,65110,65111,65112,65113,65116,65117,65118,65119,65122,65124,65125,65126,65128,65130,91000);
UPDATE `creature_template` SET `flags_extra`=`flags_extra`|1 WHERE `entry` IN (65113,65116,65122,65124,65125,61316,61575);
DELETE FROM `creature_immunities` WHERE `ID` BETWEEN 921800 AND 921899;
INSERT INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES
(921800,0,0,16827436,'','',0,0,'Turtle mechanic_immune_mask 8413718 school 0'),
(921801,0,0,1293352638,'','',0,0,'Turtle mechanic_immune_mask 646676319 school 0'),
(921802,0,0,163840,'','',0,0,'Turtle mechanic_immune_mask 81920 school 0'),
(921803,0,0,136354,'','',0,0,'Turtle mechanic_immune_mask 68177 school 0'),
(921804,0,0,14464,'','',0,0,'Turtle mechanic_immune_mask 7232 school 0'),
(921805,0,0,292768,'','',0,0,'Turtle mechanic_immune_mask 146384 school 0'),
(921806,0,0,131074,'','',0,0,'Turtle mechanic_immune_mask 65537 school 0'),
(921807,64,0,32,'','',0,0,'Turtle mechanic_immune_mask 16 school 64'),
(921808,0,0,1234599862,'','',0,0,'Turtle mechanic_immune_mask 617299931 school 0');
UPDATE `creature_template_model` SET `DisplayScale`=1.0154 WHERE `CreatureID`=50105 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=0.8696 WHERE `CreatureID`=50106 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=60373 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.3000 WHERE `CreatureID`=60622 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=3.4667 WHERE `CreatureID`=61316 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.7333 WHERE `CreatureID`=61317 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.7391 WHERE `CreatureID`=61318 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=2.4000 WHERE `CreatureID`=61575 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.1000 WHERE `CreatureID`=65004 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.1500 WHERE `CreatureID`=65005 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.5000 WHERE `CreatureID`=65100 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.8000 WHERE `CreatureID`=65101 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.5000 WHERE `CreatureID`=65102 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.3000 WHERE `CreatureID`=65103 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.2500 WHERE `CreatureID`=65105 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=2.5000 WHERE `CreatureID`=65110 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=65111 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=0.8696 WHERE `CreatureID`=65112 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=2.7000 WHERE `CreatureID`=65113 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=2.0000 WHERE `CreatureID`=65116 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=0.3000 WHERE `CreatureID`=65117 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=0.5000 WHERE `CreatureID`=65118 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=0.4286 WHERE `CreatureID`=65119 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=2.7273 WHERE `CreatureID`=65122 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=0.9333 WHERE `CreatureID`=65124 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=65125 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=2.0000 WHERE `CreatureID`=65126 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=2.0000 WHERE `CreatureID`=65128 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=65130 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=80943 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=0.2500 WHERE `CreatureID`=81048 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=81265 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=91000 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=91001 AND `Idx`=0;
UPDATE `creature_template_model` SET `DisplayScale`=1.0000 WHERE `CreatureID`=91002 AND `Idx`=0;
UPDATE `creature` SET `spawntimesecs`=604800 WHERE `map`=833 AND `id` IN (65113,65116,65122,65124,65125,61316,61575);
DELETE FROM `gameobject_template` WHERE `entry`=2010865;
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data3`,`Data4`,`Data5`,`Data6`,`Data7`,`Data8`,`Data9`,`Data10`,`Data11`,`Data12`,`Data13`,`Data14`,`Data15`,`Data16`,`Data17`,`Data18`,`Data19`,`Data20`,`Data21`,`Data22`,`Data23`,`AIName`,`ScriptName`,`VerifiedBuild`) VALUES
(2010865,5,82830,'SANDWATERFALL - LARGE','','','',3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',0);
DELETE FROM `gameobject` WHERE `guid`=10029001;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnMask`,`phaseMask`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`VerifiedBuild`,`Comment`) VALUES
(10029001,2010865,833,0,0,1,1,-1432.93,7002.09,-14.3602,0.966082,0,0,0.464474,0.885587,604800,100,1,'',0,'Black Morass (Turtle) - cascade de sable');
DELETE FROM `npc_text` WHERE `ID`=91976;
INSERT INTO `npc_text` (`ID`,`text0_0`,`Probability0`) VALUES
(91976,'It seems you''ve fractured the timeline, $n. You weren''t meant to perish here. You must correct your mistakes to align the timelines. I cannot do that for you.',1);
DELETE FROM `gossip_menu` WHERE `MenuID`=92100310;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`) VALUES
(92100310,91976);
DELETE FROM `gossip_menu_option` WHERE `MenuID`=92100310;
INSERT INTO `gossip_menu_option` (`MenuID`,`OptionID`,`OptionIcon`,`OptionText`,`OptionBroadcastTextID`,`OptionType`,`OptionNpcFlag`,`ActionMenuID`,`ActionPoiID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`VerifiedBuild`) VALUES
(92100310,0,0,'I will make this right.',0,1,1,0,0,0,0,'',0,0);
UPDATE `creature_template` SET `gossip_menu_id`=92100310 WHERE `entry`=65130;
