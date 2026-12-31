-- mod-turtle-content 959: give 178 Turtle items their equip bonuses back (crit, hit, haste, dodge, parry, block, spell penetration).
-- Cause: the converter kept a Turtle item spell only when the 3.3.5 spell had the very same NAME. Blizzard renamed these
-- spells in 3.x ("Increased Critical 1" -> "Increased Critical 14"), so they were written as 0. The spell ids still exist,
-- in the server and in the client, with the same meaning, and hundreds of stock items use them.
-- Haste (Turtle spell 13679, "attack and casting speed 1%") has no such 3.3.5 spell: it becomes 10 haste rating (stat 36).
-- Only empty slots are filled. No client change is needed. Safe to run again.

-- +14 critical strike rating (Turtle: 1% crit) : 32 items
UPDATE `item_template` SET `spellid_1`=7597, `spelltrigger_1`=1 WHERE `spellid_1`=0 AND `entry` IN (58032,58094,60153,60220,60414,60421,60436,60739,61543,61602,80507,80509,80511,80517,80531,80534,80537,80538,80547,80607,80609,80611,80617,80631,80634,80637,80638,1033131,1033872,1041955,1042384,1050024);

-- +28 critical strike rating (2% crit) : 2 items
UPDATE `item_template` SET `spellid_1`=7598, `spelltrigger_1`=1 WHERE `spellid_1`=0 AND `entry` IN (60562,81369);

-- +14 ranged critical strike rating : 2 items
UPDATE `item_template` SET `spellid_1`=9132, `spelltrigger_1`=1 WHERE `spellid_1`=0 AND `entry` IN (61306,80789);

-- +20 parry rating (1%) : 12 items
UPDATE `item_template` SET `spellid_1`=13665, `spelltrigger_1`=1 WHERE `spellid_1`=0 AND `entry` IN (60187,60438,60451,60481,60610,60736,61378,61623,83493,1033046,1033123,1035999);

-- +40 parry rating (2%) : 1 items
UPDATE `item_template` SET `spellid_1`=13667, `spelltrigger_1`=1 WHERE `spellid_1`=0 AND `entry` IN (81365);

-- +12 dodge rating (1%) : 18 items
UPDATE `item_template` SET `spellid_1`=13669, `spelltrigger_1`=1 WHERE `spellid_1`=0 AND `entry` IN (58144,58152,60285,60307,60503,60504,60695,60844,60887,61092,61314,61327,61581,61597,61767,81014,81362,1033864);

-- +5 block rating (1%) : 5 items
UPDATE `item_template` SET `spellid_1`=13674, `spelltrigger_1`=1 WHERE `spellid_1`=0 AND `entry` IN (58102,60269,60931,1033129,1041721);

-- +10 block rating (2%) : 1 items
UPDATE `item_template` SET `spellid_1`=13675, `spelltrigger_1`=1 WHERE `spellid_1`=0 AND `entry` IN (58197);

-- +10 hit rating (1%) : 16 items
UPDATE `item_template` SET `spellid_1`=15464, `spelltrigger_1`=1 WHERE `spellid_1`=0 AND `entry` IN (58078,58150,58203,60138,60228,60348,60612,60625,60699,60972,61324,61537,61545,1033125,1041062,1042370);

-- block value : 1 items
UPDATE `item_template` SET `spellid_1`=23172, `spelltrigger_1`=1 WHERE `spellid_1`=0 AND `entry` IN (60435);

-- block value : 2 items
UPDATE `item_template` SET `spellid_1`=23181, `spelltrigger_1`=1 WHERE `spellid_1`=0 AND `entry` IN (80543,80643);

-- +8 hit rating (1% spell hit) : 18 items
UPDATE `item_template` SET `spellid_1`=23727, `spelltrigger_1`=1 WHERE `spellid_1`=0 AND `entry` IN (58178,58186,60423,60540,60614,60622,60771,60847,61309,61563,61588,61661,61753,80512,80612,81363,1033347,1041126);

-- +16 hit rating (2% spell hit) : 1 items
UPDATE `item_template` SET `spellid_1`=23729, `spelltrigger_1`=1 WHERE `spellid_1`=0 AND `entry` IN (1033873);

-- +15 spell penetration : 1 items
UPDATE `item_template` SET `spellid_1`=28869, `spelltrigger_1`=1 WHERE `spellid_1`=0 AND `entry` IN (60549);

-- +14 critical strike rating (Turtle: 1% crit) : 7 items
UPDATE `item_template` SET `spellid_2`=7597, `spelltrigger_2`=1 WHERE `spellid_2`=0 AND `entry` IN (58059,60413,60997,61068,80521,80621,81360);

-- +20 parry rating (1%) : 1 items
UPDATE `item_template` SET `spellid_2`=13665, `spelltrigger_2`=1 WHERE `spellid_2`=0 AND `entry` IN (81362);

-- +12 dodge rating (1%) : 2 items
UPDATE `item_template` SET `spellid_2`=13669, `spelltrigger_2`=1 WHERE `spellid_2`=0 AND `entry` IN (61080,81369);

-- +10 block rating (2%) : 1 items
UPDATE `item_template` SET `spellid_2`=13675, `spelltrigger_2`=1 WHERE `spellid_2`=0 AND `entry` IN (61591);

-- +10 hit rating (1%) : 11 items
UPDATE `item_template` SET `spellid_2`=15464, `spelltrigger_2`=1 WHERE `spellid_2`=0 AND `entry` IN (58092,60436,61595,80522,80524,80622,80624,80674,81365,1033190,1051892);

-- block value : 1 items
UPDATE `item_template` SET `spellid_2`=23172, `spelltrigger_2`=1 WHERE `spellid_2`=0 AND `entry` IN (60269);

-- block value : 1 items
UPDATE `item_template` SET `spellid_2`=23203, `spelltrigger_2`=1 WHERE `spellid_2`=0 AND `entry` IN (60434);

-- block value : 1 items
UPDATE `item_template` SET `spellid_2`=23515, `spelltrigger_2`=1 WHERE `spellid_2`=0 AND `entry` IN (60432);

-- +8 hit rating (1% spell hit) : 3 items
UPDATE `item_template` SET `spellid_2`=23727, `spelltrigger_2`=1 WHERE `spellid_2`=0 AND `entry` IN (60425,60551,1033127);

-- block value : 1 items
UPDATE `item_template` SET `spellid_2`=25036, `spelltrigger_2`=1 WHERE `spellid_2`=0 AND `entry` IN (60433);

-- +15 spell penetration : 1 items
UPDATE `item_template` SET `spellid_2`=28869, `spelltrigger_2`=1 WHERE `spellid_2`=0 AND `entry` IN (61309);

-- +14 critical strike rating (Turtle: 1% crit) : 1 items
UPDATE `item_template` SET `spellid_3`=7597, `spelltrigger_3`=1 WHERE `spellid_3`=0 AND `entry` IN (61595);

-- +8 hit rating (1% spell hit) : 2 items
UPDATE `item_template` SET `spellid_3`=23727, `spelltrigger_3`=1 WHERE `spellid_3`=0 AND `entry` IN (80541,80641);

-- +10 haste rating : 10 items
UPDATE `item_template` SET `stat_type1`=36, `stat_value1`=10 WHERE `stat_value1`=0 AND `entry` IN (58191,60400,60996,60997,61092,61354,61528,1033195,1042247,1048298);

-- +10 haste rating : 12 items
UPDATE `item_template` SET `stat_type2`=36, `stat_value2`=10 WHERE `stat_value2`=0 AND `entry` IN (58176,60550,60559,61328,61384,61616,61660,61717,1033186,1033878,1041844,1041845);

-- +10 haste rating : 15 items
UPDATE `item_template` SET `stat_type3`=36, `stat_value3`=10 WHERE `stat_value3`=0 AND `entry` IN (58167,58201,58204,60258,60274,60347,61646,61755,83217,83491,1033874,1041785,1041912,1042276,1042391);

-- +10 haste rating : 5 items
UPDATE `item_template` SET `stat_type4`=36, `stat_value4`=10 WHERE `stat_value4`=0 AND `entry` IN (58200,60221,60405,61320,61662);
