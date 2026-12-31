#!/usr/bin/env python3
"""CheckClient.py - checks a WoW 3.3.5a client for mod-turtle-content. READ-ONLY: it changes nothing in the game.

For Linux and macOS; same checks as CHECK_CLIENT.bat on Windows. Needs Python 3.6 or later, nothing else.
    python3 CheckClient.py [game folder]        (without a folder: the folder of this script, or the ones above)

Only writes a small text report (CHECK_CLIENT_REPORT.txt) without your name or your folders.
Exit code: 0 good, 1 something to look at, 2 something to fix, 3 the check could not be made.
"""
import getpass
import hashlib
import os
import re
import struct
import sys
import tempfile
import zlib
from array import array

VERSION = '2q'
EXE_HD = '4c459de64d38b5795becc6c01a03ba00d34686598fae707c442446722617868a'
# our patches: name, size, SHA-256, version, kind
PATCHES = (
    ('patch-r.mpq', 397035, '35b12bd0e3f7f7f546ed98a1101f6b7db4c0c08c364a1e4d36b7f5d09e8ebf47', 'version actuelle / current version', ''),
    ('patch-y.mpq', 1433425806, 'f33cb99bbde92816644b97ed9c0ac96192334a2f536aa0dd076d9fd19a2bb072', 'version actuelle / current version', ''),
    ('patch-z.mpq', 128783585, '560f4261dba73ad085f3d4d98d4ab528fac1f198947e6eb4587fe7d1052c7760', 'version actuelle / current version', 'normal'),
    ('patch-z.mpq', 124749655, 'a52fe636ee832e253896df9c739eb3ce9c8febebee106da79afb11becc18a9c9', 'version actuelle / current version', 'hd'),
    ('patch-y.mpq', 1433424830, '60b1b5cd9cd96bfcb1555c149455d864c1f84e31a06727f973d0f0434b7b5b4c', 'version 2p, 30 dec.', ''),
    ('patch-y.mpq', 1426376827, 'e9488ce7c78db30066fcab02f9245ded35cddc5fb37810de2fd100212b16c535', 'version 2o, 30 dec.', ''),
    ('patch-z.mpq', 128779731, '7e858d1637194c61cde4711e9c46636e406faaf1de779e6d3adb5250de98c66e', 'version 2o, 30 dec.', 'normal'),
    ('patch-z.mpq', 124117060, '7770d14a0829dba980c61286114e4c4e067580862abc8c0fd1fc6c57582ade3b', 'version 2o, 30 dec.', 'hd'),
    ('patch-y.mpq', 1304297535, '1280fe7a296d987009d2080444583efc4f48b228377c4fb589baf7152e6c93c8', 'version 2n, 30 dec.', ''),
    ('patch-z.mpq', 128779600, 'e3b55dab1fe485e45828377e9ea94844b5c30933b2619c75a08ccbe32398d925', 'version 2n, 30 dec.', 'normal'),
    ('patch-z.mpq', 123968957, '7e67a29268c40a92c93e4956ca183832687c8f064f5646914b5e989d37e06ba5', 'version 2n, 30 dec.', 'hd'),
    ('patch-y.mpq', 1304330836, '598854adc3d94153060a6bbd509e092e44631089dc946eaa4de3c14caaeacccd', 'version 2m, 30 dec.', ''),
    ('patch-y.mpq', 1300301964, '74b7790b3060b5df5544efe71731d047228ca6b4ef3ffda01c5cc5d79ab1d967', 'version 2l, 30 dec.', ''),
    ('patch-y.mpq', 1297550662, 'b2a115188fe7ed103b481a9a247d2c380f47c172e2dfc0ffbd6669594d36afa8', 'version 2k, 29 dec.', ''),
    ('patch-z.mpq', 128776677, '5955d2111871f5b98598a399ee30b769ddfe1fe65e228cee982a0d1c363dec9b', 'version 2k, 29 dec.', 'normal'),
    ('patch-z.mpq', 123965948, '83950fe6f48d16a4bc4c763c00a40186bc59ddbef198ff61584dd16486aa772e', 'version 2k, 29 dec.', 'hd'),
    ('patch-y.mpq', 1289158840, '6353fb32ac5df1f950636809a65c4a0e84e97f6dcf4732ccb17b6c1264e0df60', 'version 2h, 29 dec.', ''),
    ('patch-z.mpq', 128776445, 'e81e99c6f51a9cade8b3b7444f4f4d2ade2611fce78e5d2c4a2f1c2dcf256f2a', 'version 2h, 29 dec.', 'normal'),
    ('patch-z.mpq', 123965764, '40e1361b736044ecc9445a18aec9b2c088ff2f9f230fe642bf4c26e7fb142a4b', 'version 2h, 29 dec.', 'hd'),
    ('patch-y.mpq', 1217811453, 'b5ff34a7c946454d230e3edf97240a2e0f02460ef1ae3030d42ec7e146b4e5d5', 'version 2g, 29 dec.', ''),
    ('patch-z.mpq', 128771349, '3252310f2eb66b8e7028828fc77ce7c24c0fefdb3eeaa53faf4b56acbf066055', 'version 2g, 29 dec.', 'normal'),
    ('patch-z.mpq', 123960662, '015eece6d92415014533ef52ef0ece7e8b476ea4fc425edeb1509a95ffb0f09f', 'version 2g, 29 dec.', 'hd'),
    ('patch-y.mpq', 1207955831, 'cbdd5df3c555515ff71e5793e460e71624a015b18de8a43a3657015886520fb3', 'version 2f, 29 dec.', ''),
    ('patch-z.mpq', 128769004, '4d2a8ad178ecdbb2f8ec820aed8fa4deaac39157d84579f019d1aa1e00469f25', 'version 2f, 29 dec.', 'normal'),
    ('patch-z.mpq', 123958342, 'df5ffdeb968aa350440e4761acf28c5b818ed1b8e28ee460333481cd46a01357', 'version 2f, 29 dec.', 'hd'),
    ('patch-y.mpq', 1200551950, '01cc5a3dad52669a41cce1af92354e265300a78e1667dd9f99cb4f448139824b', 'version 2e, 29 dec.', ''),
    ('patch-y.mpq', 1200162421, '924e50fbc8749dbaeec73d73bc79a9263ca18983db2ed0ed7a54c12b386f1ac2', 'version 2d, 28 dec.', ''),
    ('patch-y.mpq', 1200788146, '432b25f96cfff7be52df2595cd4553d8805723d5dfadef279a0de6209f48bd43', 'version 2c, 27 dec.', ''),
    ('patch-z.mpq', 128768934, '10ecc1a778481a82e09a474cd5b498d5204f9dad83b86f78a8ff8673e07149ea', 'version 2c, 27 dec.', 'normal'),
    ('patch-z.mpq', 123958298, 'aa10749b5a854efc5683b17ed609b5ee71a7b38b887ef515e5e506dae903683a', 'version 2c, 27 dec.', 'hd'),
    ('patch-z.mpq', 110478131, 'f7e9187486ad95f67268deb0609cf1efe965387a4eaa725fce1909fa285d0e36', 'version 2, 27 dec.', 'normal'),
    ('patch-r.mpq', 395500, 'c98d8accdcf6b16e7afa8f146e49a3f1b59f341fd7f14a31ff5a33e650eb87ef', 'version 2, 26 dec.', ''),
    ('patch-y.mpq', 583912028, '24607a2fc8897ac475795fe029e3ff7879a21ec490387097153c86b545c4c3a9', 'version 2, 26 dec.', ''),
    ('patch-z.mpq', 110476763, 'edd7345c2f762a58987a096692a38a2c7cefc45ef65736efd5d24c8b27f8d3d3', 'version 2, 26 dec.', 'normal'),
    ('patch-z.mpq', 123956916, '3e6d53ecfa9d989a6c89407c7c651606282212b79f1b66597fd06a883d59c48d', 'version 2, 26 dec.', 'hd'),
    ('patch-y.mpq', 583998050, 'b6281d7071a08b5c2af2fe06b2144d9615077786e591a77b23c39b5b0cf757c3', 'version 2, 25 dec.', ''),
    ('patch-y.mpq', 511903521, 'd5adf6aa70c51284e5d0b939135cd1d28c58d6934808db4ff0cf3236b9b38247', 'version 1', ''),
    ('patch-z.mpq', 110473753, '5ddaf833c788f1d91e9e6a051ff47375eb317a5fb7e682dd68a677c8085b65ad', 'version 1', 'normal'),
    ('patch-z.mpq', 122469274, 'bc6e028e7f0052194845f95406661ebe1b43fc1b375e3b1bef892ac7c5ba3a4e', 'version 1', 'hd'),
)
# archives of our test client: name = size
ARCHIVES = {
    'common-2.mpq': 1810430608,
    'common.mpq': 2881154863,
    'enus/backup-enus.mpq': 163372036,
    'enus/base-enus.mpq': 29225789,
    'enus/expansion-locale-enus.mpq': 17421123,
    'enus/expansion-speech-enus.mpq': 241298910,
    'enus/lichking-locale-enus.mpq': 12642308,
    'enus/lichking-speech-enus.mpq': 354400446,
    'enus/locale-enus.mpq': 204725970,
    'enus/patch-enus-2.mpq': 225570191,
    'enus/patch-enus-3.mpq': 100373935,
    'enus/patch-enus-a.mpq': 32930769,
    'enus/patch-enus-c.mpq': 5019723,
    'enus/patch-enus-d.mpq': 1468095,
    'enus/patch-enus-f.mpq': 15830582,
    'enus/patch-enus-k.mpq': 4729876,
    'enus/patch-enus-q.mpq': 38886999,
    'enus/patch-enus-s.mpq': 17695188,
    'enus/patch-enus-w.mpq': 27646368,
    'enus/patch-enus-x.mpq': 90237328,
    'enus/patch-enus.mpq': 296616080,
    'enus/patch-v.mpq': 8388752,
    'enus/speech-enus.mpq': 438856302,
    'expansion.mpq': 1921219945,
    'lichking.mpq': 2577893261,
    'patch-2.mpq': 1401729059,
    'patch-3.mpq': 641126119,
    'patch-5.mpq': 15176150,
    'patch-6.mpq': 2373133892,
    'patch-7.mpq': 1343956822,
    'patch-8.mpq': 212094542,
    'patch-a.mpq': 2252223733,
    'patch-c.mpq': 482467019,
    'patch-e.mpq': 261871142,
    'patch-f.mpq': 2221967166,
    'patch-i.mpq': 6531615,
    'patch-k.mpq': 4881509,
    'patch-s.mpq': 166341703,
    'patch-t.mpq': 736709383,
    'patch-v.mpq': 8388752,
    'patch-w.mpq': 27646368,
    'patch-x.mpq': 90237328,
    'patch.mpq': 4004713057,
}
# known copies of the game tables that our patches replace
TABLES = set('''
000BAC61465FB83F 007FF88D32F335AC 00FC5F5C34C4F2EF 0139925D4FE6067E 02AD316DB067245C 0579D17B9EC487F9 0634252436F7F41E
063D10F0137E730B 06DC1F89982F7471 07E030DF9A4CFE70 087B1596ECEBA2EC 089D0A87B13BC801 090E13C776C9E932 099E9E8C06ACB03A
09DA5062D7BFB628 0B06A7E291206125 0BF14E0AC6D6F187 0C4099088144C11A 0DA30DF3691F6AC6 0DC115F18F358EC2 0DC28E808612E52A
0E87DBDCAA4B32BA 0F48DB4818BE7FD6 0FA8618FCBB06EF5 0FD5AB22450E47FA 100D888E2B164432 1030D134929590A7 105B67DC0166FE6D
13374D0B797F3E47 136FB9D082BEFF8C 13BB560AC24F7A0C 148A3A084EEDC84A 14EAF6DCCE761907 1589155572953327 188F4A8C693B3B09
18D33336BCC88251 19567DEE61C3A46D 197E51B47DCBDDBD 1A80018C03B0226E 1BC6FAA7D55F52FB 1D34E0F934888125 1D6077FC2002907D
1D94C631D17DB1F4 1E45BFAD5B94EA67 1EE4AF98D353FA21 1EE87816A3C2BF3E 1FBFD8AE997D1875 2014D276F359677F 2040796CC5087A43
22486B2C375D8035 22A0C98B5ED48E99 22D3555693EABDB8 24F079D4185A2EAB 256B60E72E403009 256CB879DD465730 26658052A307FE3D
26FE73BAC2F55E38 26FF6A284A10FFBD 27E850D4895860A8 28E1FB5B46395334 29DA87257346AC14 29EBEDB3D7B224FF 2A810581A3758002
2B824E66AFAA43C0 2CC5EAA8EA55C1F5 2D2E10B574F1F02F 2D346F9F6E547C39 2E76F9673DE71D23 2EB45447D05F9E3C 2EE136CFD7D17559
2F40E0DD26FE78B9 2FBCFA65E7B0115B 2FFD43AB1E1759BD 30B5A3DE4CE7E7BF 317ED20A46B87D13 31C0AEEBC03DFAF1 32210552C2A1DD80
3270481E9981C56B 3349D3D5FD0F2B02 339FFB03E6C3F27E 33AAF9647F141273 34788418A2E231F9 349B9179F6C4249B 355A708FF3979426
355EF70B3F78D63C 35ACBCB8EB7A76E3 364359AC4CBD51D1 365B8AFFD7EE85B5 3687040EB1AA7B09 36F39A890C8C265A 3720FEBDDEF9F106
37553F408746A2CD 37C906CC07297790 38828B3A047F0D27 38972984F5FCAB02 390D4C8E0B3D104C 39F55B345D9EB686 39FB09BB473C880C
3A870DF7039A7660 3B53FB9545A0D48D 3B577F8146481602 3B81B8368C31884C 3BB447E38374CBB2 3CE26A502E304F70 3DC0AD1E11A1D45D
41171C70E2F16C0A 413463C06161F134 41536F0DCCF5C2D4 4303CFB1E4E13E1D 43188337F7D33C97 43499B38697CB86A 43C827CBDC1B38D7
450FB90FDF6B7525 45176B9BF442F926 451E59B9C4C5330A 4626B0C518666088 47853267D94BBCC8 47DA31F26BC58136 49C9C5F53E8974C2
4BC0D88B7FADFB38 4BF47F3B8A7CB9DA 4C62B1741307C5C3 4CB750189F68D632 4CD150FCBFBA596D 4D826B7BE3F4B4A2 4DE2482197F533A7
4DF51C3E1A7192FB 4E21E2499015EB1F 4F2337DE1E4B2934 504616424B4CC194 506F3E631F5227B8 506F87F1FD9FFED7 5099E1FB92C6A61B
50DA63D2BD34187B 5129A5AEAE0E25BF 5185D97DF5FAEC50 52E48D5966E99FEB 53042FDE39A62A98 53212437103A7DBE 53A3E06B8A527701
53AA70C409AE7CCC 53BB7583E2B2ABCB 53D390234BB6BD5C 541BF7DD17F5001E 543B9FE61355B6A7 54977FF8A93A3EB3 54FD7E6E33FBB3F3
5544A19DFBAFD910 554EF03E9F750013 55A82F8C44F0E2EF 55C8630F7EF6B2D1 55EC1DA618BDE05B 572D141AE3320CE7 574A6A3D51018F55
590BDF01CF2FB04E 59B531CB26271F05 5B5271BC34F824C1 5B6621048311D81F 5BC904F90D1F618C 5D6785351279AC76 5E29586162C0466B
5E6CDAE5EC8FCE5E 60347F7068F235D7 60A9DED5DE525CBF 61BA4EEB3E930172 62275EF9D2900CA1 6319858FD6D0D71B 632ADCC9FAB47D62
64B0F4E2BBEFBA2D 64B7DDBC8D93DE0A 66AF4E4E4B576097 66B82C4B103FDFD1 66EB8E4C6356FFE0 66EBBB44B774B1B4 688C84F1845B448A
689F2DD6015BA4AD 68F54C81A5DA22DD 696CF32212D88B6C 698F727740395696 69D718E356E801F5 6A174B5AA3D4856E 6A26680A553C5070
6A6C0E02C931C34C 6B1D688BEE6188B8 6B4F885B763C970B 6B79F010D80C1F2B 6C8602A97E2838CC 6CA5CBB72B1390C8 6CBCF4FF6A4128BD
6D81F66C5E930DAF 6E9D7BAF78D16E1D 6EC6575E56DE7E1D 6FB773C1136FB8D9 6FBC52457DB450D0 7052CA904EDF028F 7104082C1F5FB067
71228F56A17B542B 714A39EB6E31559E 715E180A8E4ABAB6 71D449EBFA26C70E 72114B5344677AE7 72BC7D05660641D5 73D2BCE163A34FAF
74DDD0458E50A1D6 74E270393CCBF0C8 772D3FBD6EFEEA0D 77F5D54143381848 7843B8ED19990B3D 78B7DB5131D5F85B 78BF9D5C6AB48281
78E776CBA873F70C 7A842B20386E3CF1 7C1229426CC27EBD 7DBD241A31EAFE12 7F332BEFFBB3318E 7F6579DA898669AE 7FF18ED42A4E5292
8006A82B50EDB755 8040D17A6FB4066A 80EED4EF5D388363 81F1AC039E3C86F2 82682610117470F8 82F8C2359B507F2B 83A1BBBED7D94513
84A31E514DFB61F8 87423E191C876960 8794D3924846C0E6 8A3764BD5954DACE 8A4A58E31D21DFB5 8A7D4251BD05733D 8A9ED9936A8BD045
8AAB61E10DEE2E28 8B1C2C043645808F 8BC3C0BB2E656278 8C056A26B9B0284E 8CAE5753BD4DD864 8D0F2A5362E6FE1A 8D388816796AE8EF
8E30E3B63507A764 8F465E1B421D12FD 8F844E124DE4A51C 907DEF1C7219D1A4 90C75F0593BEC37D 913087841CF18677 91F09148C144C72E
927E1892A1D22056 92B3174913CFB291 930E39FC7BB69FEB 936857378BBC8C7F 9423B07AB035EAD0 953A422AF11BBBBD 95D9618601DA2ACA
96C605E6669BE4D9 98946D7C012A20D2 98B3D1EADC13E35A 9932C8F255D7A800 996D99970BC61AF7 99E65F023D550EF2 9A576C793C8A2A21
9B2722E44A69C3A1 9C4A53BDFBBFADD1 9C6FA5D9BCD85CE8 9DEAA6719085C88E 9E0D20C528A18E0E 9E28F65B63F1119B A20BDCD8037AD9AB
A26E96E8F04A4A80 A31BE0A223AF6AC1 A321E207E2C272C5 A3B499732460958C A3F370A57B37E0D0 A55A2A8911BF67EA A5A19297CD3AB32F
A6BE296A0C8AE98F A82936E67F58570C A894797A2293A813 A8BBF917FF9BDC18 A92ED3C060F5294E AA4F646555195270 ABF67BCF481C4A8B
ABFBBE062E06197D AC0BA75E7DBE4CDF AC49655D469215BE AC6255FD895084A6 ACD8DF84271FFC03 ADD764C2EC89A884 AF5D3602D2F6FC1C
AF950045154468BC AFDD34460FC9CA83 B0786536A38B5149 B0A618880DACF724 B3076D400A41636F B36C3C3FAA77B3E0 B387B8F27FFA5C55
B534A4E712B88291 B5352F5436A14A5A B5A27D7A467D2A84 B668BF6DE9E11C4C B6BC0B472EB0E079 B754D684602B5785 B7E95EC37056960A
B8421FCAA136771C BA68DE9D27960EC3 BB131CBED9399E2C BBA3B686A1FE0396 BBB26F758C7C8793 BC50C8117E3EE458 BE4F93906DBF8EE6
BE738C4E149974ED C0AF7D265C1E4658 C147DB263CCB359E C1D48BAAC8E88B35 C21B2DA4705CED4F C2742C9278EDCBE4 C2DADE1AC57565F6
C2E5B357BA2B1408 C3228244D6246FED C332B2562E1D859D C35784B9591B2836 C509D04808A8377B C5D068625581E786 C65B459167BFFF9A
C8941F5F6E00EFCE C8E1F35DA3FF7A4B C8E864A2B4E33C13 C8FDC6D9B0ADA33C C98C4A65D4C08216 C9A59D836103A74D C9E15948FE442B7B
CA08208EF091C57D CAF87C9B2954AAA6 CE6AE4D36C38ECCD CE91ADC266B4971E CF2ABE79E165280B CF6EF2E178B3907B D11B822E29B527CE
D18486D3B05F3DEB D1FF45747960255E D27B2ED9CB4FD915 D28376B3BB80DA05 D2A5FBA465E0F887 D3064C9E8A79F269 D32F93F95ECCC99C
D3E47E5B4DBF4202 D41A1E6CF8674D80 D4DC9D30B9E0D9D5 D5C7F81307C8CA8D D5DEFFC78317F809 D68D04E9EF6A5C37 D800A83350F9CBFF
D8917457984F4916 D8C11ABFCFE70596 D8D3CDA7A81AD9D2 D961EC519ECAC73E DA767F3DAAB59220 DADCF379BF53CDA4 DAFA46AD6E164A10
DB56DDF6BCE63539 DBA88106AA76B2B3 DC65900B96C55658 DC74B8843EC4981C DCBF9D9988C19155 DE07E0056D380527 DE821AE77E61E20D
DEBBEA99216B9197 E00E1FDB3DFC1B82 E04A0C00DF2369A7 E0603F2581D67A33 E0C95A6E4C5635C5 E188E7441215FD70 E1CC0877849A7A64
E2B03E0DCB768E20 E2EE62AD952EB664 E393DE4E05060CA8 E4DFCD9B3B809260 E514C876720CB45D E79C9A64BB34A298 E81A87D4CFCED4F8
E86C2F60EC4D777B E8711569E19BED00 E8CE148BE9553415 E9010ABC901C04BF EA2D2887322A282B EA544682682D4EC8 EAE0179E11B1F634
EBBC98F1452705F9 EC94164C9B0FF87B ECCD0B5A4DB0BAD8 ED3FC346CF4A62AB EDB4283CDA2E7BA9 F01F2EB09449B697 F1A0D617281D7631
F2204F4DBE49B8C9 F388E0EBA605DC85 F3C0FEE18DCD4E6B F3D0D4BC1651D215 F3DBC1632C152CC6 F3F9942588BC3A04 F404129CF070065F
F406794AB215ACAC F4CCEAF52B6023E1 F5062EB91DBDF7CD F627F53169BE4C9C F64D3C1120DA7AD4 F6DD96D82AE8C8AD F6ECD1300F1101E7
F78B719963DADF08 F7BC60240386FA0C F8994B6961B50708 FB5CAEF9262810E7 FB9B52D600D0A820 FC7694BFB20EC9A2 FD2D7BB5D403F376
FD588DDF6EEC9E4B FD82E496E30A8AA0 FD98C2576F90DAF0 FE90B62AAD7ECB72 FEC297786DF6EC9E FEE007FC533C0852 FF2C3866F52642AA
FF9DD7A9687E2E08 FFC617063AC0CCAB FFE94E58DE28B923
'''.split())

HERE = os.path.dirname(os.path.abspath(__file__))
SIG = ((0x415A25, '75', 'EB'), (0x415A3F, '01', '03'), (0x415A95, '01', '03'), (0x415B46, '7F', 'EB'),
       (0x415B5F, '83C0035E8BE55D', 'B803000000EBED'))
REFS = (0x4E157D, 0x4E15B5, 0x4E16A3, 0x4E1C3A, 0x4E1E94, 0x4E20EE, 0x4E2127, 0x4E222A)
NAMES = (('OK', 'OK'), ('ATTENTION', 'WARNING'), ('PROBLEME', 'PROBLEM'))
COLORS = ('32', '33', '31')
M32 = 0xFFFFFFFF
lines, worst, game = [], 0, None


# --- output ------------------------------------------------------------------------------------------------------
def show(text, color=None):
    if color and sys.stdout.isatty() and os.name != 'nt':
        text = '\033[%sm%s\033[0m' % (color, text)
    print(text)


def hide(t):
    """no folder and no user name in the report"""
    for x in (game, HERE, os.path.expanduser('~')):
        if x and len(x) > 1:
            t = t.replace(x.rstrip('/\\'), '...')
    t = re.sub(r'[A-Za-z]:\\[^\s"\']*', '...', t)
    try:
        user = getpass.getuser()
    except Exception:
        user = ''
    if len(user) > 2:
        t = re.sub(r'(?<!\w)' + re.escape(user) + r'(?!\w)', '...', t, flags=re.I)
    return t


def point(n, fr, en, quoi='', todo=''):
    """n: 0 OK, 1 warning, 2 problem"""
    global worst
    worst = max(worst, n)
    out = ['[%s] %s' % (NAMES[n][0], fr)] + (['      A faire : ' + quoi] if quoi else [])
    out += ['[%s] %s' % (NAMES[n][1], en)] + (['      To do: ' + todo] if todo else [])
    for x in out:
        show(x, COLORS[n])
        lines.append(hide(x))
    print()
    lines.append('')


# --- files: Linux sees capitals, the game does not -----------------------------------------------------------------
def listing(folder):
    try:
        return sorted(os.listdir(folder), key=lambda n: (n.upper(), n))
    except OSError:
        return []


def find(folder, name):
    """the path of a file or folder whatever its capitals, or None"""
    names = listing(folder)
    if name in names:
        return os.path.join(folder, name)
    for n in names:
        if n.lower() == name.lower():
            return os.path.join(folder, n)
    return None


def is_game(p):
    if not p or not os.path.isdir(p):
        return False
    d = find(p, 'Data')
    return bool(d and os.path.isdir(d) and any(n.lower().endswith('.exe') for n in listing(p)))


def sha256(path):
    h = hashlib.sha256()
    with open(path, 'rb') as f:
        for b in iter(lambda: f.read(1 << 22), b''):
            h.update(b)
    return h.hexdigest()


# --- MPQ archives, read only ---------------------------------------------------------------------------------------
def crypt_table():
    t, s = [0] * 0x500, 0x00100001
    for i in range(0x100):
        for k in range(5):
            s = (s * 125 + 3) % 0x2AAAAB
            a = (s & 0xFFFF) << 16
            s = (s * 125 + 3) % 0x2AAAAB
            t[i + k * 0x100] = a | (s & 0xFFFF)
    return t


T = crypt_table()


def name_hash(name, kind):
    a, b, kind = 0x7FED7FED, 0xEEEEEEEE, kind << 8
    for ch in name:
        u = ch.upper()
        c = ord(u if len(u) == 1 else ch)
        if c > 255:
            c = 63
        a = T[kind + c] ^ ((a + b) & M32)
        b = (c + a + b * 33 + 3) & M32
    return a


def key(name):
    return name_hash(name, 1) << 32 | name_hash(name, 2)


def decrypt(raw, k):
    """-> list of 32-bit numbers"""
    out, s, t = list(struct.unpack('<%dI' % (len(raw) // 4), raw)), 0xEEEEEEEE, T[0x400:]
    for i, v in enumerate(out):
        s += t[k & 0xFF]
        v ^= (k + s) & M32
        k = (((~k << 21) + 0x11111111) & M32) | (k >> 11)
        s = (v + s * 33 + 3) & M32
        out[i] = v
    return out


def read_at(f, size, pos, n):
    if not 0 <= n <= 400000000 or pos < 0 or pos + n > size:
        raise ValueError('archive coupee / cut archive')
    f.seek(pos)
    b = f.read(n)
    if len(b) != n:
        raise ValueError('fin de fichier / end of file')
    return b


class Mpq:
    def __init__(self, path):
        self.path, self.size, self.names = path, os.path.getsize(path), {}
        with open(path, 'rb') as f:
            o = 0
            while True:
                if o + 32 > self.size or o > 67108864:
                    raise ValueError('pas une archive MPQ / not an MPQ archive')
                h = read_at(f, self.size, o, 32)
                if h[:4] == b'MPQ\x1a':
                    break
                if h[:4] == b'MPQ\x1b':
                    skip = struct.unpack_from('<I', h, 8)[0]
                    if not skip:
                        raise ValueError('en-tete MPQ / MPQ header')
                    o += skip
                else:
                    o += 512
            self.base = o
            head, _, ver, shift, hp, bp, hn, bn = struct.unpack_from('<2I2H4I', h, 4)
            self.sector = 512 << shift
            if ver >= 1 and head >= 44:
                _, hh, bh = struct.unpack('<Q2H', read_at(f, self.size, o + 32, 12))
                hp, bp = hp + (hh << 32), bp + (bh << 32)
            ht = decrypt(read_at(f, self.size, o + hp, hn * 16), name_hash('(hash table)', 3))
            self.blocks = array('L' if array('L').itemsize == 4 else 'I',
                                decrypt(read_at(f, self.size, o + bp, bn * 16), name_hash('(block table)', 3)))
        for i in range(0, hn * 4, 4):
            b = ht[i + 3]
            if b < bn:
                flags = self.blocks[b * 4 + 3]
                if flags & 0x80000000 and not flags & 0x02000000:
                    self.names.setdefault(ht[i] << 32 | ht[i + 1], b)
        for x in ('(attributes)', '(signature)'):
            self.names.pop(key(x), None)

    def content(self, k):
        """-> (bytes as stored, bytes of the file or None when we cannot unpack them)"""
        pos, stored, size, flags = self.blocks[self.names[k] * 4:self.names[k] * 4 + 4]
        with open(self.path, 'rb') as f:
            raw = read_at(f, self.size, self.base + pos, stored)
        if flags & 0x10100:
            return raw, None
        if not flags & 0x200:
            return raw, raw[:size].ljust(size, b'\0')
        single = flags & 0x01000000
        step, out = size if single else self.sector, []
        for i in range((size + step - 1) // step if step else 0):
            a, z = (0, stored) if single else struct.unpack_from('<2i', raw, i * 4)
            want = min(step, size - i * step)
            if z - a >= want:
                out.append(raw[a:a + want])
                continue
            if raw[a] != 2:
                return raw, None
            part = zlib.decompressobj(-15).decompress(raw[a + 3:z], want)
            if len(part) < want:
                return raw, None
            out.append(part)
        return raw, b''.join(out)

    def prints(self, k):
        try:
            return [hashlib.md5(b).hexdigest().upper()[:16] for b in self.content(k) if b is not None]
        except (ValueError, IndexError, OSError, struct.error, zlib.error):
            return ['illisible']

    def listfile(self):
        k = key('(listfile)')
        try:
            b = self.content(k)[1] if k in self.names else None
        except (ValueError, IndexError, OSError, struct.error, zlib.error):
            b = None
        return [n for n in re.split('[\r\n;]', b.decode('latin-1')) if n] if b else []


# --- programs ------------------------------------------------------------------------------------------------------
class Exe:
    def __init__(self, name):
        self.there = self.b64 = self.valid = self.ghrace = False
        self.version, self.sig, self.sha, self.data = '', 'inconnu', '', b''
        p = find(game, name)
        if not p or not os.path.isfile(p):
            return
        self.there = True
        with open(p, 'rb') as f:
            d = self.data = f.read()
        self.sha = hashlib.sha256(d).hexdigest()
        if len(d) < 1024 or d[:2] != b'MZ':
            return
        pe = struct.unpack_from('<I', d, 0x3C)[0]
        if pe > len(d) - 512 or d[pe:pe + 4] != b'PE\0\0':
            return
        self.valid, self.pe = True, pe
        machine, n = struct.unpack_from('<2H', d, pe + 4)
        self.b64 = machine == 0x8664
        sh = pe + 24 + struct.unpack_from('<H', d, pe + 20)[0]
        self.end = sh + 40 * n
        self.version = '0.0.0.0'
        for i in range(n):
            s = sh + 40 * i
            name8 = d[s:s + 8].rstrip(b'\0')
            if name8 == b'.ghrace':
                self.ghrace = True
            elif name8 == b'.rsrc':
                size, start = struct.unpack_from('<2I', d, s + 16)
                v = d.find(b'\xbd\x04\xef\xfe\x00\x00\x01\x00', start, start + size)
                if v >= 0:
                    ms, ls = struct.unpack_from('<2I', d, v + 8)
                    self.version = '%d.%d.%d.%d' % (ms >> 16, ms & 0xFFFF, ls >> 16, ls & 0xFFFF)
        if len(d) > 0x415C00:
            cur = [d[o:o + len(a) // 2].hex().upper() for o, a, b in SIG]
            if cur == [a for o, a, b in SIG]:
                self.sig = 'active'
            elif cur == [b for o, a, b in SIG]:
                self.sig = 'enlevee'


def same_origin(w, t):
    """put the bytes of Wow.exe back at every place the patcher changes: the rest must be the same"""
    if len(w.data) != len(t.data):
        return False
    c = bytearray(t.data)
    zones = [(w.pe + 6, 2), (w.pe + 80, 4), (w.end, 40), (0x4E1C33 - 0x400C00, 5), (0x4E1E98 - 0x400C00, 7)]
    zones += [(a - 0x400C00, 4) for a in REFS] + [(o, len(a) // 2) for o, a, b in SIG]
    for o, n in zones:
        c[o:o + n] = w.data[o:o + n]
    return c == w.data


def check_programs():
    again = ('mets TurtlePatcher.py a cote de Wow.exe et lance : python3 TurtlePatcher.py',
             'put TurtlePatcher.py next to Wow.exe and run: python3 TurtlePatcher.py')
    w, t, good = Exe('Wow.exe'), Exe('WowTurtle.exe'), False
    if not w.there:
        point(2, "Wow.exe n'est pas dans le dossier du jeu.", 'Wow.exe is not in the game folder.',
              'remets le Wow.exe 3.3.5a (12340) 32 bits sous ce nom.',
              'put the 32-bit 3.3.5a (12340) Wow.exe back under this name.')
    elif not w.valid or w.version == '0.0.0.0':
        point(2, 'Wow.exe est abime.', 'Wow.exe is damaged.', 'remets un Wow.exe 3.3.5a (12340) 32 bits.',
              'put back a 32-bit 3.3.5a (12340) Wow.exe.')
    elif w.b64:
        point(2, 'Wow.exe est en 64 bits : WowTurtle.exe ne peut pas etre fait avec.',
              'Wow.exe is 64-bit: WowTurtle.exe cannot be made from it.',
              'utilise un Wow.exe 3.3.5a (12340) 32 bits (client HD ChromieCraft conseille).',
              'use a 32-bit 3.3.5a (12340) Wow.exe (ChromieCraft HD client advised).')
    elif w.version != '3.3.5.12340':
        point(2, 'Wow.exe est de la version %s, il faut 3.3.5.12340.' % w.version,
              'Wow.exe is version %s, 3.3.5.12340 is needed.' % w.version,
              'prends un client 3.3.5a (12340).', 'get a 3.3.5a (12340) client.')
    elif w.ghrace:
        point(1, 'Wow.exe est deja un WowTurtle.exe renomme.', 'Wow.exe is already a renamed WowTurtle.exe.',
              "remets le Wow.exe d'origine sous ce nom.", 'put the original Wow.exe back under this name.')
    elif w.sha == EXE_HD:
        good = True
        point(0, "Wow.exe : 3.3.5a (12340), 32 bits, le meme que dans notre client HD d'essai.",
              'Wow.exe: 3.3.5a (12340), 32-bit, the same as in our HD test client.')
    elif w.sig == 'active':
        good = True
        point(1, 'Wow.exe est un 12340 ordinaire : avec patch-r.mpq il dit "Your login interface files are corrupt".',
              'Wow.exe is an ordinary 12340: with patch-r.mpq it says "Your login interface files are corrupt".',
              "c'est normal. Lance toujours WowTurtle.exe, jamais Wow.exe.",
              'this is expected. Always start WowTurtle.exe, never Wow.exe.')
    elif w.sig == 'enlevee':
        good = True
        point(1, "Wow.exe est un 12340 modifie que nous n'avons jamais essaye. Il accepte patch-r.mpq.",
              'Wow.exe is a modified 12340 that we never tested. It accepts patch-r.mpq.',
              'essaie ; si le jeu plante, prends le Wow.exe du client HD ChromieCraft.',
              'try it; if the game crashes, use the Wow.exe of the ChromieCraft HD client.')
    else:
        point(2, 'Wow.exe a ete modifie par un autre outil : WowTurtle.exe ne peut pas etre fait avec.',
              'Wow.exe was changed by another tool: WowTurtle.exe cannot be made from it.',
              "remets un Wow.exe 12340 d'origine ou celui du client HD ChromieCraft.",
              'put back an original 12340 Wow.exe or the one of the ChromieCraft HD client.')

    if not t.there:
        if w.sig == 'enlevee':
            point(1, 'WowTurtle.exe est absent : creer un Haut-elfe fera planter le jeu.',
                  'WowTurtle.exe is missing: creating a High Elf will crash the game.', *again)
        else:
            point(2, 'WowTurtle.exe est absent : ton Wow.exe ne peut pas ouvrir le jeu avec patch-r.mpq.',
                  'WowTurtle.exe is missing: your Wow.exe cannot open the game with patch-r.mpq.', *again)
    elif not t.valid or not t.ghrace:
        point(2, "WowTurtle.exe est abime, ou n'a pas ete fait par notre patcher.",
              'WowTurtle.exe is damaged, or was not made by our patcher.', *again)
    elif t.sig != 'enlevee':
        point(2, 'WowTurtle.exe vient de l\'ancien patcher : il dira "Your login interface files are corrupt".',
              'WowTurtle.exe was made by the old patcher: it will say "Your login interface files are corrupt".',
              'refais-le avec le patcher de ce zip : ' + again[0], 'make it again with the patcher of this zip: ' + again[1])
    elif good and same_origin(w, t):
        point(0, 'WowTurtle.exe est a jour et vient de ce Wow.exe.',
              'WowTurtle.exe is up to date and was made from this Wow.exe.')
    else:
        point(1, 'WowTurtle.exe est a jour mais ne vient pas du Wow.exe de ce dossier.',
              'WowTurtle.exe is up to date but was not made from the Wow.exe of this folder.',
              'si le jeu a un probleme, refais-le : ' + again[0], 'if the game has a problem, make it again: ' + again[1])
    return w, t


# --- archives ------------------------------------------------------------------------------------------------------
class Archive:
    def __init__(self, path, rel, rank, ours):
        self.path, self.rel, self.rank, self.ours = path, rel, rank, ours
        self.size, self.mpq = os.path.getsize(path), None
        try:
            self.mpq = Mpq(path)
        except (ValueError, OSError, struct.error):
            pass


def rank_of(name, in_loc, loc):
    """load order tested in the game: Data/patch-<x> > Data/enUS/patch-enUS-<x> > patch-enUS > patch > the others;
    digits before letters, last wins"""
    n, l = os.path.splitext(name)[0].lower(), loc.lower()
    if in_loc:
        m = re.match('patch-%s-([0-9a-z])$' % l, n)
        if m:
            return 30000 + ord(m.group(1))
        if n == 'patch-' + l:
            return 20000
        return 2 if n in [x + l for x in ('locale-', 'base-', 'expansion-locale-', 'lichking-locale-')] else -1
    m = re.match('patch-([0-9a-z])$', n)
    if m:
        return 40000 + ord(m.group(1))
    if n == 'patch':
        return 10000
    return 1 if n in ('common', 'common-2', 'expansion', 'lichking') else -1


def check_language(data):
    found = [n for n in listing(data) if re.match('[a-z]{4}$', n, re.I) and find(os.path.join(data, n), 'locale-%s.mpq' % n)]
    if not found:
        point(2, 'Aucun dossier de langue complet dans Data (enUS attendu, avec locale-enUS.mpq).',
              'No complete language folder in Data (enUS expected, with locale-enUS.mpq).',
              'reinstalle le client.', 'reinstall the client.')
        return 'enUS'
    english = [n for n in found if n.lower() == 'enus']
    if len(english) < len(found):
        x = ', '.join(found)
        point(1, 'Langue du client : %s. Nos patchs sont faits et essayes en anglais (enUS) seulement.' % x,
              'Client language: %s. Our patches are made and tested in English (enUS) only.' % x,
              'des noms peuvent manquer ou etre en anglais ; un client enUS est conseille.',
              'names can be missing or in English; an enUS client is advised.')
    else:
        point(0, 'Langue du client : enUS.', 'Client language: enUS.')
    return (english or found)[0]


def check_archives(data, loc):
    sub = os.path.join(data, loc)
    missing = ['Data%s%s.mpq' % (os.sep, n) for n in ('common', 'common-2', 'expansion', 'lichking', 'patch', 'patch-2', 'patch-3')
               if not find(data, n + '.mpq')]
    missing += [os.sep.join(('Data', loc, n % loc + '.mpq')) for n in ('locale-%s', 'patch-%s', 'patch-%s-2', 'patch-%s-3',
                'expansion-locale-%s', 'lichking-locale-%s') if not find(sub, n % loc + '.mpq')]
    if missing:
        x = ', '.join(missing)
        point(2, 'Le client est incomplet, il manque : %s.' % x, 'The client is incomplete, missing: %s.' % x,
              'reinstalle le client.', 'reinstall the client.')

    # only possible on Linux: patch-z.mpq AND Patch-Z.MPQ; the game sees one of the two, nobody knows which
    seen, twice = {}, []
    for folder, prefix in ((data, ''), (sub, loc + os.sep)):
        for n in listing(folder):
            if n.lower().endswith('.mpq'):
                k = (prefix + n).lower()
                if k in seen:
                    twice.append('%s / %s' % (seen[k], prefix + n))
                seen[k] = prefix + n
    if twice:
        x = ', '.join(twice)
        point(2, "Le meme fichier est la deux fois, avec d'autres majuscules : %s." % x,
              'The same file is there twice, with other capitals: %s.' % x,
              "garde seulement le bon ; sors l'autre du dossier du jeu.", 'keep only the right one; move the other out of the game folder.')

    arch, damaged, unknown = [], [], []
    for folder, in_loc in ((data, False), (sub, True)):
        for n in listing(folder):
            p = os.path.join(folder, n)
            r = rank_of(n, in_loc, loc) if n.lower().endswith('.mpq') and os.path.isfile(p) else -1
            if r < 0:
                continue
            rel = (loc + os.sep if in_loc else '') + n
            a = Archive(p, rel, r, not in_loc and bool(re.match(r'patch-[ryz]\.mpq$', n, re.I)))
            arch.append(a)
            if not a.ours:
                if not a.mpq:
                    damaged.append(rel)
                if ARCHIVES.get(rel.lower().replace('\\', '/')) != a.size:
                    unknown.append(rel)
    if damaged:
        x = ', '.join(damaged)
        point(2, 'Archive illisible (abimee ou coupee) : %s.' % x, 'Unreadable archive (damaged or cut): %s.' % x,
              "remets une bonne copie de ce fichier, ou enleve-le si c'est un ajout.",
              'put back a good copy of this file, or remove it if it is an extra.')
    return arch, unknown


def check_patches(arch, hd):
    good, kind = 0, None
    for l in 'ryz':
        f = 'patch-%s.mpq' % l
        a = next((a for a in arch if a.ours and a.rel.lower() == f), None)
        if not a:
            point(2, f + ' est absent de Data.', f + ' is not in Data.',
                  'copie les 3 patchs du meme zip dans Data.', 'copy the 3 patches of the same zip into Data.')
            continue
        s = sha256(a.path) if any(p[1] == a.size for p in PATCHES) else None
        q = next((p for p in PATCHES if p[2] == s), None)
        if not q:
            point(2, "%s (%d octets) n'est pas un de nos patchs : copie coupee ou abimee, version inconnue, ou patch d'un autre mod."
                  % (f, a.size), "%s (%d bytes) is not one of our patches: cut or damaged copy, unknown version, or another mod's patch."
                  % (f, a.size), "recopie les 3 patchs du meme zip dans Data. Si c'etait le patch d'un autre mod, garde-le ailleurs.",
                  "copy the 3 patches of the same zip into Data again. If it was another mod's patch, keep it elsewhere.")
        elif q[0] != f:
            point(2, '%s est en fait notre %s, renomme.' % (f, q[0]), '%s is in fact our %s, renamed.' % (f, q[0]),
                  'recopie les 3 patchs sans changer leur nom.', 'copy the 3 patches again without renaming them.')
        else:
            if l == 'z':
                kind = q[4]
            if 'actuelle' in q[3]:
                good += 1
                point(0, f + ' : bonne version.', f + ': right version.')
            else:
                point(2, "%s est d'une ancienne version (%s)." % (f, q[3]), '%s is from an old version (%s).' % (f, q[3]),
                      'remplace les 3 patchs ensemble par ceux de ce zip, puis supprime le dossier Cache.',
                      'replace the 3 patches together with those of this zip, then delete the Cache folder.')
    if good in (1, 2):
        point(2, 'Les 3 patchs ne sont pas du meme zip : le jeu peut planter.',
              'The 3 patches are not from the same zip: the game can crash.', 'recopie les 3 ensemble.', 'copy the 3 together again.')
    if kind == 'normal' and hd:
        point(2, 'Ton client a patch-x.mpq (ciels HD), mais patch-z.mpq est le modele normal.',
              'Your client has patch-x.mpq (HD skies), but patch-z.mpq is the normal one.',
              'prends le patch-z.mpq du dossier OPTION-CLIENT-HD.', 'take the patch-z.mpq of the OPTION-CLIENT-HD folder.')
    elif kind == 'hd' and not hd:
        point(2, "patch-z.mpq est le modele HD, mais ton client n'a pas patch-x.mpq.",
              'patch-z.mpq is the HD one, but your client has no patch-x.mpq.',
              'prends le patch-z.mpq normal (dossier client du zip).', 'take the normal patch-z.mpq (client folder of the zip).')
    elif kind:
        point(0, 'patch-z.mpq : le bon modele pour ce client (%s).' % kind, 'patch-z.mpq: the right one for this client (%s).' % kind)


def check_lost(data):
    """our patches under another name or in another folder"""
    sizes, lost = {p[1] for p in PATCHES}, []
    for folder, dirs, files in os.walk(game):
        dirs.sort(key=str.upper)
        in_data = os.path.normcase(folder) == os.path.normcase(data)
        for n in sorted(files, key=str.upper):
            if '.mpq' not in n.lower() or (in_data and re.match(r'patch-[ryz]\.mpq$', n, re.I)):
                continue
            p = os.path.join(folder, n)
            named = re.match('patch[-_ ]?[ryz](?![a-z0-9])', n, re.I) and not (in_data and re.match(r'patch-[a-z0-9]\.mpq$', n, re.I))
            if named or (os.path.isfile(p) and os.path.getsize(p) in sizes):
                lost.append(os.path.relpath(p, game))
    if lost:
        x = ', '.join(lost[:6])
        point(2, 'Patch renomme ou dans le mauvais dossier : %s.' % x, 'Patch renamed or in the wrong folder: %s.' % x,
              'nos patchs vont directement dans Data, sous leur nom exact : patch-r.mpq, patch-y.mpq, patch-z.mpq. '
              'Range les autres copies hors du dossier du jeu.',
              'our patches go straight into Data, with their exact names: patch-r.mpq, patch-y.mpq, patch-z.mpq. '
              'Keep other copies outside the game folder.')


def check_conflicts(arch):
    """other patches that win over ours, and tables that ours hide"""
    ours = [a for a in arch if a.ours and a.mpq]
    others = sorted((a for a in arch if not a.ours and a.mpq), key=lambda a: -a.rank)
    if not ours:
        return
    top, names = {}, {}
    for a in ours:
        for k in a.mpq.names:
            top[k] = max(top.get(k, 0), a.rank)
        for n in a.mpq.listfile():
            names[key(n)] = n
    top.pop(key('(listfile)'), None)
    winners = 0
    for a in others:
        x = [k for k in a.mpq.names if top.get(k, a.rank) < a.rank] if a.rank >= 40000 + ord('r') else []
        if x:
            winners += 1
            ex = ', '.join(sorted((names[k] for k in x if k in names), key=str.lower)[:3])
            point(2, '%s se charge apres nos patchs et remplace %d de nos fichiers (%s).' % (a.rel, len(x), ex),
                  '%s loads after our patches and replaces %d of our files (%s).' % (a.rel, len(x), ex),
                  'sors %s du dossier Data (garde-le ailleurs), puis relance le jeu.' % a.rel,
                  'move %s out of the Data folder (keep it elsewhere), then start the game again.' % a.rel)
    if not winners:
        point(0, 'Aucun autre patch ne remplace nos fichiers.', 'No other patch replaces our files.')
    hidden = {}
    for k, n in names.items():
        l = n.lower()
        if k not in top or not (re.match(r'dbfilesclient\\.*\.dbc$', l) or l.endswith(('.wdt', '.trs'))):
            continue
        a = next((a for a in others if a.rank < top[k] and k in a.mpq.names), None)
        if a and not TABLES.intersection(a.mpq.prints(k)):
            hidden.setdefault(a.rel, []).append(l.split('\\')[-1])
    for rel in sorted(hidden, key=str.lower):
        x = '%s (%d)' % (', '.join(hidden[rel][:8]), len(hidden[rel]))
        point(1, '%s change des tables du jeu que nos patchs cachent : %s.' % (rel, x),
              '%s changes game tables that our patches hide: %s.' % (rel, x),
              'les ajouts de %s peuvent ne plus marcher avec les notres : il faudrait les fusionner.' % rel,
              'the additions of %s may stop working together with ours: they would have to be merged.' % rel)
    if not hidden:
        point(0, "Aucune table d'un autre patch n'est cachee par les notres.", 'No table of another patch is hidden by ours.')


def check_known(arch, unknown):
    if unknown:
        x = '%s (%d)' % (', '.join(unknown[:12]), len(unknown))
        point(1, "Archives que nous n'avons jamais essayees : %s." % x, 'Archives that we never tested: %s.' % x,
              "ton client est different du notre. S'il y a un probleme, essaie sans les patchs ajoutes, ou avec le client HD ChromieCraft.",
              'your client differs from ours. If there is a problem, try without the added patches, or with the ChromieCraft HD client.')
    goblin = key('Character\\Goblin\\Hair00_00.blp')
    if arch and not any(a.mpq and goblin in a.mpq.names for a in arch):
        point(1, "Ce client n'a pas les personnages HD : le jeu s'ouvre, mais les Goblins joueurs ont une mauvaise peau, "
              "et des cheveux ou barbes d'autres races peuvent manquer.",
              'This client has no HD characters: the game opens, but player Goblins have a wrong skin, '
              'and some hair or beards of other races can be missing.',
              'le client 3.3.5a HD de ChromieCraft est conseille.', 'the ChromieCraft 3.3.5a HD client is advised.')


def check_cache(arch):
    cache = find(game, 'Cache')
    if not cache:
        point(0, 'Pas de vieux dossier Cache.', 'No old Cache folder.')
        return
    times = [os.path.getmtime(os.path.join(r, n)) for r, _, files in os.walk(cache) for n in files
             if os.path.isfile(os.path.join(r, n))]
    # the day the patch was put there: creation time, or the nearest thing Linux keeps
    put = [getattr(s, 'st_birthtime', s.st_ctime) for s in (os.stat(a.path) for a in arch if a.ours and a.mpq)]
    if times and put and min(times) < max(put):
        point(1, "Le dossier Cache date d'avant les patchs : le jeu peut montrer d'anciens noms ou objets.",
              'The Cache folder is older than the patches: the game can show old names or items.',
              'ferme le jeu et supprime le dossier Cache (le jeu le refait).',
              'close the game and delete the Cache folder (the game makes it again).')
    else:
        point(0, 'Dossier Cache : rien a faire.', 'Cache folder: nothing to do.')


# --- main ----------------------------------------------------------------------------------------------------------
def choose_game(given):
    if given:
        given = os.path.abspath(os.path.expanduser(given))
        tries = [given, os.path.dirname(given)]
    else:
        tries = [HERE]
        for _ in range(3):
            tries.append(os.path.dirname(tries[-1]))
    for p in tries:
        if is_game(p):
            return p
    if not given and sys.stdin.isatty():
        x = input('Dossier du jeu (celui de Wow.exe) / Game folder (the one with Wow.exe) : ').strip().strip('"\'')
        if x:
            return choose_game(x)
    return None


def main():
    global game
    if '-h' in sys.argv[1:] or '--help' in sys.argv[1:]:
        print(__doc__.strip())
        return 0
    show('=== mod-turtle-content : verification du client / client check ===', '36')
    print("Lecture seule : rien n'est change dans ton jeu. / Read-only: nothing is changed in your game.\n")
    game = choose_game(sys.argv[1] if len(sys.argv) > 1 else '')
    if not game:
        show('PROBLEME : dossier du jeu introuvable (il contient Wow.exe et le dossier Data).', '31')
        show('PROBLEM: game folder not found (it contains Wow.exe and the Data folder).', '31')
        return 3
    data = find(game, 'Data')
    w, t = check_programs()
    loc = check_language(data)
    print('Lecture des archives, patiente un peu... / Reading the archives, please wait...\n')
    arch, unknown = check_archives(data, loc)
    hd = bool(find(data, 'patch-x.mpq'))
    check_patches(arch, hd)
    check_lost(data)
    check_conflicts(arch)
    check_known(arch, unknown)
    check_cache(arch)

    verdict = 'RESULTAT : %s / RESULT: %s' % NAMES[worst]
    show('=== %s ===' % verdict, COLORS[worst])
    print((('Rien de mauvais trouve. Cela ne prouve pas que tout marche : si le jeu a un probleme, envoie le rapport.\n'
            'Nothing wrong found. This does not prove that everything works: if the game has a problem, send the report.\n'),
           ('Il y a des points a regarder (en jaune). Le jeu peut quand meme marcher.\n'
            'There are points to look at (in yellow). The game may still work.\n'),
           ('Il y a au moins un probleme a corriger (en rouge).\nThere is at least one problem to fix (in red).\n'))[worst])
    report = ['mod-turtle-content - CHECK_CLIENT', 'verificateur / checker : %s (Python, %s)' % (VERSION, sys.platform), verdict, '']
    report += lines + ['--- details', 'Wow.exe        : %s sig=%s sha256=%s' % (w.version, w.sig, w.sha),
                       'WowTurtle.exe  : %s sig=%s ghrace=%s sha256=%s' % (t.version, t.sig, t.ghrace, t.sha),
                       'patch-x (HD)   : %s' % hd, 'archives :']
    report += ['  %s %d' % (a.rel, a.size) for a in sorted(arch, key=lambda a: a.rank)]
    for folder in (HERE, tempfile.gettempdir()):
        p = os.path.join(folder, 'CHECK_CLIENT_REPORT.txt')
        try:
            with open(p, 'w', encoding='utf-8', errors='replace') as f:
                f.write('\n'.join(hide(x) for x in report) + '\n')
            print('Rapport a envoyer si on te le demande / Report to send if asked: %s' % p)
            break
        except OSError:
            pass
    else:
        print("Le rapport n'a pas pu etre ecrit / The report could not be written.")
    return worst


if __name__ == '__main__':
    try:
        sys.exit(main())
    except (KeyboardInterrupt, EOFError):
        sys.exit(3)
    except Exception as e:
        show('ERREUR du verificateur / checker ERROR : %s (ligne / line %d)' % (e, sys.exc_info()[2].tb_lineno), '31')
        sys.exit(3)
