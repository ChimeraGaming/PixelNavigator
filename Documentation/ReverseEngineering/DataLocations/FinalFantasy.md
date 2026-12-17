# Final Fantasy - Where the game data was found

[All games](../GameDataIndex.md) | [Address key](../GameDataIndex.md#01-how-to-read-the-locations)

Match the version in the [profile lookup](../GameDataIndex.md#03-every-registered-game).
The Advance pack preparation scripts often consume an earlier editor export.
Their output filenames are not original ROM files. Sections 04-06 also use
the retained editor definitions `ff4u-gba.json`, `ff5u-gba.json` and
`ff6e-gba.json`. The numeric locations below are ROM file offsets, converted
from those definitions by subtracting the GBA ROM base `0x08000000`. The
matching native exports and patched images were checked for these layouts;
that check does not establish complete battle or playthrough coverage.

The added battle-table checks for sections 01/02 used the exact Mod of Balance
2.2 image, SHA256
`05137e12553f973460858ef7cb1bb490bbf808ff1cea1258032c781969205ec2`. The
reference schemas describe the clean USA game. Their field layouts supplied
search leads; the original getters and tables were then checked in the patched
image. In particular, the FF1 behavior table is relocated by the patch.

## Contents

- [01] [Final Fantasy I Dawn of Souls](#01-final-fantasy-i-dawn-of-souls)
- [02] [Final Fantasy II Dawn of Souls](#02-final-fantasy-ii-dawn-of-souls)
- [03] [Final Fantasy III NES](#03-final-fantasy-iii-nes)
- [04] [Final Fantasy IV Advance](#04-final-fantasy-iv-advance)
- [05] [Final Fantasy V Advance](#05-final-fantasy-v-advance)
- [06] [Final Fantasy VI Advance](#06-final-fantasy-vi-advance)

## [01] Final Fantasy I Dawn of Souls

USA, Mod of Balance 2.2 Enhanced. ROM file offsets.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | `0x21F274`, 212 records of 32 bytes; tilesets `0x21DC54` | [Source](../../../Scripts/Extract-DawnOfSoulsMaps.py#L16) |
| Enemy stats | ROM `0x1DE044`, `0x223F4C`, `0x227054` and `0x22A880`, each 195 records of 32 bytes | The four copies match byte for byte in the supported Mod of Balance 2.2 image. XP u16 +0, gil u16 +2, max HP u16 +4, defense byte +9, attack byte +12. `0x227054` is used by the native battle initializer. [Reference format](https://github.com/abyssonym/approaching_chaos/blob/master/tables/tables_list.txt#L7). |
| Bosses | Same monster records; formation records at ROM `0x2288B4`, 369 records of 20 bytes | Each formation has configuration, flee/ambush data and up to four monster groups with ID/min/max counts. The four groups link to the native monster-name table at `0x1DDD38`. [Named formation lookup](FinalFantasyBattleData.md#01-final-fantasy-i---named-battle-records). [Reference format](https://github.com/abyssonym/approaching_chaos/blob/master/tables/formation_table.txt). |
| Chests | `0x217FB4`, 256 reward entries; placements at `0x217E08 + map * 12` | Collection flags are separately stored in live RAM at `0x02002074`. [Source](../../../Scripts/Extract-DawnOfSoulsItems.py#L12) |
| Item names | `0x19E650`, `0x19E80C`, `0x19EA1C`, `0x19ED28` | Separate name tables, with counts 38/44/65/71. [Source](../../../Scripts/Extract-DawnOfSoulsItems.py#L15) |
| Sprites and terrain | Map/tileset resource pointers and native sprite programs | [Sprite decoder](../../../Scripts/Extract-DawnOfSoulsSprites.py); [Foreground decoder](../../../Scripts/Extract-DawnOfSoulsForeground.py) |
| Enemy behavior | behavior indices at ROM `0x22F0B8`, one byte per monster; active Mod of Balance definitions at `0xEE1800`, stride 16 | The patch uses indices up to 99. Stock reference root `0x22F17C` and its 69-record count do not describe this patched image. Definition bytes +0/+1 are action chances; +2..9 spells and +11..14 abilities, with `0xFF` queue terminators. [Reference format](https://github.com/abyssonym/approaching_chaos/blob/master/tables/ai_table.txt). |
| Enemy drops | Same 32-byte monster records: category byte +26, item sub-ID +27, chance +28 | Resolve the item category separately from its sub-ID. This describes the original per-monster reward definition; placed treasure and collected flags remain separate. [Reference format](https://github.com/abyssonym/approaching_chaos/blob/master/tables/monster_table.txt). |
| Enemy graphics | ROM `0x2227DC`, 195 records of 12 bytes: palette, tile-arrangement and tile-data pointers | All 195 triples point inside the matching ROM. Monster-size entries are at `0x223644`. These are battle-art resources, separate from the existing field-sprite decoder. [Reference format](https://datacrystal.tcrf.net/wiki/Final_Fantasy_I_%26_II%3A_Dawn_of_Souls/Notes). |

See [FF1 atlas and actors](../FinalFantasy/DawnOfSouls-Atlas.md) for record
fields and the map loader.

## [02] Final Fantasy II Dawn of Souls

Same Mod of Balance 2.2 cartridge, separate FF2 tables. ROM file offsets.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | `0x24A2A8`, 393 records of 84 bytes | [Source](../../../Scripts/Extract-DawnOfSoulsFF2Items.py#L11) |
| Enemy stats | ROM `0x233448 + monster ID * 28`, 169 records | HP u16 +0, MP u16 +2, attack byte +6 and defense byte +10. The native initializer uses pointer `0x233444`, four bytes before the first HP field, then computes ID * 28 and reads at +4/+6. That bias is not a second table. [Reference format](https://github.com/abyssonym/approaching_chaos/blob/master/tables/ff2_monster_table.txt). |
| Bosses | Same 169-monster table; separate rank bytes at ROM `0x235CF2` | The original boss stat records are part of this monster layout. The current check locates those definitions and rank data; it does not establish every boss script or treat the randomizer's rank/HP heuristic as an original boss flag. [Reference format](https://github.com/abyssonym/approaching_chaos/blob/master/tables/ff2_monster_table.txt). |
| Entities and chests | `0x25322C` entities; `0x25E1EC` chest table, 280 entries | [Source](../../../Scripts/Extract-DawnOfSoulsFF2Items.py#L14) |
| NPCs and scripted rewards | Map +`0x4E` selects the eight-byte NPC-list descriptors at `0x243528`; NPC rows are 20 bytes. Script offsets: `0x83B810`, 817 entries relative to `0x83C4D4`. | NPC row +18 is its interaction script. Commands `0x40` and `0x60` transfer execution between scripts; `0x41` tests inventory and `0x42` gives one item. The [NPC reward routes](FinalFantasyBattleData.md) list all 12 stored award commands with their map, NPC row and spawn tile. |
| Item names | `0x1A3E84`, 196 names | [Source](../../../Scripts/Extract-DawnOfSoulsFF2Items.py#L17) |
| Sprite resources | `0x243208` graphics; `0x243398` shapes | World object records `0x25A2FC + slot * 12`. [Source](../../../Scripts/Extract-DawnOfSouls2Sprites.py#L12) |
| Enemy rewards | ROM `0x235DA4`, 62 groups of eight bytes; active gil values `0x235F94`, 16 u16 entries | Monster byte +18 selects the group. Entry `0x00..0xEF` is an item ID; `0xF0..0xFF` selects gil with its low four bits. `0x232124` holds an identical gil table copy. [Reference format](https://github.com/abyssonym/approaching_chaos/blob/master/tables/ff2_monster_drop_table.txt). |

The reward routine at CPU `0x080A5FDC` selects one of the group's eight
entries. It takes a random byte modulo 100 and compares it with the threshold
bytes at ROM `0x235D9B`: `80, 60, 40, 30, 20, 10, 5, 0`.

| Group slot | Roll values |
| --- | --- |
| 0 | 80..99 |
| 1 | 60..79 |
| 2 | 40..59 |
| 3 | 30..39 |
| 4 | 20..29 |
| 5 | 10..19 |
| 6 | 5..9 |
| 7 | 0..4 |

These are roll ranges, rather than uniform drop percentages: reducing a byte
modulo 100 does not produce a uniform 0..99 distribution. The gil values are
`5, 12, 25, 50, 100, 200, 400, 600, 800, 1000, 1500, 2000, 2500, 3000, 4000,
15000`.

The live global pointer at `0x0200099C` leads to collection state; it is not a
ROM offset. [FF2 research](../FinalFantasy/DawnOfSouls-FF2.md).

## [03] Final Fantasy III NES

English, Chaos Rush 1.3. Offsets here are relative to PRG after the 16-byte
iNES header.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Local maps | `0x22000` layout pointers; `0x4000 + props ID * 16` properties | Map tile IDs `0x0C00 + map ID`, layout IDs `0x0A00 + map ID`. [Source](../../../Scripts/ff3-extract-atlas.py#L61) |
| World maps | `0xD000 + world * 512 + y * 2` row pointer table | Decoder resolves the banked row data; do not use the pointer value as a flat file offset. [Source](../../../Scripts/ff3-extract-atlas.py#L95) |
| Enemy stats | PRG `0x60000 + enemy ID * 16`, 256 records; stat-set table `0x61000`, 170 three-byte entries | Original 8 KiB bank `0x30` CPU `0x8000` holds the records: level byte +0 and HP u16 +1. The loader follows indexed stat sets at CPU `0x9000`. All 198 checked loader instructions match the exact Chaos Rush 1.3 ROM. [Version check](../../../Scripts/ff3-extract-atlas.py#L11) |
| Bosses | PRG `0x5CF00` boss bitset, 256 bits; boss attributes `0x5CFC0`, 24 records of seven bytes; boss graphics pointers `0x5D068` | Battle properties at `0x5C000`, stride 2; monster IDs at `0x5C400`, six per record. These are original banked tables, not a separate boss file. [Cartridge extraction path](../../../Scripts/ff3-extract-atlas.py) |
| Treasure | `0x20000` treasure pointers, selected through map properties; item lists at `0x3C00` | [Source](../../../Scripts/ff3-extract-atlas.py#L76) |
| Tiles and graphics | `0x2380 + tileset * 512` tile definitions; `0x3180 + tileset * 128` attributes; `0x0E00` graphics pointers | [Source](../../../Scripts/ff3-extract-atlas.py#L68) |
| Equipment and enemy gil | PRG `0x61400` weapon records, 88 of eight bytes; `0x616C0` armor records, 64 of eight bytes; `0x61C58` enemy gil, 256 u16 values | Locations come from the retained original ROM map. They are PRG-relative; add the 16-byte iNES header for file offsets. [Cartridge extraction path](../../../Scripts/ff3-extract-atlas.py) |

The additional battle tables come from the retained `rom-map.txt` and
`ff3j.asm` reference. The monster/stat and boss-attribute loaders were matched
byte for byte against the supported Chaos Rush image before using their
original table roots. Generated map files are later exports.

## [04] Final Fantasy IV Advance

USA, Bit Improvement 1.0a.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps and tiles | ROM `0xE10B4`, 499 map records of 28 bytes; resource pointers `0xD95A4`, 896 entries; tileset pointers `0xE4748`, 34 entries | Map +2 is the layout resource ID, +4 tile properties, +12 treasure-list ID and +16 event-list ID. Resource entries store GBA ROM pointers. [Pack consumer](../../../Scripts/Prepare-Final-Fantasy-IV-Pack.py) |
| Enemy stats | ROM `0xF9110 + monster ID * 28`; formation lists reference IDs 0..282 | Level byte +0, HP u32 +4 masked by `0x7FFFFFFF`, XP u16 +8, gil u16 +10, attack byte +13 and defense byte +16. ID 282 is a valid Specter row at `0xFAFE8`, beyond the retained editor count. The native getter at CPU `0x080AB768` uses the same root and stride. [Formation index](Tables/FF4Formations.csv). |
| Bosses | Same stat records; boss flags at +26 mask `0x07`; battle properties `0xFC740`, 751 records of eight bytes; monster-list pointers `0xFDEB8` | Each pointer selects eight-byte member entries ending with type word `0x00FF`; monster ID is u16 +2. [Named formations](Tables/FF4Formations.csv) include Baigan 228, Cagnazzo 229 and the separate Zeromus definitions in 436/439. [Record format](FinalFantasyBattleData.md). |
| Items and pickups | ROM `0xECBE4`, 325 item records of 20 bytes; flags `0xEC1BC`, stride 8; power `0xF65D0`, stride 1 | Trigger-pointer table `0xDBA00` has 595 eight-byte entries. Map treasure ID +402 selects a list of 12-byte records: switch u16 +0, item u16 +2, battle/gil u16 +4, gil high bits u16 +6 and open tile u16 +8. The trailing u16 +10 is zero in all 517 stored treasure records in this version. [Pack consumer](../../../Scripts/Prepare-Final-Fantasy-IV-Pack.py) |
| Sprites | ROM `0xD6D28`, 243 four-byte sprite descriptors; graphics pointers `0xD5858`, 1304 entries | Descriptors give resource start and tile count. The linked resources contain palettes and raw 4bpp frames. [Pack consumer](../../../Scripts/Prepare-Final-Fantasy-IV-Pack.py) |

The preparation script packages the earlier extraction. The original map,
sprite and trigger table locations above were recovered from that retained
stage. Bit Improvement changes values in place; it does not relocate these
tables. Use the USA definition and the supported patch version.

## [05] Final Fantasy V Advance

USA, Ian's Balance Hack 1.21 + Treasure Table Fix.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps and native field renderer | ROM `0x136760`, 547 map records of 28 bytes; layout pointers `0x70871C`, with payloads from `0x29FF6C` | These are the original map tables. Map profile bytes at `0x11DC34` and dispatch pointers at `0x129380` control the native renderer. [Pack consumer](../../../Scripts/Prepare-Final-Fantasy-V-Pack.py) |
| Enemy stats | ROM `0x14B2A8 + stat row ID * 36`, 512 records | HP u16 +8, MP u16 +10, XP u16 +12, gil u16 +14, stored name ID u16 +30 and level byte +32. Formation member IDs use ordinary and boss namespaces before selecting this row; see [the native ID conversion](FinalFantasyBattleData.md). |
| Bosses | Event groups `0x13A374`, 144 four-byte entries; formations `0x14FAA8`, 639 records of 28 bytes | Each group holds two formation IDs. Formation +23 bit `0x20` selects the boss namespace; ordinary member words select stat row `224 + word`, while boss members use the low byte. [Event groups](Tables/FF5EventGroups.csv) and [named formations](Tables/FF5Formations.csv) preserve both IDs and patched names. |
| Treasure | ROM `0x141BB8` per-map u16 treasure indices; treasure records from `0x142000`, stride 8 | Each map index selects a run of native records. Keep the Treasure Table Fix version/hash. NPC pointers are at `0x3B6514`, with seven-byte NPC records. [Pack consumer](../../../Scripts/Prepare-Final-Fantasy-V-Pack.py) |
| Sprites and visual layers | ROM `0x125800`, 80 frame records of 16 bytes; graphics blocks `0x3098A0`, `0x30E694`, `0x313048`; palettes `0x315F74` | The retained definition names these `mapSpriteFrame`, `mapSpriteGraphics1..3` and `mapSpritePalettes`. [Pack consumer](../../../Scripts/Prepare-Final-Fantasy-V-Pack.py) |

See the research guide for the exact native calls and blend handling. A
renderer entry point is code, not the start of every map record.

## [06] Final Fantasy VI Advance

[Named event battle groups](FinalFantasyBattleData.md#03-final-fantasy-vi-advance---event-battle-groups)
connect the group words to original formation and monster IDs.

Europe, Sound Restoration 2.1.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps and tiles | Europe ROM `0x6E1880`, 432 records of 33 bytes; layout pointers `0x7FF3FC`, three bytes each, relative to `0x548446` | Use `ff6e-gba.json` for BZ6P. Layout payload range `0x548446..0x58FF64`; USA locations differ. [Extraction entry](../../../Scripts/Extract-Final-Fantasy-VI-Atlas.py) |
| Enemy stats | Europe ROM `0x737A3E + enemy ID * 32`, 423 records | HP u16 +8, MP u16 +10, XP u16 +12, gil u16 +14, level byte +16. Speed/attack/defense are bytes +0/+1/+5. Live HP is a separate loaded value. [Extraction entry](../../../Scripts/Extract-Final-Fantasy-VI-Atlas.py) |
| Bosses | Event groups `0x7FF88E`, 256 four-byte entries; formations `0x61C33C`, 645 records of 15 bytes | Enemy behavior pointers at `0x72808C` lead to scripts at `0x7283DA`. Follow each selected event group into its formation and enemy records. [Named groups](FinalFantasyBattleData.md#03-final-fantasy-vi-advance---event-battle-groups). [Extraction entry](../../../Scripts/Extract-Final-Fantasy-VI-Atlas.py) |
| Items and pickups | Europe ROM `0x62CC64`, 271 item records of 30 bytes; treasure pointers `0x62B2BC`, records from `0x62B61C`, stride 5 | Treasure item ID uses byte +4 plus attribute byte +3 bit 2 as item bit 8. Enemy steals/drops are at `0x71BC50`, 423 four-byte records. [Extraction entry](../../../Scripts/Extract-Final-Fantasy-VI-Atlas.py) |
| Sprites | Europe ROM `0x48F24E`, 165 four-byte graphics pointers; graphics `0x760000`; layouts `0x48F4E2`; palettes `0x6FD8E6` | 58 layout entries and 32 palettes. These are the original tables named by the Europe reference definition. [Extraction entry](../../../Scripts/Extract-Final-Fantasy-VI-Atlas.py) |

These offsets belong to the Europe BZ6P Sound Restoration 2.1 image. The
extraction wrapper resolves its retained reference definition before staging
the native data. Generated atlas JSON is later output.
