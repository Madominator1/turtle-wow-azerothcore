-- mod-turtle-professions : jewelry sets. Safe to run again.
SET NAMES utf8mb4;
DELETE FROM `itemset_dbc` WHERE `ID` BETWEEN 936 AND 942;
INSERT INTO `itemset_dbc` (`ID`,`Name_Lang_enUS`,`Name_Lang_enGB`,`Name_Lang_koKR`,`Name_Lang_frFR`,`Name_Lang_deDE`,`Name_Lang_enCN`,`Name_Lang_zhCN`,`Name_Lang_enTW`,`Name_Lang_zhTW`,`Name_Lang_esES`,`Name_Lang_esMX`,`Name_Lang_ruRU`,`Name_Lang_ptPT`,`Name_Lang_ptBR`,`Name_Lang_itIT`,`Name_Lang_Unk`,`Name_Lang_Mask`,`ItemID_1`,`ItemID_2`,`ItemID_3`,`ItemID_4`,`ItemID_5`,`ItemID_6`,`ItemID_7`,`ItemID_8`,`ItemID_9`,`ItemID_10`,`ItemID_11`,`ItemID_12`,`ItemID_13`,`ItemID_14`,`ItemID_15`,`ItemID_16`,`ItemID_17`,`SetSpellID_1`,`SetSpellID_2`,`SetSpellID_3`,`SetSpellID_4`,`SetSpellID_5`,`SetSpellID_6`,`SetSpellID_7`,`SetSpellID_8`,`SetThreshold_1`,`SetThreshold_2`,`SetThreshold_3`,`SetThreshold_4`,`SetThreshold_5`,`SetThreshold_6`,`SetThreshold_7`,`SetThreshold_8`,`RequiredSkill`,`RequiredSkillRank`) VALUES
(936,'Spellweaver''s Accessories','','','','','','','','','','','','','','','',16712190,1055271,1056090,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,7501,0,0,0,0,0,0,0,2,0,0,0,0,0,0,0,0,0),
(937,'Ornate Mithril Jewelry','','','','','','','','','','','','','','','',16712190,1056089,1056070,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,25975,0,0,0,0,0,0,0,2,0,0,0,0,0,0,0,0,0),
(938,'Midnight Regalia','','','','','','','','','','','','','','','',16712190,1056091,1041312,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,14673,0,0,0,0,0,0,0,2,0,0,0,0,0,0,0,0,0),
(939,'Stormcloud Jewelry','','','','','','','','','','','','','','','',16712190,1056035,1056092,1056093,0,0,0,0,0,0,0,0,0,0,0,0,0,0,9411,0,0,0,0,0,0,0,3,0,0,0,0,0,0,0,0,0),
(940,'Goldmaster''s Jewelry','','','','','','','','','','','','','','','',16712190,1056050,1041340,1056053,0,0,0,0,0,0,0,0,0,0,0,0,0,0,21430,0,0,0,0,0,0,0,3,0,0,0,0,0,0,0,0,0),
(941,'Aquamarine Jewelry','','','','','','','','','','','','','','','',16712190,1056048,1055196,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,7507,0,0,0,0,0,0,0,2,0,0,0,0,0,0,0,0,0),
(942,'Mastercrafted Diamond Jewelry','','','','','','','','','','','','','','','',16712190,1056096,1056064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,23727,0,0,0,0,0,0,0,2,0,0,0,0,0,0,0,0,0);
