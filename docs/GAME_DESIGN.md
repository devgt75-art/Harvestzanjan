# Harvest Zanjan — Game Design Document

## High concept
A warm, story-rich farming and village-life RPG about restoring a forgotten valley. The player inherits a neglected farm from their grandfather and discovers that the land is only one part of what needs rebuilding: the village has lost its community spirit, its old bridge is broken, its annual festival has vanished, and the river is slowly becoming polluted.

The central fantasy is not simply becoming wealthy. It is watching a living community recover because of the player's daily choices.

## Creative direction
- Camera: 2D top-down, readable at 960×540 and mobile aspect ratios.
- Visual identity: handcrafted countryside illustration with warm wood, clay roofs, soft grass, stone paths, orchards, water reflections and seasonal color palettes.
- Mood: peaceful, emotionally warm, lightly mysterious.
- Design pillars: meaningful routine, memorable villagers, satisfying progression, a world that visibly changes.
- Original setting: Mehrgan Valley, a fictional Iranian countryside region. The repository title is Harvest Zanjan; the game world is fictional and does not claim to depict a real town.

## Story outline
### Prologue — The letter
The protagonist returns after receiving a letter from their late grandfather, Bahram. The family farm has been abandoned for years. In the farmhouse, the player finds a hand-drawn map and a note: “A farm feeds a family. A village gives that family a home.”

### Chapter 1 — First roots
The player clears the first field, meets Mina at the general store, learns to grow turnips and discovers the shipping crate. Mina's request for three turnips introduces the village request system.

### Chapter 2 — The broken crossing
Farhad explains that the bridge to the eastern meadow was damaged during a flood. Gathering timber and stone restores access and reconnects two parts of the valley.

### Chapter 3 — Voices of the valley
The player learns why the spring festival stopped: the old school closed, the musicians left, and villagers stopped trusting one another after a dispute over the river. Friendship quests reveal the different memories of the event.

### Chapter 4 — The river's promise
Omid, Sara and Laleh help investigate the river. The player restores the riverbank, plants native flowers and helps the village agree on a shared water schedule.

### Chapter 5 — The first festival
The village holds the first festival in years. The player can contribute crops, flowers, cooked dishes, music or decorations. NPC attendance and dialogue reflect the player's relationships.

### Epilogue — A place to belong
The farm becomes a thriving homestead and the village becomes a community again. The ending reflects restored buildings, friendship, farm development and festival participation.

## World regions
1. Home Farm — farmhouse, first field, animal pen, orchard, shipping crate and storage.
2. Village Center — general store, tea house, old school, post office, town square and notice board.
3. Craftsman's Row — blacksmith, carpenter workshop and future upgrade yard.
4. Riverside — fishing bend, fisher hut, herb patches and the broken bridge.
5. Northern Trail — forest, stone deposits, mine entrance and hidden clearings.
6. Meadowlands — grazing fields, seasonal flowers and future animal expansion.
7. Mountain Mine — ore, stone, rare minerals and story discoveries.

## Main cast
| Character | Role | Personal story / request |
|---|---|---|
| Mina | Shopkeeper | Wants to keep her family's store open; asks for turnips |
| Reza | Blacksmith | Searches for the old forge technique |
| Sara | Healer | Protects traditional valley herbs |
| Omid | Fisher | Wants to restore the river's fish population |
| Yasmin | Teacher | Dreams of reopening the village school |
| Farhad | Carpenter | Needs timber to repair the bridge |
| Darya | Baker | Wants to revive the communal bread oven |
| Kian | Shepherd | Cares for the valley's animals |
| Laleh | Botanist | Catalogues rare native flowers |
| Nima | Town guard | Watches the northern trail |
| Parisa | Musician | Composes a new festival song |
| Arman | Miner | Searches for a lost family keepsake underground |
| Homa | Village elder | Remembers the village before the flood |
| Saman | Courier | Reconnects villagers through letters |
| Shirin | Cook | Organizes the community supper |

## Farming loop
Prepare soil → plant a seasonal seed → water daily or benefit from rain → wait through crop stages → harvest → sell, cook, gift or use in requests → reinvest in seeds, tools and farm upgrades.

Planned crops: turnip, potato, tomato, pumpkin, wheat, corn, melon, eggplant, saffron and orchard fruit. Each crop has a season, growth duration, sale value and optional quality grade.

## Animals
Planned animals: chickens, cows, sheep, goats and ducks. Each animal has a name, hunger, happiness, affection and product cycle. Daily care includes feeding, brushing, petting and collecting products. Animal products include eggs, milk, wool and goat milk.

## Progression
- Farm expansion and new field areas
- Tool upgrades: copper, iron and masterwork
- Buildings: coop, barn, silo, greenhouse, kitchen and workshop
- Crafting: fences, paths, sprinklers, preserves and furniture
- Cooking and recipe discovery
- Fishing collection and mine progression
- Villager friendship, gift preferences and personal story events
- Seasonal festivals and community restoration milestones

## Quest design
Quest categories:
- Main story chapters
- Villager relationship quests
- Daily and weekly requests
- Collection and delivery quests
- Exploration and mine quests
- Seasonal festival objectives
- Hidden discoveries

Every quest should define a clear objective, visible progress, a reward, and a state (locked, active, completed). Quests should be data-driven rather than duplicated as one-off dialogue conditions.

## Mobile-first requirements
- Large touch targets and safe-area-aware HUD
- Virtual directional pad and interact action
- Readable dialogue and inventory at phone sizes
- Autosave at day transition plus manual save
- Pause on app focus loss
- Stable performance on low-to-mid-range Android devices
- Android export preset and signed release build before store submission
