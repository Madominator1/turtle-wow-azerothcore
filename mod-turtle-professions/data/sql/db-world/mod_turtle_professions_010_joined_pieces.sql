-- mod-turtle-professions: the halves of the advanced books and Thegren's gritted paper can be put together (quests 41282, 41333 to 41337). Safe to run again.
-- Each piece is an ingredient of the very spell it casts. With one charge the server asked for the piece twice (one used up, one as ingredient),
-- and a player can only carry one: nothing could ever be put together. Without the charge it is used as an ingredient only, as on Turtle WoW.
UPDATE `item_template` SET `spellcharges_1`=0 WHERE `entry` IN (1056080,1056081,1056097,1056098,1056100,1056101,1056102,1056103,1056104,1056105,1056106,1056107);
