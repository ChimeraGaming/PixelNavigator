# Dragon Quest - Enemy records and equipment

[Series locations](DragonQuest.md) | [All games](../GameDataIndex.md)

## Contents

- [01] [Dragon Warrior I & II - enemy records](#01-dragon-warrior-i--ii---enemy-records)
- [02] [Dragon Warrior I & II - items and equipment](#02-dragon-warrior-i--ii---items-and-equipment)
- [03] [Dragon Warrior III - enemy records](#03-dragon-warrior-iii---enemy-records)
- [04] [Dragon Quest IV - enemy records](#04-dragon-quest-iv---enemy-records), [weapon-bonus target flags](#target-flags-used-by-weapon-bonuses)

## [01] Dragon Warrior I & II - enemy records

Matching image SHA256: `3996cbfb2f133a48f58a0d81420362caceaa3e348704d496ba6cbff0eb47139f`.

The USA GBC image shares one enemy table at file `0x0D2CA6` (bank `0x34`, CPU
`0x6CA6`). There are 122 stored records of 18 bytes. The first game uses IDs
1-40; the second uses IDs 41-122. The native lookup uses `root + (enemyId - 1)
* 18`.

Names use 123 little-endian pointers at file `0x039264`, including the empty
ID 0. These are CPU addresses in bank `0x0E`; add `0x34000` to reach the file
bytes. Both forms of DracoLord have separate rows, IDs 39 and 40. The later
bosses include Atlas 118, Bazuzu 119, Zarlox 120, Hargon 121 and Sidoh 122.
These are the names stored in this image.

| Offset | Stored field |
|---|---|
| `+0` | Agility, byte |
| `+1` | Attack, byte |
| `+2` | Defense, byte |
| `+3` | Base HP byte; see the overrides below |
| `+4` | MP, byte |
| `+5` | Gold bits 0-7 |
| `+14`, bits 6-7 | Gold bits 8-9 |
| `+15`, bit 7 | Gold bit 10 |
| `+16` | Experience, little-endian 16-bit value |

The HP initializer replaces the stored byte for DracoLord ID 40 with 350 HP.
In the second game, Zarlox ID 120 receives 320 HP, Hargon ID 121 receives 460,
and Sidoh ID 122 receives 1,750. These values fill both current and maximum
HP. Ordinary enemies can enter battle below their stored HP through the game's
variation routine. Do not read the final bosses' `255` bytes as their full HP.

The pointer constructor is at bank `0x30`, CPU `0x42EB`; the stat copy and HP
rules are at bank `0x34`, CPU `0x4DAB-0x4E6F`. The reward reader is at bank
`0x34`, CPU `0x4D32-0x4D8E`.

## [02] Dragon Warrior I & II - items and equipment

Matching image SHA256: `3996cbfb2f133a48f58a0d81420362caceaa3e348704d496ba6cbff0eb47139f`.

Both games use the same item ID space. Equipment power starts at file
`0x0C3CB1` (bank `0x30`, CPU `0x7CB1`), one byte per item. The 102-byte span
ends exactly where the price records begin at file `0x0C3D17` (CPU `0x7D17`).
Each price record is four bytes: purchase price as a little-endian 16-bit
value, then sale price as a little-endian 16-bit value. These are stored
prices; the shop lists decide which items can actually be bought.

The stat recalculation routine at bank `0x30`, CPU `0x5939` reads the four
equipped item IDs. It adds the first item's power to attack and the other
three powers to defense, with a 255 cap. The shop readers use bank `0x1F`, CPU
`0x56FB` and `0x57D2` for purchase prices, and CPU `0x5491` for sale prices.

Item names use 115 pointers at file `0x038069`. These are 16-bit CPU addresses
in bank `0x0E`; add `0x34000` for file offsets. The name list also includes
menu labels for quantities of herbs and keys. Those extra labels are not
additional equipment or price records. Equipment icons are part of the
original name text.

## [03] Dragon Warrior III - enemy records

Matching image SHA256: `34f11935cb3c23102462aab9d96c09e25b81b35eef91f5e5456b2c3665734f0e`.

USA GBC cartridge.

The enemy table is in ROM bank `0x10`, CPU `0x6ADD`, file `0x42ADD`. It holds
170 stored rows of 26 bytes, ending before file `0x43C21`. Row 0 is a blank
placeholder.

The battle loader at bank `0x10`, CPU `0x43EC`, multiplies the enemy ID by 26
through ROM0 routine `0x100E`, adds `0x6ADD` and copies the fields into a
32-byte runtime enemy record. Attack and defense use packed upper bits:

| Row offset | Value |
| --- | --- |
| +0 | Level byte |
| +1 | Attack low byte; +7 bits 0-1 supply bits 8-9 |
| +2 | Defense low byte; +7 bits 2-3 supply bits 8-9 |
| +3 | Agility byte |
| +4 | HP, unsigned 16-bit |
| +6 | MP byte |

Names use a separate same-bank pointer table at bank `0x60`, CPU `0x535B`,
file `0x18135B`. Each entry is an unsigned 16-bit CPU pointer, selected by the
same enemy ID. `0xF0` ends the encoded name.

| Enemy ID | Stored name | Row file offset |
| --- | --- | --- |
| 134 | Baramos | `0x43879` |
| 135 | Zoma | `0x43893` |
| 136 | Zoma | `0x438AD` |
| 138 / 139 | Kandar | `0x438E1` / `0x438FB` |
| 158 | Divinegon | `0x43AE9` |
| 169 | GranDragn | `0x43C07` |

These bosses use the same stat table. The native battle initialization has a special music branch for IDs 134, 135, 158 and 169; other battle/event rules can select further named rows. The [matching disassembly](https://github.com/VariantXYZ/dragon-warrior-3-gbc/blob/master/game/src/battle/core.asm) gives the battle setup, and the [cartridge extractor](../../../Scripts/Extract-Dragon-Warrior-III-Maps.py#L8) identifies this exact USA image.

## [04] Dragon Quest IV - enemy records

PixelNavigator's [DQIV state reader](../../../Android/source/com/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState.java#L62) follows field actors, camera data and pickup flags. [The atlas](../../../Android/source/com/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas.java#L39) loads the map and sprite catalogs. Pickup item IDs supply [display labels](../../../Android/source/com/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState.java#L184); weapon-target categories are outside this reader.

Matching HBD archive SHA256: `a637b6bb1bb0c3208fe85728ba6af95c475b3c16b677eea019458b665ae27f51`.

English patch 1.3, PlayStation `SLPM_869.16`. These locations are in
`HBD1PS1D.Q41`, not offsets in the raw Mode 2 disc image.

The battle overlay has an LZSS-compressed copy at archive offset `0x0802063C`
and a raw copy at `0x0CD210B0`. Both load at CPU `0x80102448`. The monster
definitions start at decoded offset `0x50538`, or archive offset `0x0CD715E8`
in the raw copy. Native readers use CPU `0x80152980 + definitionId * 44`.

There are 262 stored records, IDs 0-261. This table includes party or guest
definitions and a final sentinel row, so its row number is not the Monster
Book number and its count is not a boss count. The following metadata begins
at decoded offset `0x53240`.

| Offset | Original field |
|---|---|
| `+0x00`, bits 0 and 1 | Dragon and Metal target gates used by [weapon bonuses](#target-flags-used-by-weapon-bonuses) |
| `+0x10`, bits 19-28 | Agility, 10-bit value |
| `+0x1C` | Packed name reference, 32 bits |
| `+0x20` | Experience, little-endian 16-bit value |
| `+0x22` | Base HP, little-endian 16-bit value |
| `+0x24` | Attack, little-endian 16-bit value |
| `+0x26` | Defense, little-endian 16-bit value |
| `+0x28` | Gold, little-endian 16-bit value |
| `+0x2A` | MP byte; `255` becomes `0xFFFF` in the native getter |
| `+0x2B` | Trailing byte, zero in all 262 records in this image |

The HP, MP, attack, defense and agility getters are at CPU
`0x8013A6CC-0x8013A7BB`. The reward accumulator reads gold at `0x80132418` and
experience at `0x80132464`. The HP initializer at `0x80138964` can vary
starting HP; the stored HP remains the base value. Keep the one-byte MP field
separate from the getter's 16-bit `0xFFFF` result.

Names point into Huffman text block `0x048B`, embedded at decoded overlay
offset `0x4C73C`. The high 12 bits identify the text block; the low 20 bits
are its bit position. The name index below uses the English names from this
exact patched archive. Bosses share these records with ordinary enemies.

The [definition index](Tables/DQ4MonsterDefinitions.csv) lists all 262 stored
rows, their original HBD offsets, English names and stat fields.

Selected battle definitions:

| Definition ID | Stored name | Base HP |
|---|---|---|
| 174 | Psaro | 2000 |
| 180 | Balzack | 300 |
| 181 | Balzack | 500 |
| 188 | Estark | 2700 |
| 205 | Psaro | 1600 |
| 206 | Psaro | 1600 |
| 207 | Psaro | 1800 |
| 208 | Psaro | 1600 |
| 209 | Psaro | 1700 |
| 210 | Psaro | 2100 |
| 211 | Psaro | 2300 |
| 247 | Eggra | 2800 |
| 248 | Eggra | 2800 |
| 249 | Chikira | 3200 |
| 250 | Chikira | 3200 |

### Target flags used by weapon bonuses

The first packed word in a 44-byte definition also supplies target checks
for weapon bonuses. The original getter at CPU `0x8013A3D4`, selector 5,
supplies these checks for the named Dragon and Metal weapons:

| Word +`0x00` bit | Getter subselector | Use in the weapon-trait path |
| --- | --- | --- |
| 0 | 0 | Dragon weapon bonus: trait 1 multiplies the current damage value by 3/2, rounding down |
| 1 | 2 | Metal weapon bonus: trait 4 replaces the current damage value with 2 |

The trait selector comes from bits 25..27 of the weapon's trait record
+`0x04`. The corresponding branches are at `0x80131684` and
`0x80131704`. Their result still passes through the rest of the damage
routine; the replacement value is not a guarantee of final HP loss.

Bit 1 is set in definition IDs 68, 82, 140 and 233, named Mtl Slime,
M. Babble, Metal King and Plat King in this patched image. These are the
same four rows reached by that two-point weapon-bonus check.

### Named weapon bonuses

The English patch 1.3 executable `SLPM_869.16` links the low-word target
flags to its own weapon records. Its stored item run is IDs 0..161,
including the final None entry. These 16-byte records begin at CPU
`0x80019CE4`, or executable file `0x25E4`. The name reference is u32
+`0x08`. For a weapon, byte +`0x0F` selects its weapon-trait record.

The trait array is CPU `0x80102570`, or `HBD1PS1D.Q41` file
`0x0CD211D8` in the raw battle overlay. Each trait is 16 bytes. Bits
25..27 of its word +`0x04` select the damage rule read at
`0x80131614..0x80131648`.

| Item ID | Stored label, weapon glyph omitted | Trait ID | Damage selector | Enemy target flag |
| --- | --- | --- | --- | --- |
| 20 | Dragon | 20 | 1 | Definition word +`0x00`, bit 0 |
| 14 | Metal | 14 | 4 | Definition word +`0x00`, bit 1 |
| 36 | Falcon | 36 | 3 | No target-flag test in this selector |

This identifies bit 0 as the Dragon weapon's bonus-target flag in this
image. When set, its weapon-trait branch multiplies the current damage
value by 3/2, rounding down. It is a weapon-target category: the stored
rows include Pteranodon, Terror Bat and Guardian as well as Greenwyrm
and Drakulard. The label does not impose another version's monster
families on these records.

The Metal weapon selects the two-point replacement rule above. Both
results still pass through the remaining damage code.

The Falcon weapon is item 36 and selects trait 36, damage selector 3.
At `0x801316EC..0x80131700`, that branch changes the working damage to
`floor(damage * 3 / 4)` without testing a monster target flag. This is
one damage stage; the number of hits and later damage rules belong to
the rest of the action path.

Across the stored item run 0..161, the weapon-slot lookup produces only
selectors 0, 1, 3 and 4. Selector 0 leaves this working damage unchanged.
