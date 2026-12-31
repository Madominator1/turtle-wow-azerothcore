-- mod-turtle-content : musique et voix
SET NAMES utf8mb4;
DELETE FROM `soundentries_dbc` WHERE `ID` IN (30245,30246,30247,30248,30274);
INSERT INTO `soundentries_dbc` (`ID`,`SoundType`,`Name`,`File_1`,`File_2`,`File_3`,`File_4`,`File_5`,`File_6`,`File_7`,`File_8`,`File_9`,`File_10`,`Freq_1`,`Freq_2`,`Freq_3`,`Freq_4`,`Freq_5`,`Freq_6`,`Freq_7`,`Freq_8`,`Freq_9`,`Freq_10`,`DirectoryBase`,`Volumefloat`,`Flags`,`MinDistance`,`DistanceCutoff`,`EAXDef`,`SoundEntriesAdvancedID`) VALUES
(30245,28,'Zone-CoT','cot_1.mp3','cot_2.mp3','cot_3.mp3','cot_4.mp3','','','','','','',1,1,1,1,1,1,1,1,1,1,'Sound\\Music\\Custom',0.69,0,0,30,0,0),
(30246,17,'Antnormi_Engage','Antnormi_Engage.wav','','','','','','','','','',1,1,1,1,1,1,1,1,1,1,'Sound\\Interface\\VA',1,0,8,45,0,0),
(30247,17,'Antnormi_Death','Antnormi_Death.wav','','','','','','','','','',1,1,1,1,1,1,1,1,1,1,'Sound\\Interface\\VA',1,0,8,45,0,0),
(30248,17,'Antnormi_Sandbreath','Antnormi_Sandbreath.wav','','','','','','','','','',1,1,1,1,1,1,1,1,1,1,'Sound\\Interface\\VA',1,0,8,45,0,0),
(30274,28,'Zone-CoT-Intro','cot_intro.mp3','','','','','','','','','',1,1,1,1,1,1,1,1,1,1,'Sound\\Music\\Custom',0.69,0,0,30,0,0);
