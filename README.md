# Turtle WoW for AzerothCore 3.3.5a

*(Français plus bas.)*

Zones, dungeons, raids, quests, items, professions and shop of Turtle WoW. It installs like any other module.

**Download, in [Releases](../../releases):** the server takes `SERVER.zip`, each player takes `PLAYER.zip`.

## The server

**1.** Close the server and make a copy of your `acore_world` database.

**2.** Extract `SERVER.zip`. Put its 3 folders in `modules`, then run CMake and build as usual.

![The 3 folders in modules](guide/1-modules.png)

**3.** In `mod-turtle-content\server-data`, double-click `INSTALLER-CARTES` (the Windows Batch File) and type `YES`. It puts the new maps in your server.

![INSTALLER-CARTES](guide/2-maps.png)

**4.** Start the server. That's it.

## The settings

They are with those of your other modules, in `configs\modules`. Open them with Notepad: `1` = on, `0` = off. Then restart the server.

![The 3 settings files](guide/3-settings.png)

You only see the `.conf.dist` files? Copy each one and take `.dist` off the name of the copy.

Nobody can buy in the shop until you write the prices in `mod_turtle_shop.conf`.

## The players

You need a 32-bit 3.3.5a game.

**1.** Close the game. Extract `PLAYER.zip` and put everything in your game folder, next to `Wow.exe`. Say yes if Windows asks to replace.

**2.** Double-click `INSTALLER`. Then always play with `WowTurtle`.

![INSTALLER and WowTurtle in the game folder](guide/4-game.png)

When it is done, you see this:

![Done](guide/5-done.png)

**A problem?** In the `Turtle` folder, double-click `CHECK_CLIENT`. It says what to fix.

## Report a bug

Please report every bug directly in the mod's thread on Discord:

**WoW Modding Community** server > **show-your-work** channel > **Turtle wow module** thread, by Madominator.

---

# Turtle WoW pour AzerothCore 3.3.5a

Les zones, donjons, raids, quêtes, objets, métiers et la boutique de Turtle WoW. Ça s'installe comme n'importe quel module.

**À télécharger, dans [Releases](../../releases) :** le serveur prend `SERVER.zip`, chaque joueur prend `PLAYER.zip`.

## Le serveur

**1.** Ferme le serveur et fais une copie de ta base `acore_world`.

**2.** Décompresse `SERVER.zip`. Mets ses 3 dossiers dans `modules`, puis lance CMake et compile comme d'habitude.

![Les 3 dossiers dans modules](guide/1-modules.png)

**3.** Dans `mod-turtle-content\server-data`, double-clique sur `INSTALLER-CARTES` (le « Windows Batch File ») et tape `OUI`. Il met les nouvelles cartes dans ton serveur.

![INSTALLER-CARTES](guide/2-maps.png)

**4.** Démarre le serveur. C'est tout.

## Les réglages

Ils sont avec ceux de tes autres modules, dans `configs\modules`. Ouvre-les avec le Bloc-notes : `1` = allumé, `0` = éteint. Redémarre ensuite le serveur.

![Les 3 fichiers de réglages](guide/3-settings.png)

Tu vois seulement les fichiers `.conf.dist` ? Copie chacun et enlève `.dist` du nom de la copie.

Personne ne peut acheter à la boutique avant que tu écrives les prix dans `mod_turtle_shop.conf`.

## Les joueurs

Il faut un jeu 3.3.5a, 32 bits.

**1.** Ferme le jeu. Décompresse `PLAYER.zip` et mets tout dans le dossier de ton jeu, à côté de `Wow.exe`. Dis oui si Windows demande de remplacer.

**2.** Double-clique sur `INSTALLER`. Ensuite, joue toujours avec `WowTurtle`.

![INSTALLER et WowTurtle dans le dossier du jeu](guide/4-game.png)

Quand c'est fini, tu vois ceci :

![Fini](guide/5-done.png)

**Un problème ?** Dans le dossier `Turtle`, double-clique sur `CHECK_CLIENT`. Il dit quoi corriger.

## Signaler un bogue

Pour signaler un bogue, écris directement dans le fil du mod sur Discord :

serveur **WoW Modding Community** > salon **show-your-work** > fil **Turtle wow module**, par Madominator.

---

What changed / Ce qui a changé : `mod-turtle-content/README.md`, `mod-turtle-content/LISEZMOI.md`.

Thanks and licence / Remerciements et licence : Turtle WoW, Penqle and Tortoise-WoW, Thorsten42, Grimfeather and Individual Progression, AzerothCore and many others, see [CREDITS.md](CREDITS.md). Code: [AGPL-3.0](LICENSE). Unofficial fan project, not affiliated with Blizzard Entertainment.
