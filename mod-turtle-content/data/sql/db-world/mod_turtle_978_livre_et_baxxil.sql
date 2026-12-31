-- mod-turtle-content : two quest repairs (lot 15)
-- 41893 The Ancient Wildhammer Tome : the book was on map 816, outside the dungeon (nobody could reach it).
--       Its coordinates are the table by the back entrance of Dragonmaw Retreat, in the Wetlands (map 0).
UPDATE `gameobject` SET `map`=0 WHERE `id`=2020252 AND `map`=816;
-- 55048 WANTED: Hole Escapee : Baxxil must be beaten before he offers to surrender (Turtle: npc_flags 0, his script adds the flag).
UPDATE `creature_template` SET `npcflag`=0 WHERE `entry`=91297 AND `npcflag`=1;
