-- mod-turtle-content : voix et musique
SET NAMES utf8mb4;
DELETE FROM `soundentries_dbc` WHERE `ID` BETWEEN 60402 AND 60421;
INSERT INTO `soundentries_dbc` (`ID`,`SoundType`,`Name`,`File_1`,`File_2`,`File_3`,`File_4`,`File_5`,`File_6`,`File_7`,`File_8`,`File_9`,`File_10`,`Freq_1`,`Freq_2`,`Freq_3`,`Freq_4`,`Freq_5`,`Freq_6`,`Freq_7`,`Freq_8`,`Freq_9`,`Freq_10`,`DirectoryBase`,`Volumefloat`,`Flags`,`MinDistance`,`DistanceCutoff`,`EAXDef`,`SoundEntriesAdvancedID`) VALUES
(60402,10,'Moroesbattle','Moroesbattle1.mp3','','','','','','','','','',1,1,1,1,1,1,1,1,1,1,'Sound\\Interface\\VA',1,32,0,300,0,0),
(60403,10,'Moroesbattle2','Moroesbattle2.mp3','','','','','','','','','',1,1,1,1,1,1,1,1,1,1,'Sound\\Interface\\VA',1,32,0,300,0,0),
(60404,10,'Moroesbattle3','Moroesbattle3.mp3','','','','','','','','','',1,1,1,1,1,1,1,1,1,1,'Sound\\Interface\\VA',1,32,0,300,0,0),
(60405,10,'Moroes2nd1','Moroes2ndBattle1.mp3','','','','','','','','','',1,1,1,1,1,1,1,1,1,1,'Sound\\Interface\\VA',1,32,0,300,0,0),
(60406,10,'Moroes2nd2','Moroes2ndBattle2.mp3','','','','','','','','','',1,1,1,1,1,1,1,1,1,1,'Sound\\Interface\\VA',1,32,0,300,0,0),
(60407,10,'Moroes2nd3','Moroes2ndBattle3.mp3','','','','','','','','','',1,1,1,1,1,1,1,1,1,1,'Sound\\Interface\\VA',1,32,0,300,0,0),
(60408,10,'Moroes2nd4','Moroes2ndBattle4.mp3','','','','','','','','','',1,1,1,1,1,1,1,1,1,1,'Sound\\Interface\\VA',1,32,0,300,0,0),
(60409,10,'Grizikil1','Grizikil1.mp3','','','','','','','','','',1,1,1,1,1,1,1,1,1,1,'Sound\\Interface\\VA',1,32,0,300,0,0),
(60410,10,'Grizikil2','Grizikil2.mp3','','','','','','','','','',1,1,1,1,1,1,1,1,1,1,'Sound\\Interface\\VA',1,32,0,300,0,0),
(60411,10,'Grizikil3','Grizikil3.mp3','','','','','','','','','',1,1,1,1,1,1,1,1,1,1,'Sound\\Interface\\VA',1,32,0,300,0,0),
(60412,10,'Blackwald1','Blackwald1.mp3','','','','','','','','','',1,1,1,1,1,1,1,1,1,1,'Sound\\Interface\\VA',1,32,0,300,0,0),
(60413,10,'Blackwald2','Blackwald2.mp3','','','','','','','','','',1,1,1,1,1,1,1,1,1,1,'Sound\\Interface\\VA',1,32,0,300,0,0),
(60414,10,'Blackwald3','Blackwald3.mp3','','','','','','','','','',1,1,1,1,1,1,1,1,1,1,'Sound\\Interface\\VA',1,32,0,300,0,0),
(60415,10,'Clawlord1','Clawlord1.mp3','','','','','','','','','',1,1,1,1,1,1,1,1,1,1,'Sound\\Interface\\VA',1,32,0,300,0,0),
(60416,10,'Clawlord2','Clawlord2.mp3','','','','','','','','','',1,1,1,1,1,1,1,1,1,1,'Sound\\Interface\\VA',1,32,0,300,0,0),
(60417,10,'Clawlord3','Clawlord3.mp3','','','','','','','','','',1,1,1,1,1,1,1,1,1,1,'Sound\\Interface\\VA',1,32,0,300,0,0),
(60418,28,'Moroesbossmusic','Moroestheme.mp3','','','','','','','','','',1,1,1,1,1,1,1,1,1,1,'Sound\\Music\\ZoneMusic\\Karazhan',0.69,32,0,300,0,0),
(60419,10,'Nix_Brood','Brood_1.mp3','Brood_2.mp3','','','','','','','','',1,1,1,1,1,1,1,1,1,1,'Sound\\Interface\\VA',1,32,0,300,0,0),
(60420,10,'Nix_Minions','Minions_1.mp3','Minions_2.mp3','','','','','','','','',1,1,1,1,1,1,1,1,1,1,'Sound\\Interface\\VA',1,32,0,300,0,0),
(60421,10,'Nix_WhatGoesThere','WhatGoesThere_1.mp3','WhatGoesThere_2.mp3','','','','','','','','',1,1,1,1,1,1,1,1,1,1,'Sound\\Interface\\VA',1,32,0,300,0,0);
