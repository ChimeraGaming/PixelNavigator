# Pokemon - Where the game data was found

[All games](../GameDataIndex.md) | [Address key](../GameDataIndex.md#01-how-to-read-the-locations)

The GBA and GBC games use cartridge tables and pointers. They do not have an
EMI-style file tree. The profile lookup in the [main index](../GameDataIndex.md#03-every-registered-game)
gives a separate entry for every hack and version. Shared reader code does not
mean shared ROM offsets. For opponents and boss teams, use the separate
[trainer-data guide](PokemonTrainers.md). The [species and item table lookup](PokemonDataTables.md)
gives the original roots for all 31 profiles.

## Contents

- [01] [Crown](#01-crown)
- [02] [Clover, Unbound, Odyssey and SoulGold](#02-clover-unbound-odyssey-and-soulgold)
- [03] [Monomyth](#03-monomyth)
- [04] [Team Rocket Edition Dragonsden](#04-team-rocket-edition-dragonsden)
- [05] [Water Blue, Sunset and Eclat Pourpre](#05-water-blue-sunset-and-eclat-pourpre)
- [06] [Crystal Awakening](#06-crystal-awakening)
- [07] [Other GBA profiles](#07-other-gba-profiles)
- [08] [More locations by hack](#08-more-locations-by-hack)

## [01] Crown

Beta 1 v9; ROM MD5 `2f344190e3c288fea360fa3e13f2c614`.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | ROM file offset `0x711468`, map-group table | [Source](../../../Scripts/Extract-Crown-MapItems.py#L17) |
| Enemy/species stats | ROM `0x1BD18DC + species * 112` | Encoded name at +`0x10` (16 bytes), types +`0x30`/+`0x31`; HP base byte +`0x29`. The repair verifies the original species table rather than substituting FireRed records. [Source](../../../Scripts/Repair-Crown-Dex.py#L12) |
| Bosses and trainers | `0x1BBEBFC`, Crown custom records of 82 bytes | [Trainer records and teams](PokemonTrainers.md), with header fields, stored parties and native team selection. |
| Items and icons | ROM file offset `0x1BC6DD0 + item ID * 68`, IDs 1..132 | Pocket +0; name +8; description +12; compressed icon +`0x3C`; palette +`0x40`. [Source](../../../Scripts/Extract-Crown-MapItems.py#L22) |
| Pickup and event scripts | ROM file offset `0x127B198 + (group * 124 + map) * 16` | Override pointers supply object, sign and coordinate-trigger scripts. [Source](../../../Scripts/Extract-Crown-MapItems.py#L20) |
| Party and bag | Live RAM `0x0203B788` party; `0x0203B9C8` bag | Party has up to nine 36-byte records. These are live values, not ROM species definitions. [Field notes](../Pokemon.md) |
| Battle portraits | Pointers at species record +`0x64` picture and +`0x68` palette | 259 slots including MissingNo; the repair exports 257 species and omits Webbing, a battle object. A shiny-palette field has not been verified. [Source](../../../Scripts/Repair-Crown-Dex.py#L56) |
| Wild encounters | ROM `0x3C9CB8..0x3CA6F4` | Native encounter headers from the exact Crown ROM. These replace the obsolete stock-species encounters. [Source](../../../Scripts/Recover-Crown-Encounters.py#L17) |

For terrain, sprite layers and drawing, follow the [Crown map
walkthrough](../../Development/PokemonMaps.md#02-crown).

## [02] Clover, Unbound, Odyssey and SoulGold

Clover 1.3.3, Unbound 2.1.1.1, Odyssey 4.1 and SoulGold 1.1.4.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | Clover/Odyssey: ROM `0x3526A8`, 43 groups each. Unbound: `0xB70498`, 57 encoded group pointers. SoulGold: `0x1587364`, 27 groups | Odyssey has 425 map slots; SoulGold has 617. Unbound XORs stored group pointers with `0xB749DE`. [Original map groups](PokemonDataTables.md#05-odyssey-and-soulgold-map-groups); [Clover extractor](../../../Scripts/extract_clover_exits.py#L25); [Unbound extractor](../../../Scripts/extract_unbound_exits.py#L14). |
| Enemy/species stats | Clover/Odyssey `0x254784`, stride 28; Unbound `0x19E0C9C`, stride 28; SoulGold `0x7D44A8`, stride 280 | First six bytes are the base stats; types at +6/+7. These are the original ROM definitions, separate from the live party. [Per-build records and native readers](PokemonDataTables.md#01-species-and-base-stats). |
| Bosses and trainers | Clover, Unbound and Odyssey: `0x23EAC8`, stride 40; SoulGold: `0x49606C`, stride 52 | [Clover presets and shiny flag](PokemonTrainers.md#clover), [Unbound parties](PokemonTrainers.md#04-unbounds-stored-parties), [Odyssey format](PokemonTrainers.md#classic-format-f40), [SoulGold difficulty rows](PokemonTrainers.md#format-d52). |
| Items and pickups | Clover/Odyssey `0x3DB028`, Unbound `0x876200`, stride 44. SoulGold `0x75208C`, stride 44 with pointer names | [Original item tables and name routes](PokemonDataTables.md#02-item-definitions). Clover/Odyssey icons `0x3D4294`; Unbound icons `0x25A554`. Map events and collected flags are separate. [Clover icons](../../../Scripts/extract_clover_item_icons.py#L10); [Odyssey icons](../../../Scripts/extract_odyssey_item_icons.py#L11); [Unbound menu](../../../Scripts/extract_unbound_menu_assets.py#L231). |
| Sprites | Native scene/tileset resources and game-specific sprite readers | [Map layers and resources](../../Development/PokemonMaps.md#01-the-map-path). Original fixed sprite-table offsets are not listed for all four games. |
| Clover battle palettes | ROM `0x23730C` normal, `0x2380CC` shiny | The native palette reader selects between them using the member's [shiny flag](PokemonTrainers.md#clover). |
| Unbound live party | RAM `0x02024029` count, `0x02024284` records, stride 100 | [Recorded Unbound layout](../Pokemon.md). This RAM address does not locate Unbound ROM base stats. |

Each game has its own entry in the main lookup. Use that entry to select the
matching version before following these tables.

## [03] Monomyth

Version 1.0. Table roots below are ROM file offsets. The marked GBA code
address uses CPU address space.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | `0x86EED8` map-group table | 24-byte, three-layer metatiles; 512 primary metatiles. [Source](../../../Scripts/Extract-Monomyth-Maps.py#L19) |
| Enemy/species stats | `0x4F6DBC + species * 24`; names `0x4E8BBC + species * 11` | First six bytes are the base stats; types at +6/+7 and three ability IDs at +20..22. [Source](../../../Scripts/Extract-Monomyth-Dex.py#L101) |
| Bosses and trainers | ROM `0x4B6C84`, 40-byte headers; custom member formats | [Monomyth trainer data](PokemonTrainerBuilds.md#07-monomyth): 5,115 stored headers, 6,150 members and the [per-member stat boost](PokemonTrainerBuilds.md#stat-boost-requests). |
| Items | ROM `0x9F15CC`, stride 32; icon pointer table `0xAAFA00` | Names begin at item record +6. [Source](../../../Scripts/Extract-Monomyth-Actors-Items.py#L15) |
| Moves and evolutions | `0x4F17E0` move records, stride 16; `0x50010C` evolutions, stride 64 per species | [Source](../../../Scripts/Extract-Monomyth-Dex.py#L91) |
| Battle sprites | `0x49F718` front pictures; `0x487428` back pictures; `0x4880D0` normal palettes; `0x488D80` shiny palettes | Pointer tables; palette/picture entries are resolved by the extractor. [Source](../../../Scripts/Extract-Monomyth-Dex.py#L166) |
| Field sprites | ROM `0x93BF90` graphics pointers; palette records `0x93C8D0..0x93D8C8` | Actor graphics are separate from battle portraits. The native pickup script is GBA code address `0x082AA3E1`. [Source](../../../Scripts/Extract-Monomyth-Actors-Items.py#L11) |

The map export also records original header, layout and tileset addresses. Use
those per-map addresses when following a specific location.

## [04] Team Rocket Edition Dragonsden

Johto release April 30, 2025. ROM file offsets.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | `0xA336F8`, 57 map groups | [Source](../../../Scripts/Extract-Team-Rocket-Dragonsden-Maps.py#L20) |
| Enemy/species stats | `0x5AD350 + species * 36`; names `0x598688 + species * 11` | [Source](../../../Scripts/Extract-Team-Rocket-Dragonsden-Species.py#L24) |
| Bosses and trainers | ROM `0x57F6B0`, 40-byte headers; 8/24-byte members | [Team Rocket trainer data](PokemonTrainerBuilds.md#10-team-rocket-edition). Includes the original EV/nature fields, stored levels above 100 and the preserved species-zero slot. |
| Items and placed pickups | `0xC834F0` indexed item base, stride 44; map events reached through each header | ID1 is at `0xC8351C`, the location used by the original map extractor. [Item names and corrected ID0 base](PokemonDataTables.md#03-names-aliases-and-special-routes); [map extractor](../../../Scripts/Extract-Team-Rocket-Dragonsden-Maps.py#L24). |
| Battle sprites | `0x561520` front sprites; `0x54D264` normal palettes; `0x551B3C` shiny palettes | Rear battle sprite table is `0x548994`. [Source](../../../Scripts/Extract-Team-Rocket-Dragonsden-Species.py#L27) |
| Wild encounters | ROM `0xC2AA94`, 443 headers | 20-byte headers point to land, water, rock-smash and fishing slots. These are encounter definitions, not trainer teams. [Source](../../../Scripts/Extract-Team-Rocket-Dragonsden-Encounters.py#L21) |
| Field sprites | ROM `0xBA3880`, 542 fixed graphics slots; palette records `0xBA4114..0xBA46BC` | ID 542 uses fallback; IDs 543..558 resolve through save variables `0x4010..0x401F`. [Source](../../../Scripts/Extract-Team-Rocket-Dragonsden-Overworld.py#L18) |

The export verifies the supplied ROM SHA256 before following these tables.

## [05] Water Blue, Sunset and Eclat Pourpre

Water Blue 1.4ml, Sunset 1.0.5 and Eclat Pourpre 2.0.1. ROM file offsets.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Water Blue maps | `0xA0BD04`, 44 groups | 24-byte, three-layer metatiles. [Source](../../../Scripts/Extract-WaterBlue-Maps.py#L18) |
| Sunset maps | `0x3526F8`, 42 groups | 16-byte, two-layer metatiles. [Source](../../../Scripts/Extract-Sunset-Maps.py#L20) |
| Eclat Pourpre maps | `0x34CAF8`, 43 groups | 425 maps; known nonstandard event records are skipped separately. [Source](../../../Scripts/Extract-Eclat-Pourpre-Maps.py#L19) |
| Eclat species data | `0xB24900` names; `0xB35500` species info; `0x8654FE` national numbers | [Source](../../../Scripts/Extract-Eclat-Pourpre-Maps.py#L36) |
| Eclat battle sprites | `0x923400` front pictures; `0xB31600` normal palettes; `0xB3C100` shiny palettes | [Source](../../../Scripts/Extract-Eclat-Pourpre-Maps.py#L39) |
| Bosses and trainers | Water Blue `0x2EAFC4`, stride 68; Sunset `0x23EB14`, Eclat `0x238ED4`, stride 40 | [Water Blue headers](PokemonTrainerBuilds.md#11-water-blue) and the [trainer lookup](PokemonTrainers.md#02-build-lookup) give the per-build formats. Names, party counts and generated behavior are not inferred from species tables. |
| Items and field sprites | Water Blue `0x6F9F20`, stride 80; Sunset `0x3DAED4`, stride 44; Eclat `0xBA8F00`, stride 44 | [Item records and native name readers](PokemonDataTables.md#02-item-definitions). Map-header events hold placements; [section 08](#08-more-locations-by-hack) lists field-sprite graphics. Water Blue wild headers remain separate at `0x977F98`, 142 records of 20 bytes. [Encounters](../../../Scripts/Extract-WaterBlue-Encounters.py#L14). |
| Water Blue and Sunset base stats | Water Blue `0x772BD4`; Sunset `0x2547D0`; both stride 28 | HP/attack/defense/speed/special attack/special defense at +0..5; types +6/+7. Native HP reads are ROM `0x11904A` for Water Blue and `0x3E57C` for Sunset. [Species tables](PokemonDataTables.md#01-species-and-base-stats). |

The shared extractor follows layout +12 for cells and +16/+20 for
primary/secondary tilesets. These are structure-relative fields, not fixed ROM
offsets.

## [06] Crystal Awakening

Version 1.2.8, GBC. Source paths below belong to the reference disassembly.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | ROM file offsets `0x94000` map table and `0x4D37B` tileset table | [Source](../../../Scripts/extract_crystal_awakening.py#L196) |
| Map names and connections | `data/maps/maps.asm`, `data/maps/attributes.asm` in the disassembly | [Source](../../../Scripts/extract_crystal_awakening.py#L118) |
| Enemy/species stats | ROM `0x51389 + (species - 1) * 32`, 251 records | Species ID +0; HP/attack/defense/speed/special attack/special defense bytes +1..6; types +7/+8. The unique original signature and all 251 record IDs were checked against the exact ROM. [Source](../../../Scripts/crystal_menu_assets.py#L183) |
| Bosses and trainers | ROM `0x399AE`, 69 u16 trainer-group pointers; bank `0E`, CPU `0x59AE` | All 69 pointers were matched to the reference trainer groups. Falkner starts at ROM `0x39A38`. Teams are name/type followed by level/species and optional items/moves, ending `0xFF`. Reference labels: `data/trainers/party_pointers.asm` and `data/trainers/parties.asm`. [Reference project](../../../Scripts/package_crystal_awakening.py#L238) |
| Items | ROM `0x6747`, 256 item-attribute records of seven bytes | The extractor verifies the original signature and permissions against `data/items/attributes.asm`; item names are read from `data/items/names.asm`. [Source](../../../Scripts/crystal_bag_metadata.py#L15) |
| Sprites | Battle picture pointers at ROM `0x120000`, six bytes per species; Unown A pointer at `0x124000`; palettes at `0xA80D` | Stored picture banks use the `PICS_FIX` adjustment `+0x36`; palette records are eight bytes per species for normal/shiny pairs. Field sprites use `data/sprites/sprites.asm` and a ROM table search. [Source](../../../Scripts/crystal_menu_assets.py#L173) |
| Moves | ROM `0x41AF3`, seven-byte records | Power byte +2, type +3, PP +5. The unique signature and PP values are checked against the reference move definitions. [Source](../../../Scripts/crystal_menu_assets.py#L235) |

The decoder uses banked pointers. Keep the bank with each CPU address; a bare
GBC address is not a unique cartridge location.

## [07] Other GBA profiles

This covers the other shared GBA profiles, including Mariomon. Each has its own name, version and configuration link in the main lookup.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | Per-profile scene pointers; recorded map-bank roots listed in [section 08](#08-more-locations-by-hack) | The scored export roots are marked separately from the Clover/Unbound tables verified by dedicated extractors. [Per-profile code lookup](../../Development/RegisteredGameCode.md) |
| Enemy/species stats | [Separate original root and record size for all 31 profiles](PokemonDataTables.md#01-species-and-base-stats) | The table links each exact build to its native reader. Crown, Crystal and Rogue revision stats retain their own formats. Names and graphics remain listed below. |
| Bosses and trainers | Per-build trainer roots, difficulty directories and generators | [Trainer lookup](PokemonTrainers.md#02-build-lookup), [Lazarus pools and lead/ace tags](PokemonTrainers.md#08-trainer-pools-and-selection-tags), and [Hyper Emerald stat allocation](PokemonTrainerBuilds.md#ev-and-iv-allocation). |
| Items and pickups | [Per-build original item tables](PokemonDataTables.md#02-item-definitions) | Includes inline and pointer names, Water Blue languages, Rogue custom items, Hearth move-name items and native aliases. Authored map events and save-block flags identify placements and collection state separately. |
| Sprites | Per-hack original field-sprite and portrait tables in [section 08](#08-more-locations-by-hack) | Keep these ROM roots distinct from live object tables and dynamically installed follower graphics. The scripts verify each named build; no single pointer applies to all hacks. |

The lookup links each exact configuration branch. The tables below fill in
the original roots recovered from dedicated scripts and saved export metadata.

## [08] More locations by hack

The roots below belong to the named builds. All numeric locations are ROM file
offsets. These tables supplement the per-game sections above; they do not assign
one hack's offsets to another game.

### Species records and battle portraits

These tools verify original species records, names/types and graphics. They do
not decode every field in the record. Pointer-field offsets are relative to the
species record, and record indexes use the game's own species IDs.

| Game / version | Original record table | Portrait fields and source |
| --- | --- | --- |
| Hearth 0.1.22 | `0x75893C + species * 272` | Front +`0x64`, back +`0x68`, normal palette +`0x6C`, shiny +`0x70`. [Source](../../../Scripts/Repair-Hearth-Dex.py#L18) |
| Lazarus v2 | `0xC7A338 + species * 212` | Front +`0x58`, back +`0x60`, normal palette +`0x68`, shiny +`0x70`. [Source](../../../Scripts/Repair-Lazarus-Dex.py#L10) |
| Dreamstone, provided build | `0x7B0160 + species * 260` | Front +`0x58`, back +`0x5C`, normal palette +`0x60`, shiny +`0x64`. [Source](../../../Scripts/Repair-Dreamstone-Dex.py#L13) |
| Emerald Seaglass 3.0 | `0x8F0780 + species * 208` | Front +`0x58`, back +`0x60`, normal palette +`0x68`, shiny +`0x70`; female front +`0x5C`. [Source](../../../Scripts/Repair-Seaglass-Dex.py#L13) |
| Palimpsest 1.2 | `0x38E458 + species * 252` | Front +`0x58`, normal palette +`0x60`, shiny +`0x64`; verified by the alpha repair. [Source](../../../Scripts/Repair-Palimpsest-Dex-Transparency.py#L15) |
| Elysium Part B 2.5.0 | `0x9EA560 + species * 28` | Original base-stat records used by the Mega-form repair; Part A is separate. [Source](../../../Scripts/Repair-Elysium-Dex-Evolutions.py#L15) |

The first four tables store names at record +`0x2C` and types at +6/+7.
Seaglass also has female normal/shiny palette pointers at +`0x6C`/+`0x74`.
The [complete species and item lookup](PokemonDataTables.md) includes every
registered profile, with exact-build fingerprints and native name routes.

### Field sprites

These are original overworld graphics pointer and palette tables. Palette
ranges use an exclusive end. Dynamic/null slots and live palette exceptions
are handled by the individual decoder.

| Game / version | Graphics pointers | Palette records and source |
| --- | --- | --- |
| Hearth 0.1.22 | `0x45B194` | `0x4546EC..0x4548F4`. [Source](../../../Scripts/Extract-Hearth-Overworld.py#L16) |
| Lazarus v2 | `0x7AC948` | `0x7B6704..0x7B6820`, `0x7B69C4..0x7B6A34`. [Source](../../../Scripts/Extract-Lazarus-Overworld.py#L17) |
| Dreamstone, provided build | `0x5D7D88` | `0x5D20C0..0x5D22D0`. [Source](../../../Scripts/Extract-Dreamstone-Overworld.py#L15) |
| Elite Redux 2.65 Beta 2 | `0xA6951C` | `0xA6E120`, 53 records. [Source](../../../Scripts/Extract-EliteRedux-Overworld.py#L16) |
| Mariomon 1.5.1 Anniversary | `0x769E10` | Immediately after the 329 graphics pointers, 138 palette records. [Source](../../../Scripts/Extract-Mariomon-Overworld.py#L15) |
| Sunset 1.0.5 | `0x39FE00` | `0x3A51A8..0x3A5238`, `0x3A52CC..0x3A532C`, `0x45F47C..0x45F4DC`. [Source](../../../Scripts/Extract-Sunset-Overworld.py#L18) |
| Water Blue 1.4ml | `0x4CD98C` | `0x4DCC80..0x4DCDB0`, `0x4DCE5C..0x4DCEC4`. [Source](../../../Scripts/Extract-WaterBlue-Overworld.py#L18) |
| Eclat Pourpre 2.0.1 | `0x894300` | `0x39F66C..0x39F6C4`, `0xBF1A00..0xBF1B50`. [Source](../../../Scripts/Extract-Eclat-Overworld.py#L18) |
| Emerald Rogue 2.2.1-EX | `0xACD2C8` | Palette table `0xAFE298`, 186 records. [Pack](../../../Maps/GBA/pokemon/pokemon_emerald_rogue/v2.2.1-EX/pokemon_emerald_rogue_maps_v2.2.1-EX.zip), `overworld_sprites/extraction_report.json`. |

Water Blue sprite 185 uses a captured live OBJ palette. Rogue's dynamic and
follower slots also need live handling; its recorded table has 607 slots and
559 exported stills. Those exceptions do not establish extra fixed ROM art.

### Encounters and Dex text

Wild encounter tables describe species, levels and encounter methods. They are
separate from trainer teams and base stats. Dex text tables likewise describe
catalog entries rather than battle-stat definitions.

| Game / version | Original location | Meaning and source |
| --- | --- | --- |
| Hearth 0.1.22 | `0xE67F30`, 160 records of `0x90` bytes | Wild encounters. [Source](../../../Scripts/Repair-Hearth-Encounters.py#L17) |
| Elite Redux 2.65 Beta 2 | `0xFB6ABC`, 167 headers | Wild encounters; native headers contain six pointer fields. [Source](../../../Scripts/Recover-EliteRedux-Encounters.py#L17) |
| Mariomon 1.5.1 Anniversary | `0x7CBA10..0x7CCA8C` | Wild encounter headers. [Source](../../../Scripts/Repair-Mariomon-Encounters.py#L16) |
| Dreamstone, provided build | `0x100247C..0x1003034` | Wild encounter headers. [Source](../../../Scripts/Recover-Gen3-Encounters.py#L23) |
| Emerald Seaglass 3.0 | `0xA4E8B8..0xA4F4A0` | Wild encounter headers. [Source](../../../Scripts/Recover-Gen3-Encounters.py#L30) |
| Glazed 9.1.0 | Dex records `0x56B5B0`, stride 32; species-number table `0x31DC82` | Native Dex text and species-number mapping. [Source](../../../Scripts/Repair-Emerald-Dex-Metadata.py#L10) |
| Hyper Emerald 5.7 EN + QoL 1.2 | Dex records `0x1250000`, stride 32; species-number table `0xF50370` | Native Dex text and species-number mapping. [Source](../../../Scripts/Repair-Emerald-Dex-Metadata.py#L11) |

### Recorded map-bank roots

These offsets are preserved in each pack's `battle_dex/extraction_report.json`,
field `mapBankTable`. They are the map-bank roots selected by a scored scan in
that earlier export. They have not received the same fresh table check as the
Clover and Unbound extractors above. An exported image count is not proof that
every selected map is valid or distinct.

| Game / version | Recorded ROM root | Export evidence |
| --- | --- | --- |
| Radical Red, v4.1 | `0x3526A8` | [Pack report](../../../Maps/GBA/pokemon/pokemon_radical_red/v4.1/pokemon_radical_red_maps_v4.1.zip) |
| Odyssey Ii Demo, Demo v0.1.2 | `0x3526A8` | [Pack report](../../../Maps/GBA/pokemon/pokemon_odyssey_ii_demo/v0.1.2/pokemon_odyssey_ii_demo_maps_v0.1.2.zip) |
| Lazarus, v2 | `0xFAF098` | [Pack report](../../../Maps/GBA/pokemon/pokemon_lazarus/v2/pokemon_lazarus_maps_v2.zip) |
| Hyper Emerald, v5.7 EN + QoL v1.2 | `0xA54698` | [Pack report](../../../Maps/GBA/pokemon/pokemon_hyper_emerald/v5.7-en-qol-1.2/pokemon_hyper_emerald_maps_v5.7-en-qol-1.2.zip) |
| Hlw, v0.3.19 | `0x114EBE8` | [Pack report](../../../Maps/GBA/pokemon/pokemon_hlw/v0.3.19/pokemon_hlw_maps_v0.3.19.zip) |
| Hearth, v0.1.22 | `0xF80200` | [Pack report](../../../Maps/GBA/pokemon/pokemon_hearth/v0.1.22/pokemon_hearth_maps_v0.1.22.zip) |
| Glazed, Unofficial v9.1.0 | `0x486578` | [Pack report](../../../Maps/GBA/pokemon/pokemon_glazed/v9.1.0/pokemon_glazed_maps_v9.1.0.zip) |
| Gaia, v3.2 | `0x3528DC` | [Pack report](../../../Maps/GBA/pokemon/pokemon_gaia/v3.2/pokemon_gaia_maps_v3.2.zip) |
| Evolved, Provided build | `0x35A13C` | [Pack report](../../../Maps/GBA/pokemon/pokemon_evolved/provided-build/pokemon_evolved_maps_vprovided-build.zip) |
| Emerald Seaglass, v3.0 | `0xB45148` | [Pack report](../../../Maps/GBA/pokemon/pokemon_emerald_seaglass/v3.0/pokemon_emerald_seaglass_maps_v3.0.zip) |
| Elysium Part B, v2.5.0 | `0x3526A8` | [Pack report](../../../Maps/GBA/pokemon/pokemon_elysium_part_b/v2.5.0/pokemon_elysium.zip) |
| Elysium Part A, v2.5.0 | `0x3526A8` | [Pack report](../../../Maps/GBA/pokemon/pokemon_elysium_part_a/v2.5.0/pokemon_elysium.zip) |
| Elite Redux, v2.65 Beta 2 | `0x116DDC8` | [Pack report](../../../Maps/GBA/pokemon/pokemon_elite_redux/v2.65-beta2/pokemon_elite_redux_maps_v2.65-beta2.zip) |
| Dreamstone Mysteries, Provided build | `0x1186E6C` | [Pack report](../../../Maps/GBA/pokemon/pokemon_dreamstone_mysteries/provided-build/pokemon_dreamstone_mysteries_maps_vprovided-build.zip) |
| Dark Rising 1, v1 (Kaizo) | `0x3526A8` | [Pack report](../../../Maps/GBA/pokemon/pokemon_dark_rising_1/v1-kaizo-fixed/pokemon_dark_rising_1_maps_v1-kaizo-fixed.zip) |
| Mariomon, v1.5.1 Anniversary | `0x69821C` | [Pack report](../../../Maps/GBA/pokemon/mariomon/v1.5.1-anniversary/mariomon_maps_v1.5.1-anniversary.zip) |

The [trainer-data guide](PokemonTrainers.md) now records the recovered team
roots and native layouts for every profile. The linked build notes describe
stored parties, generated teams and the native selection branches.
Species records and wild encounters stay separate from trainer parties.
