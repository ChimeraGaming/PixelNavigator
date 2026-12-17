# Registered games and support scope

Looking for the implementation? Use the
[registered-game code lookup](../Development/RegisteredGameCode.md) for links to
each profile and its map/code guide. The [game data index](../ReverseEngineering/GameDataIndex.md)
links the original file/table locations and recorded gaps for every profile.

## Contents

- [01] [How to read these lists](#01-how-to-read-these-lists)
- [02] [Registry inventory](#02-registry-inventory)
- [03] [Map-count methodology](#03-map-count-methodology)
- [04] [Feature and testing limits](#04-feature-and-testing-limits)

## [01] How to read these lists

The table lists each game's tracking route in this checkout. LIVE means the
profile is live-enabled or has a dedicated live tracker route. It does not mean
every feature or game state has passed a fresh playthrough. A package can exist
for a launch-only game, and a live tracker can use another asset path.

The [tracking-label audit](TrackingStatus.md) explains the corrected Pokemon
helper result and the older flags for Seasons, Battle Network 4-6 and Precursor.
Those games have live implementations. The remaining launch-only routes found
in this checkout are Jak II, Jak 3 and The Lost Frontier.

The existing [compatibility chart](CompatibilityChart.md) retains the
project's per-game feature statements. Blank cells are not completed features.
See that chart for BattleDex, Bag, Party, badges and starter options; this
inventory does not replace those differences with identical feature defaults.

## [02] Registry inventory

There are 79 documented profiles: 76 have live-enabled or dedicated live
tracking routes, and three remain launch-only in this checkout. The registry now
agrees with those routes: 76 LIVE and three LAUNCH_ONLY entries. The older
Seasons, Battle Network 4-6 and Precursor flags have been corrected; see the
audit for the earlier mismatch.

The downloadable registry contains 72 game packs and 194 shard references. The
on-demand staging list contains 72 game IDs.

Profile source:
[GameRegistry.smali](../../Android/smali_classes3/com/chimeragaming/pixelnavigator/GameRegistry.smali).
Pack source:
[game_asset_packs.json](../../Assets/app-assets/game_asset_packs.json).

| Game ID | Game | Family | System | Declared version | Tracking route | Pack shards |
| --- | --- | --- | --- | --- | --- | --- |
| dragon_warrior_i_ii | Dragon Warrior I & II | Dragon Quest | game_boy | USA - SGB Enhanced | LIVE | 1 |
| dragon_warrior_iii | Dragon Warrior III | Dragon Quest | game_boy | USA / Game Boy Color | LIVE | 1 |
| zelda_oracle_of_ages | Oracle of Ages | The Legend of Zelda | game_boy | USA | LIVE | 1 |
| zelda_oracle_of_seasons | Oracle of Seasons | The Legend of Zelda | game_boy | USA | LIVE | 1 |
| pokemon_crystal_awakening | Pokémon Crystal Awakening | Pokemon | game_boy | v1.2.8 | LIVE | 1 |
| super_mario_bros_deluxe | Super Mario Bros. Deluxe | Mario | game_boy | v1.1 | LIVE | 1 |
| zelda_a_link_to_the_past_gba | A Link to the Past GBA | The Legend of Zelda | game_boy_advance | USA Definitive | LIVE | 1 |
| breath_of_fire_gba | Breath of Fire | Breath of Fire | game_boy_advance | USA Rev 0 | LIVE | 1 |
| breath_of_fire_ii_gba | Breath of Fire II | Breath of Fire | game_boy_advance | Europe Fresh Fire + Sound | LIVE | 2 |
| castlevania_aria_of_sorrow | Castlevania: Aria of Sorrow | Castlevania | game_boy_advance | USA Rev 0 | LIVE | 2 |
| castlevania_circle_of_the_moon | Castlevania: Circle of the Moon | Castlevania | game_boy_advance | USA | LIVE | 2 |
| castlevania_harmony_of_dissonance | Castlevania: Harmony of Dissonance | Castlevania | game_boy_advance | USA Rev 0 | LIVE | 2 |
| metroid_classic_nes | Classic NES Series: Metroid | Metroid | game_boy_advance | USA / Europe Rev 0 | LIVE | 1 |
| dragon_ball_z_buus_fury | Dragon Ball Z: Buu's Fury | Dragon Ball Z | game_boy_advance | USA | LIVE | 2 |
| dragon_ball_z_legacy_of_goku | Dragon Ball Z: The Legacy of Goku | Dragon Ball Z | game_boy_advance | USA | LIVE | 1 |
| dragon_ball_z_legacy_of_goku_ii | Dragon Ball Z: The Legacy of Goku II | Dragon Ball Z | game_boy_advance | USA | LIVE | 2 |
| final_fantasy_i_ii_dawn_of_souls_mob22 | Final Fantasy I & II: Dawn of Souls | Final Fantasy | game_boy_advance | USA - Mod of Balance 2.2 Enhanced | LIVE | 2 |
| final_fantasy_iv_advance | Final Fantasy IV Advance | Final Fantasy | game_boy_advance | USA / Bit Improvement 1.0a | LIVE | 1 |
| final_fantasy_v_advance | Final Fantasy V Advance | Final Fantasy | game_boy_advance | USA / Ian's Balance Hack 1.21 + Treasure Table Fix | LIVE | 1 |
| final_fantasy_vi_advance | Final Fantasy VI Advance | Final Fantasy | game_boy_advance | Europe / Sound Restoration 2.1 | LIVE | 1 |
| golden_sun | Golden Sun | Golden Sun | game_boy_advance | USA rev 0 | LIVE | 2 |
| kingdom_hearts_chain_of_memories | Kingdom Hearts: Chain of Memories | Kingdom Hearts | game_boy_advance | USA | LIVE | Other asset path |
| mariomon | Mariomon | Pokemon | game_boy_advance | v1.5.1 Anniversary | LIVE | 2 |
| mega_man_battle_network | Mega Man Battle Network 1 | Mega Man | game_boy_advance | USA | LIVE | 1 |
| mega_man_battle_network_2 | Mega Man Battle Network 2 | Mega Man | game_boy_advance | Relocalized v1.01 | LIVE | 5 |
| mega_man_battle_network_3_blue | Mega Man Battle Network 3: Blue Version | Mega Man | game_boy_advance | USA | LIVE | 3 |
| mega_man_battle_network_4_red_sun | Mega Man Battle Network 4: Red Sun | Mega Man | game_boy_advance | USA | LIVE | 3 |
| mega_man_battle_network_5_team_colonel | Mega Man Battle Network 5: Team Colonel | Mega Man | game_boy_advance | USA | LIVE | 6 |
| mega_man_battle_network_6_cybeast_gregar | Mega Man Battle Network 6: Cybeast Gregar | Mega Man | game_boy_advance | USA | LIVE | 3 |
| metroid_fusion | Metroid Fusion | Metroid | game_boy_advance | USA | LIVE | 2 |
| metroid_zero_mission | Metroid: Zero Mission | Metroid | game_boy_advance | USA Rev 0 | LIVE | 1 |
| pokemon_clover | Pokémon Clover | Pokemon | game_boy_advance | v1.3.3 | LIVE | 2 |
| pokemon_crown | Pokémon Crown | Pokemon | game_boy_advance | Beta 1 v9 | LIVE | 2 |
| pokemon_dark_rising_1 | Pokémon Dark Rising | Pokemon | game_boy_advance | v1 (Kaizo) | LIVE | 2 |
| pokemon_dreamstone_mysteries | Pokémon Dreamstone Mysteries | Pokemon | game_boy_advance | Provided build | LIVE | 2 |
| pokemon_elite_redux | Pokémon Elite Redux | Pokemon | game_boy_advance | v2.65 Beta 2 | LIVE | 2 |
| pokemon_elysium_part_a | Pokémon Elysium: Part A | Pokemon | game_boy_advance | v2.5.0 | LIVE | 2 |
| pokemon_elysium_part_b | Pokémon Elysium: Part B | Pokemon | game_boy_advance | v2.5.0 | LIVE | 2 |
| pokemon_emerald_rogue | Pokémon Emerald Rogue | Pokemon | game_boy_advance | v2.2.1-EX | LIVE | 2 |
| pokemon_emerald_seaglass | Pokémon Emerald Seaglass | Pokemon | game_boy_advance | v3.0 | LIVE | 2 |
| pokemon_evolved | Pokémon Evolved | Pokemon | game_boy_advance | Provided build | LIVE | 2 |
| pokemon_gaia | Pokémon Gaia | Pokemon | game_boy_advance | v3.2 | LIVE | 2 |
| pokemon_glazed | Pokémon Glazed | Pokemon | game_boy_advance | Unofficial v9.1.0 | LIVE | 2 |
| pokemon_heart_and_soul | Pokémon Heart & Soul | Pokemon | game_boy_advance | v2.0.4 | LIVE | 2 |
| pokemon_hearth | Pokémon Hearth | Pokemon | game_boy_advance | v0.1.22 | LIVE | 2 |
| pokemon_hlw | Pokémon HLW | Pokemon | game_boy_advance | v0.3.19 | LIVE | 2 |
| pokemon_hyper_emerald | Pokémon Hyper Emerald: Lost Artifacts | Pokemon | game_boy_advance | v5.7 EN + QoL v1.2 | LIVE | 2 |
| pokemon_lazarus | Pokémon Lazarus | Pokemon | game_boy_advance | v2 | LIVE | 2 |
| pokemon_monomyth | Pokémon Monomyth | Pokemon | game_boy_advance | v1.0 | LIVE | 6 |
| pokemon_odyssey | Pokémon Odyssey | Pokemon | game_boy_advance | v4.1 | LIVE | 2 |
| pokemon_odyssey_ii_demo | Pokémon Odyssey II | Pokemon | game_boy_advance | Demo v0.1.2 | LIVE | 2 |
| pokemon_palimpsest | Pokémon Palimpsest | Pokemon | game_boy_advance | v1.2 | LIVE | 2 |
| pokemon_radical_red | Pokémon Radical Red | Pokemon | game_boy_advance | v4.1 | LIVE | 2 |
| pokemon_soulgold | Pokémon SoulGold | Pokemon | game_boy_advance | v1.1.4 | LIVE | 2 |
| pokemon_sunset_edition | Pokémon Sunset Edition | Pokemon | game_boy_advance | v1.0.5 | LIVE | 2 |
| pokemon_team_rocket_edition_dragonsden | Pokémon Team Rocket Edition (Dragonsden) | Pokemon | game_boy_advance | johto-2025-04-30 | LIVE | 4 |
| pokemon_unbound | Pokémon Unbound | Pokemon | game_boy_advance | v2.1.1.1 | LIVE | 2 |
| pokemon_water_blue | Pokémon Water Blue | Pokemon | game_boy_advance | v1.4ml | LIVE | 2 |
| pokemon_wishes_of_tomorrow | Pokémon Wishes of Tomorrow | Pokemon | game_boy_advance | v1.2.5 | LIVE | 2 |
| pokemon_eclat_pourpre | Pokémon Éclat Pourpre | Pokemon | game_boy_advance | v2.0.1 | LIVE | 1 |
| zelda_minish_cap | The Legend of Zelda: The Minish Cap | The Legend of Zelda | game_boy_advance | USA | LIVE | Other asset path |
| dragon_wars_nes | Dragon Wars | Dragon Wars | nes | USA Prototype | LIVE | 1 |
| final_fantasy_iii_nes | Final Fantasy III | Final Fantasy | nes | English / Chaos Rush 1.3 | LIVE | 1 |
| might_and_magic_nes | Might & Magic: Secret of the Inner Sanctum | Might & Magic | nes | USA | LIVE | Other asset path |
| pool_of_radiance_nes | Pool of Radiance | Advanced Dungeons & Dragons | nes | USA | LIVE | 1 |
| swords_and_serpents_nes | Swords and Serpents | Swords and Serpents | nes | USA | LIVE | 1 |
| bards_tale_nes | The Bard's Tale | The Bard's Tale | nes | USA | LIVE | Other asset path |
| wizardry_legacy_of_llylgamyn_nes | Wizardry III: Legacy of Llylgamyn | Wizardry | nes | English menu translation v1.1 | LIVE | 2 |
| wizardry_knight_of_diamonds_nes | Wizardry: Knight of Diamonds | Wizardry | nes | USA | LIVE | 2 |
| wizardry_proving_grounds_nes | Wizardry: Proving Grounds of the Mad Overlord | Wizardry | nes | USA | LIVE | 1 |
| breath_of_fire_iii | Breath of Fire III | Breath of Fire | playstation | v1.1 | LIVE | 12 |
| breath_of_fire_iv | Breath of Fire IV | Breath of Fire | playstation | USA | LIVE | 9 |
| dragon_quest_iv | Dragon Quest IV | Dragon Quest | playstation | English v1.3 | LIVE | 17 |
| breath_of_fire_dragon_quarter | Breath of Fire: Dragon Quarter | Breath of Fire | playstation_2 | USA | LIVE | 6 |
| dragon_quest_v_ps2 | Dragon Quest V | Dragon Quest | playstation_2 | English v1.2 - DQ Naming | LIVE | 20 |
| jak_3_ps2 | Jak 3 | Jak and Daxter | playstation_2 | USA - RA Debug Patch | LAUNCH_ONLY | Other asset path |
| jak_lost_frontier_ps2 | Jak and Daxter: The Lost Frontier | Jak and Daxter | playstation_2 | USA | LAUNCH_ONLY | Other asset path |
| jak_precursor_legacy_ps2 | Jak and Daxter: The Precursor Legacy | Jak and Daxter | playstation_2 | USA - RA Debug Patch | LIVE | 3 |
| jak_ii_ps2 | Jak II | Jak and Daxter | playstation_2 | USA v1.00 - RA Debug Patch | LAUNCH_ONLY | Other asset path |

## [03] Map-count methodology

The baseline has 234 ZIP files under `Maps/` and 53 bundled map groups in
`Scripts/bundled-maps.json`. These are package counts, not map counts.
Archives also contain actors, menus, icons, geometry and historical revisions.
A single profile can represent two games; a single map ID can hold several
rooms.

There is no common map-count schema across every implementation. Verified
catalog counts include BOF1 GBA's 496 IDs, FF1's 212 base map records, FF2's
393 map descriptors, FFIV Advance's 499 IDs, and FFV Advance's 547 native
maps. These have different scopes and must not be summed into a project-wide
map count. See the [BOF1 catalog](../../Romhacking/GBA/BOF1/MAPS.md) and
[reverse-engineering notes](../ReverseEngineering/Overview.md). Use ZIP hashes
to check that packaged content has not changed.

## [04] Feature and testing limits

Collision views, height/geometry rendering, tracking, zoom, widescreen, memory
actions and native menu support differ by game. Check its actual reader/view
and the compatibility chart before asserting support. A code path or extracted
asset does not establish tested coverage of every map, event or game version.

Historical research notes record targeted fixtures and live observations.
They cover specific states rather than complete playthroughs. See
[emulators](Emulators.md), [rendering](../Technical/Rendering.md), and
[active Pokemon fan-map work](PokemonFanMaps.md).
