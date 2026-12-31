-- rollback 952: removes what 952 added
DELETE FROM `spell_dbc` WHERE `ID` IN (646016,646017,646018,646019,646020,646240,646021,652524,652525,646022,652523,626290);
DELETE FROM `spell_linked_spell` WHERE `spell_trigger` = -646240 AND `spell_effect` = 646020;
