# CheckClient.ps1 - checks a WoW 3.3.5a client for mod-turtle-content. READ-ONLY: it changes nothing in the game.
# Only writes a small text report (CHECK_CLIENT_REPORT.txt) without your name or your folders.
param([string]$Dossier = '', [switch]$SansPause)
$ErrorActionPreference = 'Stop'
trap { Write-Host "ERREUR du verificateur / checker ERROR : $($_.Exception.Message) (ligne / line $($_.InvocationInfo.ScriptLineNumber))" -ForegroundColor Red; if (-not $SansPause) { Read-Host 'Entree pour fermer / Enter to close' | Out-Null }; exit 3 }
$ici = Split-Path -Parent $MyInvocation.MyCommand.Path

$VERSION = '2q'
$EXE_HD = '4c459de64d38b5795becc6c01a03ba00d34686598fae707c442446722617868a'
# our patches: name, size, SHA-256, version, kind
$PATCHS = @(
    @('patch-r.mpq', 397035, '35b12bd0e3f7f7f546ed98a1101f6b7db4c0c08c364a1e4d36b7f5d09e8ebf47', 'version actuelle / current version', ''),
    @('patch-y.mpq', 1433425806, 'f33cb99bbde92816644b97ed9c0ac96192334a2f536aa0dd076d9fd19a2bb072', 'version actuelle / current version', ''),
    @('patch-z.mpq', 128783585, '560f4261dba73ad085f3d4d98d4ab528fac1f198947e6eb4587fe7d1052c7760', 'version actuelle / current version', 'normal'),
    @('patch-z.mpq', 124749655, 'a52fe636ee832e253896df9c739eb3ce9c8febebee106da79afb11becc18a9c9', 'version actuelle / current version', 'hd'),
    @('patch-y.mpq', 1433424830, '60b1b5cd9cd96bfcb1555c149455d864c1f84e31a06727f973d0f0434b7b5b4c', 'version 2p, 30 dec.', ''),
    @('patch-y.mpq', 1426376827, 'e9488ce7c78db30066fcab02f9245ded35cddc5fb37810de2fd100212b16c535', 'version 2o, 30 dec.', ''),
    @('patch-z.mpq', 128779731, '7e858d1637194c61cde4711e9c46636e406faaf1de779e6d3adb5250de98c66e', 'version 2o, 30 dec.', 'normal'),
    @('patch-z.mpq', 124117060, '7770d14a0829dba980c61286114e4c4e067580862abc8c0fd1fc6c57582ade3b', 'version 2o, 30 dec.', 'hd'),
    @('patch-y.mpq', 1304297535, '1280fe7a296d987009d2080444583efc4f48b228377c4fb589baf7152e6c93c8', 'version 2n, 30 dec.', ''),
    @('patch-z.mpq', 128779600, 'e3b55dab1fe485e45828377e9ea94844b5c30933b2619c75a08ccbe32398d925', 'version 2n, 30 dec.', 'normal'),
    @('patch-z.mpq', 123968957, '7e67a29268c40a92c93e4956ca183832687c8f064f5646914b5e989d37e06ba5', 'version 2n, 30 dec.', 'hd'),
    @('patch-y.mpq', 1304330836, '598854adc3d94153060a6bbd509e092e44631089dc946eaa4de3c14caaeacccd', 'version 2m, 30 dec.', ''),
    @('patch-y.mpq', 1300301964, '74b7790b3060b5df5544efe71731d047228ca6b4ef3ffda01c5cc5d79ab1d967', 'version 2l, 30 dec.', ''),
    @('patch-y.mpq', 1297550662, 'b2a115188fe7ed103b481a9a247d2c380f47c172e2dfc0ffbd6669594d36afa8', 'version 2k, 29 dec.', ''),
    @('patch-z.mpq', 128776677, '5955d2111871f5b98598a399ee30b769ddfe1fe65e228cee982a0d1c363dec9b', 'version 2k, 29 dec.', 'normal'),
    @('patch-z.mpq', 123965948, '83950fe6f48d16a4bc4c763c00a40186bc59ddbef198ff61584dd16486aa772e', 'version 2k, 29 dec.', 'hd'),
    @('patch-y.mpq', 1289158840, '6353fb32ac5df1f950636809a65c4a0e84e97f6dcf4732ccb17b6c1264e0df60', 'version 2h, 29 dec.', ''),
    @('patch-z.mpq', 128776445, 'e81e99c6f51a9cade8b3b7444f4f4d2ade2611fce78e5d2c4a2f1c2dcf256f2a', 'version 2h, 29 dec.', 'normal'),
    @('patch-z.mpq', 123965764, '40e1361b736044ecc9445a18aec9b2c088ff2f9f230fe642bf4c26e7fb142a4b', 'version 2h, 29 dec.', 'hd'),
    @('patch-y.mpq', 1217811453, 'b5ff34a7c946454d230e3edf97240a2e0f02460ef1ae3030d42ec7e146b4e5d5', 'version 2g, 29 dec.', ''),
    @('patch-z.mpq', 128771349, '3252310f2eb66b8e7028828fc77ce7c24c0fefdb3eeaa53faf4b56acbf066055', 'version 2g, 29 dec.', 'normal'),
    @('patch-z.mpq', 123960662, '015eece6d92415014533ef52ef0ece7e8b476ea4fc425edeb1509a95ffb0f09f', 'version 2g, 29 dec.', 'hd'),
    @('patch-y.mpq', 1207955831, 'cbdd5df3c555515ff71e5793e460e71624a015b18de8a43a3657015886520fb3', 'version 2f, 29 dec.', ''),
    @('patch-z.mpq', 128769004, '4d2a8ad178ecdbb2f8ec820aed8fa4deaac39157d84579f019d1aa1e00469f25', 'version 2f, 29 dec.', 'normal'),
    @('patch-z.mpq', 123958342, 'df5ffdeb968aa350440e4761acf28c5b818ed1b8e28ee460333481cd46a01357', 'version 2f, 29 dec.', 'hd'),
    @('patch-y.mpq', 1200551950, '01cc5a3dad52669a41cce1af92354e265300a78e1667dd9f99cb4f448139824b', 'version 2e, 29 dec.', ''),
    @('patch-y.mpq', 1200162421, '924e50fbc8749dbaeec73d73bc79a9263ca18983db2ed0ed7a54c12b386f1ac2', 'version 2d, 28 dec.', ''),
    @('patch-y.mpq', 1200788146, '432b25f96cfff7be52df2595cd4553d8805723d5dfadef279a0de6209f48bd43', 'version 2c, 27 dec.', ''),
    @('patch-z.mpq', 128768934, '10ecc1a778481a82e09a474cd5b498d5204f9dad83b86f78a8ff8673e07149ea', 'version 2c, 27 dec.', 'normal'),
    @('patch-z.mpq', 123958298, 'aa10749b5a854efc5683b17ed609b5ee71a7b38b887ef515e5e506dae903683a', 'version 2c, 27 dec.', 'hd'),
    @('patch-z.mpq', 110478131, 'f7e9187486ad95f67268deb0609cf1efe965387a4eaa725fce1909fa285d0e36', 'version 2, 27 dec.', 'normal'),
    @('patch-r.mpq', 395500, 'c98d8accdcf6b16e7afa8f146e49a3f1b59f341fd7f14a31ff5a33e650eb87ef', 'version 2, 26 dec.', ''),
    @('patch-y.mpq', 583912028, '24607a2fc8897ac475795fe029e3ff7879a21ec490387097153c86b545c4c3a9', 'version 2, 26 dec.', ''),
    @('patch-z.mpq', 110476763, 'edd7345c2f762a58987a096692a38a2c7cefc45ef65736efd5d24c8b27f8d3d3', 'version 2, 26 dec.', 'normal'),
    @('patch-z.mpq', 123956916, '3e6d53ecfa9d989a6c89407c7c651606282212b79f1b66597fd06a883d59c48d', 'version 2, 26 dec.', 'hd'),
    @('patch-y.mpq', 583998050, 'b6281d7071a08b5c2af2fe06b2144d9615077786e591a77b23c39b5b0cf757c3', 'version 2, 25 dec.', ''),
    @('patch-y.mpq', 511903521, 'd5adf6aa70c51284e5d0b939135cd1d28c58d6934808db4ff0cf3236b9b38247', 'version 1', ''),
    @('patch-z.mpq', 110473753, '5ddaf833c788f1d91e9e6a051ff47375eb317a5fb7e682dd68a677c8085b65ad', 'version 1', 'normal'),
    @('patch-z.mpq', 122469274, 'bc6e028e7f0052194845f95406661ebe1b43fc1b375e3b1bef892ac7c5ba3a4e', 'version 1', 'hd')
)
# archives of our test client: name = size
$ARCHIVES = @{
    'common-2.mpq' = 1810430608
    'common.mpq' = 2881154863
    'enus\backup-enus.mpq' = 163372036
    'enus\base-enus.mpq' = 29225789
    'enus\expansion-locale-enus.mpq' = 17421123
    'enus\expansion-speech-enus.mpq' = 241298910
    'enus\lichking-locale-enus.mpq' = 12642308
    'enus\lichking-speech-enus.mpq' = 354400446
    'enus\locale-enus.mpq' = 204725970
    'enus\patch-enus-2.mpq' = 225570191
    'enus\patch-enus-3.mpq' = 100373935
    'enus\patch-enus-a.mpq' = 32930769
    'enus\patch-enus-c.mpq' = 5019723
    'enus\patch-enus-d.mpq' = 1468095
    'enus\patch-enus-f.mpq' = 15830582
    'enus\patch-enus-k.mpq' = 4729876
    'enus\patch-enus-q.mpq' = 38886999
    'enus\patch-enus-s.mpq' = 17695188
    'enus\patch-enus-w.mpq' = 27646368
    'enus\patch-enus-x.mpq' = 90237328
    'enus\patch-enus.mpq' = 296616080
    'enus\patch-v.mpq' = 8388752
    'enus\speech-enus.mpq' = 438856302
    'expansion.mpq' = 1921219945
    'lichking.mpq' = 2577893261
    'patch-2.mpq' = 1401729059
    'patch-3.mpq' = 641126119
    'patch-5.mpq' = 15176150
    'patch-6.mpq' = 2373133892
    'patch-7.mpq' = 1343956822
    'patch-8.mpq' = 212094542
    'patch-a.mpq' = 2252223733
    'patch-c.mpq' = 482467019
    'patch-e.mpq' = 261871142
    'patch-f.mpq' = 2221967166
    'patch-i.mpq' = 6531615
    'patch-k.mpq' = 4881509
    'patch-s.mpq' = 166341703
    'patch-t.mpq' = 736709383
    'patch-v.mpq' = 8388752
    'patch-w.mpq' = 27646368
    'patch-x.mpq' = 90237328
    'patch.mpq' = 4004713057
}
# known copies of the game tables that our patches replace
$TABLES = @{}
('000BAC61465FB83F 007FF88D32F335AC 00FC5F5C34C4F2EF 0139925D4FE6067E 02AD316DB067245C 0579D17B9EC487F9 0634252436F7F41E 063D10F0137E730B 06DC1F89982F7471 07E030DF9A4CFE70 087B1596ECEBA2EC 089D0A87B13BC801 090E13C776C9E932 099E9E8C06ACB03A 09DA5062D7BFB628 0B06A7E291206125 0BF14E0AC6D6F187 0C4099088144C11A 0DA30DF3691F6AC6 0DC115F18F358EC2 0DC28E808612E52A 0E87DBDCAA4B32BA 0F48DB4818BE7FD6 0FA8618FCBB06EF5 0FD5AB22450E47FA 100D888E2B164432 1030D134929590A7 105B67DC0166FE6D 13374D0B797F3E47 136FB9D082BEFF8C 13BB560AC24F7A0C 148A3A084EEDC84A 14EAF6DCCE761907 1589155572953327 188F4A8C693B3B09 18D33336BCC88251 19567DEE61C3A46D 197E51B47DCBDDBD 1A80018C03B0226E 1BC6FAA7D55F52FB 1D34E0F934888125 1D6077FC2002907D 1D94C631D17DB1F4 1E45BFAD5B94EA67 1EE4AF98D353FA21 1EE87816A3C2BF3E 1FBFD8AE997D1875 2014D276F359677F 2040796CC5087A43 22486B2C375D8035 22A0C98B5ED48E99 22D3555693EABDB8 24F079D4185A2EAB 256B60E72E403009 256CB879DD465730 26658052A307FE3D 26FE73BAC2F55E38 26FF6A284A10FFBD 27E850D4895860A8 28E1FB5B46395334 29DA87257346AC14 29EBEDB3D7B224FF 2A810581A3758002 2B824E66AFAA43C0 2CC5EAA8EA55C1F5 2D2E10B574F1F02F 2D346F9F6E547C39 2E76F9673DE71D23 2EB45447D05F9E3C 2EE136CFD7D17559 2F40E0DD26FE78B9 2FBCFA65E7B0115B 2FFD43AB1E1759BD 30B5A3DE4CE7E7BF 317ED20A46B87D13 31C0AEEBC03DFAF1 32210552C2A1DD80 3270481E9981C56B 3349D3D5FD0F2B02 339FFB03E6C3F27E 33AAF9647F141273 34788418A2E231F9 349B9179F6C4249B 355A708FF3979426 355EF70B3F78D63C 35ACBCB8EB7A76E3 364359AC4CBD51D1 365B8AFFD7EE85B5 3687040EB1AA7B09 36F39A890C8C265A 3720FEBDDEF9F106 37553F408746A2CD 37C906CC07297790 38828B3A047F0D27 38972984F5FCAB02 390D4C8E0B3D104C 39F55B345D9EB686 39FB09BB473C880C 3A870DF7039A7660 3B53FB9545A0D48D 3B577F8146481602 3B81B8368C31884C 3BB447E38374CBB2 3CE26A502E304F70 3DC0AD1E11A1D45D 41171C70E2F16C0A 413463C06161F134 41536F0DCCF5C2D4 4303CFB1E4E13E1D 43188337F7D33C97 43499B38697CB86A 43C827CBDC1B38D7 450FB90FDF6B7525 45176B9BF442F926 451E59B9C4C5330A 4626B0C518666088 47853267D94BBCC8 47DA31F26BC58136 49C9C5F53E8974C2 4BC0D88B7FADFB38 4BF47F3B8A7CB9DA 4C62B1741307C5C3 4CB750189F68D632 4CD150FCBFBA596D 4D826B7BE3F4B4A2 4DE2482197F533A7 4DF51C3E1A7192FB 4E21E2499015EB1F 4F2337DE1E4B2934 504616424B4CC194 506F3E631F5227B8 506F87F1FD9FFED7 5099E1FB92C6A61B 50DA63D2BD34187B 5129A5AEAE0E25BF 5185D97DF5FAEC50 52E48D5966E99FEB 53042FDE39A62A98 53212437103A7DBE 53A3E06B8A527701 53AA70C409AE7CCC 53BB7583E2B2ABCB 53D390234BB6BD5C 541BF7DD17F5001E 543B9FE61355B6A7 54977FF8A93A3EB3 54FD7E6E33FBB3F3 5544A19DFBAFD910 554EF03E9F750013 55A82F8C44F0E2EF 55C8630F7EF6B2D1 55EC1DA618BDE05B 572D141AE3320CE7 574A6A3D51018F55 590BDF01CF2FB04E 59B531CB26271F05 5B5271BC34F824C1 5B6621048311D81F 5BC904F90D1F618C 5D6785351279AC76 5E29586162C0466B 5E6CDAE5EC8FCE5E 60347F7068F235D7 60A9DED5DE525CBF 61BA4EEB3E930172 62275EF9D2900CA1 6319858FD6D0D71B 632ADCC9FAB47D62 64B0F4E2BBEFBA2D 64B7DDBC8D93DE0A 66AF4E4E4B576097 66B82C4B103FDFD1 66EB8E4C6356FFE0 66EBBB44B774B1B4 688C84F1845B448A 689F2DD6015BA4AD 68F54C81A5DA22DD 696CF32212D88B6C 698F727740395696 69D718E356E801F5 6A174B5AA3D4856E 6A26680A553C5070 6A6C0E02C931C34C 6B1D688BEE6188B8 6B4F885B763C970B 6B79F010D80C1F2B 6C8602A97E2838CC 6CA5CBB72B1390C8 6CBCF4FF6A4128BD 6D81F66C5E930DAF 6E9D7BAF78D16E1D 6EC6575E56DE7E1D 6FB773C1136FB8D9 6FBC52457DB450D0 7052CA904EDF028F 7104082C1F5FB067 71228F56A17B542B 714A39EB6E31559E 715E180A8E4ABAB6 71D449EBFA26C70E 72114B5344677AE7 72BC7D05660641D5 73D2BCE163A34FAF 74DDD0458E50A1D6 74E270393CCBF0C8 772D3FBD6EFEEA0D 77F5D54143381848 7843B8ED19990B3D 78B7DB5131D5F85B 78BF9D5C6AB48281 78E776CBA873F70C 7A842B20386E3CF1 7C1229426CC27EBD 7DBD241A31EAFE12 7F332BEFFBB3318E 7F6579DA898669AE 7FF18ED42A4E5292 8006A82B50EDB755 8040D17A6FB4066A 80EED4EF5D388363 81F1AC039E3C86F2 82682610117470F8 82F8C2359B507F2B 83A1BBBED7D94513 84A31E514DFB61F8 87423E191C876960 8794D3924846C0E6 8A3764BD5954DACE 8A4A58E31D21DFB5 8A7D4251BD05733D 8A9ED9936A8BD045 8AAB61E10DEE2E28 8B1C2C043645808F 8BC3C0BB2E656278 8C056A26B9B0284E 8CAE5753BD4DD864 8D0F2A5362E6FE1A 8D388816796AE8EF 8E30E3B63507A764 8F465E1B421D12FD 8F844E124DE4A51C 907DEF1C7219D1A4 90C75F0593BEC37D 913087841CF18677 91F09148C144C72E 927E1892A1D22056 92B3174913CFB291 930E39FC7BB69FEB 936857378BBC8C7F 9423B07AB035EAD0 953A422AF11BBBBD 95D9618601DA2ACA 96C605E6669BE4D9 98946D7C012A20D2 98B3D1EADC13E35A 9932C8F255D7A800 996D99970BC61AF7 99E65F023D550EF2 9A576C793C8A2A21 9B2722E44A69C3A1 9C4A53BDFBBFADD1 9C6FA5D9BCD85CE8 9DEAA6719085C88E 9E0D20C528A18E0E 9E28F65B63F1119B A20BDCD8037AD9AB A26E96E8F04A4A80 A31BE0A223AF6AC1 A321E207E2C272C5 A3B499732460958C A3F370A57B37E0D0 A55A2A8911BF67EA A5A19297CD3AB32F A6BE296A0C8AE98F A82936E67F58570C A894797A2293A813 A8BBF917FF9BDC18 A92ED3C060F5294E AA4F646555195270 ABF67BCF481C4A8B ABFBBE062E06197D AC0BA75E7DBE4CDF AC49655D469215BE AC6255FD895084A6 ACD8DF84271FFC03 ADD764C2EC89A884 AF5D3602D2F6FC1C AF950045154468BC AFDD34460FC9CA83 B0786536A38B5149 B0A618880DACF724 B3076D400A41636F B36C3C3FAA77B3E0 B387B8F27FFA5C55 B534A4E712B88291 B5352F5436A14A5A B5A27D7A467D2A84 B668BF6DE9E11C4C B6BC0B472EB0E079 B754D684602B5785 B7E95EC37056960A B8421FCAA136771C BA68DE9D27960EC3 BB131CBED9399E2C BBA3B686A1FE0396 BBB26F758C7C8793 BC50C8117E3EE458 BE4F93906DBF8EE6 BE738C4E149974ED C0AF7D265C1E4658 C147DB263CCB359E C1D48BAAC8E88B35 C21B2DA4705CED4F C2742C9278EDCBE4 C2DADE1AC57565F6 C2E5B357BA2B1408 C3228244D6246FED C332B2562E1D859D C35784B9591B2836 C509D04808A8377B C5D068625581E786 C65B459167BFFF9A C8941F5F6E00EFCE C8E1F35DA3FF7A4B C8E864A2B4E33C13 C8FDC6D9B0ADA33C C98C4A65D4C08216 C9A59D836103A74D C9E15948FE442B7B CA08208EF091C57D CAF87C9B2954AAA6 CE6AE4D36C38ECCD CE91ADC266B4971E CF2ABE79E165280B CF6EF2E178B3907B D11B822E29B527CE D18486D3B05F3DEB D1FF45747960255E D27B2ED9CB4FD915 D28376B3BB80DA05 D2A5FBA465E0F887 D3064C9E8A79F269 D32F93F95ECCC99C D3E47E5B4DBF4202 D41A1E6CF8674D80 D4DC9D30B9E0D9D5 D5C7F81307C8CA8D D5DEFFC78317F809 D68D04E9EF6A5C37 D800A83350F9CBFF D8917457984F4916 D8C11ABFCFE70596 D8D3CDA7A81AD9D2 D961EC519ECAC73E DA767F3DAAB59220 DADCF379BF53CDA4 DAFA46AD6E164A10 DB56DDF6BCE63539 DBA88106AA76B2B3 DC65900B96C55658 DC74B8843EC4981C DCBF9D9988C19155 DE07E0056D380527 DE821AE77E61E20D DEBBEA99216B9197 E00E1FDB3DFC1B82 E04A0C00DF2369A7 E0603F2581D67A33 E0C95A6E4C5635C5 E188E7441215FD70 E1CC0877849A7A64 E2B03E0DCB768E20 E2EE62AD952EB664 E393DE4E05060CA8 E4DFCD9B3B809260 E514C876720CB45D E79C9A64BB34A298 E81A87D4CFCED4F8 E86C2F60EC4D777B E8711569E19BED00 E8CE148BE9553415 E9010ABC901C04BF EA2D2887322A282B EA544682682D4EC8 EAE0179E11B1F634 EBBC98F1452705F9 EC94164C9B0FF87B ECCD0B5A4DB0BAD8 ED3FC346CF4A62AB EDB4283CDA2E7BA9 F01F2EB09449B697 F1A0D617281D7631 F2204F4DBE49B8C9 F388E0EBA605DC85 F3C0FEE18DCD4E6B F3D0D4BC1651D215 F3DBC1632C152CC6 F3F9942588BC3A04 F404129CF070065F F406794AB215ACAC F4CCEAF52B6023E1 F5062EB91DBDF7CD F627F53169BE4C9C F64D3C1120DA7AD4 F6DD96D82AE8C8AD F6ECD1300F1101E7 F78B719963DADF08 F7BC60240386FA0C F8994B6961B50708 FB5CAEF9262810E7 FB9B52D600D0A820 FC7694BFB20EC9A2 FD2D7BB5D403F376 FD588DDF6EEC9E4B FD82E496E30A8AA0 FD98C2576F90DAF0 FE90B62AAD7ECB72 FEC297786DF6EC9E FEE007FC533C0852 FF2C3866F52642AA FF9DD7A9687E2E08 FFC617063AC0CCAB FFE94E58DE28B923' -split ' ') | ForEach-Object { $TABLES[$_] = 1 }

$script:Lignes = New-Object System.Collections.ArrayList
$script:Pire = 0
$noms = @(@('OK', 'OK'), @('ATTENTION', 'WARNING'), @('PROBLEME', 'PROBLEM'))
$coul = @('Green', 'Yellow', 'Red')
function Hide-Prive([string]$t) {
    foreach ($x in @($script:Jeu, $ici, $env:USERPROFILE)) { if ($x) { $t = $t -replace [regex]::Escape($x.TrimEnd('\')), '...' } }
    $t = $t -replace '[A-Za-z]:\\[^\s"'']*', '...'
    if ($env:USERNAME -and $env:USERNAME.Length -gt 2) { $t = $t -replace ('(?<!\w)' + [regex]::Escape($env:USERNAME) + '(?!\w)'), '...' }
    $t
}
# $n : 0 OK, 1 attention, 2 probleme
function Add-Point([int]$n, [string]$fr, [string]$en, [string]$quoi = '', [string]$todo = '') {
    if ($n -gt $script:Pire) { $script:Pire = $n }
    $o = @(('[{0}] {1}' -f $noms[$n][0], $fr)); if ($quoi) { $o += "      A faire : $quoi" }
    $o += ('[{0}] {1}' -f $noms[$n][1], $en); if ($todo) { $o += "      To do: $todo" }
    foreach ($x in $o) { Write-Host $x -ForegroundColor $coul[$n]; [void]$script:Lignes.Add((Hide-Prive $x)) }
    Write-Host ''; [void]$script:Lignes.Add('')
}
function Add-Info([string]$t) { Write-Host $t; [void]$script:Lignes.Add((Hide-Prive $t)) }
function Exit-Fin([int]$code) {
    if (-not $SansPause) { Read-Host 'Entree pour fermer / Enter to close' | Out-Null }
    exit $code
}
function Test-Jeu($p) { $p -and (Test-Path -LiteralPath $p -PathType Container) -and (Test-Path -LiteralPath (Join-Path $p 'Data') -PathType Container) -and @(Get-ChildItem -LiteralPath $p -Filter '*.exe').Count -gt 0 }

Write-Host '=== mod-turtle-content : verification du client / client check ===' -ForegroundColor Cyan
Write-Host 'Lecture seule : rien n''est change dans ton jeu. / Read-only: nothing is changed in your game.'
Write-Host ''

# --- game folder: given, this folder, the ones above, or asked
$Jeu = $null
$Dossier = $Dossier.Trim().Trim('"').TrimEnd('\')
if ($Dossier -match '^[A-Za-z]:$') { $Dossier += '\' }
$essai = @()
if ($Dossier) { $essai += $Dossier; try { $essai += Split-Path -Parent $Dossier } catch {} }
else { $x = $ici; for ($i = 0; $i -lt 4 -and $x; $i++) { $essai += $x; $x = Split-Path -Parent $x } }
foreach ($x in $essai) { if (Test-Jeu $x) { $Jeu = $x; break } }
if (-not $Jeu -and -not $Dossier -and -not $SansPause) {
    $x = (Read-Host 'Dossier du jeu (celui de Wow.exe) / Game folder (the one with Wow.exe)').Trim().Trim('"').TrimEnd('\')
    if ($x -match '^[A-Za-z]:$') { $x += '\' }
    if (Test-Jeu $x) { $Jeu = $x } elseif ($x) { try { $y = Split-Path -Parent $x; if (Test-Jeu $y) { $Jeu = $y } } catch {} }
}
if (-not $Jeu) {
    Write-Host 'PROBLEME : dossier du jeu introuvable (il contient Wow.exe et le dossier Data).' -ForegroundColor Red
    Write-Host 'PROBLEM: game folder not found (it contains Wow.exe and the Data folder).' -ForegroundColor Red
    Exit-Fin 3
}
$Jeu = (Get-Item -LiteralPath $Jeu).FullName
$Data = Join-Path $Jeu 'Data'

if (-not ('TurtleMpq' -as [type])) {
Add-Type -TypeDefinition @"
using System; using System.IO; using System.IO.Compression; using System.Collections.Generic; using System.Security.Cryptography; using System.Text;
public class TurtleMpq {
  static uint[] T = Init();
  static uint[] Init() { uint[] t = new uint[0x500]; uint s = 0x00100001; for (int i = 0; i < 0x100; i++) { int x = i; for (int k = 0; k < 5; k++) { s = (s * 125 + 3) % 0x2AAAAB; uint a = (s & 0xFFFF) << 16; s = (s * 125 + 3) % 0x2AAAAB; t[x] = a | (s & 0xFFFF); x += 0x100; } } return t; }
  public static uint H(string n, int k) { uint a = 0x7FED7FED, b = 0xEEEEEEEE; foreach (char c0 in n.ToUpperInvariant()) { uint c = c0 > 255 ? (uint)63 : c0; a = T[(k << 8) + c] ^ (a + b); b = c + a + b + (b << 5) + 3; } return a; }
  public static ulong Cle(string n) { return ((ulong)H(n, 1) << 32) | H(n, 2); }
  static void Dec(byte[] d, uint key) { uint s = 0xEEEEEEEE; for (int i = 0; i + 4 <= d.Length; i += 4) { s += T[0x400 + (key & 0xFF)]; uint v = BitConverter.ToUInt32(d, i) ^ (key + s); key = ((~key << 21) + 0x11111111) | (key >> 11); s = v + s + (s << 5) + 3; d[i] = (byte)v; d[i + 1] = (byte)(v >> 8); d[i + 2] = (byte)(v >> 16); d[i + 3] = (byte)(v >> 24); } }
  static byte[] Lire(FileStream f, long p, long n) { if (n < 0 || n > 400000000 || p < 0 || p + n > f.Length) throw new Exception("archive coupee / cut archive"); f.Position = p; byte[] b = new byte[n]; int k = 0; while (k < n) { int r = f.Read(b, k, (int)n - k); if (r <= 0) throw new Exception("fin de fichier / end of file"); k += r; } return b; }
  public string Chemin; public Dictionary<ulong, int> Noms = new Dictionary<ulong, int>(); long B; int Sect; byte[] bt;
  public TurtleMpq(string p) {
    Chemin = p; using (FileStream f = new FileStream(p, FileMode.Open, FileAccess.Read, FileShare.ReadWrite | FileShare.Delete)) {
      long o = 0; byte[] h; while (true) { if (o + 32 > f.Length) throw new Exception("pas une archive MPQ / not an MPQ archive"); h = Lire(f, o, 32); uint m = BitConverter.ToUInt32(h, 0); if (m == 0x1A51504D) break; if (m == 0x1B51504D) { uint q = BitConverter.ToUInt32(h, 8); if (q == 0) throw new Exception("en-tete MPQ / MPQ header"); o += q; continue; } o += 512; if (o > 67108864) throw new Exception("pas une archive MPQ / not an MPQ archive"); }
      B = o; int ver = BitConverter.ToUInt16(h, 12); Sect = 512 << BitConverter.ToUInt16(h, 14); long hp = BitConverter.ToUInt32(h, 16), bp = BitConverter.ToUInt32(h, 20); long hn = BitConverter.ToUInt32(h, 24), bn = BitConverter.ToUInt32(h, 28);
      if (ver >= 1 && BitConverter.ToUInt32(h, 4) >= 44) { byte[] e = Lire(f, o + 32, 12); hp += (long)BitConverter.ToUInt16(e, 8) << 32; bp += (long)BitConverter.ToUInt16(e, 10) << 32; }
      byte[] ht = Lire(f, o + hp, hn * 16); Dec(ht, H("(hash table)", 3)); bt = Lire(f, o + bp, bn * 16); Dec(bt, H("(block table)", 3));
      for (int i = 0; i < hn; i++) { uint b = BitConverter.ToUInt32(ht, i * 16 + 12); if (b >= bn) continue; uint fl = BitConverter.ToUInt32(bt, (int)b * 16 + 12); if ((fl & 0x80000000) == 0 || (fl & 0x02000000) != 0) continue; ulong c = ((ulong)BitConverter.ToUInt32(ht, i * 16) << 32) | BitConverter.ToUInt32(ht, i * 16 + 4); if (!Noms.ContainsKey(c)) Noms[c] = (int)b; }
      foreach (string x in new string[] { "(listfile)", "(attributes)", "(signature)" }) { Liste = Liste || (x == "(listfile)" && Noms.ContainsKey(Cle(x))); if (x != "(listfile)") Noms.Remove(Cle(x)); }
    } }
  public bool Liste; public bool A(ulong c) { return Noms.ContainsKey(c); }
  static string M(byte[] b) { using (MD5 m = MD5.Create()) return BitConverter.ToString(m.ComputeHash(b)).Replace("-", "").Substring(0, 16); }
  byte[] Contenu(ulong c, out byte[] brut) { int i = Noms[c] * 16; long p = BitConverter.ToUInt32(bt, i), cs = BitConverter.ToUInt32(bt, i + 4), fs = BitConverter.ToUInt32(bt, i + 8); uint fl = BitConverter.ToUInt32(bt, i + 12);
    using (FileStream f = new FileStream(Chemin, FileMode.Open, FileAccess.Read, FileShare.ReadWrite | FileShare.Delete)) brut = Lire(f, B + p, cs);
    if ((fl & 0x10100) != 0) return null; byte[] r = new byte[fs]; if ((fl & 0x200) == 0) { Array.Copy(brut, r, Math.Min(cs, fs)); return r; }
    int sz = (fl & 0x01000000) != 0 ? (int)fs : Sect; int n = sz == 0 ? 0 : (int)((fs + sz - 1) / sz); 
    for (int k = 0; k < n; k++) { int a = 0, z = (int)cs; if ((fl & 0x01000000) == 0) { a = BitConverter.ToInt32(brut, k * 4); z = BitConverter.ToInt32(brut, k * 4 + 4); } int w = (int)Math.Min(sz, fs - (long)k * sz); if (z - a >= w) { Array.Copy(brut, a, r, k * sz, w); continue; } if (brut[a] != 2) return null;
      using (DeflateStream d = new DeflateStream(new MemoryStream(brut, a + 3, z - a - 3), CompressionMode.Decompress)) { int g = 0; while (g < w) { int q = d.Read(r, k * sz + g, w - g); if (q <= 0) return null; g += q; } } }
    return r; }
  public string[] Empreintes(ulong c) { byte[] brut; byte[] r = null; try { r = Contenu(c, out brut); } catch { return new string[] { "illisible" }; } return r == null ? new string[] { M(brut) } : new string[] { M(brut), M(r) }; }
  public string[] Listefichiers() { byte[] b; ulong c = Cle("(listfile)"); if (!Noms.ContainsKey(c)) return new string[0]; byte[] r = null; try { r = Contenu(c, out b); } catch { } if (r == null) return new string[0]; return Encoding.GetEncoding(28591).GetString(r).Split(new char[] { '\r', '\n', ';' }, StringSplitOptions.RemoveEmptyEntries); }
  public static string Sha(string p) { using (FileStream f = new FileStream(p, FileMode.Open, FileAccess.Read, FileShare.ReadWrite | FileShare.Delete, 1048576)) using (SHA256 s = new SHA256Cng()) return BitConverter.ToString(s.ComputeHash(f)).Replace("-", "").ToLowerInvariant(); }
}
"@ -ReferencedAssemblies 'System.Core', 'System'
}

# --- programs -------------------------------------------------------------------------------------------------
$SIG = @(@(0x415A25, '75', 'EB'), @(0x415A3F, '01', '03'), @(0x415A95, '01', '03'), @(0x415B46, '7F', 'EB'), @(0x415B5F, '83-C0-03-5E-8B-E5-5D', 'B8-03-00-00-00-EB-ED'))
function Read-Exe($nom) {
    $p = Join-Path $Jeu $nom
    $r = @{ la = $false; b64 = $false; valide = $false; version = ''; sig = 'inconnu'; ghrace = $false; octets = $null; sha = '' }
    if (-not (Test-Path -LiteralPath $p -PathType Leaf)) { return $r }
    $r.la = $true
    $d = [IO.File]::ReadAllBytes($p); $r.octets = $d; $r.sha = [TurtleMpq]::Sha($p)
    if ($d.Length -lt 1024 -or $d[0] -ne 0x4D -or $d[1] -ne 0x5A) { return $r }
    $pe = [BitConverter]::ToUInt32($d, 0x3C); if ($pe -gt $d.Length - 512 -or [BitConverter]::ToUInt32($d, $pe) -ne 0x4550) { return $r }
    $r.valide = $true; $r.pe = [int]$pe
    $r.b64 = [BitConverter]::ToUInt16($d, $pe + 4) -eq 0x8664
    $v = [Diagnostics.FileVersionInfo]::GetVersionInfo($p); $r.version = '{0}.{1}.{2}.{3}' -f $v.FileMajorPart, $v.FileMinorPart, $v.FileBuildPart, $v.FilePrivatePart
    if ($d.Length -gt 0x415C00) {
        $o = 0; $h = 0; foreach ($s in $SIG) { $c = [BitConverter]::ToString($d, $s[0], ($s[1].Length + 1) / 3); if ($c -eq $s[1]) { $o++ } elseif ($c -eq $s[2]) { $h++ } }
        if ($o -eq 5) { $r.sig = 'active' } elseif ($h -eq 5) { $r.sig = 'enlevee' }
    }
    $n = [BitConverter]::ToUInt16($d, $pe + 6); $sh = $pe + 24 + [BitConverter]::ToUInt16($d, $pe + 20)
    for ($i = 0; $i -lt $n; $i++) { if ([Text.Encoding]::ASCII.GetString($d, $sh + 40 * $i, 7) -eq '.ghrace') { $r.ghrace = $true } }
    $r.fin = [int]($sh + 40 * $n)
    $r
}
$REFAIRE = @('mets PATCHER_WowTurtle.bat et TurtlePatcher.ps1 a cote de Wow.exe et double-clique sur le .bat.', 'put PATCHER_WowTurtle.bat and TurtlePatcher.ps1 next to Wow.exe and double-click the .bat.')
$w = Read-Exe 'Wow.exe'; $t = Read-Exe 'WowTurtle.exe'
$bonWow = $false
if (-not $w.la) { Add-Point 2 'Wow.exe n''est pas dans le dossier du jeu.' 'Wow.exe is not in the game folder.' 'remets le Wow.exe 3.3.5a (12340) 32 bits sous ce nom.' 'put the 32-bit 3.3.5a (12340) Wow.exe back under this name.' }
elseif (-not $w.valide -or $w.version -eq '0.0.0.0') { Add-Point 2 'Wow.exe est abime.' 'Wow.exe is damaged.' 'remets un Wow.exe 3.3.5a (12340) 32 bits.' 'put back a 32-bit 3.3.5a (12340) Wow.exe.' }
elseif ($w.b64) { Add-Point 2 'Wow.exe est en 64 bits : WowTurtle.exe ne peut pas etre fait avec.' 'Wow.exe is 64-bit: WowTurtle.exe cannot be made from it.' 'utilise un Wow.exe 3.3.5a (12340) 32 bits (client HD ChromieCraft conseille).' 'use a 32-bit 3.3.5a (12340) Wow.exe (ChromieCraft HD client advised).' }
elseif ($w.version -ne '3.3.5.12340') { Add-Point 2 "Wow.exe est de la version $($w.version), il faut 3.3.5.12340." "Wow.exe is version $($w.version), 3.3.5.12340 is needed." 'prends un client 3.3.5a (12340).' 'get a 3.3.5a (12340) client.' }
elseif ($w.ghrace) { Add-Point 1 'Wow.exe est deja un WowTurtle.exe renomme.' 'Wow.exe is already a renamed WowTurtle.exe.' 'remets le Wow.exe d''origine sous ce nom.' 'put the original Wow.exe back under this name.' }
elseif ($w.sha -eq $EXE_HD) { $bonWow = $true; Add-Point 0 'Wow.exe : 3.3.5a (12340), 32 bits, le meme que dans notre client HD d''essai.' 'Wow.exe: 3.3.5a (12340), 32-bit, the same as in our HD test client.' }
elseif ($w.sig -eq 'active') { $bonWow = $true; Add-Point 1 'Wow.exe est un 12340 ordinaire : avec patch-r.mpq il dit "Your login interface files are corrupt".' 'Wow.exe is an ordinary 12340: with patch-r.mpq it says "Your login interface files are corrupt".' 'c''est normal. Lance toujours WowTurtle.exe, jamais Wow.exe.' 'this is expected. Always start WowTurtle.exe, never Wow.exe.' }
elseif ($w.sig -eq 'enlevee') { $bonWow = $true; Add-Point 1 'Wow.exe est un 12340 modifie que nous n''avons jamais essaye. Il accepte patch-r.mpq.' 'Wow.exe is a modified 12340 that we never tested. It accepts patch-r.mpq.' 'essaie ; si le jeu plante, prends le Wow.exe du client HD ChromieCraft.' 'try it; if the game crashes, use the Wow.exe of the ChromieCraft HD client.' }
else { Add-Point 2 'Wow.exe a ete modifie par un autre outil : WowTurtle.exe ne peut pas etre fait avec.' 'Wow.exe was changed by another tool: WowTurtle.exe cannot be made from it.' 'remets un Wow.exe 12340 d''origine ou celui du client HD ChromieCraft.' 'put back an original 12340 Wow.exe or the one of the ChromieCraft HD client.' }

if (-not $t.la) {
    if ($w.sig -eq 'enlevee') { Add-Point 1 'WowTurtle.exe est absent : creer un Haut-elfe fera planter le jeu.' 'WowTurtle.exe is missing: creating a High Elf will crash the game.' $REFAIRE[0] $REFAIRE[1] }
    else { Add-Point 2 'WowTurtle.exe est absent : ton Wow.exe ne peut pas ouvrir le jeu avec patch-r.mpq.' 'WowTurtle.exe is missing: your Wow.exe cannot open the game with patch-r.mpq.' $REFAIRE[0] $REFAIRE[1] }
}
elseif (-not $t.valide -or -not $t.ghrace) { Add-Point 2 'WowTurtle.exe est abime, ou n''a pas ete fait par notre patcher.' 'WowTurtle.exe is damaged, or was not made by our patcher.' $REFAIRE[0] $REFAIRE[1] }
elseif ($t.sig -ne 'enlevee') { Add-Point 2 'WowTurtle.exe vient de l''ancien patcher : il dira "Your login interface files are corrupt".' 'WowTurtle.exe was made by the old patcher: it will say "Your login interface files are corrupt".' ('refais-le avec le patcher de ce zip : ' + $REFAIRE[0]) ('make it again with the patcher of this zip: ' + $REFAIRE[1]) }
else {
    $pareil = $false
    if ($bonWow -and $t.octets.Length -eq $w.octets.Length) {
        # put the bytes of Wow.exe back at every place the patcher changes: the rest must be the same
        $c = $t.octets.Clone(); $zones = @(@(($w.pe + 6), 2), @(($w.pe + 80), 4), @($w.fin, 40))
        foreach ($va in 0x4E157D, 0x4E15B5, 0x4E16A3, 0x4E1C3A, 0x4E1E94, 0x4E20EE, 0x4E2127, 0x4E222A) { $zones += ,@(($va - 0x400C00), 4) }
        $zones += ,@((0x4E1C33 - 0x400C00), 5); $zones += ,@((0x4E1E98 - 0x400C00), 7)
        foreach ($s in $SIG) { $zones += ,@($s[0], (($s[1].Length + 1) / 3)) }
        foreach ($z in $zones) { [Array]::Copy($w.octets, $z[0], $c, $z[0], $z[1]) }
        $m = [Security.Cryptography.MD5]::Create(); $pareil = [BitConverter]::ToString($m.ComputeHash($c)) -eq [BitConverter]::ToString($m.ComputeHash($w.octets))
    }
    if ($pareil) { Add-Point 0 'WowTurtle.exe est a jour et vient de ce Wow.exe.' 'WowTurtle.exe is up to date and was made from this Wow.exe.' }
    else { Add-Point 1 'WowTurtle.exe est a jour mais ne vient pas du Wow.exe de ce dossier.' 'WowTurtle.exe is up to date but was not made from the Wow.exe of this folder.' ('si le jeu a un probleme, refais-le : ' + $REFAIRE[0]) ('if the game has a problem, make it again: ' + $REFAIRE[1]) }
}

# --- language ---------------------------------------------------------------------------------------------------
$langues = @(Get-ChildItem -LiteralPath $Data -Directory | Where-Object { $_.Name -match '^[a-z]{2}[A-Z]{2}$|^(?i:enus|engb|frfr|dede|eses|esmx|ruru|kokr|zhcn|zhtw)$' -and (Test-Path -LiteralPath (Join-Path $_.FullName "locale-$($_.Name).mpq")) })
$loc = 'enUS'
if (-not $langues.Count) { Add-Point 2 'Aucun dossier de langue complet dans Data (enUS attendu, avec locale-enUS.mpq).' 'No complete language folder in Data (enUS expected, with locale-enUS.mpq).' 'reinstalle le client.' 'reinstall the client.' }
else {
    $en = @($langues | Where-Object { $_.Name -eq 'enUS' })
    if ($en.Count) { $loc = $en[0].Name } else { $loc = $langues[0].Name }
    $autres = @($langues | Where-Object { $_.Name -ne 'enUS' } | ForEach-Object { $_.Name })
    if ($autres.Count) { Add-Point 1 "Langue du client : $($langues.Name -join ', '). Nos patchs sont faits et essayes en anglais (enUS) seulement." "Client language: $($langues.Name -join ', '). Our patches are made and tested in English (enUS) only." 'des noms peuvent manquer ou etre en anglais ; un client enUS est conseille.' 'names can be missing or in English; an enUS client is advised.' }
    else { Add-Point 0 'Langue du client : enUS.' 'Client language: enUS.' }
}

# --- archives ---------------------------------------------------------------------------------------------------
$baseD = 'common', 'common-2', 'expansion', 'lichking', 'patch', 'patch-2', 'patch-3'
$manque = @($baseD | Where-Object { -not (Test-Path -LiteralPath (Join-Path $Data "$_.mpq")) } | ForEach-Object { "Data\$_.mpq" })
$manque += @("locale-$loc", "patch-$loc", "patch-$loc-2", "patch-$loc-3", "expansion-locale-$loc", "lichking-locale-$loc" | Where-Object { -not (Test-Path -LiteralPath (Join-Path $Data "$loc\$_.mpq")) } | ForEach-Object { "Data\$loc\$_.mpq" })
if ($manque.Count) { Add-Point 2 "Le client est incomplet, il manque : $($manque -join ', ')." "The client is incomplete, missing: $($manque -join ', ')." 'reinstalle le client.' 'reinstall the client.' }

# load order tested in the game: Data\patch-<x> > Data\enUS\patch-enUS-<x> > patch-enUS > patch > the others; digits before letters, last wins
function Get-Rang($nom, $dansLoc) {
    $n = [IO.Path]::GetFileNameWithoutExtension($nom).ToLowerInvariant(); $l = $loc.ToLowerInvariant()
    if (-not $dansLoc -and $n -match '^patch-([0-9a-z])$') { return 40000 + [int][char]$Matches[1] }
    if ($dansLoc -and $n -match "^patch-$l-([0-9a-z])$") { return 30000 + [int][char]$Matches[1] }
    if ($dansLoc -and $n -eq "patch-$l") { return 20000 }
    if (-not $dansLoc -and $n -eq 'patch') { return 10000 }
    if (-not $dansLoc -and $n -in 'common', 'common-2', 'expansion', 'lichking') { return 1 }
    if ($dansLoc -and $n -in "locale-$l", "base-$l", "expansion-locale-$l", "lichking-locale-$l") { return 2 }
    return -1
}
$hd = Test-Path -LiteralPath (Join-Path $Data 'patch-x.mpq')
$arch = @(); $abime = @(); $inconnus = @()
foreach ($f in @(Get-ChildItem -LiteralPath $Data -File -Filter '*.mpq' | ForEach-Object { ,@($_, $false) }) + @(if (Test-Path -LiteralPath (Join-Path $Data $loc)) { Get-ChildItem -LiteralPath (Join-Path $Data $loc) -File -Filter '*.mpq' | ForEach-Object { ,@($_, $true) } })) {
    $r = Get-Rang $f[0].Name $f[1]; if ($r -lt 0) { continue }
    $rel = $(if ($f[1]) { "$loc\" } else { '' }) + $f[0].Name
    $notre = (-not $f[1]) -and $f[0].Name -match '^patch-[ryz]\.mpq$'
    $m = $null; try { $m = New-Object TurtleMpq $f[0].FullName } catch { if (-not $notre) { $abime += $rel } }
    $arch += [pscustomobject]@{ nom = $rel; rang = $r; notre = $notre; f = $f[0]; m = $m }
    if (-not $notre) { $k = $rel.ToLowerInvariant(); if (@($ARCHIVES[$k]) -notcontains $f[0].Length) { $inconnus += $rel } }
}
if ($abime.Count) { Add-Point 2 "Archive illisible (abimee ou coupee) : $($abime -join ', ')." "Unreadable archive (damaged or cut): $($abime -join ', ')." 'remets une bonne copie de ce fichier, ou enleve-le si c''est un ajout.' 'put back a good copy of this file, or remove it if it is an extra.' }

# --- our 3 patches ----------------------------------------------------------------------------------------------
$vus = @{}; $pb = @()
foreach ($l in 'r', 'y', 'z') {
    $a = @($arch | Where-Object { $_.notre -and $_.f.Name -eq "patch-$l.mpq" }) | Select-Object -First 1
    if (-not $a) { $vus[$l] = 'absent'; Add-Point 2 "patch-$l.mpq est absent de Data." "patch-$l.mpq is not in Data." "copie les 3 patchs du meme zip dans Data." 'copy the 3 patches of the same zip into Data.'; continue }
    $s = $null; if (@($PATCHS | Where-Object { $_[1] -eq $a.f.Length }).Count) { $s = [TurtleMpq]::Sha($a.f.FullName) }
    $q = @($PATCHS | Where-Object { $_[2] -eq $s }) | Select-Object -First 1
    if (-not $q) { $vus[$l] = 'inconnu'; Add-Point 2 "patch-$l.mpq ($($a.f.Length) octets) n'est pas un de nos patchs : copie coupee ou abimee, version inconnue, ou patch d'un autre mod." "patch-$l.mpq ($($a.f.Length) bytes) is not one of our patches: cut or damaged copy, unknown version, or another mod's patch." 'recopie les 3 patchs du meme zip dans Data. Si c''etait le patch d''un autre mod, garde-le ailleurs.' 'copy the 3 patches of the same zip into Data again. If it was another mod''s patch, keep it elsewhere.' }
    elseif ($q[0][6] -ne $l) { $vus[$l] = 'inconnu'; Add-Point 2 "patch-$l.mpq est en fait notre $($q[0]), renomme." "patch-$l.mpq is in fact our $($q[0]), renamed." 'recopie les 3 patchs sans changer leur nom.' 'copy the 3 patches again without renaming them.' }
    else { $vus[$l] = $q[3]; $vus["$l-sorte"] = $q[4]
        if ($q[3] -notlike '*actuelle*') { Add-Point 2 "patch-$l.mpq est d'une ancienne version ($($q[3]))." "patch-$l.mpq is from an old version ($($q[3]))." 'remplace les 3 patchs ensemble par ceux de ce zip, puis supprime le dossier Cache.' 'replace the 3 patches together with those of this zip, then delete the Cache folder.' }
        else { Add-Point 0 "patch-$l.mpq : bonne version." "patch-$l.mpq: right version." } }
}
$bons = @('r', 'y', 'z' | Where-Object { $vus[$_] -like '*actuelle*' }).Count
if ($bons -in 1, 2) { Add-Point 2 'Les 3 patchs ne sont pas du meme zip : le jeu peut planter.' 'The 3 patches are not from the same zip: the game can crash.' 'recopie les 3 ensemble.' 'copy the 3 together again.' }
if ($vus['z-sorte']) {
    if ($hd -and $vus['z-sorte'] -eq 'normal') { Add-Point 2 'Ton client a patch-x.mpq (ciels HD), mais patch-z.mpq est le modele normal.' 'Your client has patch-x.mpq (HD skies), but patch-z.mpq is the normal one.' 'prends le patch-z.mpq du dossier OPTION-CLIENT-HD.' 'take the patch-z.mpq of the OPTION-CLIENT-HD folder.' }
    elseif (-not $hd -and $vus['z-sorte'] -eq 'hd') { Add-Point 2 'patch-z.mpq est le modele HD, mais ton client n''a pas patch-x.mpq.' 'patch-z.mpq is the HD one, but your client has no patch-x.mpq.' 'prends le patch-z.mpq normal (dossier client du zip).' 'take the normal patch-z.mpq (client folder of the zip).' }
    else { Add-Point 0 ('patch-z.mpq : le bon modele pour ce client (' + $vus['z-sorte'] + ').') ('patch-z.mpq: the right one for this client (' + $vus['z-sorte'] + ').') }
}

# --- our patches under another name or in another folder
$perdus = @(); $tailles = @($PATCHS | ForEach-Object { $_[1] })
foreach ($f in Get-ChildItem -LiteralPath $Jeu -Recurse -File -Filter '*.mpq*' -ErrorAction SilentlyContinue) {
    if ($f.DirectoryName -eq $Data -and $f.Name -match '^patch-[ryz]\.mpq$') { continue }
    $rel = $f.FullName.Substring($Jeu.TrimEnd('\').Length + 1)
    if ($tailles -contains $f.Length -or ($f.Name -match '^patch[-_ ]?[ryz](?![a-z0-9])' -and -not ($f.DirectoryName -eq $Data -and $f.Name -match '^patch-[a-z0-9]\.mpq$'))) { $perdus += $rel }
}
if ($perdus.Count) { Add-Point 2 "Patch renomme ou dans le mauvais dossier : $(($perdus | Select-Object -First 6) -join ', ')." "Patch renamed or in the wrong folder: $(($perdus | Select-Object -First 6) -join ', ')." 'nos patchs vont directement dans Data, sous leur nom exact : patch-r.mpq, patch-y.mpq, patch-z.mpq. Range les autres copies hors du dossier du jeu.' 'our patches go straight into Data, with their exact names: patch-r.mpq, patch-y.mpq, patch-z.mpq. Keep other copies outside the game folder.' }

# --- other patches that win over ours, and tables that ours hide
$nos = @($arch | Where-Object { $_.notre -and $_.m }); $autres = @($arch | Where-Object { -not $_.notre -and $_.m } | Sort-Object rang -Descending)
if ($nos.Count) {
    $haut = @{}; foreach ($a in $nos) { foreach ($c in $a.m.Noms.Keys) { if (-not $haut.ContainsKey($c) -or $haut[$c] -lt $a.rang) { $haut[$c] = $a.rang } } }
    $lf = [TurtleMpq]::Cle('(listfile)'); [void]$haut.Remove($lf)
    $liste = @{}; foreach ($a in $nos) { foreach ($n in $a.m.Listefichiers()) { $liste[[TurtleMpq]::Cle($n)] = $n } }
    $gagne = 0
    foreach ($a in $autres) { if ($a.rang -lt 40000 + [int][char]'r') { continue }
        $x = @(foreach ($c in $a.m.Noms.Keys) { if ($haut.ContainsKey($c) -and $haut[$c] -lt $a.rang) { $c } })
        if ($x.Count) { $gagne++; $ex = (@($x | ForEach-Object { $liste[$_] } | Where-Object { $_ }) | Sort-Object | Select-Object -First 3) -join ', '
            Add-Point 2 "$($a.nom) se charge apres nos patchs et remplace $($x.Count) de nos fichiers ($ex)." "$($a.nom) loads after our patches and replaces $($x.Count) of our files ($ex)." "sors $($a.nom) du dossier Data (garde-le ailleurs), puis relance le jeu." "move $($a.nom) out of the Data folder (keep it elsewhere), then start the game again." } }
    if (-not $gagne) { Add-Point 0 'Aucun autre patch ne remplace nos fichiers.' 'No other patch replaces our files.' }
    $caches = @{}
    foreach ($n in @($liste.Values | Where-Object { $_ -like 'DBFilesClient\*.dbc' -or $_ -like '*.wdt' -or $_ -like '*.trs' })) {
        $c = [TurtleMpq]::Cle($n); if (-not $haut.ContainsKey($c)) { continue }
        foreach ($a in $autres) { if ($a.rang -lt $haut[$c] -and $a.m.A($c)) {
            $e = $a.m.Empreintes($c); $k = [IO.Path]::GetFileName($n).ToLowerInvariant()
            if (-not @($e | Where-Object { $TABLES.ContainsKey($_) }).Count) { if (-not $caches[$a.nom]) { $caches[$a.nom] = @() }; $caches[$a.nom] += $k }
            break } } }
    foreach ($a in ($caches.Keys | Sort-Object)) { Add-Point 1 "$a change des tables du jeu que nos patchs cachent : $((@($caches[$a]) | Select-Object -First 8) -join ', ') ($(@($caches[$a]).Count))." "$a changes game tables that our patches hide: $((@($caches[$a]) | Select-Object -First 8) -join ', ') ($(@($caches[$a]).Count))." "les ajouts de $a peuvent ne plus marcher avec les notres : il faudrait les fusionner." "the additions of $a may stop working together with ours: they would have to be merged." }
    if (-not $caches.Count) { Add-Point 0 'Aucune table d''un autre patch n''est cachee par les notres.' 'No table of another patch is hidden by ours.' }
}

# --- known client?
if ($inconnus.Count) { Add-Point 1 "Archives que nous n'avons jamais essayees : $(($inconnus | Select-Object -First 12) -join ', ') ($($inconnus.Count))." "Archives that we never tested: $(($inconnus | Select-Object -First 12) -join ', ') ($($inconnus.Count))." 'ton client est different du notre. S''il y a un probleme, essaie sans les patchs ajoutes, ou avec le client HD ChromieCraft.' 'your client differs from ours. If there is a problem, try without the added patches, or with the ChromieCraft HD client.' }
$gob = [TurtleMpq]::Cle('Character\Goblin\Hair00_00.blp')
if ($arch.Count -and -not @($arch | Where-Object { $_.m -and $_.m.A($gob) }).Count) { Add-Point 1 'Ce client n''a pas les personnages HD : le jeu s''ouvre, mais les Goblins joueurs ont une mauvaise peau, et des cheveux ou barbes d''autres races peuvent manquer.' 'This client has no HD characters: the game opens, but player Goblins have a wrong skin, and some hair or beards of other races can be missing.' 'le client 3.3.5a HD de ChromieCraft est conseille.' 'the ChromieCraft 3.3.5a HD client is advised.' }

# --- Cache
$cache = Join-Path $Jeu 'Cache'
if (Test-Path -LiteralPath $cache) {
    $vieux = Get-ChildItem -LiteralPath $cache -Recurse -File -ErrorAction SilentlyContinue | Sort-Object LastWriteTime | Select-Object -First 1
    $pose = @($nos | ForEach-Object { $_.f.CreationTime }) | Sort-Object | Select-Object -Last 1
    if ($vieux -and $pose -and $vieux.LastWriteTime -lt $pose) { Add-Point 1 'Le dossier Cache date d''avant les patchs : le jeu peut montrer d''anciens noms ou objets.' 'The Cache folder is older than the patches: the game can show old names or items.' 'ferme le jeu et supprime le dossier Cache (le jeu le refait).' 'close the game and delete the Cache folder (the game makes it again).' }
    else { Add-Point 0 'Dossier Cache : rien a faire.' 'Cache folder: nothing to do.' }
} else { Add-Point 0 'Pas de vieux dossier Cache.' 'No old Cache folder.' }

# --- result + report
$fin = @(
    @('Rien de mauvais trouve. Cela ne prouve pas que tout marche : si le jeu a un probleme, envoie le rapport.', 'Nothing wrong found. This does not prove that everything works: if the game has a problem, send the report.'),
    @('Il y a des points a regarder (en jaune). Le jeu peut quand meme marcher.', 'There are points to look at (in yellow). The game may still work.'),
    @('Il y a au moins un probleme a corriger (en rouge).', 'There is at least one problem to fix (in red).'))[$script:Pire]
Write-Host ('=== RESULTAT : {0} / RESULT: {1} ===' -f $noms[$script:Pire][0], $noms[$script:Pire][1]) -ForegroundColor $coul[$script:Pire]
Write-Host $fin[0]; Write-Host $fin[1]; Write-Host ''
$rap = @('mod-turtle-content - CHECK_CLIENT', "verificateur / checker : $VERSION", ('RESULTAT : {0} / RESULT: {1}' -f $noms[$script:Pire][0], $noms[$script:Pire][1]), '') + $script:Lignes + @('--- details', "Wow.exe        : $($w.version) sig=$($w.sig) sha256=$($w.sha)", "WowTurtle.exe  : $($t.version) sig=$($t.sig) ghrace=$($t.ghrace) sha256=$($t.sha)", "patch-x (HD)   : $hd", 'archives :') + @($arch | Sort-Object rang | ForEach-Object { '  {0} {1}' -f $_.nom, $_.f.Length })
$ecrit = $false
foreach ($d in $ici, $env:TEMP) { $p = Join-Path $d 'CHECK_CLIENT_REPORT.txt'
    try { [IO.File]::WriteAllLines($p, [string[]]($rap | ForEach-Object { Hide-Prive $_ }), (New-Object Text.UTF8Encoding $false)); $ecrit = $true; break } catch {} }
if ($ecrit) { Write-Host "Rapport a envoyer si on te le demande / Report to send if asked: $p" } else { Write-Host 'Le rapport n''a pas pu etre ecrit / The report could not be written.' -ForegroundColor Yellow }
Exit-Fin $script:Pire