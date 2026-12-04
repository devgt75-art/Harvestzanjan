# Production Roadmap

The project should be treated as a complete game production, not a one-scene prototype. Each milestone must remain playable and must pass its acceptance checks before the next one is considered complete.

## Milestone 1 — Playable foundation
- [x] Godot 4 project and main scene
- [x] Player movement and camera follow
- [x] Initial farm and village layout
- [x] Hoe, seeds, watering and harvest loop
- [x] Day progression, weather and crop growth
- [x] Backpack, gold, shop and shipping crate
- [x] Villagers, animals, gathering and fishing
- [x] Basic requests, friendship counters and JSON save/load
- [ ] Run and fix the project in Godot 4.3+
- [ ] Verify keyboard and touch input on a real device

## Milestone 2 — Production art and animation
- Replace temporary drawn characters with original sprite sheets
- Create animated player walk/tool-use sets in four directions
- Create animated NPC and animal sprite sheets
- Build coherent tilesets for farm, village, river, forest and interiors
- Add weather particles, water animation, shadows and seasonal palettes
- Add visual feedback for harvesting, rewards and quest completion

## Milestone 3 — Full farming and homestead
- Add all planned crop varieties and seasonal restrictions
- Add crop quality, fertilizer, orchard trees and greenhouse
- Add named animals, feeding troughs, affection and animal products
- Add tool durability/upgrades, storage, crafting and farm buildings
- Add cooking, recipes and gift preferences

## Milestone 4 — Living village
- Add daily schedules and home/work locations for all villagers
- Add complete dialogue trees and relationship events
- Implement all personal quest chains and the main story chapter system
- Add functional interiors and transitions between regions
- Add notice board, mail, calendar and village restoration state

## Milestone 5 — Content and polish
- Add fishing collection, mine floors, rare items and secrets
- Add four seasonal festivals and unique activities
- Add music, ambient audio, SFX and accessibility settings
- Add title screen, settings, credits, save slots and onboarding
- Balance economy and progression across a full in-game year

## Milestone 6 — Release validation
- Run headless Godot import and project parse
- Test a fresh save and an existing save
- Test all quest states and edge cases
- Test Android touch controls, orientation and performance
- Configure Android export templates, package ID, icon and version
- Produce and install a release APK/AAB on a physical device
- Complete store screenshots, privacy details and release checklist

## Release gate
Do not call the game complete or store-ready until every required system is implemented, the project opens without parse/runtime errors, a full seasonal playthrough has been tested, and an Android build has been installed and verified on a real device.
