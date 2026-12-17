# NES dungeon games - Where the game data was found

[All games](../GameDataIndex.md) | [Address key](../GameDataIndex.md#01-how-to-read-the-locations)

Keep three location types separate: a PRG offset after removing the 16-byte
iNES header, a bank-relative offset, and a CPU address with its selected bank.
The original loader routines below run in local test interpreters; their CPU
entry addresses are not table file offsets.

## Contents

- [01] [The Bard's Tale](#01-the-bards-tale)
- [02] [Dragon Wars](#02-dragon-wars)
- [03] [Might and Magic](#03-might-and-magic)
- [04] [Pool of Radiance](#04-pool-of-radiance)
- [05] [Swords and Serpents](#05-swords-and-serpents)
- [06] [Wizardry Proving Grounds](#06-wizardry-proving-grounds)
- [07] [Wizardry Knight of Diamonds](#07-wizardry-knight-of-diamonds)
- [08] [Wizardry Legacy of Llylgamyn](#08-wizardry-legacy-of-llylgamyn)

## [01] The Bard's Tale

USA. NES bank sizes here are 16 KiB.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | PRG bank 1: CPU pointer table `0x80DC`, pointing to `0x80FC + level * 128` | 16 levels. Original loader `0x8052..0x80D9` expands five maze layers into RAM `0x7D80..0x7FFF`. [Source](../../../Scripts/Extract-Bards-Tale-Maps.py#L18) |
| Enemy stats | PRG `0x12B19` definition-pointer table (16 KiB bank 4, CPU `0xAB19`); names at PRG `0x1B8A6` (bank 6, CPU `0xB8A6`) | 87 pointer slots contain 75 nonzero entries and 74 distinct 16-byte definitions. HP and XP use big-endian words. [Record fields](DungeonEnemyData.md#01-the-bards-tale). [Native enemy/art path](../../../Scripts/Extract-Bards-Tale-Battle-Art.py) |
| Bosses | Mangar is enemy ID 86; its definition pointer is bank 4 CPU `0xB057` | The recorded original initialization produced HP 3154. Fixed encounter groups are selected by maze event handlers through fixed-bank CPU table `0xD0A3`. [Source](../../../Scripts/Verify-Bards-Tale-Events.py#L45) |
| Items and events | Bank 2 CPU `0x9C00` item-name pointer table; bank 3 CPU `0x9A36..0x9A3B` unique-item IDs | Name lookup CPU `0xDD23`; unique grant bank 3 `0x98D6..0x99F4`. These are name/quest tables, not a full equipment-stat decoder. [Source](../../../Scripts/Verify-Bards-Tale-Unique-Items.py#L28) |
| Battle graphics | Original graphics loader `0xC4C1..0xC4D3`, with CHR/OAM data | [Battle-art decoder](../../../Scripts/Extract-Bards-Tale-Battle-Art.py) |
| Random loot | Bank 5 CPU `0xB814` thresholds and `0xB897` raw item table | Recorded selector `0xB7DB..0xB811`; generated after combat on eligible mazes. This is not a static chest-placement table. [Reward lifetime](../../../Scripts/Verify-Bards-Tale-Reward-Lifetime.py) |

Decoded layer buffers are runtime output. Use the ROM pointer table to find
the original map bytes.

## [02] Dragon Wars

USA prototype. Map banks below are 16 KiB.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | PRG banks 2 and 3: CPU pointer table at `0x8000 + index * 2` | Maps 0..21 use bank 2; remaining maps use bank 3. Header is width/height/flags, then two bytes per cell. [Source](../../../Scripts/Extract-Dragon-Wars-Maps.py#L7) |
| Enemy stats | 16 KiB PRG bank 6 CPU `0x8EE0`, PRG `0x18EE0 + enemy ID * 16` | 256 slots, 224 nonzero. +0 model, +1 palette, +2..3 HP. Enemy names use the encounter ID separately at bank 5 CPU `0x9800 + ID * 16`. [Definition and name readers](DungeonEnemyData.md#06-dragon-wars) |
| Bosses | Scripted encounters in banks 10/11; Namtar calls in area 27 CPU `0xA6C0`, `0xA72F` and area 29 CPU `0xB548`, `0xB577`, `0xB59D` | Namtar uses ID 107, or 235 through the native +128 selector; stored HP is 512 / 640. The index also locates Mystalvision, Enkidu, Old Jack and Buck Ironhead. [Named encounters and exact script links](DungeonEnemyData.md#06-dragon-wars) |
| Items and treasures | 16 KiB bank 1 CPU `0xB317` treasure-group pointers, 95 groups; bank 5 CPU `0x8000` item names, stride 16 | Treasure lists end with `0xFF`; bank 5 CPU `0x9800` holds enemy names. [Source](../../../Scripts/Extract-Dragon-Wars-Treasures.py#L10) |
| Graphics | Original fixed-bank CPU `0xC3DB` OAM builder, `0xC4D6` palettes, `0xC1BF` sprite-data path; MMC3 CHR banks | The model/palette pair comes from the enemy record. The renderer follows the original bank switching instead of using a single flat sprite table. [Source](../../../Scripts/Extract-Dragon-Wars-Art.py#L50) |

The map tool checks the original header routine at `0xC6A7` and cell-address
routine at `0xC886` against the exported data.

## [03] Might and Magic

USA. Bank numbers below refer to 8 KiB PRG banks.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | PRG offset `0x38E00`, 55 records of 78 bytes | Bank/slot bytes +74/+75 select 512-byte wall blocks. [Source](../../../Scripts/Extract-Might-Magic-Nes-Maps.py#L11) |
| Enemy records | 8 KiB PRG bank 12 +`0xA66 + enemy ID * 17`, 196 records; name pointers at bank 12 CPU `0x80D5` | HP initializes from record byte +2 plus a native roll 1..8, modulo 256; original initializer bank 29 CPU `0xAB7A`. [All 17 fields](DungeonEnemyData.md#02-might-and-magic). [Source](../../../Scripts/Verify-Might-Magic-Nes-Battle.py#L57) |
| Bosses | Original map scripts select the ordinary enemy definitions; Okrim ID 194 at PRG `0x19748`, Demon King ID 180 at `0x1965A` | The map-script bank/entry directory is PRG `0x3A1B7`. Sheltem's named row has zero combat parameters; follow its event code. [Definitions and script route](DungeonEnemyData.md#02-might-and-magic). |
| Items and rewards | 8 KiB bank 14 CPU `0x80E4 + (item ID - 1) * 11` details; CPU `0x8BD9` name pointers | 255 item IDs, name strings terminated by `0xFF`. Original loader CPU `0x8049`. [Source](../../../Scripts/Extract-Might-Magic-Nes-Items.py#L15) |
| Battle graphics | Original battle-art routine, CHR and OAM resources | [Battle-art decoder](../../../Scripts/Extract-Might-Magic-Nes-Battle-Art.py) |

The 17-byte definition supplies starting parameters. HP initialization and
event handling explain how those values become a particular encounter.

## [04] Pool of Radiance

USA. Bank numbers below refer to 8 KiB PRG banks.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | Logical-map bank translation at PRG bank 63 +`0x1BD6` | Map metadata is banked; the native getter is CPU `0x831E`. [Source](../../../Scripts/Extract-Pool-Radiance-Maps.py#L28) |
| Enemy stats | 8 KiB PRG banks 12/13, 108-byte original actor templates | IDs 1..66: bank 12 +`(ID - 1) * 108`; IDs 67..116: bank 13 +`(ID - 67) * 108`. These locate original templates; they are distinct from 117-byte live roster records. [Source](../../../Scripts/Extract-Pool-Radiance-Actors.py#L6) |
| Bosses | Tyranthraxus-named actor templates: IDs 69 and 75, bank 13 CPU `0xA0D8` and `0xA360` | Both names and original template pointers were checked against the actor export. This locates the two records without claiming they share one encounter script. [Source](../../../Scripts/Extract-Pool-Radiance-Actors.py#L6) |
| Items | PRG bank 54, 226 templates of 23 bytes; names in bank 55, loot in bank 53 | [Source](../../../Scripts/Extract-Pool-Radiance-Items.py#L6). Original item-copy routine at CPU `0xDB1A`. |
| World events and scripts | Fixed 8 KiB bank 63 +`0x134B` region-to-logical-bank table; +`0x1BD6` physical-bank translation | Script-engine bank 59: entry high bytes at +`0xEA3`, opcode handler low/high tables +`0xEC1`/+`0xEFF`. Wilderness terrain is bank 17 +`0x1510`, 48 by 45 cells. [Source](../../../Scripts/Extract-Pool-Radiance-Scripts.py#L4); [Source](../../../Scripts/Extract-Pool-Radiance-World.py#L6) |
| Battle graphics | Native background-metatile and OAM/CHR rendering paths | [Unit renderer](../../../Scripts/Extract-Pool-Radiance-Units.py) |
| Actor names | 8 KiB bank 13 split pointer tables at +`0x1517` and +`0x158B` | Template byte +1 selects the name; strings use terminator 182. CPU pointers are mapped into the `0xA000` window. [Source](../../../Scripts/Extract-Pool-Radiance-Actors.py#L6) |

The actor extractor locates the original ROM templates. The unit renderer
uses their loaded 117-byte roster copies to reproduce the battle scene. Its
capture filenames are local research inputs, not game files.

## [05] Swords and Serpents

USA. Bank numbers below refer to 16 KiB PRG banks.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | PRG `0x1570..0x356F`, 16 floors of 512 bytes | Bank 0 CPU `0x9570 + floor * 512`; native tile getter `0xC64C`. [Source](../../../Scripts/Extract-Swords-Serpents-Maps.py#L27) |
| Enemies | Fixed bank 7 CPU `0xE4F2 + floor * 2` points into bank 3; count byte then 16-byte records | 83 definitions across 16 floor lists. +0 graphics, +1 attack-roll base, +2 defense-roll base, +3 initiative, +4 HP, +5 normal XP input, +6/+7 defense masks. [Full native field notes](DungeonEnemyData.md#07-swords-and-serpents) |
| Bosses | Floor index 15, tile (8,8): bank 5 entry `0xAAC7` points to type-22 script `0xBE0B`; final definition bank 3 CPU `0xBA2E`, PRG `0xFA2E` | Native `0xF92D` selects local enemy ID 0, count 1. Stored HP is 250; the victory path overrides the normal reward with 5,000 gold and 5,000 XP. [Serpent event, stats and rewards](DungeonEnemyData.md#07-swords-and-serpents) |
| Items and spells | Bank 6: item table at +0, 61 records of 22 bytes; spells at +`0x53E`, 16 records of 21 bytes | First 12 bytes of each record contain the name. [Source](../../../Scripts/Extract-Swords-Serpents-Data.py#L6) |
| Locks and claims | Bank 6 +`0x21AD` locked doors; bank 3 +`0x3A7E` claim points | Claim table has 259 rows, terminated by `0xFF`; runtime claim bits are separate. [Source](../../../Scripts/Extract-Swords-Serpents-Data.py#L10) |
| Graphics | Original fixed-bank CPU `0xD067` model/variant loader and `0xD0C0` OAM builder | The extractor feeds the model/palette pair from each encounter record into the original loader, captures PPU uploads and draws OAM in native order. It does not identify one flat graphics-table root. [Source](../../../Scripts/Extract-Swords-Serpents-Battle-Art.py#L28) |
| Pickup locations | Same bank 5 event lists: type 5 items, type 6 spells, type 19 ruby treasure and type 20 ruby sword | Follow the native script pointer for each tile, then resolve the item/spell ID through bank 6. This is separate from the already-collected claim bits. [Source](../../../Scripts/Extract-Swords-Serpents-Events.py#L21) |

Both offsets in the locks/claims row are bank-relative. Do not add the same
bank base to both.

## [06] Wizardry Proving Grounds

USA. ROM file offset = PRG offset + the 16-byte iNES header for this image.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | Selected map bank: CPU wall pointer `0x9A40 + (floor - 1) * 400` | The banked loader at CPU `0x8000..0x805D` supplies floor/event pointers. [Source](../../../Scripts/Extract-Wizardry-Nes-Maps.py#L12) |
| Enemy records | PRG `0x14000 + enemy ID * 128`, 101 records | The native loader copies 111 bytes per row. [Name, dice, attack, treasure, spell and XP fields](DungeonEnemyData.md#03-wizardry-proving-grounds). [Source](../../../Scripts/Extract-Wizardry-Nes-Enemies.py#L11) |
| Bosses | Werdna ID 96 at PRG `0x17000`; floor 10, (17,3), raw event type 36 (`0x24`) | Murphy's ghost ID 77 uses raw type 12 (`0x0C`), floor 1 (13,5). CPU `0xD857` handles that fixed-fight route. Raw types differ from handler-table indices. [Boss records](DungeonEnemyData.md#03-wizardry-proving-grounds). [Source](../../../Scripts/Research-Wizardry-Nes-Rewards.py#L108) |
| Items and rewards | PRG `0x10100 + item ID * 64` original item records | Reward-name length at record +17, text begins +18. Raw floor event types 10 and 32 select item IDs through their parameter bytes. [Source](../../../Scripts/Research-Wizardry-Nes-Rewards.py#L45) |
| Sprites | Original enemy loader CPU `0x8000..0x80C6`, with CHR/OAM portraits | [Source](../../../Scripts/Extract-Wizardry-Nes-Enemies.py#L16) |
| Enemy HP initialization | Original CPU `0xE0D0` HP dice routine, using the original 128-byte enemy definitions | HP is generated from the definition, not stored as a universal fixed max-HP number. The replay checks original `0xE02D..0xE0A9` setup and `0xCF2A` data copy. [Source](../../../Scripts/Verify-Wizardry-Nes-Battle.py#L28) |

The enemy loader is run with the appropriate bank and captured state. Its
entry address is not the PRG enemy-record offset.

## [07] Wizardry Knight of Diamonds

USA, scenario II. This and Legacy have distinct enemy layouts.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | PRG `0x12000..0x13FFF`; bank 9 CPU `0x800E + (floor - 1) * 1200` | Six floor records. [Source](../../../Scripts/Extract-Wizardry-Scenarios.py#L10) |
| Enemy names and portraits | PRG `0xC000` pointer table; pointers mapped as `0xC000 + CPU pointer - 0x8000` | 90 variable-length definitions; four-byte name header, then combat fields. Stored length is `30 + 3 * attack_count`. [Fields and HP rules](DungeonEnemyData.md#04-knight-of-diamonds-and-legacy-of-llylgamyn). [Source](../../../Scripts/Extract-Wizardry-Scenario-Enemies.py#L13) |
| Bosses | Original floor event records and encounter index layer (floor +800 bytes) | Event type 16 checks encounter eligibility via CPU `0xA760` and loaded flags `0x7500 + index`. The five magic-equipment guardians are IDs 85..89; their records and initialized HP are in the [guardian list](DungeonEnemyData.md#05-boss-and-guardian-records). [Source](../../../Scripts/Verify-Wizardry-Scenario-Gates.py#L40) |
| Items and events | PRG `0x10000 + item ID * 31`, 138 item records; event records at `0x84FB + (floor - 1) * 64` | Item record begins with a CPU name pointer into the same ROM bank. Floor events are 16 four-byte records, selected by map-cell event index. [Source](../../../Scripts/Verify-Wizardry-Scenario-Events.py#L31); [Source](../../../Scripts/Extract-Wizardry-Scenarios.py#L7) |
| Sprites | Original MMC3 banked loader and CHR/OAM data | [Source](../../../Scripts/Extract-Wizardry-Scenario-Enemies.py#L9) |

Bank numbers in the map decoder use 8 KiB units. Knight's enemy table is
physical bank 6, mapped at CPU `0x8000`; the pointer formula above keeps
that CPU window separate from the PRG offset.

## [08] Wizardry Legacy of Llylgamyn

Japan, scenario III, with MrRichard999 English v1.1. The registered
profile says USA; the original image used for these table locations is
the translated Japanese build identified in the [enemy reference](DungeonEnemyData.md#04-knight-of-diamonds-and-legacy-of-llylgamyn).

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | PRG `0x12000..0x13FFF`; bank 9 CPU `0x800E + (floor - 1) * 1200` | Six floor records. [Source](../../../Scripts/Extract-Wizardry-Scenarios.py#L10) |
| Enemy names and portraits | Enemy/name pointers resolved from PRG `0x14000 + CPU pointer - 0x8000` | 78 variable-length definitions with a 50-byte name header. Stored length is `76 + 3 * attack_count`. [Combat fields](DungeonEnemyData.md#04-knight-of-diamonds-and-legacy-of-llylgamyn). [Source](../../../Scripts/Extract-Wizardry-Scenario-Enemies.py#L38) |
| Bosses | Guardian encounter event types 8, 34 and 36 in the original floor-event records | Crystal gates use CPU `0xB737`/`0xB72B`; guardian dispatch `0xBA42` checks native encounter state and the Neutral Crystal. L'kbreth is ID 77, definition PRG `0x159A0`. Its HP-count sentinel 100 initializes to 40 in this build. [HP rules](DungeonEnemyData.md#04-knight-of-diamonds-and-legacy-of-llylgamyn). [Source](../../../Scripts/Verify-Wizardry-Scenario-Gates.py#L30) |
| Items and events | PRG `0x10000 + item ID * 2` item-name pointers, 110 IDs; floor events at `0x853B + (floor - 1) * 64` | Name pointers resolve against PRG `0x10000` mapped at CPU `0x8000`; names occupy 16 bytes. Events are four-byte records selected by map-cell index. [Source](../../../Scripts/Verify-Wizardry-Scenario-Events.py#L31); [Source](../../../Scripts/Extract-Wizardry-Scenarios.py#L7) |
| Sprites | Original Legacy MMC3 sprite loader with CHR/OAM resources | [Source](../../../Scripts/Extract-Wizardry-Scenario-Enemies.py#L38) |

The two scenario profiles share an atlas format in the app, not
interchangeable original enemy tables.
