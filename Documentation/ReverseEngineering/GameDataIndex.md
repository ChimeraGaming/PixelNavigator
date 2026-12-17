# Game data index - Where things were found

Use this index to find each game's original maps, monster stats, bosses, items
and sprites. Every registered profile has a row, including hacks that share a
reader. The family guides connect the original game locations to
PixelNavigator's exported files and live memory readers.

Each location belongs to the listed build and its extractor or native reader.
Use the archive paths, table addresses and source links to follow the data
back into the game.

[Battle Network record fields and boss attacks](DataLocations/MegaManBattleFields.md)

## Contents

- [01] [How to read the locations](#01-how-to-read-the-locations)
- [02] [Browse by series](#02-browse-by-series)
- [03] [Every registered game](#03-every-registered-game)
- [04] [Using the source references](#04-using-the-source-references)

## [01] How to read the locations

| Location type | What it means |
| --- | --- |
| Disc path | A file or archive entry on the matching disc/ISO, such as `BIN/WORLD00/AREA007.EMI`. ISO names may include `;1`. |
| Archive section | A block within an EMI or another container. A section's load address is where the game places it in memory, not its file offset. |
| ROM file offset | Byte position from the start of the cartridge image. Offsets apply only to the listed version. |
| GBA ROM address | An address in the `0x08000000` ROM window. Subtract that base to get a file offset when the source uses that mapping. |
| NES PRG offset | Position after the iNES header in the PRG data. The documented images use a 16-byte header; bank sizes are stated in each guide. |
| Bank plus CPU address | A banked cartridge location. Keep the bank and window mapping; the CPU address alone is ambiguous. |
| Live RAM / VRAM / OAM | Loaded game state or graphics. Useful for tracking, but not proof of the original file or ROM table location. |
| Disassembly symbol/path | A label assigned by a reference project. It names ROM content in source form; it is not a file tree inside the cartridge. |
| Export / generated catalog | A JSON, PNG, mesh or binary made during extraction. Use its saved original pointers or provenance to get back to the game data. |

Within records, `+N` means bytes from the record's start. `u16` and `u32` mean
unsigned 16-bit and 32-bit fields. These are little-endian unless the
format says otherwise; Bard's Tale stat words use big-endian order. A range ending at a Python slice limit excludes that last byte.
Follow the linked code for exact bounds and version/hash checks.

"Enemy stats" means original definitions where those have been identified.
Live HP is called out separately. Bosses can share ordinary enemy records, use
several actors, or run scripted behavior; an enemy portrait alone does not
establish a separate boss file. Item definitions, pickup placements and
already-collected flags are also separate kinds of data.

## [02] Browse by series

| Series | Original locations and examples |
| --- | --- |
| [Breath of Fire](DataLocations/BreathOfFire.md) | GBA tables; BOF III field EMI sections, [condition selectors, behavior blocks and resistance classes](DataLocations/BreathOfFire.md#enemy-behavior-blocks); BOF IV field/battle EMI paths; Dragon Quarter items and bosses. |
| [Pokemon trainer teams](DataLocations/PokemonTrainers.md) | All 31 profiles: original headers, party formats, named difficulty choices, special-party guards and generators. [Build notes](DataLocations/PokemonTrainerBuilds.md). |
| [Battle Network 1-6](DataLocations/MegaManBattleData.md) | Original enemy stats, Navi behavior, chips, encounters and reward tables. |
| [Pokemon](DataLocations/Pokemon.md) | Per-hack map groups, species stats, item tables, script overrides and sprite pointers. [All 31 species/item tables](DataLocations/PokemonDataTables.md). |
| [Final Fantasy](DataLocations/FinalFantasy.md) | Maps, stats, items, graphics and native readers. [Named battle records and script rewards](DataLocations/FinalFantasyBattleData.md). |
| [Dragon Quest](DataLocations/DragonQuest.md) | [GBC and DQ IV enemy records](DataLocations/DragonQuestBattleData.md); DQ V's `DATA.DAT`, [enemy fields, action-slot masks, targeting, resistance categories and recruitment](DataLocations/DragonQuestVData.md). |
| [Zelda GBA tables](DataLocations/ZeldaGbaData.md) | Original room resources, objects and chests; sprite stats, damage, bosses, pickups and equipped items. |
| [Action games](DataLocations/ActionGames.md) | Castlevania, DBZ, Metroid, all six Battle Networks, Zelda, Golden Sun, Kingdom Hearts, Jak and Mario. |
| [NES dungeon games](DataLocations/DungeonGames.md) | Bard's Tale, Dragon Wars, Might & Magic, Pool of Radiance, Swords and Serpents and all three Wizardry profiles. [Enemy record fields and guardians](DataLocations/DungeonEnemyData.md). |
| [Dragon Ball Z](DataLocations/DragonBallData.md) | Legacy of Goku 1/2 and Buu's Fury: maps, enemy stats, movement planes, target responses, pickups and equipment. |
| [Chain of Memories](DataLocations/KingdomHeartsData.md) | Room roots, enemy and boss stats, decks, card definitions, [field reward tables](DataLocations/KingdomHeartsData.md#field-card-reward-tables) and [shop packs](DataLocations/KingdomHeartsData.md#moogle-shop-card-packs). |
| [Jak and Daxter](DataLocations/JakData.md) | DGO/CGO archive names and object classes; Jak 3 disc positions; Lost Frontier WADs, level modules, crate contents, health drops and boss links. |
| [Super Mario Bros. Deluxe](DataLocations/SuperMarioDeluxeData.md) | Sprite placements, behavior/property tables and Bowser's hit counter. |

For how those resources become a displayed map, use the
[game code index](../Development/GameCodeIndex.md),
[Pokemon map walkthrough](../Development/PokemonMaps.md) or
[BOF III/IV map walkthrough](../Development/BreathOfFireMaps.md).

## [03] Every registered game

The version column follows the registered profile. A shared location section
means shared notes or tooling, not identical binary layouts. The last column
leads to that game's implementation or exact configuration branch.

| Game / ID | Registered version | Original data | App code and explanation |
| --- | --- | --- | --- |
| Dragon Warrior I & II<br>`dragon_warrior_i_ii` | USA - SGB Enhanced | [Data locations](DataLocations/DragonQuest.md#01-dragon-warrior-i-and-ii) | [Dragon Warrior I and II](../Development/GameCodeIndex.md#dragon-warrior-i-and-ii) |
| Dragon Warrior III<br>`dragon_warrior_iii` | USA / Game Boy Color | [Data locations](DataLocations/DragonQuest.md#02-dragon-warrior-iii) | [Dragon Warrior III](../Development/GameCodeIndex.md#dragon-warrior-iii) |
| Oracle of Ages<br>`zelda_oracle_of_ages` | USA | [Data locations](DataLocations/ActionGames.md#15-oracle-of-ages) | [Oracle of Ages](../Development/GameCodeIndex.md#oracle-of-ages) |
| Oracle of Seasons<br>`zelda_oracle_of_seasons` | USA | [Data locations](DataLocations/ActionGames.md#16-oracle-of-seasons) | [Oracle of Seasons](../Development/GameCodeIndex.md#oracle-of-seasons) |
| Pokémon Crystal Awakening<br>`pokemon_crystal_awakening` | v1.2.8 | [Data locations](DataLocations/Pokemon.md#06-crystal-awakening) | [Map walkthrough](../Development/PokemonMaps.md#08-crystal-awakening); [source entry](../../Android/source/com/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView.java) |
| Super Mario Bros. Deluxe<br>`super_mario_bros_deluxe` | v1.1 | [Data locations](DataLocations/ActionGames.md#23-super-mario-bros-deluxe) | [Super Mario Bros Deluxe](../Development/GameCodeIndex.md#super-mario-bros-deluxe) |
| A Link to the Past GBA<br>`zelda_a_link_to_the_past_gba` | USA Definitive | [Data locations](DataLocations/ActionGames.md#17-a-link-to-the-past-gba) | [A Link to the Past GBA](../Development/GameCodeIndex.md#a-link-to-the-past-gba) |
| Breath of Fire<br>`breath_of_fire_gba` | USA Rev 0 | [Data locations](DataLocations/BreathOfFire.md#01-breath-of-fire-gba) | [Breath of Fire GBA](../Development/GameCodeIndex.md#breath-of-fire-gba) |
| Breath of Fire II<br>`breath_of_fire_ii_gba` | Europe Fresh Fire + Sound | [Data locations](DataLocations/BreathOfFire.md#02-breath-of-fire-ii-gba) | [Breath of Fire II GBA](../Development/GameCodeIndex.md#breath-of-fire-ii-gba) |
| Castlevania: Aria of Sorrow<br>`castlevania_aria_of_sorrow` | USA Rev 0 | [Data locations](DataLocations/ActionGames.md#02-castlevania-aria-of-sorrow-and-harmony-of-dissonance) | [Aria of Sorrow and Harmony of Dissonance](../Development/GameCodeIndex.md#aria-of-sorrow-and-harmony-of-dissonance) |
| Castlevania: Circle of the Moon<br>`castlevania_circle_of_the_moon` | USA | [Data locations](DataLocations/ActionGames.md#01-castlevania-circle-of-the-moon) | [Circle of the Moon](../Development/GameCodeIndex.md#circle-of-the-moon) |
| Castlevania: Harmony of Dissonance<br>`castlevania_harmony_of_dissonance` | USA Rev 0 | [Data locations](DataLocations/ActionGames.md#02-castlevania-aria-of-sorrow-and-harmony-of-dissonance) | [Aria of Sorrow and Harmony of Dissonance](../Development/GameCodeIndex.md#aria-of-sorrow-and-harmony-of-dissonance) |
| Classic NES Series: Metroid<br>`metroid_classic_nes` | USA / Europe Rev 0 | [Data locations](DataLocations/ActionGames.md#06-classic-nes-series-metroid) | [Classic NES Series Metroid](../Development/GameCodeIndex.md#classic-nes-series-metroid) |
| Dragon Ball Z: Buu's Fury<br>`dragon_ball_z_buus_fury` | USA | [Data locations](DataLocations/ActionGames.md#05-buus-fury) | [Buu's Fury](../Development/GameCodeIndex.md#buus-fury) |
| Dragon Ball Z: The Legacy of Goku<br>`dragon_ball_z_legacy_of_goku` | USA | [Data locations](DataLocations/ActionGames.md#03-the-legacy-of-goku) | [The Legacy of Goku](../Development/GameCodeIndex.md#the-legacy-of-goku) |
| Dragon Ball Z: The Legacy of Goku II<br>`dragon_ball_z_legacy_of_goku_ii` | USA | [Data locations](DataLocations/ActionGames.md#04-the-legacy-of-goku-ii) | [The Legacy of Goku II](../Development/GameCodeIndex.md#the-legacy-of-goku-ii) |
| Final Fantasy I & II: Dawn of Souls<br>`final_fantasy_i_ii_dawn_of_souls_mob22` | USA - Mod of Balance 2.2 Enhanced | [FF1](DataLocations/FinalFantasy.md#01-final-fantasy-i-dawn-of-souls), [FF2](DataLocations/FinalFantasy.md#02-final-fantasy-ii-dawn-of-souls) | [Final Fantasy I and II Dawn of Souls](../Development/GameCodeIndex.md#final-fantasy-i-and-ii-dawn-of-souls) |
| Final Fantasy IV Advance<br>`final_fantasy_iv_advance` | USA / Bit Improvement 1.0a | [Data locations](DataLocations/FinalFantasy.md#04-final-fantasy-iv-advance) | [Final Fantasy IV Advance](../Development/GameCodeIndex.md#final-fantasy-iv-advance) |
| Final Fantasy V Advance<br>`final_fantasy_v_advance` | USA / Ian's Balance Hack 1.21 + Treasure Table Fix | [Data locations](DataLocations/FinalFantasy.md#05-final-fantasy-v-advance) | [Final Fantasy V Advance](../Development/GameCodeIndex.md#final-fantasy-v-advance) |
| Final Fantasy VI Advance<br>`final_fantasy_vi_advance` | Europe / Sound Restoration 2.1 | [Data locations](DataLocations/FinalFantasy.md#06-final-fantasy-vi-advance) | [Final Fantasy VI Advance](../Development/GameCodeIndex.md#final-fantasy-vi-advance) |
| Golden Sun<br>`golden_sun` | USA rev 0 | [Data locations](DataLocations/ActionGames.md#19-golden-sun) | [Golden Sun](../Development/GameCodeIndex.md#golden-sun) |
| Kingdom Hearts: Chain of Memories<br>`kingdom_hearts_chain_of_memories` | USA | [Data locations](DataLocations/ActionGames.md#20-chain-of-memories) | [Chain of Memories](../Development/GameCodeIndex.md#chain-of-memories) |
| Mariomon<br>`mariomon` | v1.5.1 Anniversary | [Data locations](DataLocations/Pokemon.md#08-more-locations-by-hack) | [Map walkthrough](../Development/PokemonMaps.md#06-shared-gba-configurations); [source entry](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs.smali#L4550) |
| Mega Man Battle Network 1<br>`mega_man_battle_network` | USA | [Data locations](DataLocations/ActionGames.md#09-battle-network-1) | [Battle Network 1](../Development/GameCodeIndex.md#battle-network-1) |
| Mega Man Battle Network 2<br>`mega_man_battle_network_2` | Relocalized v1.01 | [Data locations](DataLocations/ActionGames.md#10-battle-network-2) | [Battle Network 2](../Development/GameCodeIndex.md#battle-network-2) |
| Mega Man Battle Network 3: Blue Version<br>`mega_man_battle_network_3_blue` | USA | [Data locations](DataLocations/ActionGames.md#11-battle-network-3-blue) | [Battle Network 3 Blue](../Development/GameCodeIndex.md#battle-network-3-blue) |
| Mega Man Battle Network 4: Red Sun<br>`mega_man_battle_network_4_red_sun` | USA | [Data locations](DataLocations/ActionGames.md#12-battle-network-4-red-sun) | [Battle Network 4 Red Sun](../Development/GameCodeIndex.md#battle-network-4-red-sun) |
| Mega Man Battle Network 5: Team Colonel<br>`mega_man_battle_network_5_team_colonel` | USA | [Data locations](DataLocations/ActionGames.md#13-battle-network-5-team-colonel) | [Battle Network 5 Team Colonel](../Development/GameCodeIndex.md#battle-network-5-team-colonel) |
| Mega Man Battle Network 6: Cybeast Gregar<br>`mega_man_battle_network_6_cybeast_gregar` | USA | [Data locations](DataLocations/ActionGames.md#14-battle-network-6-cybeast-gregar) | [Battle Network 6 Cybeast Gregar](../Development/GameCodeIndex.md#battle-network-6-cybeast-gregar) |
| Metroid Fusion<br>`metroid_fusion` | USA | [Data locations](DataLocations/ActionGames.md#07-metroid-fusion) | [Metroid Fusion](../Development/GameCodeIndex.md#metroid-fusion) |
| Metroid: Zero Mission<br>`metroid_zero_mission` | USA Rev 0 | [Data locations](DataLocations/ActionGames.md#08-metroid-zero-mission) | [Metroid Zero Mission](../Development/GameCodeIndex.md#metroid-zero-mission) |
| Pokémon Clover<br>`pokemon_clover` | v1.3.3 | [Data locations](DataLocations/Pokemon.md#02-clover-unbound-odyssey-and-soulgold) | [Map walkthrough](../Development/PokemonMaps.md#03-clover); [source entry](../../Android/smali_classes7/com/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader.smali) |
| Pokémon Crown<br>`pokemon_crown` | Beta 1 v9 | [Data locations](DataLocations/Pokemon.md#01-crown) | [Map walkthrough](../Development/PokemonMaps.md#02-crown); [source entry](../../Android/smali_classes6/com/chimeragaming/pixelnavigator/games/pokemoncrown/CrownStateReader.smali) |
| Pokémon Dark Rising<br>`pokemon_dark_rising_1` | v1 (Kaizo) | [Data locations](DataLocations/Pokemon.md#08-more-locations-by-hack) | [Map walkthrough](../Development/PokemonMaps.md#06-shared-gba-configurations); [source entry](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs.smali#L94) |
| Pokémon Dreamstone Mysteries<br>`pokemon_dreamstone_mysteries` | Provided build | [Data locations](DataLocations/Pokemon.md#08-more-locations-by-hack) | [Map walkthrough](../Development/PokemonMaps.md#06-shared-gba-configurations); [source entry](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs.smali#L3830) |
| Pokémon Elite Redux<br>`pokemon_elite_redux` | v2.65 Beta 2 | [Data locations](DataLocations/Pokemon.md#08-more-locations-by-hack) | [Map walkthrough](../Development/PokemonMaps.md#06-shared-gba-configurations); [source entry](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs.smali#L3995) |
| Pokémon Elysium: Part A<br>`pokemon_elysium_part_a` | v2.5.0 | [Data locations](DataLocations/Pokemon.md#08-more-locations-by-hack) | [Map walkthrough](../Development/PokemonMaps.md#06-shared-gba-configurations); [source entry](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs.smali#L214) |
| Pokémon Elysium: Part B<br>`pokemon_elysium_part_b` | v2.5.0 | [Data locations](DataLocations/Pokemon.md#08-more-locations-by-hack) | [Map walkthrough](../Development/PokemonMaps.md#06-shared-gba-configurations); [source entry](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs.smali#L337) |
| Pokémon Emerald Rogue<br>`pokemon_emerald_rogue` | v2.2.1-EX | [Data locations](DataLocations/Pokemon.md#08-more-locations-by-hack) | [Map walkthrough](../Development/PokemonMaps.md#06-shared-gba-configurations); [source entry](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs.smali#L1330) |
| Pokémon Emerald Seaglass<br>`pokemon_emerald_seaglass` | v3.0 | [Data locations](DataLocations/Pokemon.md#08-more-locations-by-hack) | [Map walkthrough](../Development/PokemonMaps.md#06-shared-gba-configurations); [source entry](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs.smali#L4085) |
| Pokémon Evolved<br>`pokemon_evolved` | Provided build | [Data locations](DataLocations/Pokemon.md#08-more-locations-by-hack) | [Map walkthrough](../Development/PokemonMaps.md#06-shared-gba-configurations); [source entry](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs.smali#L906) |
| Pokémon Gaia<br>`pokemon_gaia` | v3.2 | [Data locations](DataLocations/Pokemon.md#08-more-locations-by-hack) | [Map walkthrough](../Development/PokemonMaps.md#06-shared-gba-configurations); [source entry](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs.smali#L430) |
| Pokémon Glazed<br>`pokemon_glazed` | Unofficial v9.1.0 | [Data locations](DataLocations/Pokemon.md#08-more-locations-by-hack) | [Map walkthrough](../Development/PokemonMaps.md#06-shared-gba-configurations); [source entry](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs.smali#L3213) |
| Pokémon Heart & Soul<br>`pokemon_heart_and_soul` | v2.0.4 | [Data locations](DataLocations/Pokemon.md#07-other-gba-profiles) | [Map walkthrough](../Development/PokemonMaps.md#06-shared-gba-configurations); [source entry](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs.smali#L1426) |
| Pokémon Hearth<br>`pokemon_hearth` | v0.1.22 | [Data locations](DataLocations/Pokemon.md#08-more-locations-by-hack) | [Map walkthrough](../Development/PokemonMaps.md#06-shared-gba-configurations); [source entry](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs.smali#L3656) |
| Pokémon HLW<br>`pokemon_hlw` | v0.3.19 | [Data locations](DataLocations/Pokemon.md#08-more-locations-by-hack) | [Map walkthrough](../Development/PokemonMaps.md#06-shared-gba-configurations); [source entry](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs.smali#L2400) |
| Pokémon Hyper Emerald: Lost Artifacts<br>`pokemon_hyper_emerald` | v5.7 EN + QoL v1.2 | [Data locations](DataLocations/Pokemon.md#08-more-locations-by-hack) | [Map walkthrough](../Development/PokemonMaps.md#06-shared-gba-configurations); [source entry](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs.smali#L4151) |
| Pokémon Lazarus<br>`pokemon_lazarus` | v2 | [Data locations](DataLocations/Pokemon.md#08-more-locations-by-hack) | [Map walkthrough](../Development/PokemonMaps.md#06-shared-gba-configurations); [source entry](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs.smali#L3902) |
| Pokémon Monomyth<br>`pokemon_monomyth` | v1.0 | [Data locations](DataLocations/Pokemon.md#03-monomyth) | [Map walkthrough](../Development/PokemonMaps.md#07-monomyth-and-team-rocket); [source entry](../../Android/source/com/chimeragaming/pixelnavigator/ui/MonomythMapLayers.java) |
| Pokémon Odyssey<br>`pokemon_odyssey` | v4.1 | [Data locations](DataLocations/Pokemon.md#02-clover-unbound-odyssey-and-soulgold) | [Map walkthrough](../Development/PokemonMaps.md#05-odyssey-and-soulgold); [source entry](../../Android/smali_classes12/com/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader.smali) |
| Pokémon Odyssey II<br>`pokemon_odyssey_ii_demo` | Demo v0.1.2 | [Data locations](DataLocations/Pokemon.md#08-more-locations-by-hack) | [Map walkthrough](../Development/PokemonMaps.md#06-shared-gba-configurations); [source entry](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs.smali#L606) |
| Pokémon Palimpsest<br>`pokemon_palimpsest` | v1.2 | [Data locations](DataLocations/Pokemon.md#08-more-locations-by-hack) | [Map walkthrough](../Development/PokemonMaps.md#06-shared-gba-configurations); [source entry](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs.smali#L3760) |
| Pokémon Radical Red<br>`pokemon_radical_red` | v4.1 | [Data locations](DataLocations/Pokemon.md#08-more-locations-by-hack) | [Map walkthrough](../Development/PokemonMaps.md#06-shared-gba-configurations); [source entry](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs.smali#L513) |
| Pokémon SoulGold<br>`pokemon_soulgold` | v1.1.4 | [Data locations](DataLocations/Pokemon.md#02-clover-unbound-odyssey-and-soulgold) | [Map walkthrough](../Development/PokemonMaps.md#05-odyssey-and-soulgold); [source entry](../../Android/smali_classes5/com/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader.smali) |
| Pokémon Sunset Edition<br>`pokemon_sunset_edition` | v1.0.5 | [Data locations](DataLocations/Pokemon.md#05-water-blue-sunset-and-eclat-pourpre) | [Map walkthrough](../Development/PokemonMaps.md#01-the-map-path); [source entry](../../Android/smali_classes3/com/chimeragaming/pixelnavigator/GameRegistry.smali#L1236) |
| Pokémon Team Rocket Edition (Dragonsden)<br>`pokemon_team_rocket_edition_dragonsden` | johto-2025-04-30 | [Data locations](DataLocations/Pokemon.md#04-team-rocket-edition-dragonsden) | [Map walkthrough](../Development/PokemonMaps.md#07-monomyth-and-team-rocket); [source entry](../../Android/source/com/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas.java) |
| Pokémon Unbound<br>`pokemon_unbound` | v2.1.1.1 | [Data locations](DataLocations/Pokemon.md#02-clover-unbound-odyssey-and-soulgold) | [Map walkthrough](../Development/PokemonMaps.md#04-unbound); [source entry](../../Android/smali_classes11/com/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader.smali) |
| Pokémon Water Blue<br>`pokemon_water_blue` | v1.4ml | [Data locations](DataLocations/Pokemon.md#05-water-blue-sunset-and-eclat-pourpre) | [Map walkthrough](../Development/PokemonMaps.md#01-the-map-path); [source entry](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView.smali#L2362) |
| Pokémon Wishes of Tomorrow<br>`pokemon_wishes_of_tomorrow` | v1.2.5 | [Data locations](DataLocations/Pokemon.md#07-other-gba-profiles) | [Map walkthrough](../Development/PokemonMaps.md#06-shared-gba-configurations); [source entry](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs.smali#L2774) |
| Pokémon Éclat Pourpre<br>`pokemon_eclat_pourpre` | v2.0.1 | [Data locations](DataLocations/Pokemon.md#05-water-blue-sunset-and-eclat-pourpre) | [Map walkthrough](../Development/PokemonMaps.md#01-the-map-path); [source entry](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView.smali#L1765) |
| The Legend of Zelda: The Minish Cap<br>`zelda_minish_cap` | USA | [Data locations](DataLocations/ActionGames.md#18-the-minish-cap) | [The Minish Cap](../Development/GameCodeIndex.md#the-minish-cap) |
| Dragon Wars<br>`dragon_wars_nes` | USA Prototype | [Data locations](DataLocations/DungeonGames.md#02-dragon-wars) | [Dragon Wars](../Development/GameCodeIndex.md#dragon-wars) |
| Final Fantasy III<br>`final_fantasy_iii_nes` | English / Chaos Rush 1.3 | [Data locations](DataLocations/FinalFantasy.md#03-final-fantasy-iii-nes) | [Final Fantasy III NES](../Development/GameCodeIndex.md#final-fantasy-iii-nes) |
| Might & Magic: Secret of the Inner Sanctum<br>`might_and_magic_nes` | USA | [Data locations](DataLocations/DungeonGames.md#03-might-and-magic) | [Might and Magic](../Development/GameCodeIndex.md#might-and-magic) |
| Pool of Radiance<br>`pool_of_radiance_nes` | USA | [Data locations](DataLocations/DungeonGames.md#04-pool-of-radiance) | [Pool of Radiance](../Development/GameCodeIndex.md#pool-of-radiance) |
| Swords and Serpents<br>`swords_and_serpents_nes` | USA | [Data locations](DataLocations/DungeonGames.md#05-swords-and-serpents) | [Swords and Serpents](../Development/GameCodeIndex.md#swords-and-serpents) |
| The Bard's Tale<br>`bards_tale_nes` | USA | [Data locations](DataLocations/DungeonGames.md#01-the-bards-tale) | [The Bard's Tale](../Development/GameCodeIndex.md#the-bards-tale) |
| Wizardry III: Legacy of Llylgamyn<br>`wizardry_legacy_of_llylgamyn_nes` | English menu translation v1.1 | [Data locations](DataLocations/DungeonGames.md#08-wizardry-legacy-of-llylgamyn) | [Knight of Diamonds and Legacy of Llylgamyn](../Development/GameCodeIndex.md#knight-of-diamonds-and-legacy-of-llylgamyn) |
| Wizardry: Knight of Diamonds<br>`wizardry_knight_of_diamonds_nes` | USA | [Data locations](DataLocations/DungeonGames.md#07-wizardry-knight-of-diamonds) | [Knight of Diamonds and Legacy of Llylgamyn](../Development/GameCodeIndex.md#knight-of-diamonds-and-legacy-of-llylgamyn) |
| Wizardry: Proving Grounds of the Mad Overlord<br>`wizardry_proving_grounds_nes` | USA | [Data locations](DataLocations/DungeonGames.md#06-wizardry-proving-grounds) | [Proving Grounds of the Mad Overlord](../Development/GameCodeIndex.md#proving-grounds-of-the-mad-overlord) |
| Breath of Fire III<br>`breath_of_fire_iii` | v1.1 | [Data locations](DataLocations/BreathOfFire.md#03-breath-of-fire-iii) | [Breath of Fire III](../Development/GameCodeIndex.md#breath-of-fire-iii) |
| Breath of Fire IV<br>`breath_of_fire_iv` | USA | [Data locations](DataLocations/BreathOfFire.md#04-breath-of-fire-iv) | [Breath of Fire IV](../Development/GameCodeIndex.md#breath-of-fire-iv) |
| Dragon Quest IV<br>`dragon_quest_iv` | English v1.3 | [Data locations](DataLocations/DragonQuest.md#03-dragon-quest-iv) | [Dragon Quest IV](../Development/GameCodeIndex.md#dragon-quest-iv) |
| Breath of Fire: Dragon Quarter<br>`breath_of_fire_dragon_quarter` | USA | [Data locations](DataLocations/BreathOfFire.md#05-breath-of-fire-dragon-quarter) | [Breath of Fire Dragon Quarter](../Development/GameCodeIndex.md#breath-of-fire-dragon-quarter) |
| Dragon Quest V<br>`dragon_quest_v_ps2` | English v1.2 - DQ Naming | [Data locations](DataLocations/DragonQuest.md#04-dragon-quest-v-ps2) | [Dragon Quest V PS2](../Development/GameCodeIndex.md#dragon-quest-v-ps2) |
| Jak 3<br>`jak_3_ps2` | USA - RA Debug Patch | [Data locations](DataLocations/ActionGames.md#22-jak-ii-jak-3-and-the-lost-frontier) | [Jak scope and registration](../Development/GameCodeIndex.md#12-jak-and-daxter) |
| Jak and Daxter: The Lost Frontier<br>`jak_lost_frontier_ps2` | USA | [Data locations](DataLocations/JakData.md#04-the-lost-frontier) | [Jak scope and registration](../Development/GameCodeIndex.md#12-jak-and-daxter) |
| Jak and Daxter: The Precursor Legacy<br>`jak_precursor_legacy_ps2` | USA - RA Debug Patch | [Data locations](DataLocations/ActionGames.md#21-the-precursor-legacy) | [The Precursor Legacy](../Development/GameCodeIndex.md#the-precursor-legacy) |
| Jak II<br>`jak_ii_ps2` | USA v1.00 - RA Debug Patch | [Data locations](DataLocations/ActionGames.md#22-jak-ii-jak-3-and-the-lost-frontier) | [Jak scope and registration](../Development/GameCodeIndex.md#12-jak-and-daxter) |

## [04] Using the source references

Start with the game's version in the table, then follow its data-location
page. That page gives the original archive, bank or table and the code that
reads it. The development link explains how those records reach the app.

A disc path, ROM offset and live RAM address describe different places.
Likewise, an exported JSON or map package is an extraction result, rather than
an original game file. Each family guide identifies the source beside the
relevant record.

Where a guide names a disassembly symbol or editor definition, use that
reference's version and address convention. Numeric offsets from another
region or patch can point to unrelated bytes. Match the image hash before
using a table's stride or field offsets.

A trainer or enemy definition describes stored data. Scripted encounters,
level scaling and native battle code can change the final opponent. Read the
linked loader alongside the table when following one of those paths.

For a new location, record the version/hash, archive or bank, address space,
record size and reader. See [Recording new findings](Overview.md#04-recording-new-findings).
