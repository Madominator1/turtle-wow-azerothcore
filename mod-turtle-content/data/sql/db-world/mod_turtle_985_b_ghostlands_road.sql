-- Opens the road from the Eastern Plaguelands to the Ghostlands: removes the fallen tree that Turtle put across it.
-- Wanted difference with Turtle: Turtle has no Ghostlands, 3.3.5 does. Undo: sql_rollback/undo_mod_turtle_985_fixes.sql
DELETE FROM `gameobject` WHERE `guid`=9450245 AND `id`=2006554;
