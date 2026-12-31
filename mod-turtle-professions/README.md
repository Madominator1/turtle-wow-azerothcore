# mod-turtle-professions

Optional extension of **mod-turtle-content**: the professions of Turtle WoW, for AzerothCore 3.3.5a. It needs mod-turtle-content (same version) and the same 3 client patches: nothing more for the players.

*(Français plus bas.)*

## Turn a profession on or off

Open `mod_turtle_professions.conf` (next to `mod_turtle_content.conf`; if you only see `mod_turtle_professions.conf.dist`, copy it without `.dist`). **1 = yes, 0 = no.**

| Setting | What it is |
|---|---|
| `TurtleProfessions.Jewelcrafting` | Turtle's jewelcrafting: trainers, plans, gemology and goldsmithing |
| `TurtleProfessions.Survival` | Survival: trainers, trees to cut, tents, fishing boats, traps |
| `TurtleProfessions.Gardening` | Gardening: gardeners, seeds, planters, harvests |

Save, then type `.reload config` in the game or in the server window. No restart, no rebuild.

- Off: the trainers, suppliers, quests, plans in loot, trees and gardens of that profession leave the world. On again: they come back.
- Players who already learned a profession keep it, with their items.
- The jewelcrafting of 3.3.5 always stays. Turtle's recipes are added to it: same profession, same skill.

## Install

Copy the folder `mod-turtle-professions` into `modules`, next to `mod-turtle-content`. Run CMake, build, start the server: the database updates itself.

You do not want these professions at all? Do not copy this folder.

## Remove

Stop the server, run the files of `sql_rollback` on `acore_world` from the last one (012) to the first one (000), take the folder out of `modules` and rebuild.

## Good to know

- 323 recipes. Every one was crafted by a test robot. Not all of it was seen in the real game yet.
- Cabbage: Turtle has the seeds and the plants but no script for them. They grow here like the other four plants.
- Fishing trap: Turtle does not publish the distance at which the trap finds a school of fish. We chose 20 yards.
- Left out because Turtle gives them no source or no way to take them: six plans, and the quests 41361 and 41362, which ask for a skill of 750.

Thanks to **Thorsten42** (https://github.com/Thorsten42/vmangos, GPL-2.0) and to pfQuest-turtle: many places and sources of plans were checked with their work.

---

# En français

Extension facultative de **mod-turtle-content** : les métiers de Turtle WoW, pour AzerothCore 3.3.5a. Il faut mod-turtle-content (même version) et les mêmes 3 patchs : rien de plus pour les joueurs.

## Allumer ou éteindre un métier

Ouvre `mod_turtle_professions.conf` (à côté de `mod_turtle_content.conf` ; si tu vois seulement `mod_turtle_professions.conf.dist`, copie-le sans le `.dist`). **1 = oui, 0 = non.**

| Réglage | Ce que c'est |
|---|---|
| `TurtleProfessions.Jewelcrafting` | La joaillerie de Turtle : maîtres, plans, gemmologie et orfèvrerie |
| `TurtleProfessions.Survival` | La survie : maîtres, arbres à couper, tentes, bateaux de pêche, pièges |
| `TurtleProfessions.Gardening` | Le jardinage : jardiniers, graines, bacs, récoltes |

Enregistre, puis tape `.reload config` dans le jeu ou dans la fenêtre du serveur. Pas besoin de redémarrer ni de recompiler.

- Éteint : les maîtres, marchands, quêtes, plans dans les butins, arbres et jardins de ce métier quittent le monde. Rallumé : ils reviennent.
- Un joueur qui a déjà appris un métier le garde, avec ses objets.
- La joaillerie de 3.3.5 reste toujours là. Les recettes de Turtle s'y ajoutent : même métier, même compétence.

## Installer

Copie le dossier `mod-turtle-professions` dans `modules`, à côté de `mod-turtle-content`. Relance CMake, compile, démarre le serveur : la base se met à jour toute seule.

Tu ne veux aucun de ces métiers ? Ne copie pas ce dossier.

## Enlever

Ferme le serveur, passe les fichiers de `sql_rollback` sur `acore_world` du dernier (012) au premier (000), enlève le dossier de `modules` et recompile.

## Bon à savoir

- 323 recettes. Chacune a été fabriquée par un robot d'essai. Tout n'a pas encore été vu dans le vrai jeu.
- Le chou : Turtle a les graines et les plants, mais aucun script. Ici, ils poussent comme les quatre autres plantes.
- Piège à poissons : Turtle ne publie pas la distance à laquelle il trouve un banc. Nous avons choisi 20 mètres de jeu.
- Laissés de côté, car Turtle ne leur donne aucune source ou aucun moyen de les prendre : six plans, et les quêtes 41361 et 41362, qui demandent une compétence de 750.