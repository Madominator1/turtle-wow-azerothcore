-- undo of mod_turtle_995_b_vendor_repairs.sql
SET NAMES utf8mb4;
DELETE FROM `npc_vendor` WHERE `entry`=62058;
DELETE FROM `npc_vendor` WHERE `entry`=91725 AND `item` IN (15327,29010);
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`VerifiedBuild`) VALUES
(91725,0,15327,0,0,0,0);
DELETE FROM `npc_vendor` WHERE `entry`=91725 AND `item` IN (15326,25876);
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`VerifiedBuild`) VALUES
(91725,0,15326,0,0,0,0);
DELETE FROM `npc_vendor` WHERE `entry`=91725 AND `item` IN (3111,25861);
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`VerifiedBuild`) VALUES
(91725,0,3111,0,0,0,0);
DELETE FROM `npc_vendor` WHERE `entry`=91725 AND `item` IN (2947,28979);
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`VerifiedBuild`) VALUES
(91725,0,2947,0,0,0,0);
DELETE FROM `npc_vendor` WHERE `entry`=91248 AND `item` IN (2947,28979);
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`VerifiedBuild`) VALUES
(91248,3,2947,0,0,0,0);
DELETE FROM `npc_vendor` WHERE `entry`=80267 AND `item` IN (2947,28979);
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`VerifiedBuild`) VALUES
(80267,0,2947,0,0,0,0);
DELETE FROM `npc_vendor` WHERE `entry`=80214 AND `item` IN (2947,28979);
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`VerifiedBuild`) VALUES
(80214,0,2947,0,0,0,0);
DELETE FROM `npc_vendor` WHERE `entry`=80102 AND `item` IN (2947,28979);
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`VerifiedBuild`) VALUES
(80102,0,2947,0,0,0,0);
DELETE FROM `npc_vendor` WHERE `entry`=62906 AND `item` IN (2947,28979);
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`VerifiedBuild`) VALUES
(62906,0,2947,0,0,0,0);
DELETE FROM `npc_vendor` WHERE `entry`=62628 AND `item` IN (2947,28979);
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`VerifiedBuild`) VALUES
(62628,16,2947,0,0,0,0);
DELETE FROM `npc_vendor` WHERE `entry`=62409 AND `item` IN (2947,28979);
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`VerifiedBuild`) VALUES
(62409,0,2947,0,0,0,0);
DELETE FROM `npc_vendor` WHERE `entry`=61742 AND `item` IN (2947,28979);
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`VerifiedBuild`) VALUES
(61742,0,2947,0,0,0,0);
DELETE FROM `npc_vendor` WHERE `entry`=61651 AND `item` IN (2947,28979);
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`VerifiedBuild`) VALUES
(61651,6,2947,0,0,0,0);
