-- Two quests of Turtle had no giver at all (also in the Turtle files): Akh Z'ador speaks in the first one, right after his cure
DELETE FROM `creature_queststarter` WHERE `id`=91782 AND `quest`=41921;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (91782,41921);
