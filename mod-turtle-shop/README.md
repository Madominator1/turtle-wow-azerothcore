# mod-turtle-shop

Optional extension of **mod-turtle-content**: the shop of Turtle WoW, for AzerothCore 3.3.5a. It needs mod-turtle-content (same version) and the players need nothing more than `PLAYER.zip`.

Players pay with **gold, reputation or quests**. There is no real money anywhere in this module.

*(Français plus bas.)*

## Set the prices

Everything is in one file: `mod_turtle_shop.conf`. If you only see `mod_turtle_shop.conf.dist`, copy it without `.dist`. You never open the database.

There is one line per article. Write the price after the `=` sign:

| You write | The player needs |
|---|---|
| `= 500` | 500 gold |
| `= 0.50` | 50 silver |
| `= quest 783` | quest 783 done |
| `= exalted 72` | exalted with faction 72 (Stormwind) |
| `= 500, level 40` | 500 gold and level 40 |
| `= 0` | nothing, it is free |
| `= off` | the article is not in the shop |
| `=` | shown, but nobody can buy it yet |

- One price for a whole counter: `TurtleShop.Mounts.AllPrices = 500`
- Turn a counter off: `TurtleShop.Mounts = 0`
- Turn the whole shop off: `TurtleShop.Enable = 0`

Save, then type `.reload config` in the game or in the server window. No restart.

**When you install it, no article has a price: nobody can buy anything until you write the prices.**

## Install

1. Server: copy the folder `mod-turtle-shop` into `modules`, next to `mod-turtle-content`. Run CMake, build, start: the database updates itself.
2. Every player: nothing to do, the addon is already in `PLAYER.zip`. It is also here, in `addon\TurtleShop`.
3. In the game: type `/shop`, or press Escape and click the shop button.

You do not want the shop? Do not copy these two folders.

## Remove

Stop the server, run the files of `sql_rollback` on `acore_world` from the last one (005) to the first one (001), and `undo_mod_turtle_shop_log_CHARACTERS.sql` on `acore_characters`. Take the folder out of `modules` and rebuild. The articles players bought are then gone.

## Good to know

- 190 articles in 6 counters: Gameplay, Glyphs, Mounts, Companions, Fashion and Illusions. Test robots bought and used every one.
- Every purchase is written in the table `turtle_shop_log` of the characters database.
- Not included: the Skins counter and the services (new name, new guild name, new race, new look, pet name, transmogrification coins). We could not prove how they work on Turtle.

---

# En français

Extension facultative de **mod-turtle-content** : la boutique de Turtle WoW, pour AzerothCore 3.3.5a. Il faut mod-turtle-content (même version) et les joueurs ont seulement besoin de `PLAYER.zip`.

Les joueurs paient avec **de l'or, de la réputation ou des quêtes**. Il n'y a aucun argent réel dans ce module.

## Mettre les prix

Tout est dans un seul fichier : `mod_turtle_shop.conf`. Si tu vois seulement `mod_turtle_shop.conf.dist`, copie-le sans le `.dist`. Tu n'ouvres jamais la base de données.

Il y a une ligne par article. Écris le prix après le signe `=` :

| Tu écris | Il faut au joueur |
|---|---|
| `= 500` | 500 pièces d'or |
| `= 0.50` | 50 pièces d'argent |
| `= quest 783` | avoir fait la quête 783 |
| `= exalted 72` | être exalté avec la faction 72 (Hurlevent) |
| `= 500, level 40` | 500 pièces d'or et le niveau 40 |
| `= 0` | rien, c'est gratuit |
| `= off` | l'article n'est pas dans la boutique |
| `=` | montré, mais personne ne peut encore l'acheter |

- Un seul prix pour tout un rayon : `TurtleShop.Mounts.AllPrices = 500`
- Éteindre un rayon : `TurtleShop.Mounts = 0`
- Éteindre toute la boutique : `TurtleShop.Enable = 0`

Enregistre, puis tape `.reload config` dans le jeu ou dans la fenêtre du serveur. Pas besoin de redémarrer.

**À l'installation, aucun article n'a de prix : personne ne peut acheter tant que tu n'as pas écrit les prix.**

## Installer

1. Serveur : copie le dossier `mod-turtle-shop` dans `modules`, à côté de `mod-turtle-content`. Relance CMake, compile, démarre : la base se met à jour toute seule.
2. Chaque joueur : rien à faire, l'addon est déjà dans `PLAYER.zip`. Il est aussi ici, dans `addon\TurtleShop`.
3. Dans le jeu : tape `/boutique`, ou appuie sur Échap et clique sur le bouton de la boutique.

Tu ne veux pas de la boutique ? Ne copie pas ces deux dossiers.

## Enlever

Arrête le serveur, exécute les fichiers de `sql_rollback` sur `acore_world` du dernier (005) au premier (001), et `undo_mod_turtle_shop_log_CHARACTERS.sql` sur `acore_characters`. Enlève le dossier de `modules` et recompile. Les articles achetés par les joueurs disparaissent alors.

## Bon à savoir

- 190 articles dans 6 rayons : Gameplay (utile), Glyphs (glyphes), Mounts (montures), Companions (compagnons), Fashion (vêtements) et Illusions (déguisements). Des robots ont acheté et utilisé chacun d'eux.
- Chaque achat est noté dans la table `turtle_shop_log` de la base des personnages.
- Pas inclus : le rayon des apparences (Skins) et les services (nouveau nom, nom de guilde, race, apparence, nom du familier, pièces de transmogrification). Nous n'avons pas pu prouver comment ils marchent chez Turtle.