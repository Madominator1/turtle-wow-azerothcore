-- mod-turtle-content 954: Turtle quest-start items that are also the quest's required item.
-- AzerothCore destroys a quest-start item on accept unless item_template.maxcount > 0,
-- which made these quests impossible to complete (e.g. 41194 "A Letter from the Royalty").
-- Only Turtle items are touched; stock 3.3.5 items are left as they are.
UPDATE `item_template` SET `maxcount` = 1
WHERE `entry` IN (61764, 81275, 1041122, 1041799, 1041802, 1041895, 1041939, 1042206, 1042222, 1042385)
  AND `maxcount` = 0;
