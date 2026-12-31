-- Annule le lot 9 dans la base acore_world
DELETE FROM `creature_queststarter` WHERE `id`=91782 AND `quest`=41921;
DELETE FROM `updates` WHERE `name` IN ('mod_turtle_971_donneurs_de_quete_manquants.sql');
