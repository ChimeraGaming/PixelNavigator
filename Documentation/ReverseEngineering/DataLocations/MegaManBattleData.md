# Battle Network 1-6 - Battle data locations

[All games](../GameDataIndex.md) | [Action-game locations](ActionGames.md)

This guide covers the original virus and Navi records, chips, battle setups,
rewards and behavior code. Map archives and live battle objects are separate
resources. The version and ROM hash listed with each game identify the image
used for its locations.

All table locations are **ROM file offsets**. Add `0x08000000` for a GBA ROM
address. Addresses already written as `0x08......` are CPU addresses; an odd
behavior pointer carries the Thumb bit. Clear that bit to view its
instructions. Within a record, `+N` means bytes from its start. u16/u32 fields
are little-endian.

In BN2-6, packed enemy HP uses the low 12 bits of its u16 word; the upper four bits
select the element. Those are base definitions, separate from current HP in
battle RAM. An attack value in a definition is not every attack's damage:
behavior code can supply other values or calculations. The chip power field
also needs care with variable/SP chips, whose word can select a calculation
rather than a fixed power.

[Record fields and boss attack tables](MegaManBattleFields.md)

## Contents

- [00] [Battle Network 1](#00-battle-network-1)
- [01] [Battle Network 2](#01-battle-network-2)
- [02] [Battle Network 3 Blue](#02-battle-network-3-blue)
- [03] [Battle Network 4 Red Sun](#03-battle-network-4-red-sun)
- [04] [Battle Network 5 Team Colonel](#04-battle-network-5-team-colonel)
- [05] [Battle Network 6 Cybeast Gregar](#05-battle-network-6-cybeast-gregar)
- [06] [Reward format](#06-reward-format)

## [00] Battle Network 1

USA Rev 0, 8 MiB, game code `AREE`. MD5
`9ff40cf640575211202b7bda5487abbb`; SHA256
`87bc7257f2f9ed0acc9f4874177e474e3d339d1e23a0b621d2d8edd73c1a09ed`.

| Data | Original ROM location | How it is read |
| --- | --- | --- |
| Maps | `0x12BF4` real-world groups; `0x12C0C` network groups | [Map extractor](../../../Scripts/Extract-MegaMan-BN1-Maps.py#L36). |
| Enemy definitions | `0x9DD4 + enemy ID * 32`, 161 records | HP u16 +0, separate element +2, HP-label offset +3, routine +4, sprite selector +5, family u32 +8 and ten rewards at +12. |
| Chips | `0x7D70 + chip ID * 28`, 240 records | Five code bytes, element +5, family/subfamily +6/+7, power u16 +12 and graphics pointers +16/+20/+24. |
| Enemy rewards | Embedded at enemy record +12 | Five pairs of u16 rewards. Bit 15 selects zenny; otherwise chip ID is the low byte and code the high byte. |
| Behavior code | `0x3200`, 83 four-byte Thumb pointers | The enemy's routine byte +4 selects its actor routine. Native dispatcher CPU `0x080033DA` uses this table. |

The native getters are CPU `0x08009DC4` for enemies and `0x08007D60`
for chips. Their literals identify these roots directly. The retained
[enemy definitions](https://github.com/Silenthal/bn1/blob/develop/assets/data/enemy/attribute.inc)
and [chip definitions](https://github.com/Silenthal/bn1/blob/develop/source/battle/battle_util2.S#L154-L180)
describe the matching USA data.

GutsMan V1/V2/V3, IDs `0x60..0x62`, start at `0xA9D4`, `0xA9F4` and
`0xAA14` and store HP 200/400/600. Their routine index 12 selects
`0x0805C0F9`. Cannon ID 1 at `0x7D8C` stores 40 power; HiCannon ID 2 at
`0x7DA8` stores 80. Boss parts and internal records also occupy these arrays.

[Full BN1 layouts and reward picker](MegaManBattleFields.md#00-battle-network-1-fields).

## [01] Battle Network 2

Relocalized v1.01, expanded 16 MiB image, game code `AE2E`. Checked SHA256:
`f28817f59e8f23b646f352403c8e6a105cfa2a5e7cae7b7dcecba9e242b24cd9`.

| Data | Original ROM location | How it is read |
| --- | --- | --- |
| Maps | `0x1D2B0` world-table pointer; `0x1D2B8` network-table pointer; `0x1D2B4` bound | These lead to field archives, separate from battle definitions. [Map extractor](../../../Scripts/Extract-MegaMan-BN2-Maps.py#L27). |
| Enemies and Navis | `0x15154 + enemy ID * 8` | Packed HP/element u16 +0, behavior-family byte +3, version byte +7. IDs `0x00..0xB8`. [Full record fields](MegaManBattleFields.md#bn2-and-bn3-enemy-fields). |
| Chips | `0xE450 + chip ID * 32` | Codes +0..5, element +6, memory cost +10, attack power u16 +12. Cannon ID 1 is at `0xE470`, with power 40. |
| Battle objects | Example AirMan list `0x15754`; ToadMan V3 list `0x15A8C` | Four-byte ID/x/y/type entries, ending `FF 00 00 00`. A battle-settings pointer selects the list. |
| Random encounters | Root pair `0x5148`: `0x50F0` real-world and `0x50F4` network | Group/map directories lead to eight-byte weighted records. [Fields and bank selection](MegaManBattleFields.md#07-bn23-encounter-selection). |
| Enemy rewards | `0x125E8 + enemy ID * 60` | Three player-HP bands, five reward-rank bands, two choices per band; each choice is a u16 reward. |
| Behavior code | `0x2CBC + family * 4` | Thumb pointers selected by enemy-record byte +3. All 185 checked slots resolve to valid functions, covering 60 distinct entries. |

AirMan IDs `0x80..0x82` have base HP 300/500/700 in records
`0x15554..0x15564`. His formation puts player ID 0 at (2,2) and AirMan at
(5,2). ToadMan V3 settings at `0xE3838` point to the separate `0x15A8C` list,
which uses enemy ID `0x9D`. Special/unused IDs must not all be labelled
bosses.

The native enemy getter at CPU `0x08015144`, chip getter `0x0800E3F0` and
reward getter `0x080125D8` were checked on this patched image. The native spawn
code also confirms the HP/element split and family/version fields. The original
roots were not simply copied to an expanded hack without checking its code.
[Enemy definitions](https://github.com/devonfae/NETCUST2/blob/master/docs/src/enemies.js#L29),
[chip definitions](https://github.com/devonfae/NETCUST2/blob/master/docs/src/chips.js#L35),
[reward layout](https://github.com/devonfae/NETCUST2/blob/master/docs/src/rewards.js#L15),
[battle setup reference](https://forums.therockmanexezone.com/mmbn2-custom-battle-guide-t5306.html).

## [02] Battle Network 3 Blue

USA Blue, 8 MiB, game code `A3XE`. Checked SHA256:
`8c6767788f99dc9e2af0c9d75513b227c7c42d6d452d6165c8e08850af78e273`.

| Data | Original ROM location | How it is read |
| --- | --- | --- |
| Maps | Group-pointer table `0x2505C`, room tables from `0x250D8`, final bound `0x25918` | Field archive groups, separate from battle tables. [Map extractor](../../../Scripts/Extract-MegaMan-BN3-Maps.py#L27). |
| Enemies and Navis | `0x19618 + enemy ID * 8` | Packed HP/element u16 +0, behavior-family byte +3, version +7. IDs `0x00..0xF3`. [Full record fields](MegaManBattleFields.md#bn2-and-bn3-enemy-fields). |
| Chips | `0x11510 + chip ID * 32` | Codes +0..5, element +6, memory cost +10, attack power u16 +12. Cannon ID 1 starts at `0x11530`. |
| Battle settings | MetalMan example `0x12BE48` | Object pointer +0, optional folder +4, background +8, mode +9, folder order +10, running +12, starting HP +13, field +14, music/type +15. |
| Battle objects | MetalMan list `0x1A11C` | Four-byte ID/x/y/type records, ending in `FF`. The list contains enemy `0xD2` and two Metal Gears. |
| Random encounters | Root pair `0x5DF0`: `0x5CF0` real-world and `0x5D70` network | Eight-byte weighted records, mask selection and alternate map banks. [Fields and bank selection](MegaManBattleFields.md#07-bn23-encounter-selection). |
| Enemy rewards | `0x160A8 + enemy ID * 56` | Two player-HP bands, seven reward-rank bands and two random choices, each u16. |
| Behavior code | `0x369C + family * 4` | Class-1 dispatch selects this Thumb-pointer table; 244 slots resolve to 60 distinct functions. |

FlashMan IDs `0xA8..0xAB` have base HP 300/500/700/1500, starting at
`0x19B58`. Mettaur IDs 1..4 have 40/60/120/160 HP. The native enemy getter
`0x08019608` and spawn code confirm the table and packed HP/element split.
All 312 named chip attack powers matched the independent reference. Seven
positive HP rows in that reference differed from the ROM; the guide uses the
actual ROM values, not those text entries.
[Enemy table source](https://github.com/XKirby/MMBN3-Randomizer/blob/master/src/bn3random.py#L1372),
[chip source](https://github.com/XKirby/MMBN3-Randomizer/blob/master/src/bn3random.py#L521),
[reward source](https://github.com/XKirby/MMBN3-Randomizer/blob/master/src/bn3random.py#L1565),
[battle setup reference](https://forums.therockmanexezone.com/mmbn3-custom-battle-guide-t5304.html).

## [03] Battle Network 4 Red Sun

USA Rev 0, 8 MiB, game code `B4WE`. Checked SHA256:
`b04adfca9cae47fc9241e70c88e49b16ee9e75d796ab4ee90940401a6c1d5514`.

| Data | Original ROM location | How it is read |
| --- | --- | --- |
| Maps | `0x282FC` group-pointer table | Original field archives. [Map extractor](../../../Scripts/Extract-MegaMan-BN4-Maps.py#L29). |
| Enemies and Navis | `0x11888 + enemy ID * 12` | Packed HP/element u16 +0; actor type +2; sprite-list offset +3; sprite number +4; version +5; base attack u16 +10. |
| Chips | `0x197EC + chip ID * 44` | Codes +0..3, element +4, rarity +5, MB +6, icon kind +7, library +8, flags +9, attack family +11, power/lookup u16 +26, icon/art/palette pointers +32/+36/+40. |
| Random battles | `0x17FB8` real-world/network roots; network pointer at +4 | Group and map/story-slot pointers lead to 12-byte records, ending `0xFF`. Entity-list pointer at +8. |
| Formations | Referenced entity lists | Four-byte ID/x/y/kind records, ending with ID `0xFF`. Kind 0 player, 1 enemy; controllers can have off-field positions. |
| Rewards | `0xF5F50 + selected row * 40` | Twenty u16 rewards per row. Native rank, HP and boss conditions choose the row/column. |
| Behavior code | `0x3A24 + actor type * 4` | Thumb entry pointers selected through enemy-record byte +2. |

Roll starts at enemy ID 128, with 700 HP and 30 attack; GutsMan starts at 132.
Their types `0x1D` and `0x0A` select CPU Thumb entries `0x080BC0E5` and
`0x080B73C9`. The native stat getter `0x08011878` multiplies by 12, with its
table literal at ROM `0x11884`. All 253 checked stat-row types resolve to
original Thumb routines.
[Enemy and behavior definitions](https://github.com/saschb2b/Mega-Man-Battle-Network-Cyberworld-Endless/blob/main/src/emu/bn4.h#L255).

All 32 annotated bytes of 389 consecutive chip records exactly match the
independent [Red Sun chip table](https://github.com/StraDaMa/mmbn-chip-tables/blob/master/bn4r_chip_table.asm).
Cannon is 40 power and HiCannon 80. The check followed all 21 network groups,
106 distinct battle lists, 1,020 records and 785 distinct formation lists.
[Encounter definitions](https://github.com/saschb2b/Mega-Man-Battle-Network-Cyberworld-Endless/blob/main/src/emu/bn4.h#L238).
The 253 basic reward rows include Roll R for ID 128 and GutsMan G for ID 132;
those examples do not replace the native boss reward-selection rules.
[Reward definitions](https://github.com/saschb2b/Mega-Man-Battle-Network-Cyberworld-Endless/blob/main/src/emu/bn4_battle.h#L128).

## [04] Battle Network 5 Team Colonel

USA Rev 0, 8 MiB, game code `BRKE`. Checked SHA256:
`d4b7aefc3918c9f801c84cfd1322c2cdbb9d13c2e3271b3c3f8f9927480f2633`.

| Data | Original ROM location | How it is read |
| --- | --- | --- |
| Maps | `0x331B4` group-pointer table | Original field archives. [Map extractor](../../../Scripts/Extract-MegaMan-BN5-Maps.py#L29). |
| Enemy IDs | `0x14C8C + enemy ID * 3` | Version, type and behavior index bytes. |
| Enemy and Navi stats | Pointer root `0xD17C` | Follow type *4, then behavior *4, then version *6. Six-byte row: packed HP/element u16 +0, version tag +2, spawn flags +3, base attack u16 +4. |
| Chips | `0x1E210 + chip ID * 44` | Codes +0..3, element +4, rarity +5, icon kind +6, library +7, MB +8, flags +9, family +11, power/lookup u16 +26, graphics pointers +32/+36/+40. |
| Random battles | `0x1C968` real-world/network roots | Group/map pointers lead to 16-byte records; entity pointer +12. |
| Story battles | `0x113CD8` | 105 records, 16 bytes each. |
| Formations | Referenced entity lists | Four-byte entries: kind/side +0, packed panel +1, u16 enemy ID +2. Terminator `0xF0`. |
| Normal rewards | `0x1100D4 + selected row * 40` | Twenty u16 entries per row; 377 rows checked. |
| Battle Mystery Data | `0x1D62C` | Six rows of eight u16 rewards, selected separately. |
| Navi behavior | `0xF2374`, ten per-behavior arrays | Each array has 23 pointers; `0x5C` bytes between arrays. State, pre-step, traits, stats, post-step, spawn and reaction hooks. |

The native stat getter `0x0800D158` implements the type/behavior/version lookup.
All 377 checked IDs resolve within the ROM. Mettaur ID 1 reaches `0x104FE4`,
with 40 HP/10 attack. Colonel ID `0x125`, type 1 and behavior 7, reaches `0xF8000`,
with 400 HP/30 attack. His state table reaches `0xF80E4`; the per-Navi stats
array independently points to the same `0xF8000`.
[Original table definitions](https://github.com/saschb2b/Mega-Man-Battle-Network-Cyberworld-Endless/blob/main/src/emu/bn5.h#L12),
[Navi hook arrays](https://github.com/saschb2b/Mega-Man-Battle-Network-Cyberworld-Endless/blob/main/src/emu/bn5.h#L297).

All 32 annotated bytes of 424 chip records match the independent
[Team Colonel chip table](https://github.com/StraDaMa/mmbn-chip-tables/blob/master/bn5c_chip_table.asm).
Cannon is 40, HiCannon 80 and Colonel chip ID 245 is 160. Reward row 367 has
BassAnly F in all twenty slots; row 372 has BigHook G. Both chip IDs agree with
that independent table.
[Reward roots and format](https://github.com/saschb2b/Mega-Man-Battle-Network-Cyberworld-Endless/blob/main/src/emu/bn5.h#L28).

The physical encounter-table scan decoded 89 distinct lists with 864
records/formations, plus all 105 story records. Two other entries belong to
the empty group described below. Restricting the random-battle check to the 99
defined maps gives 81 distinct lists and 856 records/formations, all with
valid pointers and terminators. This does not make every conditional battle
available at every story stage.

### Empty group 0x8B

The lists at `0x11F384` and `0x11F39C` are incompatible fragments in an empty
map group. Their pointers really are stored in group `0x8B`'s encounter
directory at `0x11F344`: selector 1 chooses the second fragment, and the other
15 physical selectors choose the first.

| Fragment | Native entity field at +12 | Stored pointer at +16 | Ending marker |
| --- | --- | --- | --- |
| `0x11F384` | `0x000049E2`, not a ROM pointer | `0x0811F3B1` | +20 |
| `0x11F39C` | `0x000049E2`, not a ROM pointer | `0x0811F3BA` | +20 |

Both embedded formations contain the player at (2,2) and enemy ID 1, Mettaur,
at (4,2) or (5,2). That explains the pointed-to data, but the native picker
cannot read these fragments as ordinary battle records: CPU `0x0810F7A0`
advances by 16 bytes, and its entity filter at `0x0810FA84` reads the pointer
at +12. Both fragments have condition 0, which passes; there is no separate
20-byte branch hidden behind that condition.

Group `0x8B` has no primary or alternate map descriptor, coordinate list or
enter/frame script list. The null entries are ROM `0x331F8`, `0x338F4`,
`0x33FF0`, `0x34F14` and `0x34F18`. It therefore has no defined ordinary
map-backed encounter path. The matching network tables contain 21 group
slots, so this was not an accidental scan past their end.
[Map definitions](https://github.com/saschb2b/Mega-Man-Battle-Network-Cyberworld-Endless/blob/main/docs/rom/bn5-world.md#L23),
[script lists](https://github.com/saschb2b/Mega-Man-Battle-Network-Cyberworld-Endless/blob/main/src/emu/bn5_music.h#L23).

These fragments do not define another live encounter format. The ordinary
map-backed picker uses the 16-byte layout above; a forced or debug route would
need its own reader.

## [05] Battle Network 6 Cybeast Gregar

USA Rev 0, 8 MiB, game code `BR5E`. Checked SHA256:
`572e113eeb53bb29cd9ff8acb9db265cfd48c5e509c8d0e6420b58e71e442cf2`.
SHA1 `89fe0bac4fd3d2ab1d2ca35e87ef8b1294a84cd6` also matches the
[Gregar-specific reference layout](https://github.com/saschb2b/Mega-Man-Battle-Network-Cyberworld-Endless/blob/main/src/core/rom.c#L23).
These offsets apply to Gregar USA.

| Data | Original ROM location | Reading notes |
| --- | --- | --- |
| Maps | `0x329A8` group-pointer table | The existing [map extractor](../../../Scripts/Extract-MegaMan-BN6-Maps.py#L29) records this separate field archive root. |
| Enemy ID triples | `0x182C4` | Version/type/behavior, stride 3. |
| Enemy version stats | Pointer root `0xF260` | Type and behavior pointers, then six-byte version records for HP/attack. |
| Enemy traits | Pointer root `0xF230` | Separate from version HP/attack records. |
| Navi behavior arrays | `0xF36D4` | Thirteen arrays of 25 pointers, `0x64` bytes apart, covering states and reaction hooks. |
| Chips | `0x21DA8`, stride 44 | Independently listed for Gregar USA in [StraDaMa's address table](https://github.com/StraDaMa/mmbn-chip-tables). |
| Random encounters | `0x20170` | Four story stages, each with real-world/network roots, then group/map lookups to 16-byte BattleSettings; entity pointer +12. |
| Normal rewards | `0xAC718` | Twenty u16 entries per selected reward row. |
| Battle Mystery Data | `0x211A0` | Separate reward groups for surviving battlefield Mystery Data. |

Gregar ID `0x173` selects type 1, behavior 20, version 0: stat record `0x104EB8`
stores 2,500 HP; the next row at `0x104EBE` stores 4,000 HP. The spawn
hook replaces final HP using its own four-entry table, described in the
[Gregar section](MegaManBattleFields.md#06-gregar-in-bn6). His state table
is `0x104F9C` and pre-step CPU Thumb entry is `0x0801AB41`. The 325 pointers
in the thirteen Navi arrays were checked within the ROM.
[Navi behavior definitions](https://github.com/saschb2b/Mega-Man-Battle-Network-Cyberworld-Endless/blob/main/src/emu/bn6_navis.h#L19).

The native ID getter `0x080182B4` multiplies by 3; stat getter `0x0800F23C`
follows the type/behavior pointers and multiplies version by 6. All 401 checked IDs
resolve within the ROM. Mettaur ID 1 reaches `0x10AF08`, with 40 HP/10 attack;
HeatMan ID `0x101` reaches `0xF3D58`, with 700 HP. Those base attack values do
not describe every move in a boss's behavior code.

All 32 annotated bytes of 411 consecutive chip records match the independent
[Gregar chip table](https://github.com/StraDaMa/mmbn-chip-tables/blob/master/bn6g_chip_table.asm).
Cannon is 40, HiCannon 100 and Gregar chip ID 312 at `0x25348` is 300 power.
All four story stages and 92 network-group arrays were followed, covering
779 distinct battle records/formations with valid pointers and terminators.
The check also covered 401 normal reward rows.
[Encounter layout](https://github.com/saschb2b/Mega-Man-Battle-Network-Cyberworld-Endless/blob/main/src/core/rom.c#L34),
[reward definitions](https://github.com/saschb2b/Mega-Man-Battle-Network-Cyberworld-Endless/blob/main/src/emu/bn6.h#L18).

## [06] Reward format

BN1 uses the embedded [five-pair reward format](MegaManBattleFields.md#battle-rewards).

For BN2-6 reward words, bits 14-15 select the reward kind:
0 means a chip, 1 zenny, 2 HP and 3 BugFrags where supported. Chip IDs use the
low nine bits; code uses bits 9-13, with 26 meaning `*`. Amount rewards use the
low 14 bits. The rank, current-HP band, random choice and special conditions
still come from native selection code. A table entry is not a drop percentage.
[Reward format reference](https://forums.therockmanexezone.com/mmbn-enemy-reward-data-t16841.html).

The native reward selector chooses a row before decoding the word. Keep that
selection separate from chip power, enemy HP and formation placement; those
values come from the other tables in each game's section.
