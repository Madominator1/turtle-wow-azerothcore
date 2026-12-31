DELETE FROM `spell_proc` WHERE `SpellId`=651247;
DELETE FROM `spell_dbc` WHERE `ID` IN (651150,651243,651245,651246,651247);
DELETE FROM `item_template` WHERE `entry` IN (55372,55373,55374,55378,55379,55380,59990);
DELETE FROM `item_dbc` WHERE `ID` IN (55372,55373,55374,55378,55379,55380,59990);
DELETE FROM `creature_loot_template` WHERE `Entry` IN (61963,61965);
DELETE FROM `creature_loot_template` WHERE `Entry` IN (3206,3207) AND `Item`=59990;
UPDATE `creature_template` SET `lootid`=0 WHERE `entry` IN (61963,61965);
DELETE FROM `updates` WHERE `name`='mod_turtle_961_boss_loot_letter.sql';
