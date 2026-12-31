-- mod-turtle-content: the three pieces of Cla'ckora's idol can be put together (quest 41345). Safe to run again.
-- Each piece is an ingredient of the very spell it casts. With one charge the server asked for the piece twice (one used up, one as ingredient),
-- and a player can only carry one: nothing could ever be put together. Without the charge it is used as an ingredient only, as on Turtle WoW.
UPDATE `item_template` SET `spellcharges_1`=0 WHERE `entry` IN (1056083,1056084,1056085);
