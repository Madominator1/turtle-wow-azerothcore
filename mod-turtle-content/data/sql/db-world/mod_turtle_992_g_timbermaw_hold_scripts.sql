-- mod-turtle-content : links between the Timbermaw Hold data and its scripts. Safe to run again.
SET NAMES utf8mb4;
DELETE FROM `spell_script_names` WHERE `spell_id` BETWEEN 666100 AND 666399;
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(666164,'spell_turtle_essence_of_purification'),
(666165,'spell_turtle_essence_of_purification'),
(666393,'spell_turtle_torch_of_purifying_embers'),
(666114,'spell_turtle_seed_of_corruption'),
(666220,'spell_turtle_timbermaw_cleave'),
(666230,'spell_turtle_timbermaw_cleave'),
(666242,'spell_turtle_rampaging_earth'),
(666249,'spell_turtle_attune_to_earth'),
(666153,'spell_turtle_dark_leech'),
(666176,'spell_turtle_ultimate_sacrifice'),
(666132,'spell_turtle_flame_spew'),
(666133,'spell_turtle_flame_spew'),
(666139,'spell_turtle_oozing_expulsion'),
(666185,'spell_turtle_flames_of_purgation'),
(666316,'spell_turtle_own_health_damage'),
(666318,'spell_turtle_own_health_damage'),
(666319,'spell_turtle_corrosion'),
(666325,'spell_turtle_whisper_of_the_emerald_dream'),
(666329,'spell_turtle_endless_bond'),
(666332,'spell_turtle_broken_will'),
(666335,'spell_turtle_gluttonys_avarice'),
(666336,'spell_turtle_pysans_wrath'),
(666337,'spell_turtle_wild_thrash'),
(666342,'spell_turtle_trifang_shredders'),
(666351,'spell_turtle_cervid_rejuvenation'),
(666358,'spell_turtle_brooding_rage'),
(666374,'spell_turtle_nordrassils_reprieve'),
(666377,'spell_turtle_mental_overload'),
(666378,'spell_turtle_whispers_of_aln'),
(666379,'spell_turtle_cacophony_of_knowledge'),
(666350,'spell_turtle_ancient_rites_lunge');
-- Bear Form and Dire Bear Form
DELETE FROM `spell_script_names` WHERE `ScriptName`='spell_turtle_glyph_of_the_tainted_wild_god';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(5487,'spell_turtle_glyph_of_the_tainted_wild_god'),
(9634,'spell_turtle_glyph_of_the_tainted_wild_god');
-- Feral Spirit
DELETE FROM `spell_script_names` WHERE `ScriptName`='spell_turtle_ancient_rites_feral_spirit';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(51533,'spell_turtle_ancient_rites_feral_spirit');
-- Whispers of Aln gathers the damage of all physical attacks
DELETE FROM `spell_proc` WHERE `SpellId`=666378;
INSERT INTO `spell_proc` (`SpellId`,`SchoolMask`,`SpellFamilyName`,`SpellFamilyMask0`,`SpellFamilyMask1`,`SpellFamilyMask2`,`ProcFlags`,`SpellTypeMask`,`SpellPhaseMask`,`HitMask`,`AttributesMask`,`DisableEffectsMask`,`ProcsPerMinute`,`Chance`,`Cooldown`,`Charges`) VALUES
(666378,0,0,0,0,0,340,1,2,0,0,0,0,100,0,0);
-- the tremors of Ormanos rise around him, not under him
UPDATE `spell_dbc` SET `ImplicitTargetA_1`=72 WHERE `ID`=666240;
