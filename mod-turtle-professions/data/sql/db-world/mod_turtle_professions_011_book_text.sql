-- mod-turtle-professions : the gardening book has real line breaks, not the letters \n
UPDATE `page_text` SET `Text`=REPLACE(`Text`,CONCAT(CHAR(92),'n'),CHAR(10)) WHERE `ID`=50100;
