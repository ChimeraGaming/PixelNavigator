# Dragon Quest - Where the game data was found

[All games](../GameDataIndex.md) |
[Address key](../GameDataIndex.md#01-how-to-read-the-locations)

The GBC games use banked ROM pointers. DQ IV and V use disc archives; their
internal resources are reached through archive indexes rather than cartridge
offsets. The PS1 and PS2 decoders are separate.

## Contents

- [01] [Dragon Warrior I and II](#01-dragon-warrior-i-and-ii)
- [02] [Dragon Warrior III](#02-dragon-warrior-iii)
- [03] [Dragon Quest IV](#03-dragon-quest-iv)
- [04] [Dragon Quest V PS2](#04-dragon-quest-v-ps2)

## [01] Dragon Warrior I and II

USA, SGB Enhanced, GBC cartridge.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | ROM offset `0x3A9D + group * 3`, groups 1..53 | Each entry gives a pointer and bank; local map headers are 11 bytes. [Source](../../../Scripts/Extract-Dragon-Warrior-Maps.py#L55) |
| Enemy stats | ROM `0xD2CA6`, bank `0x34` CPU `0x6CA6`; 122 records of 18 bytes, IDs 1..122 | Both games share the table. [Fields and boss HP overrides](DragonQuestBattleData.md#01-dragon-warrior-i--ii---enemy-records). |
| Bosses | Same enemy table: DracoLord 39/40; Atlas 118, Bazuzu 119, Zarlox 120, Hargon 121, Sidoh 122 | Native HP overrides supply values above the stored byte. [Definitions and initializer](DragonQuestBattleData.md#01-dragon-warrior-i--ii---enemy-records). |
| Items and chests | Equipment power ROM `0xC3CB1`, 102 bytes; purchase/sale prices `0xC3D17`, 102 four-byte rows | Item-name pointers `0x38069`; extra name entries are quantity labels. [Equipment and shops](DragonQuestBattleData.md#02-dragon-warrior-i--ii---items-and-equipment); [chest state](../DragonQuest/DragonWarrior.md). |
| Graphics and palettes | Pointers and graphics-bank fields in each map header | Header +2 graphics pointer, +4 graphics bank, +5 metatiles, +7 attributes, +9 palette. [Source](../../../Scripts/Extract-Dragon-Warrior-Maps.py#L69) |

For banked addresses, file offset = bank * `0x4000` + CPU pointer - `0x4000`
in the switchable window.

## [02] Dragon Warrior III

USA, GBC. Bank numbers below are hexadecimal unless written as decimal.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | Bank `03`, CPU pointer table `0x4B0E`, 128 pointers | [Source](../../../Scripts/Extract-Dragon-Warrior-III-Maps.py#L111) |
| Enemy stats | ROM `0x42ADD`, bank `0x10` CPU `0x6ADD`; 170 records of 26 bytes | Names at `0x18135B`. Native loader computes `enemy ID * 26`; attack/defense use packed upper bits. [Fields](DragonQuestBattleData.md#03-dragon-warrior-iii---enemy-records). |
| Bosses | Same stat table: Baramos 134, Zoma 135/136, Divinegon 158, GranDragn 169 | [Named records and row offsets](DragonQuestBattleData.md#03-dragon-warrior-iii---enemy-records). |
| Item names | Bank `60`, CPU pointer table `0x5191` | [Source](../../../Scripts/Extract-Dragon-Warrior-III-Maps.py#L59) |
| Rewards | Bank 15 decimal: CPU tables `0x4413`, `0x4C07`, `0x5183`, `0x4FD7` | Table selected by reward kind; gold amount table at `0x533A`. [Source](../../../Scripts/Extract-Dragon-Warrior-III-Maps.py#L74) |
| Actors and animations | ROM `0x108000..0x128000` graphics; bank `1F`, CPU `0x771E` animation pointers | [Source](../../../Scripts/Extract-Dragon-Warrior-III-Maps.py#L207) |

Bank-plus-pointer locations must be converted before opening the ROM in a hex
editor.

## [03] Dragon Quest IV

PS1, English v1.3.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps and resource blocks | Original disc archive `HBD1PS1D.Q41` | [Source](../../../Scripts/Extract-Dq4-Native.py#L313). Follow indexed resource blocks, not a universal AREA filename. |
| Enemy stats | `HBD1PS1D.Q41` raw overlay +`0x0CD715E8`; 262 records of 44 bytes | Runtime `0x80152980`, decoded overlay +`0x50538`; compressed counterpart at archive +`0x0802063C`. [Fields and name references](DragonQuestBattleData.md#04-dragon-quest-iv---enemy-records). |
| Bosses | Same 44-byte definitions: Balzack IDs 180/181, Estark 188, Psaro forms 205..211, Eggra 247/248 and Chikira 249/250 | Definition IDs differ from Monster Book numbers. [Named boss examples](DragonQuestBattleData.md#04-dragon-quest-iv---enemy-records). |
| Items | Original executable `SLPM_869.16`: item records at file +`0x25E0`, stride 16; name reference at record +12 | Runtime table base `0x80019CE0`; resident Huffman text block ID `0x048C` at executable file +`0x97AC8`. The recorded name/accessor check establishes these locations, not every item-effect bit. [Asset consumer](../../../Scripts/Build-Dq4-Assets.py) |
| Geometry and textures | Resource blocks inside `HBD1PS1D.Q41` | [Scene exporter](../../../Scripts/Export-Dq4-Scenes.py); [Scene reader](../../../Android/source/com/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter.java) |

The extractor's example archive offset is a selected resource location, not
the start of all maps.

## [04] Dragon Quest V PS2

English v1.2, DQ Naming, based on `SLPM_655.55`.

For field layouts, chance tables and the code that reads them, use the
[Dragon Quest V battle-data reference](DragonQuestVData.md).

| Data | Original location | Notes and code |
| --- | --- | --- |
| Archive and maps | ISO-root `DATA.DAT`, header `EB2ChainDH` | 3499 index entries of 64 bytes: 48-byte name then offset, size, bucket and reserved u32 fields. [Source](../../../Scripts/Extract-Dq5-Native.py#L54) |
| Scenes and textures | FLSC scene and EBTX texture resources within the archive | [Source](../../../Scripts/Extract-Dq5-Scenes.py#L1); [MSET instance bindings](../../../Scripts/Build-Dq5-Scene-Bindings.py) |
| Enemy stats | `DATA/BTL/btldata.dat`, section 0 `CPRA`; array at file `0x4EF0`, 244 rows of 72 bytes | Name +2..23, agility/attack/defense +`0x18`/+`0x1A`/+`0x1C`, HP/MP +`0x1E`/+`0x20`, XP/gold +`0x22`/+`0x24`. [Record layout](DragonQuestVData.md#02-enemy-records). |
| Bosses | Same 244-row enemy array | Gema has rows 44, 87, 235; Ibuul230; Mildrath231..234. A name can have several battle definitions. |
| Enemy actions | Six action IDs at enemy +`0x2A..0x34` | Native selection reads these as signed 16-bit IDs and passes them to the action handler. [Code path](DragonQuestVData.md#04-enemy-actions). |
| Drops | Enemy item ID +`0x26`, rate selector +`0x28` | [Drop probabilities and alternate path](DragonQuestVData.md#05-drop-rates). |
| Recruitment | Enemy class +`0x44`, party-template ID +`0x46` | Rates depend on the matching roster count. [Recruitment tables](DragonQuestVData.md#06-recruitment-rates). |
| Party templates | `CPRA` section +`0x20`, file `0x120`, 87 rows of 160 bytes | Names start at row +4. The enemy's +`0x46` field links to these templates. |
| Item names | `btldata.dat`, section 1 `IMPR`, array at file `0x9420` | 260 rows of 160 bytes; names +24..47. [Source](../../../Scripts/Build-Dq5-Item-Names.py#L7). |
| Actor models | SKMD resources inside `DATA.DAT` | [Source](../../../Scripts/Extract-Dq5-Actors.py#L1) |

Compressed archive blocks use `A3DATA Ver0.2s`. Generated scene meshes and
atlas JSON are later exports, not extra files inside the ISO.
