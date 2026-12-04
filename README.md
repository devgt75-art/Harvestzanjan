# Harvest Zanjan

**Harvest Zanjan** is an original 2D top-down farming and village-life RPG built with Godot 4. It takes place in a fictional countryside valley inspired by the landscapes, orchards and village architecture of northwestern Iran.

## Current playable systems
- Top-down exploration with camera follow and keyboard/touch controls
- Farm plots: till soil, plant turnips, water crops, grow and harvest
- Day clock, seasonal calendar, weather changes and daily crop growth
- Backpack, gold economy, shipping crate and seed shop
- 15 named villagers with jobs, dialogue, friendship and personal requests
- Animal care and daily egg/milk collection
- Gather wood, mine stone, collect herbs and fish at the river
- Mina's delivery request and Farhad's bridge-repair quest
- Save/load using a local JSON save file

## Run the game
1. Install Godot 4.3 or newer.
2. Open Godot Project Manager and choose Import.
3. Select this repository's project.godot.
4. Run the project with F6 or F5.

## Controls
| Input | Action |
|---|---|
| WASD / Arrow keys | Move |
| E / Space | Interact, gather, use selected tool |
| 1 | Hoe |
| 2 | Watering can |
| 3 | Seeds |
| 4 | Hand |
| Tab | Backpack and quest journal |
| Esc | Close panel / pause |
| F5 | Save |
| B | Buy a seed bundle while Mina's shop is open |
| Q | View Mina's delivery request while her shop is open |
| R | Sleep while inside the farmhouse panel |

On touch devices, use the on-screen directional pad and Interact button.

## Project structure
- project.godot — Godot project configuration
- scenes/main.tscn — Main game scene
- scripts/main.gd — World, player, farming, NPC, economy, quests and save logic
- scripts/hud.gd — HUD, inventory/dialogue panels and touch controls
- docs/ — Game design and production roadmap

## Important development note
This repository is an actively developed game project. The playable core is being built before the larger content expansion. The current version is not yet a release candidate: it still needs an in-engine Godot validation pass, additional crop varieties, deeper quest chains, interiors, festivals, sound, richer sprite animation and Android export testing.

All characters, names, locations, dialogue and artwork are original to this project. The game is inspired by the farming/life-sim genre, not a copy of Harvest Moon or Stardew Valley.
