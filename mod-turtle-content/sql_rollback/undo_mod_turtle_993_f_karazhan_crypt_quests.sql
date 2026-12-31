-- undo of mod_turtle_993_f_karazhan_crypt_quests.sql
SET NAMES utf8mb4;
DELETE FROM `creature_questender` WHERE `quest` IN (40309,40310,40316,40317,41374);
DELETE FROM `creature_queststarter` WHERE `quest` IN (40309,40310,40316,40317,41374);
DELETE FROM `quest_request_items` WHERE `ID` IN (40309,40310,40316,40317,41374);
DELETE FROM `quest_offer_reward` WHERE `ID` IN (40309,40310,40316,40317,41374);
DELETE FROM `quest_template_addon` WHERE `ID` IN (40309,40310,40316,40317,41374);
DELETE FROM `quest_template` WHERE `ID` IN (40309,40310,40316,40317,41374);
