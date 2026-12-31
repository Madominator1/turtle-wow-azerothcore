# mod-turtle-content (français)

Contenu Turtle WoW pour AzerothCore 3.3.5a : **nouvelles zones, PNJ, quêtes, objets, butin, donjons et deux nouvelles races jouables, le Goblin (Horde) et le Haut-elfe (Alliance)**, dans un seul module complet (SQL et C++ du serveur, patchs client, cartes, outils, docs).

**Testé avec :** le client WoW 3.3.5a **HD 32 bits venant de ChromieCraft** (recommandé pour les meilleurs résultats). Un autre client 3.3.5a peut marcher, avec des différences possibles. Serveur : AzerothCore `b4bbae96` avec mod-playerbots, `Expansion = 1`, MySQL en **mode strict** (tous les SQL testés deux fois en mode strict).

**Installation simple, une page : INSTALLATION.txt.** Le reste de ce fichier, ce sont les détails.

## Nouveau dans la version 2

| Raid ou donjon | Pour qui | Entrée | Boss |
|---|---|---|---|
| **Tower of Karazhan** (carte 814) | groupe de raid, 40 joueurs au plus, niveaux 60 à 67 | Deadwind Pass, le petit pont de la porte de service de Karazhan : marche jusqu'à la grille | Keeper Gnarlmoon, Ley-Watcher Incantagos, Anomalus, Echo of Medivh, King (échecs), Sanv Tas'dal, Rupturan the Broken, Kruul, Mephistroth |
| **Lower Karazhan Halls** (carte 832) | groupe de raid, 10 joueurs au plus, niveaux 60 à 67 | Deadwind Pass, la porte principale de Karazhan : marche jusqu'à la herse | Brood Queen Araxxna, Lord Blackwald II, Clawlord Howlfang, Grizikil, Moroes |
| **Black Morass** version Turtle (carte 833) | 5 joueurs au plus, niveaux 58 à 65 | Tanaris, Grottes du temps : la porte habituelle de la Black Morass | Chronar, Epidamu, Drifting Avatar of Sand, Time-Lord Epochronos, Mossheart, Rotmaw, Antnormi |

- Karazhan et la Black Morass de 3.3.5 ne changent pas : à partir du niveau 68 (Karazhan) ou 66 (Black Morass), les mêmes portes y mènent.
- **Tower of Karazhan et Lower Karazhan Halls demandent un groupe de raid.** Seul, ou en groupe normal, le jeu répond « You must be in a raid group to enter this instance. ». La grille reste fermée, comme chez Turtle : l'entrée est juste devant.
- **La Tour demande sa clé** (Upper Karazhan Tower Key), comme chez Turtle : les quêtes « The Key to Karazhan » commencent avec Lord Ebonlocke, à Darkshire. `TurtleContent.KarazhanTowerKey = 0` enlève cette règle. Les Lower Halls n'ont pas besoin de clé. Les deux raids ont un verrou de 5 jours.
- L'orbe rouge à côté de l'échiquier mène à la Rock of Desolation. Il s'ouvre pour tout le raid avec le Scepter of Medivh, ou quand le Roi est mort. Lord Blackwald II arrive quand le Dark Rider Champion est mort. Moroes est amical : parle-lui quand les 4 autres boss sont morts.
- Les boss ont les sorts, les minuteries, les dégâts et les immunités de Turtle (C++ dans `src\bosses`). Quêtes, butin, voix et musiques compris.
- **Tu avais la version 1 :** recompile, relance `INSTALLER-CARTES.bat`, donne les nouveaux patchs à chaque joueur. La base se met à jour toute seule (seulement des fichiers en plus).

### Corrigé le 27 décembre 2026

- Scarlet Monastery, cimetière : les deux escaliers vers l'étage du bas sont ouverts. Un sol plat invisible les coupait au milieu.
- Gilneas City (28 portes) et Tower of Karazhan (3 portes) : les portes sont bien dans leur entrée, comme chez Turtle. Elles avaient l'air d'une moitié de porte. Chez Turtle, ces portes sont du décor : elles ne s'ouvrent pas.
- 576 créatures ont la vraie taille de Turtle. Les Arcane Guardian d'Alah'Thalas étaient presque 5 fois trop grands ; quelques autres étaient trop petites. Leur portée au corps à corps suit. Les créatures de 3.3.5 ne changent pas.
- Felstrider Retreat : de l'herbe et des fleurs au lieu des algues. Huit autres groupes de petites plantes au sol avaient la même erreur, et 15 de plus avaient des plantes de remplacement ou rien : ils ont tous les plantes de Turtle.
- Musique : environ 200 endroits jouent la musique et l'ambiance de Turtle. Beaucoup de zones de Turtle étaient muettes, ou jouaient la musique d'un endroit de 3.3.5 qui a le même numéro (les vieilles notes du README qui disent « zone music left out » ne sont plus vraies). C'est pour ça que `patch-y.mpq` est beaucoup plus gros.
- Minicarte : Ursan Heights et environ 200 autres tuiles, et 15 bâtiments ou donjons, montrent le même dessin que Turtle. Dans l'armurerie du Scarlet Monastery, certaines salles restent noires ou rayées : chez Turtle aussi, leurs dessins manquent ou viennent d'autres salles.
- Entrées de donjon et passages entre zones : une table du client (AreaTrigger) était dans le mauvais ordre dans les premières constructions de la version 2 ; marcher dans certaines entrées ne faisait rien. C'est réparé ; remplacez patch-y.mpq.
- Butin : six boss de donjon, dont l'Armory Quartermaster Daghelm, donnent leurs objets de Turtle. Ils ne donnaient rien d'utile. Les mauvais objets sont partis aussi : quelques boss et quêtes donnaient un objet de niveau 80 de 3.3.5 qui a le même numéro que celui de Turtle, et 14 quêtes d'échange redonnaient la même pièce.
- 237 objets ont retrouvé leurs bonus de Turtle (critique, toucher, esquive, parade, blocage, hâte, pénétration d'armure), écrits en cotes de 3.3.5 qui valent la même chose au niveau 60.
- Deux petits compagnons se trouvent de nouveau : Skitterweb Hatchling et Araxxna's Hatchling.
- Maîtres de vol : Slickwick Oil Rig, Ironforge Airfields et Gnomeregan Reclamation ont leurs trajets. Comme dans le jeu d'origine, un point de vol n'apparaît qu'après y être allé. **Pour Tel'Abim : parle une fois à son maître de vol, Tezzin ; le vol depuis Gadgetzan apparaît ensuite.**
- Le bateau d'Auberdine vers Alah'Thalas s'arrête maintenant l'avant contre le quai ouest : on monte et on descend en marchant, sans sauter. Il touche encore un peu le quai en arrivant et en partant, comme les bateaux d'origine de ce port (la place de Turtle est prise par le bateau de l'Exodar de 3.3.5).
- Hauts-elfes : leur propre décor à l'écran de choix du personnage. Les noms au hasard marchent pour les hauts-elfes et les gobelins (les noms de Turtle ; il n'y en a que six pour les gobelins).
- **Tu avais la version 2 du 25 ou du 26 décembre :** copie le nouveau dossier du module par-dessus l'ancien (nouveaux fichiers de base de données), donne les 3 nouveaux patchs à chaque joueur et relance `INSTALLER-CARTES.bat`. Pas besoin de recompiler.
- **Client :** celui qu'on conseille reste le client 3.3.5a HD 32 bits de ChromieCraft. Un client 3.3.5a ordinaire s'ouvre maintenant aussi, mais seulement avec `WowTurtle.exe` ; ce qui y reste mauvais est dans les limites connues.

### Nouveau dans la version 2q (31 décembre 2026)

Cette version remplace la 2p.

- **Corrigé : les hauts elfes n'avaient pas de talents.** Leur fenêtre de talents montrait seulement les glyphes, pour toutes les classes. Tous les arbres sont là maintenant. Les autres races n'étaient pas touchées. Les points déjà enregistrés n'ont jamais été perdus.
- **Mise à jour depuis la 2p :** donne le nouveau `patch-y.mpq` à chaque joueur. Le serveur ne change pas.

### Nouveau dans la version 2p (30 décembre 2026)

Cette version remplace la 2o.

- **Tout s'allume et s'éteint dans les fichiers de réglages, jamais dans la base de données.** `mod_turtle_content.conf` a une ligne par donjon, raid et région : 1 = allumé, 0 = éteint. Chaque nouveau donjon ou raid a aussi la vie et les dégâts de ses monstres. Le mode d'emploi est en haut du fichier.
- **La boutique de Turtle WoW**, dans son propre dossier, `mod-turtle-shop` : 190 articles, payés avec de l'or, de la réputation ou des quêtes. Aucun argent réel. Le propriétaire du serveur écrit les prix dans `mod_turtle_shop.conf` ; avant ça, personne ne peut acheter. Les joueurs ont besoin du petit addon de ce dossier.
- **Dragonmaw Retreat :** la porte de la sortie arrière s'ouvre à la mort de Zuluhed the Whacked, comme chez Turtle. Elle restait fermée. Les portes fermées des autres nouveaux donjons ont été comparées aux scripts de Turtle : elles étaient déjà bonnes.
- **Corrigé :** une page du livre de jardinage montrait les lettres \n au lieu de changer de ligne.
- **Corrigé :** le Libram of the Resolute fonctionne de nouveau. Les métiers avaient enlevé son sort.
- **Limite :** une créature du jeu d'origine que Turtle a enlevée ne revient pas quand sa région est éteinte.
- **Mise à jour :** copie les 3 dossiers, relance CMake, recompile et donne les nouveaux patchs à chaque joueur. Les fichiers de cartes sont les mêmes que dans la 2n.

### Nouveau dans la version 2o (30 décembre 2026)

Cette version remplace la 2n. Des robots ont pris les quêtes Turtle au vrai donneur et les ont rendues au vrai receveur. Environ 1 500 objectifs ont aussi été faits pour vrai : monstres, butin, objets et scènes.

- **Objets de quête impossibles à avoir :** ils tombent, se vendent ou se trouvent maintenant là où Turtle les met. Cela touche les objets qui commencent une quête, des plans, des librams, les livres de portail, la tête de Kolkanis et d'autres.
- **Morceaux impossibles à assembler :** des morceaux d'idoles et de bijoux demandaient deux fois la même pièce. Ils s'assemblent, et leurs quêtes (41282, 41333 à 41337, 41345) peuvent être finies.
- **Butin trop fort :** les objets de niveau 70 à 80 ne tombent plus sur des boss de niveau 60. 51 boss donnent un objet par série, comme chez Turtle.
- **Suites de quêtes et races :** les suites coupées sont rouvertes, et les quêtes sont offertes aux races que Turtle a choisies.
- **Scènes :** Insom'ni et le garde Maverick retournent à leur poste. Les scènes de Ralathius, Baxxil, Razjal, Gartside, Tazzo et Karfang ne s'arrêtent plus en chemin.
- **Personnages et objets :** les personnages en double sont partis, des personnages, gardes et pièces manquants sont revenus, et le jukebox et les radios jouent.
- **Métiers :** Pietro Paraveno vend ses patrons, et les sacs ont la bonne catégorie.
- **Limite connue :** 40 ensembles d'armure de Turtle (641 à 680) n'ont pas encore leur bonus d'ensemble.
- **Mise à jour :** copie les deux dossiers, relance CMake, recompile et donne les nouveaux patchs à chaque joueur. Les fichiers de cartes sont les mêmes que dans la 2n.

### Nouveau dans la version 2n (30 décembre 2026)

La version 2l a été regardée dans le vrai jeu. Celle-ci corrige ce qui a été trouvé. Elle remplace la 2l et la 2m.

- **Jeu qui gèle, réparé :** la boîte aux lettres thalassienne (12 dans le monde, dont une près du départ des hauts-elfes) pouvait geler le jeu pour de bon. La table des animations de son modèle n'avait pas de case vide et le jeu y cherchait sans fin. 871 modèles avaient cette table ; tous sont réparés.
- **Bael Modan (les Tarides) :** la salle sous la montagne est revenue et son entrée est ouverte. Ses 30 golems et les caisses étaient dans le vide, et trois quêtes étaient impossibles.
- **Cubes à damier :** 42 casques qui n'avaient pas de modèle pour certaines races en ont un.
- **Écran des personnages hauts-elfes :** le divan, les livres, l'étagère et le sol bleu ont retrouvé leurs couleurs.
- **136 personnages, herbes ou filons sous la terre ou dans les airs** sont posés au sol : le camp des Conquistadores à Tanaris, des équipages, des camps et d'autres.
- **Les maîtres des métiers** proposent leurs leçons et leurs articles, plus la remise à zéro des talents.
- **Ostarius et Timbermaw Hold :** un portail ou un appareil fermé disparaît vraiment. Certains restaient jusqu'à la fin de leur temps, même après le combat.
- **Vu dans le jeu :** les fenêtres des métiers et leurs maîtres, les arbres, la tente, le bateau de pêche, le bac et toutes les étapes des cinq plantes, le zeppelin aux deux quais, tout le combat d'Ostarius, le combat de Kronn à Timbermaw Hold avec ses portails du rêve, la salle de Bael Modan. Les quêtes du début à la fin et les 323 recettes ont été vérifiées par des robots.
- **Tu avais la 2m :** seuls `patch-y.mpq`, le vérificateur du client et les guides sont nouveaux. Rien ne change sur le serveur.
- **Tu avais une version plus ancienne, même la 2l :** copie les deux dossiers, relance CMake, recompile, réinstalle les fichiers de cartes (INSTALLER-CARTES ou install_maps.py) et donne les nouveaux patchs à chaque joueur.

### Nouveau dans la version 2l (30 décembre 2026)

**Le zip a maintenant un deuxième dossier, `mod-turtle-professions` : les métiers de Turtle, au choix.** Copie-le aussi dans `modules`, à côté de celui-ci.

- **Joaillerie :** les maîtres, plans et recettes de Turtle, avec la gemmologie et l'orfèvrerie. La joaillerie de 3.3.5 reste aussi.
- **Survie :** maîtres, environ 1 000 arbres à couper en même temps (3 000 endroits), tentes, bateaux et pièges de pêche.
- **Jardinage :** jardiniers, graines, bacs en bois et cinq plantes, chou compris.
- **Chacun a son propre bouton oui/non.** Ouvre `mod_turtle_professions.conf`, écris 1 (oui) ou 0 (non), tape `.reload config`. Pas besoin de redémarrer. Tu n'en veux aucun ? Ne copie pas ce dossier.

**Dans le monde (ce module-ci) :**

- 65 quêtes qui manquaient : la suite Swift as a Swifthoof du druide, les Mysterious Cow Scroll, The Way of Spiritwalking, Gates of Uldum, le Pricolich, Scythe of the Goddess et d'autres, avec leurs personnages, objets et récompenses.
- **Ostarius, le gardien d'Uldum** (Tanaris), peut être appelé et combattu. Il faut un groupe de raid, et il revient après 7 jours, comme chez Turtle.
- Le zeppelin entre Orgrimmar et Kargath.
- Des montures à louer, des mannequins d'entraînement et un joueur de dés dans les villes.
- Les créatures et objets de Turtle reviennent après le même temps que chez Turtle. Les créatures de 3.3.5 ne changent pas. Plusieurs lanceurs de sorts ne lancent plus sans arrêt.
- High Speaker Jam'wahli et deux boss de Timbermaw donnent le butin qui manquait.
- **Comment ça a été vérifié :** par des robots sur un serveur d'essai : 64 des 65 quêtes du début à la fin, tout le combat d'Ostarius, les 323 recettes des métiers, les arbres, tentes, bateaux, pièges, le chou et les trois boutons. La 65e quête, « Training the Beast », demande un chasseur humain, que ce module n'a pas.
- **Tu avais une version plus ancienne :** copie les deux dossiers, relance CMake, recompile et donne les nouveaux patchs à chaque joueur. Réinstalle les fichiers de cartes : la 2n en a de nouveaux.

### Nouveau dans la version 2k (29 décembre 2026)

**Les 3 outils existent maintenant aussi en Python, pour Linux et macOS.** Sous Windows, rien ne change : les `.bat` sont toujours là et n'ont pas besoin de Python.

| Quoi | Windows | Linux, macOS |
|---|---|---|
| Faire `WowTurtle.exe` | `PATCHER_WowTurtle.bat` | `python3 TurtlePatcher.py /chemin/du/jeu` |
| Vérifier un client | `CHECK_CLIENT.bat` | `python3 CheckClient.py /chemin/du/jeu` |
| Installer les cartes du serveur | `INSTALLER-CARTES.bat` | `python3 install_maps.py /chemin/de/Data` |
| Enlever les cartes du serveur | `ANNULER-CARTES.bat` | `python3 install_maps.py --undo /chemin/de/Data` |

- Il faut Python 3.6 ou plus récent, et rien d'autre.
- Ils ont été comparés à ceux de Windows sur un PC Windows : même `WowTurtle.exe` à l'octet près, mêmes verdicts sur 24 clients bons ou abîmés, mêmes cartes installées et enlevées. Ils n'ont pas encore été lancés sur un vrai Linux ou macOS : dis-nous si quelque chose ne va pas.
- **Tu avais la version 2j :** rien d'autre n'est nouveau. Pas de recompilation, mêmes patchs, mêmes cartes, même base de données.

### Nouveau dans la version 2j (29 décembre 2026)

**Un nouveau donjon : Karazhan Crypt** (carte 800), 5 joueurs, niveau 60 (on peut entrer dès le niveau 55).

- **Entrée :** Deadwind Pass, dans la crypte sous Morgan's Plot. La grille demande la clé Karazhan Crypt Key.
- **La clé :** fais « The Mystery of Karazhan » avec Magus Ariden Dusktower (Alliance) ou « The Depths of Karazhan » avec Kor'gan (Horde). La quête VI donne la clé, la quête VII t'envoie dedans.
- **7 boss :** Archlich Enkhraz, Corpsemuncher, Commander Andreon, Marrowspike, Hivaxxis, Guard Captain Gort (il se promène), Alarus.
- **Alarus** vient seulement quand les six runes (Necrotic Rune) ont servi.
- 5 quêtes de plus, 68 objets, deux coffres, un familier (Midnight) et un nouveau sort de prêtre (Shadow Mend, avec 25 % de menace en moins, comme sur Turtle).

**Réparé dans tout le monde :** les créatures du monde d'origine utilisent maintenant des pouvoirs qu'elles ne pouvaient jamais payer (Sunder Armor des Spitefin Murloc, Backstab des Defias Smuggler et environ 250 autres), comme sur Turtle. Douze lanceurs de sorts de Turtle ne répètent plus un seul sort si vite que leurs autres sorts ne partaient jamais.

- **Tu avais n'importe quelle version d'avant :** copie le nouveau dossier du module par-dessus l'ancien, **relance CMake et recompile, relance `INSTALLER-CARTES.bat`** (le donjon a ses propres cartes du serveur), puis donne les 3 patchs à chaque joueur. La base se met à jour toute seule.
- Vu dans le vrai jeu : la grille avec et sans la clé, l'entrée, l'écran de chargement, les salles, les cartes, l'allure des boss et de plusieurs gardes.
- Essayé par des robots seulement : les sept combats, le butin, les runes, les portes, les 5 quêtes (finies par une commande, puis rendues), les objets spéciaux. Pas encore essayé : un groupe de vrais joueurs ; la difficulté sera peut-être à ajuster.
- Ce qui n'est pas exact : 24 plans de joaillerie sont laissés de côté (pas de joaillerie dans le module). La nouvelle recette de salade s'apprend, mais son chou ne pousse encore nulle part.
- Merci encore à **Thorsten42** (https://github.com/Thorsten42/vmangos, GPL-2.0) : le donjon suit ses recherches, réécrites pour AzerothCore.

### Nouveau dans la version 2h (29 décembre 2026)

**Un nouveau raid : Timbermaw Hold** (carte 819), 20 joueurs au plus, niveau 60.

- **Entrée :** Winterspring, dans Darkwhisper Gorge, tout au sud. Il faut un groupe de raid. Le verrou est de 7 jours.
- **10 boss :** Karrsh the Sentinel, Rotgrowl et Kodiak, Loktanag the Vile, Ormanos the Cracked, Chieftain Partath, Trioch the Devourer, Selenaxx Foulheart, Archdruid Kronn, Ursol, Peroth'arn.
- **Avant Ursol :** tue les gardiens des quatre braseros, puis éteins les feux avec l'essence. Le passage s'ouvre.
- **Peroth'arn** vient seulement quand Ursol est mort. Quand il lance ses poignards et que son bouclier est brisé, désarme-le : il devient vulnérable.
- 28 quêtes, 162 objets, avec leurs effets spéciaux.

- **Tu avais n'importe quelle version d'avant :** copie le nouveau dossier du module par-dessus l'ancien, **relance CMake et recompile, relance `INSTALLER-CARTES.bat`** (le raid a ses propres cartes du serveur), puis donne les 3 patchs à chaque joueur. La base se met à jour toute seule.
- Vu dans le vrai jeu : l'entrée, l'intérieur du raid, les dix boss à leur place, le début du combat contre Karrsh.
- Essayé par des robots seulement : les dix combats, les effets spéciaux de la plupart des objets, et les 28 quêtes (prises, finies avec les objets donnés par une commande, rendues). Pas encore essayé : un raid complet de vrais joueurs ; la difficulté sera peut-être à ajuster.
- Ce qui n'est pas exact : deux personnages de quête (High Speaker Jam'wahli, Leni) et trois objets de quête (Sand-buried Silver Blade, Altar of Depths, Vine of Aln) sont là où les textes des quêtes le disent, pas à la place exacte de Turtle. Certaines chances d'effets d'objets sont estimées.
- Deux objets (une cape et un casque de cuir) ont une texture introuvable partout ; ils peuvent avoir une drôle d'allure.
- Nos règles pour les bots dans ce raid n'ont pas pu être essayées.
- Merci encore à **Thorsten42** (https://github.com/Thorsten42/vmangos, GPL-2.0) : le raid suit ses recherches, réécrites pour AzerothCore.

### Nouveau dans la version 2g (29 décembre 2026)

**La Tower of Karazhan est complète.**

- **Mephistroth**, le dernier boss, manquait. Il est là avec tout son combat : les Nightmare Crawlers, Sleep Paralysis, les Hellfury Shards, la Rain of Outland à la moitié de sa vie, Shackles, Doom et Dread, Burning Hatred à la fin.
- **Rupturan** a son vrai combat : il se brise en trois Fragments et le Felheart. Les trois Fragments doivent mourir à quelques secondes d'écart, sinon il revient.
- **La Reine** arrive dans le combat d'échecs quand la première pièce tombe. Si tu as Dark Subservience, fais `/bow` ou `/kneel` à côté d'elle avant 8 secondes.
- Gnarlmoon, Incantagos, l'Echo of Medivh, le Roi, Sanv Tas'dal et Kruul : minuteries et pouvoirs manquants corrigés.
- Environ 300 créatures manquaient dans la Tour : elles sont en place, avec leurs groupes, leurs rondes et leur butin.
- Les passages : la clé à l'entrée, l'orbe et son sceptre, la Gate of Desolation après Kruul, et Pa'dal à l'entrée, qui envoie vers les boss déjà morts.
- 72 quêtes : la clé, le sceptre, les ensembles de classe de la Tour, la chasse à la Gemstone of Zhan. 164 objets et leurs ensembles.

**Dans le monde :** 4 maîtres d'écurie et 7 entraîneurs des zones de Turtle refont leur travail, et 47 marchands vendent 120 marchandises qui manquaient.

- **Tu avais n'importe quelle version d'avant :** copie le nouveau dossier du module par-dessus l'ancien, **relance CMake et recompile**, puis donne les 3 patchs à chaque joueur. La base se met à jour toute seule. Pas de nouvelles cartes du serveur depuis le 27 décembre.
- Essayé par des robots avec la base de cette version : les pouvoirs des boss changés ici, la clé, l'orbe, la porte, Pa'dal, les 72 quêtes (prises, finies, rendues), les écuries, les entraîneurs et les marchands. Pas encore essayé : un raid complet de vrais joueurs ; la difficulté sera peut-être à ajuster.
- Ce qui n'est pas exact : certaines valeurs sont estimées, marquées « estimated » dans le code. 18 des 38 nouveaux bonus d'ensemble marchent ; les autres n'ont pas encore d'équivalent. La dernière étape du sceptre passe par Naxxramas, de niveau 80 en 3.3.5 : c'est pour ça que l'orbe s'ouvre aussi après le Roi.
- Merci à **Thorsten42** (https://github.com/Thorsten42/vmangos, GPL-2.0) : ces combats, ces places et ces réparations suivent ses recherches, réécrites pour AzerothCore.

### Corrigé dans la version 2f (29 décembre 2026)

- Minicarte : des carrés montraient encore l'ancien dessin du 3.3.5, même si le sol était réparé (près de Powder Town dans les Serres-Rocheuses, par exemple). 317 images de minicarte sont corrigées. Les coupures droites dans la minicarte des deux continents passent de 1080 à 10 ; ces 10 ne peuvent pas être réparées sans dessiner quelque chose qui n'est pas au sol.
- Vu dans le jeu : la minicarte près de Powder Town. Les autres endroits ont été vérifiés dans les images.
- Essayé de nouveau par des robots avec la base de cette version : les 33 entrées et sorties du module, les orbes de translocation, « Teleport: Alah'Thalas » et « Portal: Alah'Thalas » (sorts lancés, portail utilisé), les deux escaliers du cimetière du Monastère écarlate, le butin des boss réparés, les deux compagnons.
- **Tu avais la version 2e ou une version 2 du 27 décembre ou après :** copie le nouveau dossier du module par-dessus l'ancien et donne les 3 patchs à chaque joueur. Pas besoin de recompiler ni de refaire les cartes.

### Corrigé dans la version 2e (29 décembre 2026)

- Le sol du monde entier : chaque bord entre deux morceaux de sol a été comparé à celui de Turtle, sur les deux continents. Toutes les coupures droites entre deux textures de sol que Turtle n'a pas sont réparées, au sec et sous l'eau : 4451 morceaux de sol dans 109 tuiles, 2d comprise. Toute la côte entre les Serres-Rocheuses et Desolace a maintenant le sol de Turtle.
- Herbe fluo : la version 2d avait remis une texture d'herbe que 3.3.5 affiche en couleur fluo, sur 374 morceaux de sol à Gilneas et sur la côte nord de Kalimdor. Elle est partie. N'utilise pas la version 2d.
- Au sud de Gillijim's Isle : la carte annonçait 17 tuiles de mer vides que seul le client HD possède. Un autre client pouvait planter là (`CMap::SafeOpen`, `Azeroth_25_60.adt`). Elles ne sont plus annoncées.
- Hyjal : des ombres coupées en ligne droite. Razorfen Downs : de petites marches dans le sol, 32 cm au plus.
- Une coupure droite qui existe aussi chez Turtle reste comme elle est (Loch Modan, par exemple).
- Vu dans le jeu, avec le client HD : la côte des Serres-Rocheuses, Moonwhisper Coast, Felwood, Tanaris, Gilneas, Badlands, Wetlands, Dun Morogh, Plaguewood, et la mer au sud de Gillijim's Isle sans plantage. Les autres endroits ont été vérifiés dans les fichiers. La correction du plantage n'a pas été essayée avec un client ordinaire.
- **Tu avais la version 2d ou une autre version 2 :** copie le nouveau dossier du module par-dessus l'ancien et donne les 3 patchs à chaque joueur. Pas besoin de recompiler ni de refaire les cartes.

### Corrigé dans la version 2d (28 décembre 2026)

- Sorts de mage « Teleport: Alah'Thalas » et « Portal: Alah'Thalas » : ils ont les icônes de Turtle, et le portail montre Alah'Thalas. Ils prenaient les icônes et le portail de Darnassus. L'effet du sort lancé est le même que chez Turtle.
- Tanaris, Land's End Beach : les carrés sombres et les coupures droites dans le sable sont partis. Le même défaut a été cherché sur les deux continents : 2443 morceaux de sol dans 59 tuiles ont retrouvé le sol de Turtle, plus de la moitié sous la mer. L'éclairage du sol était aussi coupé en ligne droite entre certains morceaux, à Tanaris et ailleurs : il raccorde maintenant dans 359 tuiles. La forme du sol ne change pas. Six tuiles de minicarte suivent.
- Il restait environ 395 bords droits dans la 2d. Ils sont réparés dans la 2e.
- Vu dans le jeu : les deux icônes, le portail ouvert et les deux endroits de Tanaris. Les autres endroits réparés ont été vérifiés dans les fichiers.
- **Tu avais une version 2 du 27 décembre :** copie le nouveau dossier du module par-dessus l'ancien (un nouveau fichier de base de données, ajouté au prochain démarrage) et donne les 3 patchs à chaque joueur. Pas besoin de recompiler ni de refaire les cartes.

### Ajouté dans la version 2b (27 décembre 2026)

- **« Your login interface files are corrupt. Please reinstall the game. »** Rien n'est cassé, ne réinstalle pas. Un `Wow.exe` ordinaire refuse tout écran de connexion modifié, et `patch-r.mpq` le modifie. Le nouveau patcher fait un `WowTurtle.exe` qui l'accepte : lance `WowTurtle.exe`, pas `Wow.exe`. **Si ton `WowTurtle.exe` a été fait depuis un `Wow.exe` ordinaire, refais-le.** Fait depuis le `Wow.exe` HD de ChromieCraft, il est exactement le même qu'avant.
- `patch-z.mpq` normal : 118 fichiers des écrans de personnages ajoutés. Sur un client ordinaire, l'écran de création était tout vert et la liste des personnages donnait une erreur Lua.
- `client\CHECK_CLIENT.bat` est nouveau : pas besoin de Python, il lit seulement, et il dit en français et en anglais ce qui ne va pas et quoi faire.
- **Tu avais la première version 2 du 27 décembre :** seuls le `patch-z.mpq` normal (pas le HD), le patcher, le vérificateur et les guides sont nouveaux. Rien ne change au serveur.
- Comment ça a été vérifié : nous n'avons pas de `Wow.exe` d'origine ; le « ordinaire » de nos essais a été refait depuis le HD. Avec lui et un client presque d'origine, le jeu s'est ouvert, et les écrans de création et de choix ont été vus sans l'erreur. Un Goblin a été vu entrer dans le monde une fois.

**Comment ces corrections ont été vérifiées**

- Vu dans le vrai jeu : les escaliers du Scarlet Monastery, les portes, la taille des Arcane Guardian, les plantes de Felstrider Retreat, la minicarte d'Ursan Heights, de Tel'Abim et des Serres-Rocheuses, le butin des six boss, les vols et leurs trois nouveaux maîtres de vol, monter et descendre du bateau à Auberdine en marchant, le décor des hauts-elfes, les noms au hasard, les entrées de Tower of Karazhan, Lower Karazhan Halls, Gilneas City et Dragonmaw Retreat.
- Vu seulement avec l'arrêt précédent du bateau, puis refait par un robot d'essai : le voyage complet en bateau, aller et retour.
- Musique : du son a été mesuré dans le jeu à Alah'Thalas, dans les Thalassian Highlands, à Tel'Abim et à Gilneas City. Les morceaux ont été comparés à ceux de Turtle dans les fichiers, pas à l'oreille.
- Vérifié dans les fichiers ou par des robots d'essai seulement : les autres tuiles de minicarte, endroits de musique, plantes et tailles de créatures, la plupart des 237 objets, et les autres entrées de donjon.

### Corrigé le 26 décembre 2026

- Alah'Thalas : les deux orbes de téléportation marchent à chaque fois, en haut et en bas. Avant, elles restaient bloquées après un clic.
- Même bogue réglé sur six objets de quête : hutte et nid de murlocs abandonnés, les deux objets scintillants, le cristal corrompu et les sacs de grain.
- Le chemin des Maleterres de l'Est vers les Terres fantômes est ouvert. Turtle le bloque avec un arbre parce qu'il n'a pas les Terres fantômes ; 3.3.5 les a. C'est une différence voulue avec Turtle.
- Serres-Rocheuses, près de Powder Town : les carrés bruns unis ont retrouvé le sol de Turtle. 161 morceaux de sol réparés dans 26 tuiles de carte.
- Il n'y a pas de portail d'Alah'Thalas vers Stormwind, comme chez Turtle : prends le bateau vers Auberdine ou le maître de vol.
## 🧒 Explication pour un enfant de 5 ans
Ton jeu est une maison de Lego. Ce module est une grande boîte de Lego avec de nouvelles terres et deux nouveaux héros : le **Goblin** et le **Haut-elfe**.
1. **La cuisine (le serveur)** reçoit le module et les fichiers de cartes.
2. **La chambre de chaque joueur (le client)** reçoit 3 petits fichiers (`patch-y`, `patch-z`, `patch-r`).
3. **Le petit magicien** (`PATCHER_WowTurtle.bat`) fait une **copie** du jeu, `WowTurtle.exe`, qui sait montrer le Haut-elfe sans planter. **Ton vrai jeu n'est jamais abîmé.** Pas content ? Tu jettes la copie. 🗑️

## Installation (dans cet ordre)

### 1. Chaque joueur — le client
1. Copie `client\patch-y.mpq`, `patch-z.mpq` et `patch-r.mpq` dans le dossier **`Data`** du client (remplace les anciens, garde une copie avant). **Ne les renomme pas** : le jeu charge les patchs par ordre alphabétique. Si ton client a déjà un `patch-x.mpq` (ciels HD, environ 90 Mo), prends plutôt le `patch-z.mpq` de `client\OPTION-CLIENT-HD`.
2. Supprime le dossier **`Cache`** du client.
3. Copie `client\WowTurtle_patcher\PATCHER_WowTurtle.bat` et `TurtlePatcher.ps1` **à côté de `Wow.exe`** (dossier du jeu, pas `Data`), puis double-clique sur le `.bat`. Linux : `python3 client/WowTurtle_patcher/TurtlePatcher.py /chemin/du/jeu`. Tu dois voir un message vert **« OK : WowTurtle.exe créé »**. Lance toujours le jeu avec **`WowTurtle.exe`** : avec nos patchs, un `Wow.exe` ordinaire dit « Your login interface files are corrupt ».
4. Facultatif : copie les 2 fichiers `client\CHECK_CLIENT.bat` et `client\CheckClient.ps1` à côté de `Wow.exe`, puis double-clique sur le `.bat`. Linux : `python3 client/CheckClient.py /chemin/du/jeu`. Il ne change rien dans le jeu. Vert = bon, jaune = à regarder, rouge = à corriger. Il écrit `CHECK_CLIENT_REPORT.txt`, sans ton nom ni tes dossiers, à envoyer si tu demandes de l'aide.

**Comment marche le patcher ?** Le `Wow.exe` d'origine a un petit tiroir qui ne contient que 22 races. Le Haut-elfe est le numéro 23 : plus de place, le jeu plante à la création du personnage. Le patcher fabrique `WowTurtle.exe`, une copie avec un plus grand tiroir (64 races). Il vérifie chaque octet avant ; si ton `Wow.exe` n'est pas le bon (3.3.5a build 12340, 32 bits) il s'arrête sans rien changer. `Wow.exe` n'est **jamais** modifié ; pour tout enlever, supprime `WowTurtle.exe`. Il enlève aussi la vérification de signature des écrans de connexion et de personnages, que `patch-r.mpq` modifie ; le `Wow.exe` du client HD ChromieCraft ne l'a déjà plus. Avec ce client HD, seule la **création** d'un Haut-elfe demande `WowTurtle.exe`. Avec un client ordinaire, il faut toujours `WowTurtle.exe`. Le client 64 bits n'est pas patché.

### 2. Le serveur — données de cartes (worldserver arrêté)
Les cartes sont **toutes faites** : rien à reconstruire. Il faut environ 3 Go libres, plus la place de la sauvegarde.
1. Double-clique sur `server-data\INSTALLER-CARTES.bat`. Il cherche le dossier `Data` de ton serveur (celui qui contient `maps`, `vmaps`, `mmaps`, `dbc`) ; s'il ne le trouve pas, colle-le. Il sauvegarde chaque fichier remplacé, puis copie les cartes.
2. Pour revenir en arrière : `server-data\ANNULER-CARTES.bat`.
3. Linux : arrête le serveur, puis `python3 server-data/install_maps.py /chemin/de/Data` (le `DataDir` de ton `worldserver.conf`). Pour revenir en arrière : la même chose avec `--undo`. Il sauvegarde aussi chaque fichier remplacé.

Ces cartes sont faites pour les données d'AzerothCore 3.3.5a de décembre 2026 (vmaps 4.8). Si ton serveur dit au démarrage que les vmaps ou mmaps ont la mauvaise version, ton AzerothCore est trop vieux ou trop récent pour elles.

### 3. Le serveur — le module
1. Copie ce dossier dans `azerothcore-wotlk\modules\mod-turtle-content`.
2. **Relance CMake et recompile** (le module contient du C++, dont `mod_turtle_content_races.cpp`).
3. Copie `conf\mod_turtle_content.conf.dist` avec tes autres configs de modules (facultatif).
4. **Sauvegarde `acore_world`**, puis démarre le worldserver : les SQL de `data\sql\db-world\` s'appliquent tout seuls.
5. Dans `Server.log` : les mises à jour `mod_turtle_…` appliquées, puis `mod-turtle-content: … creatures and … gameobjects from Turtle WoW are loaded`.

**Retour en arrière :** restaure ta sauvegarde de base, retire le dossier du module, remets les `Data` sauvegardés et les anciens `patch-*.mpq`. Des fichiers d'annulation sont dans `sql_rollback\`.

## 🧝 Les deux races
| Race | Camp | Zone de départ |
|---|---|---|
| **Goblin** | Horde | Blackstone Island |
| **Haut-elfe** | Alliance | Thalassian Highlands + Alah'Thalas |

Options (`mod_turtle_content.conf`, `1` par défaut) : `TurtleContent.Races.Enable` (création des races), `TurtleContent.Races.DeathKnight` (chevaliers de la mort goblin / haut-elfe), `TurtleContent.Races.TurtleRacials` (sorts de race Turtle).

## ⚠️ Limites connues
- **Vérifié sur un serveur d'essai avec des robots** : installation sur une base vide, création des deux races, quêtes acceptées et rendues par commandes, combats de boss, montures, bateaux. Tout n'a pas été vu à l'écran par un vrai joueur : signale ce qui cloche.
- AzerothCore : le SQL des races marche avec l'ancien et le nouveau format (`raceMask`, mise à jour `2026_12_08_04`). Le **C++ n'a été compilé que sur `b4bbae96`**.
- Client ordinaire (pas HD) : les Goblins joueurs ont une mauvaise peau (corps brun, visage noir), et des cheveux, barbes et peaux des autres races peuvent manquer. Il leur faut les modèles de personnages du client HD.
- Tower of Karazhan : le combat de Rupturan est reconstruit (Turtle n'a jamais publié le sien) et l'orbe vers la Rock of Desolation est notre choix.
- **Pas dans cette version** : Scarlet Citadel, les talents et les règles de combat de Turtle.
- Yeux des Haut-elfes **verts** (modèle Elfe de sang), pas bleus.
- Chevalier de la mort refusé pour **toutes** les races si `Expansion = 1` (règle du serveur).
- Carte du monde : l'île de Blackstone est dessinée sur Kalimdor. Sur Azeroth, Thalassian Highlands et Alah'Thalas sont cliquables mais gardent le dessin WotLK.
- Quêtes 39980 / 39981 sans donneur ; 80115 à 80119 anciennes lettres sans donneur (mortes aussi chez Turtle) ; 80388 : hardcore, niveau 1 seulement.
- Certaines quêtes demandent Joaillerie 200, des objets d'ingénieur ou du minerai.
- Playerbots avec les nouvelles races : non testé en entier. Création de personnage vérifiée en 1024×768 et 1280×1024 seulement.
- Le patcher a été testé sur un vrai Windows. Celui de la version 1 a été testé avec Warden actif (aucune détection) ; les octets ajoutés dans la version 2b, pour un `Wow.exe` ordinaire, ne l'ont pas été.

Détails techniques (zones, IDs, outils) : voir `README.md` (anglais) et `docs\`.
