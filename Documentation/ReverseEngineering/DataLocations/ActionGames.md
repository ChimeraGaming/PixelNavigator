# Action games - Where the game data was found

[All games](../GameDataIndex.md) | [Address key](../GameDataIndex.md#01-how-to-read-the-locations)

This covers Castlevania, Dragon Ball Z, Metroid, Mega Man, Zelda, Golden Sun,
Kingdom Hearts, Jak and Daxter, and Mario. Symbol names refer to the matching
reference metadata/disassembly when the extractor uses one. A live-memory
location is identified as such in its row.

[Battle Network record fields and boss attacks](MegaManBattleFields.md)

## Contents

- [01] [Castlevania Circle of the Moon](#01-castlevania-circle-of-the-moon)
- [02] [Castlevania Aria of Sorrow and Harmony of Dissonance](#02-castlevania-aria-of-sorrow-and-harmony-of-dissonance)
- [03] [The Legacy of Goku](#03-the-legacy-of-goku)
- [04] [The Legacy of Goku II](#04-the-legacy-of-goku-ii)
- [05] [Buu's Fury](#05-buus-fury)
- [06] [Classic NES Series Metroid](#06-classic-nes-series-metroid)
- [07] [Metroid Fusion](#07-metroid-fusion)
- [08] [Metroid Zero Mission](#08-metroid-zero-mission)
- [09] [Battle Network 1](#09-battle-network-1)
- [10] [Battle Network 2](#10-battle-network-2)
- [11] [Battle Network 3 Blue](#11-battle-network-3-blue)
- [12] [Battle Network 4 Red Sun](#12-battle-network-4-red-sun)
- [13] [Battle Network 5 Team Colonel](#13-battle-network-5-team-colonel)
- [14] [Battle Network 6 Cybeast Gregar](#14-battle-network-6-cybeast-gregar)
- [15] [Oracle of Ages](#15-oracle-of-ages)
- [16] [Oracle of Seasons](#16-oracle-of-seasons)
- [17] [A Link to the Past GBA](#17-a-link-to-the-past-gba)
- [18] [The Minish Cap](#18-the-minish-cap)
- [19] [Golden Sun](#19-golden-sun)
- [20] [Chain of Memories](#20-chain-of-memories)
- [21] [The Precursor Legacy](#21-the-precursor-legacy)
- [22] [Jak II, Jak 3 and The Lost Frontier](#22-jak-ii-jak-3-and-the-lost-frontier)
- [23] [Super Mario Bros Deluxe](#23-super-mario-bros-deluxe)

## [01] Castlevania Circle of the Moon

USA, GBA. Numeric locations below are ROM file offsets.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps and actor placements | `0x66EB08` room-origin pointers; `0xD9A40` room-descriptor pointers | Room descriptors are 28 bytes; actor placement records are 12 bytes. [Source](../../../Scripts/Extract-Cotm.py#L39) |
| Enemy stats | `0xCB2B8 + enemy ID * 20` | HP is u16 at record +2. [Source](../../../Scripts/Extract-Cotm.py#L32) |
| Bosses | Same 20-byte enemy records; boss IDs mapped separately to collection flags | The `BOSSES` map identifies ten IDs/flags. [Source](../../../Scripts/Extract-Cotm.py#L11) |
| Items | Actor placement records reached through each room descriptor | Includes stat upgrades, relics, DSS cards and candles. [Source](../../../Scripts/Extract-Cotm.py#L55) |
| Sprites | `0xCDAA8 + enemy * 16` graphics/palettes; `0xCD400 + enemy * 12` animations/shapes | [Source](../../../Scripts/Extract-Cotm-Sprites.py#L21) |

Some boss artwork is read from existing sprite sheets by the artwork tool; the
ROM sprite decoder is not the provenance of every boss image.

## [02] Castlevania Aria of Sorrow and Harmony of Dissonance

Separate USA Rev 0 GBA profiles, decoded with DSVEdit game-specific
definitions.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | Aria: GBA ROM pointer literal `0x08001990`; Harmony: `0x08001EC8` | Each game hard-codes one area. DSVEdit reads the pointer literal there, then follows sector/room pointers. These are literals in code, not starts of two ordinary area arrays. [Source](../../../Scripts/Extract-Castlevania.rb#L8) |
| Enemy stats | Aria: GBA ROM `0x080E9644`; Harmony: `0x080C7E38`; both stride 36 bytes | Aria HP/MP/EXP are u16 at +12/+14/+16, attack/defense bytes +19/+20. Harmony HP/EXP are u16 +12/+14, level byte +16, defense byte +17 and four attack u16 values at +20/+22/+24/+26. [HoD fields and damage formula](#harmony-of-dissonance-enemy-defense-and-attacks); [extraction entry](../../../Scripts/Extract-Castlevania.rb#L7). |
| Bosses | The same enemy DNA tables, with per-game `BOSS_ID_TO_BOSS_INDEX` mappings | Aria examples: Creaking Skull ID `0x21`, Death `0x6B`, Chaos `0x70`. Harmony: Giant Bat `0x09`, Death `0x56`, Pazuzu `0x49`. HoD's boss-index map identifies these entries. [Source](../../../Scripts/Extract-Castlevania.rb#L7) |
| Items and pickups | Aria GBA ROM: consumables `0x08505B3C`, weapons `0x08505D3C`, armor `0x085063B0`; Harmony: `0x084B24A4`, `0x084B25F4`, `0x084B2660` | Aria has 32/59/45 records of 16/28/20 bytes; Harmony has 28/9/128 records of 12 bytes. Pickup placements remain in room entity lists. [Source](../../../Scripts/Extract-Castlevania.rb#L7) |
| Sprites | Aria icon palettes `0x082099FC`, graphics `0x081C5E00` / `0x081C7E04` / `0x081C9E08`; Harmony palettes `0x08124104`, graphics `0x080E8A04` / `0x080EAA08` / `0x080ECA0C` / `0x080EEA10` | These identify item-icon resources. Enemy animation and graphics use the separate reference sprite/sprite-info decoders. The addresses in this graphics row use the GBA ROM window. [Source](../../../Scripts/Extract-Castlevania.rb#L7) |
| Other item tables | Harmony GBA ROM: spellbooks `0x084B2C60`, relics `0x084B2C74`, furniture `0x084B2CA4` | Four-byte records, counts 5/12/31. Aria red/blue/yellow soul tables are `0x080E1598` / `0x080E192C` / `0x080E1B08`. These roots come from the matching USA DSVEdit definitions. |

The table roots and field sizes above come from the matching USA
`aos_constants.rb` and `hod_constants.rb` definitions used by DSVEdit. They
locate original ROM data; the Ruby wrapper is the public extraction entry.
These are GBA games even though the helper package is named `castlevaniadsv`.
Both profiles have separate links in the main lookup.

### Harmony of Dissonance enemy defense and attacks

USA Rev 0, game code `ACHE`, 8 MiB. SHA256
`85e0a40de22783badbbc95d6bcad68a3a25d0916c4111956213f8281358a61db`.
The enemy DNA records occupy ROM **`0xC7E38..0xCA160`**, 250 stored
records of **36 bytes**. The active base pointer is kept at RAM
`0x03002B10`; startup can select CPU ROM `0x080C7E38` or `0x080C8FCC`.
The latter is the start of the stored array's second 125-record half.
Use the selected base when following a live enemy's ID.

The [DSVEdit format](https://github.com/LagoLunatic/DSVEdit/blob/master/constants/hod_constants.rb#L121-L150)
locates the enemy records. CPU **`0x0803127C`** reads the defense byte at +17
and subtracts it from the incoming attack strength before calculating damage.
CPU `0x0803137A` later subtracts
the result from the enemy's HP.

| Offset | Size | Contents |
| --- | --- | --- |
| +0 | pointer | Creation routine |
| +4 | pointer | Update routine |
| +8 | 2 bytes | Drop 1 item and item type |
| +10 | 2 bytes | Drop 2 item and item type |
| +12 | u16 | Base HP |
| +14 | u16 | Experience |
| +16 | byte | Level |
| +17 | byte | Defense term used in incoming-damage calculation |
| +18 | byte | Drop 1 chance |
| +19 | byte | Drop 2 chance |
| +20 | u16 | Attack power, slot 0 |
| +22 | u16 | Attack power, slot 1 |
| +24 | u16 | Attack power, slot 2 |
| +26 | u16 | Attack power, slot 3 |
| +28 | 4 bytes | One attack-type mask for each of slots 0-3 |
| +32 | byte | Resistance mask |
| +33 | byte | Weakness mask |
| +34 | 2 bytes | Zero tail bytes in this image |

#### How defense affects damage

Let `A` be the incoming strength returned by CPU `0x08077BD4`, and `D`
the enemy's defense byte. Before the later damage modifiers, the native
calculation is:

```text
t = clamp(A - D, -128, 63)
u = t + 64
scale = u - (u >> 2) + 32
damage = (A * scale) >> 8
```

The shifts are signed arithmetic shifts. For example, strength 40 against
defense 20 gives 14 before the later modifiers. Weakness, resistance and
critical-hit handling can change that value; the final damage has a minimum
of 1. Defense is therefore a term in the formula, not a flat amount removed
from the displayed damage.

#### Choosing an enemy attack

CPU **`0x08032348`** reads the power at `record +20 + slot * 2`.
CPU **`0x08032370`** reads its type mask at `record +28 + slot`.
Concrete native callers use all four slots: slot 1 at `0x0805B342`, slot 2
through `0x080934F4`, and slot 3 at `0x08064DEE`; slot 0 is the ordinary
starting selection. The power and type enter a damage packet that reaches
CPU `0x08076F8C`, which also checks the player's resistance.

For example, Death's record at ROM `0xC8A50`, ID `0x56` in the first half,
stores powers **115/126/136/105**, with type masks **0/4/0/0**. These are
four attack slots; the caller determines which move uses each one.

The helper's range check also accepts selector 4, which would overlap the
type bytes. That loose check alone does not establish a fifth power slot.

## [03] The Legacy of Goku

USA Rev 0, ALGE, GBA.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | Per-map original ROM pointers retained in `objects/catalog.json`: `descriptorAddress`, `subdescriptorAddress`, `actorTableAddress` | Map 0: GBA ROM descriptor `0x081C7C48`, subdescriptor `0x081C9214`, actor table `0x081C84D0`. The catalog preserves pointers for all 42 maps. [Original-pointer catalog](../../../Assets/app-assets/games/dragon_ball_z_legacy_of_goku/objects/catalog.json#L1) |
| Enemy stats | ROM `0x6B6094`, 35 slots of 64 bytes | 34 named rows and an empty final slot. HP is +0x38; native constructor CPU `0x08006D90` bounds IDs 0-34. [Combat table](DragonBallData.md#01-the-legacy-of-goku) |
| Bosses | The same combat table at ROM `0x6B6094` | Raditz is ID 4; Frieza forms are IDs 26-29. Names are original pointers at +4. [Boss rows](DragonBallData.md#enemies-and-bosses) |
| Items | ROM `0x5C224C`, 34 pickup definitions of 24 bytes; placed records retained per map | Definitions include graphics, collection handler +0x0C, inventory-use handler +0x10 and optional text +0x14. The 34 types also include scenery and quest objects. [Definitions and native effects](DragonBallData.md#pickups) |
| Sprites | ROM addresses in catalog fields `animationTableAddress`, `resourceAddress`, `paletteAddress` | Animation entries are four directional pointers; descriptors contain x/y/width/height and a graphics pointer. [Source](../../../Scripts/Extract-Legacy1-Sprites.py#L19) |
| Triggers | Map subdescriptor +`0x18` count, +`0x1C` pointer table; map 0 table at GBA ROM `0x086B2CA0` | 362 recorded trigger regions over 42 maps retain original source and callback addresses. These are engine trigger regions, not item/NPC placements. [Trigger catalog](../../../Assets/app-assets/games/dragon_ball_z_legacy_of_goku/objects/triggers.json#L11) |

The catalog is an earlier export, not a named file in the GBA cartridge. Its
saved original addresses let a reader return to the actual ROM records, even
though the public sprite tool does not reconstruct every initial table root.

## [04] The Legacy of Goku II

USA Rev 0, ALFE, GBA. ROM file offsets unless prefixed with a GBA address.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | ROM `0x409368`, 327 map records of 56 bytes; resource descriptors reference GBA ROM `0x084DF574` | Map records point to triggers, scripts, pickups and content resources. World-map descriptor `0x5C0814`. [Directory](DragonBallData.md#02-the-legacy-of-goku-ii); [renderer](../../../Scripts/Extract-Legacy2.py#L146) |
| Enemy stats | ROM `0x6D56AC`, 109 records of 24 bytes | HP +4, initial behavior +8, STR/POW/END +0x0C..0x0E, defeat-node pointer +0x14. Native handler CPU `0x0800E77E` connects 666 map placements to this table. [Stat fields](DragonBallData.md#enemy-stats-and-scouter-names) |
| Bosses | Combat table `0x6D56AC`; Scouter links at `0x6F8E40`, 128 records of 20 bytes | Scouter +0x10 supplies the combat-stat ID. Cell entry 11 links to stat 60 with HP 5,210; later fights use separate rows. [Boss/name links](DragonBallData.md#enemy-stats-and-scouter-names) |
| Items and pickups | ROM `0x6ADE24`, 50 item definitions of 56 bytes | Name/description IDs +4/+6, carry limit +3, menu-use pointer +0x30 and pickup pointer +0x34. Map placement records remain separate. [Item layout](DragonBallData.md#items) |
| Graphics and palettes | `0x1DA4C8` background palette, `0x1DA6C8` object palette; native OAM descriptors found by scan | [Source](../../../Scripts/Extract-Legacy2.py#L87) |

The map directory and the renderer's resource-descriptor scan describe different
parts of the original format. The directory supplies the authored map records;
the scan follows the graphics used to draw them.

## [05] Buu's Fury

BG3E, GBA. The supplied image has SHA-1
`e65738e9d67688309f09811a54f495523ec9aada`; the linked guide pins its offsets
to that image rather than assuming the public disassembly's retail hash.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | ROM `0x8E2E0..0x945C0`, 452 map records of 56 bytes | Native zone/area lookup CPU `0x080089FC`; count helper `0x080125E0` returns 452. Map +0x2C points to its content stream. [Original directory](DragonBallData.md#map-directory) |
| Enemy stats | ROM `0x711274..0x7122DC`, 150 records of 28 bytes | 1,559 authored enemy placements use handler CPU `0x0800FD54` and stat IDs 0-149. HP +4 becomes fixed-point live HP by shifting left ten. [Stats and units](DragonBallData.md#enemy-and-boss-stats) |
| Bosses | The same original combat table at ROM `0x711274` | Boss construction and defeat logic follow the row's behavior selector and defeat-node pointer. This is shared combat data, not a second boss-only table. [Native readers](DragonBallData.md#enemy-and-boss-stats) |
| Items | ROM `0x3BD2F8..0x3BE3D4`, 83 item definitions of 52 bytes; map pickup records retained separately | Food, keys and exhibits: four text indices, graphics, price and optional script +0x30. Native inventory loop CPU `0x080164D0` supplies the 83-item bound. Equipment has 162 separate 44-byte slots at `0x6F82EC` (158 equipment plus four None definitions). [Equipment fields](DragonBallData.md#equipment). [Definitions](DragonBallData.md#food-key-items-and-exhibits); [placed pickups](../../../Assets/app-assets/games/dragon_ball_z_buus_fury/items/map_items.json#L2) |
| Sprites | Live OAM `0x07000000`, object VRAM `0x06010000`, object palettes `0x05000200` | [OAM reader](../../../Android/smali_classes9/com/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader.smali#L88). These are hardware memory regions, not ROM table offsets. |

The app reads the active descriptor at RAM `0x03001A30`, area state at
`0x0300197C` and camera at `0x030019CC`. Those are live values; the directory
above is the original cartridge data. A generic chest label in the placement
catalog does not establish its scripted contents.

## [06] Classic NES Series Metroid

USA / Europe Rev 0, FMRE GBA wrapper. Locations are within its decoded NES
data capture.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | NES banks 1..5: CPU pointers at `0x959A` rooms, `0x959C` structures, `0x959E` macros | The script reads decoded data from `0-ram.bin`; it does not locate these tables in the compressed GBA ROM. [Source](../../../Scripts/Extract-Classic-Metroid.py#L23) |
| Enemy stats | Region-bank CPU `0x962B..0x963A` health bytes | [Source](../../../Scripts/Extract-Classic-Metroid.py#L112) |
| Bosses | Kraid bank 4 room 29, HP byte CPU `0x9633`; Ridley bank 5 room 18, HP byte `0x9634` | Initial HP 96/140. Mother Brain uses bank 3's counter branch at CPU `0x9FED`, RAM `0x99`. [Spawn records and native readers](#classic-nes-metroid-enemy-and-boss-records). |
| Pickups | Region-bank pointer at CPU `0x9598` | [Source](../../../Scripts/Extract-Classic-Metroid.py#L94) |
| Sprites | Region-bank frame/placement pointers at CPU `0x95A0`, `0x95A2`, `0x95A4`; animation pointer `0x95A6` | [Source](../../../Scripts/Extract-Classic-Metroid.py#L88) |

The bank number and decoded address space matter. These values are not flat
offsets into an FMRE `.gba` image.

### Classic NES Metroid enemy and boss records

FMRE Rev 0 stores the NES program inside a GBA wrapper. The locations
here refer to its decoded 16 KiB NES banks. They are not compressed GBA
ROM offsets. The decoded 128 KiB program in the supplied capture has
SHA256 `4ffde1064c930f177b4b1e88021bdcd4b805e2c1e59a25350ec3ec96fb0c4839`.

Each region bank has 16 initial-HP bytes at NES CPU `0x962B..0x963A`.
The fixed-bank 7 initializer at CPU `0xF85A` reads that table with the
enemy type, then stores the result at NES RAM `0x040B + actor slot`.
The slot offsets are multiples of 16. Type loader CPU `0xEB28` keeps
the low six bits of the room's enemy byte and stores its high two bits
as attributes. Flag `0x80` makes the HP initializer shift the table byte
left once, with ordinary eight-bit wrap; `0x40` marks the miniboss route.
[Type loader](https://github.com/nmikstas/metroid-disassembly/blob/master/Source_Files/Bank07.asm#L6777-L6799),
[HP initializer](https://github.com/nmikstas/metroid-disassembly/blob/master/Source_Files/Bank07.asm#L8671-L8679).

| Region | Decoded bank | HP table, NES CPU |
| --- | --- | --- |
| Brinstar | 1 | `0x962B`, 16 bytes |
| Norfair | 2 | `0x962B`, 16 bytes |
| Tourian | 3 | `0x962B`, 16 bytes |
| Kraid hideout | 4 | `0x962B`, 16 bytes |
| Ridley hideout | 5 | `0x962B`, 16 bytes |

Kraid and Ridley use those ordinary banked HP bytes. Their actual room
spawn records identify the boss flag and type:

| Boss | Region-bank room | Spawn record, NES CPU | Enemy byte | HP source | Initial HP |
| --- | --- | --- | --- | --- | --- |
| Kraid | Bank 4, room 29 | `0xA91F` | `0x48`: type 8, flag `0x40` | Bank 4:`0x9633` | 96 |
| Ridley | Bank 5, room 18 | `0xA59D` | `0x49`: type 9, flag `0x40` | Bank 5:`0x9634` | 140 |

The three-byte room spawn holds slot/kind, enemy byte and packed y/x
position. Native room loader CPU `0xEB0C` passes that byte to the type
loader. The per-bank room selector at CPU `0x95CC` names room 29 for
Kraid and room 18 for Ridley. Their flags do not request the HP-doubling
branch. These are initial values; weapon handling and vulnerability
windows still belong to the battle code.
[Kraid bank](https://github.com/nmikstas/metroid-disassembly/blob/master/Source_Files/Bank04.asm),
[Ridley bank](https://github.com/nmikstas/metroid-disassembly/blob/master/Source_Files/Bank05.asm).

Mother Brain uses a separate hit counter at NES RAM `0x99`. Bank 3 CPU
`0x9FED` checks the pending-hit flag, increments the counter at `0x9FF9`
and compares it with `0x20` at `0x9FFD`. A value below 32 selects state 2;
reaching 32 selects state 3 and clears the boss sprites. The same byte also
serves earlier fight phases, so the threshold should not be presented as
an ordinary species HP byte or a description of the whole encounter.
[Mother Brain damage branch](https://github.com/nmikstas/metroid-disassembly/blob/master/Source_Files/Bank03.asm#L2886-L2907).

## [07] Metroid Fusion

USA Rev 0, AMTE. Symbols come from the `mf-zm-info` USA metadata and matching
decompilation.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps and tiles | ROM file offsets `0x79B8BC` area-room pointers, `0x3C2C4C` Main Deck rooms, `0x3BF888` tilesets | Room entries are 60 bytes, tileset entries 20 bytes. The USA `addr.U` metadata provides the other sector tables. [Source](../../../Scripts/Extract-Metroid-Sprites.py#L100) |
| Enemy stats | ROM file offsets `0x2E4D4C` primary stats (207 records, stride 14); `0x2E589E` secondary stats (130 records, stride 8) | Symbols `sPrimarySpriteStats` / `sSecondarySpriteStats`; first four fields are u16 HP, damage, reduction and weakness. These are USA metadata offsets. [Source](../../../Scripts/Extract-Metroid-Sprites.py#L65) |
| Bosses | Same primary sprite-stat table, indexed by the matching `PrimarySpriteId` | Examples: Arachnus `0x3A`, Yakuza `0x51`, Nettori `0x54`, Serris `0xA6`, SA-X boss `0xC0`, Ridley `0xCB`, Nightmare `0xCE`. Components can use additional sprite IDs. [Source](../../../Scripts/Extract-Metroid-Sprites.py#L112) |
| Items | Tank records ROM `0x3C93F0`; room clipdata pointer +20; ability objects use event-selected sprite lists +32/+40/+48 | [Tank placements, exact awards and ability handlers](#tank-placements-and-ability-objects). The room roots and behavior lookups below locate the original records. |
| Sprites | Metadata categories `oam_frame`, animation tables and graphics entries | [Source](../../../Scripts/Extract-Metroid-Sprites.py#L39) |

The metadata `addr.U` values are ROM file offsets. The exporter adds
`0x08000000` when writing GBA ROM addresses to the catalog.

### Tank placements and ability objects

USA Rev 0, `AMTE`, 8 MiB. SHA256:
`a56ce3d7f8f3f4f4d0468d421fff5dd3ee3aec99a58244377e43aae769dc3fe8`.
All numeric locations in this subsection are ROM file offsets unless marked
as RAM.

Energy, missile and power-bomb tanks are placed in each room's clipdata.
Ability objects use sprite records and their own handlers. Follow the room
entry first, then take the appropriate route below.

#### Room directory

The ten pointers at `0x79B8BC` select these arrays of 60-byte room entries.

| Area ID | Area | Room entries | Stored entries |
| --- | --- | --- | --- |
| 0 | Main Deck | `0x3C2C4C` | 87 |
| 1 | Sector 1 | `0x3C40B0` | 54 |
| 2 | Sector 2 | `0x3C4D58` | 61 |
| 3 | Sector 3 | `0x3C5BA4` | 39 |
| 4 | Sector 4 | `0x3C70F8` | 48 |
| 5 | Sector 5 | `0x3C64C8` | 52 |
| 6 | Sector 6 | `0x3C7C38` | 41 |
| 7 | Test 1 | `0x3C85D4` | 4 |
| 8 | Test 2 | `0x3C86C4` | 4 |
| 9 | Test 3 | `0x3C87B4` | 4 |

These are 394 stored entries, including 12 in the three test-area arrays.
The room loader at `0x64820` uses `area pointer + room ID * 60`.
The [room loader and decompressor](https://github.com/metroidret/mf/blob/main/src/room.c)
provide readable names for the same fields.

| Entry offset | Size | Contents |
| --- | --- | --- |
| +20 | pointer | Room clipdata |
| +32 | pointer | Default sprite placements |
| +36 | byte | Default spriteset |
| +37 | byte | First event threshold; zero disables this alternate |
| +40 | pointer | First alternate sprite placements |
| +44 | byte | First alternate spriteset |
| +45 | byte | Second event threshold; zero disables this alternate |
| +48 | pointer | Second alternate sprite placements |
| +52 | byte | Second alternate spriteset |

The current event is RAM `0x03000B87`. A nonzero second threshold takes
priority when the event is at least that value. Otherwise, a qualifying
first threshold selects its alternate. With neither condition met, the
loader uses the default pair. The selected placement pointer is copied to
RAM `0x030000AC`, with the spriteset number at RAM `0x03000052`.

#### Finding each tank

The clipdata pointer at room entry +20 begins with width and height bytes.
The remaining bytes contain the two RLE planes decoded by `0x658A4` into
one u16 value per block. The value at `(x, y)` is at decoded index
`y * width + x`. Each block covers 16 by 16 pixels.

For a value with bit `0x8000` set, clear that bit and index the 464-entry
u16 behavior table at `0x3BE3A0`. Other values index the 176-entry u16 table
at `0x3F11E8` in the seven normal areas. Test areas instead use the
256-entry table at `0x3F1348`.

Tank behaviors occupy `0x24..0x2C`. Subtract `0x24`, multiply by 4, and add
`0x3C93F0` to reach the corresponding tank record.

| Behavior | Tank |
| --- | --- |
| `0x24` | Energy |
| `0x25` | Missile |
| `0x26` | Power bomb |
| `0x27` | Hidden energy |
| `0x28` | Hidden missile |
| `0x29` | Hidden power bomb |
| `0x2A` | Underwater energy |
| `0x2B` | Underwater missile |
| `0x2C` | Underwater power bomb |

The [collection and reveal routines](https://github.com/metroidret/mf/blob/main/src/bg_clip.c)
consume these four-byte records:

| Offset | Size | Contents |
| --- | --- | --- |
| +0 | byte | Collectible type: 0 none, 1 missile, 2 energy, 3 power bomb |
| +1 | byte | Underwater replacement flag |
| +2 | byte | Message ID: energy `0x12`, missile `0x13`, power bomb `0x14` |
| +3 | byte | Zero in all nine records; the collection readers do not read it |

The three hidden rows initially have type and message zero. The reveal
routine at `0x6CBF4` replaces their clipdata with `0x801D` for energy,
`0x801C` for missiles, or `0x801E` for power bombs. Those values return to
the ordinary collectible behaviors through the tilemap behavior table.

The award branch at `0x6C3CE` adds 5 missiles, 100 energy, or 2 power bombs.
Energy also refills to the new maximum. The branch skips the increase if
the resulting maximum would exceed 255 missiles, 2099 energy, or 254 power
bombs. Message creation uses sprite ID `0x21` with record +2 as its
parameter. After collection, `0x6C498` replaces the clip block with zero,
or `0x802C` for an underwater row, and records the collected tank.

The 382 normal-area room records contain 100 tank tiles: 20 energy,
48 missile and 32 power-bomb tanks, including hidden and underwater forms.
Their per-area counts match the eight three-byte rows at `0x575F88`:
seven area counts followed by the total, in energy/missile/power-bomb order.
The three test areas contain another 18 stored tank tiles. They are
separate from the 100-tank normal-area total.

#### Ability objects and room sprites

The 130 pointers at `0x79ADD8` select spritesets. Each has up to fifteen
`(sprite ID, graphics slot)` pairs; sprite ID zero ends the list. Room
placement lists have three bytes per entry: y block, x block, spriteset
slot. A y byte of `0xFF` ends the list, and the native loader at `0xF96C`
loads at most 24 entries.

The initializer at `0xF9B4` treats slot bit `0x80` as the hidden status
flag. After clearing that bit, values `1..16` give sprite ID `slot - 1`.
Larger values use spriteset index `(slot - 1) & 15`. The stored placements keep this index below 15. Empty spriteset entries
retain the loader's default sprite ID 16; this occurs in the test rooms.
The initial actor
position is `x * 64 + 32`, `y * 64 + 64` in quarter-pixel units.
See the [spriteset and room-sprite readers](https://github.com/metroidret/mf/blob/main/src/sprite.c).

The primary handler table at `0x79A29C` has 207 pointers. Native dispatch
at `0xE868` indexes it with the resolved sprite ID. Ability examples are:

| Sprite ID | Object | Handler |
| --- | --- | --- |
| `0x3F` | Morph Ball | `0x25D80` |
| `0x44` | High Jump | `0x25D80` |
| `0x45` | Speed Booster | `0x25D80` |
| `0x46` | Varia Suit | `0x57BE0` |
| `0x47` | Space Jump | `0x25D80` |
| `0x48` | Gravity Suit | `0x25D80` |
| `0x49` | Screw Attack | `0x25D80` |
| `0x4D` | Ice Beam | `0x58E70` |
| `0xAF` | Ability object before the Varia core | `0x26888` |

Some of these objects are created by boss or event routines instead of
appearing directly in the initial room list. A handler entry alone does
not identify a fixed room placement or prove the award conditions.

## [08] Metroid Zero Mission

USA Rev 0. Uses matching `mf-zm-info` USA metadata and decompilation.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | ROM file offset `0x75FAC4` area-room pointer table; Brinstar rooms `0x340AD4`; tilesets `0x33DFDC` | Room entries are 60 bytes, tilesets 20 bytes. Other area roots use the named USA room-entry symbols in the matching metadata. [Source](../../../Scripts/Extract-Zero-Mission.py#L155) |
| Enemy stats | ROM file offsets `0x2B0D68` primary stats (206 records); `0x2B1BE4` secondary stats (77 records); both stride 18 | Symbols `sPrimarySpriteStats` / `sSecondarySpriteStats`; first three fields are u16 HP, damage and weakness. [Source](../../../Scripts/Extract-Zero-Mission.py#L60) |
| Bosses | Same primary sprite-stat table, indexed by the matching `PrimarySprite` ID | Examples: Ridley `0x61`, Kraid `0x6F`, Mother Brain `0x75`, Acid Worm `0x77`, Imago `0x86`, Mecha Ridley `0xBD`. Multi-part bosses can use more than one sprite ID. [Source](../../../Scripts/Extract-Zero-Mission.py#L186) |
| Items | Sprite definitions, including named upgrades and Chozo balls | [Source](../../../Scripts/Extract-Zero-Mission.py#L66) |
| Sprites and animations | Metadata graphics/OAM entries; particle behavior from `src/particle.c` | [Source](../../../Scripts/Extract-Zero-Mission.py#L69) |

Use each symbol's `addr.U` ROM file offset from the supplied metadata. Source
paths are decompilation labels, not a filesystem inside the cartridge.

## [09] Battle Network 1

USA, GBA. Table locations are ROM file offsets.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | `0x12BF4` real-world groups; `0x12C0C` network groups | [Source](../../../Scripts/Extract-MegaMan-BN1-Maps.py#L36). Follow group/room pointers into native archives. |
| Enemy stats | ROM `0x9DD4 + enemy ID * 32`, 161 stored records | Native getter CPU `0x08009DC4`. HP u16 +0, element +2, HP-label offset +3, routine +4, sprite selector +5, family u32 +8 and rewards +12. [Full BN1 fields](MegaManBattleFields.md#00-battle-network-1-fields). |
| Bosses | Same enemy records; GutsMan V1/V2/V3 IDs `0x60..0x62` at `0xA9D4` / `0xA9F4` / `0xAA14` | Their base HP is 200/400/600 and routine index 12 selects CPU Thumb entry `0x0805C0F9`. Fixed encounter definitions also name FireMan and NumberMan. [Original battle data](MegaManBattleData.md#00-battle-network-1). |
| Items and pickups | Original chip table `0x7D70 + chip ID * 28`, 240 records; world placements use room/object scripts | Five letter codes +0..4, element +5, family/subfamily +6/+7, power u16 +12, icon/art/palette pointers +16/+20/+24. Native getter CPU `0x08007D60`. [Chip fields](MegaManBattleFields.md#chip-records). |
| Field graphics | Each 12-byte room record contains GBA ROM pointers at +0 graphics tasks, +4 palettes and +8 map layers | Graphics-task entries are word count/source offset/destination, stride 12. Palette colors follow a four-byte size. The map resource has width/height bytes +0/+1, three layer offsets at +4, and compressed tilemaps after its 16-byte header. [Native archive decoder](../../../Scripts/Extract-MegaMan-BN1-Maps.py#L41) |
| Mystery Data scripts | CPU ROM addresses: `0x0804F4DC` list points to `0x0804F4E8` Blue Mystery Data and `0x0804F50C` Green Mystery Data programs | Matching reference file `source/maps/online/ACDC_HP/assets.S` declares those original addresses and `a_create_bmd` / `a_create_gmd` commands. The public audit follows native NPC lists and command pointers. [Source](../../../Scripts/Audit-MegaMan-BN1-Objects.py#L39) |
| Enemy rewards | Enemy record +12, ten u16 words in five pairs | Native picker CPU `0x0807D80E` uses a busting-level weight row at `0x7D858`. Bit 15 means zenny; otherwise low byte is chip ID and high byte is code. [Reward picker](MegaManBattleFields.md#battle-rewards). |
| Behavior code | ROM `0x3200`, 83 four-byte Thumb pointers indexed by enemy-record routine byte +4 | Native actor dispatcher CPU `0x080033DA` loads the entry. Family +8 is a full u32 argument to the actor initializer. [Original behavior route](MegaManBattleFields.md#enemy-records). |

The matching USA image has MD5 `9ff40cf640575211202b7bda5487abbb`.
The native getters and [Silenthal definitions](https://github.com/Silenthal/bn1)
identify the battle tables above. The map/object tools follow different
resources. Stored GBA pointers use the `0x08000000` ROM base; runtime
NPC/player memory is a separate address space.

## [10] Battle Network 2

Relocalized v1.01, GBA. Table locations are ROM file offsets.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | `0x1D2B0` world-table pointer; `0x1D2B8` network-table pointer; `0x1D2B4` bound | [Source](../../../Scripts/Extract-MegaMan-BN2-Maps.py#L28). Follow group/room pointers into native archives. |
| Enemy stats | ROM `0x15154 + enemy ID * 8`; IDs `0x00..0xB8` checked in the exact Relocalized 1.01 image | Packed u16 +0: HP is low 12 bits, element is the upper nibble. Byte +3 selects the behavior family; byte +7 is its version. [HP display and graphics fields](MegaManBattleFields.md#bn2-and-bn3-enemy-fields) complete the record. [Battle-data guide](MegaManBattleData.md). |
| Bosses | Same enemy table; AirMan IDs `0x80..0x82` starting at ROM `0x15554` | Their base HP is 300/500/700. ToadMan V3 settings at ROM `0xE3838` point to object list `0x15A8C`, whose enemy ID is `0x9D`. Unused/special enemy IDs also exist; do not classify every slot as a normal boss. [Battle-data guide](MegaManBattleData.md). |
| Items and pickups | Chip definitions at ROM `0xE450 + chip ID * 0x20` | Six code bytes at +0..5; element +6; memory cost byte +10; attack power u16 +12. ID 0 is MegaBstr; Cannon ID 1 is at `0xE470` with power 40. World pickups use separate event tables. [Battle-data guide](MegaManBattleData.md). |
| Field graphics | Each 12-byte room record contains GBA ROM pointers at +0 graphics tasks, +4 palettes and +8 map layers | Graphics-task entries are word count/source offset/destination, stride 12. Palette colors follow a four-byte size. The map resource has width/height bytes +0/+1, three layer offsets at +4, and compressed tilemaps after its 16-byte header. [Native archive decoder](../../../Scripts/Extract-MegaMan-BN1-Maps.py#L41) |
| Per-room original pointer | `maps/catalog.json` preserves each room record address in `archive_pointer` | This is the original GBA ROM address of the three-pointer record, not a generated image address. Subtract `0x08000000` before using it as a file offset. [Source](../../../Scripts/Extract-MegaMan-BN2-Maps.py#L94) |
| Enemy rewards | ROM `0x125E8 + enemy ID * 60` | Each enemy has three player-HP bands, five reward-rank bands and two random choices, each a u16 reward. This is the battle-drop pool, separate from overworld pickup placements. [Battle-data guide](MegaManBattleData.md). |
| Behavior code | ROM `0x2CBC`, four-byte Thumb pointers indexed by enemy-record byte +3 | All 185 checked enemy slots hold in-ROM Thumb entry pointers, covering 60 distinct entry points. Version byte +7 supplies the actor variant. [Attack-family readers](MegaManBattleFields.md#03-attack-families) show how the selected code supplies attack-specific data. [Battle-data guide](MegaManBattleData.md). |
| Battle object lists | Example AirMan list at ROM `0x15754`; ToadMan V3 list `0x15A8C` | Four-byte entries: enemy ID, panel x, panel y, object type; `FF 00 00 00` ends a list. A pointer from battle settings selects the list. [Area, progress and encounter-bank selectors](MegaManBattleFields.md#07-bn23-encounter-selection) trace the original conditional lookup. [Battle-data guide](MegaManBattleData.md). |
| Conditional HP scaling | Enemy-record byte +6, interpreted as a multiplier divided by 16 | The alternate native HP initializer multiplies base HP by this byte and shifts right by 4 when its condition is active. Do not treat every displayed battle HP as an unchanged ROM base value. [Battle-data guide](MegaManBattleData.md). |

The GBA pointers stored in these tables use the `0x08000000` ROM base. Runtime
NPC/player addresses are a different address space.

## [11] Battle Network 3 Blue

USA, GBA. Table locations are ROM file offsets.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | `0x2505C..0x250D8` group pointers; final bound `0x25918` | [Source](../../../Scripts/Extract-MegaMan-BN3-Maps.py#L29). Follow group/room pointers into native archives. |
| Enemy stats | ROM `0x19618 + enemy ID * 8`; IDs `0x00..0xF3` checked for USA Blue | Packed u16 +0: HP is low 12 bits and element is the upper nibble. Byte +3 selects behavior family, byte +7 its version. Mettaur IDs 1..4 have base HP 40/60/120/160. [Battle-data guide](MegaManBattleData.md). |
| Bosses | Same enemy table; FlashMan IDs `0xA8..0xAB` starting at ROM `0x19B58` | FlashMan base HP is 300/500/700/1500. MetalMan settings at ROM `0x12BE48` point to object list `0x1A11C`, containing enemy ID `0xD2` and two Metal Gears. [Battle-data guide](MegaManBattleData.md). |
| Items and pickups | Chip definitions at ROM `0x11510 + chip ID * 0x20` | Cannon ID 1 is at `0x11530`. Codes +0..5, element +6, memory cost +10, attack power u16 +12. All 312 named chip attack powers match the reference data; overworld pickups are separate. [Battle-data guide](MegaManBattleData.md). |
| Field graphics | Each 12-byte room record contains GBA ROM pointers at +0 graphics tasks, +4 palettes and +8 map layers | Graphics-task entries are word count/source offset/destination, stride 12. Palette colors follow a four-byte size. The map resource has width/height bytes +0/+1, three layer offsets at +4, and compressed tilemaps after its 16-byte header. [Native archive decoder](../../../Scripts/Extract-MegaMan-BN1-Maps.py#L41) |
| Per-room original pointer | `maps/catalog.json` preserves each room record address in `archive_pointer` | This is the original GBA ROM address of the three-pointer record, not a generated image address. Subtract `0x08000000` before using it as a file offset. [Source](../../../Scripts/Extract-MegaMan-BN3-Maps.py#L77) |
| Enemy rewards | ROM `0x160A8 + enemy ID * 56` | Two player-HP bands, seven reward-rank bands and two random choices, each u16. Example: Mettaur 3 / max-HP / rank 2 / random 1 is ROM `0x16176`, encoding Guard * as `0x3476`. [Battle-data guide](MegaManBattleData.md). |
| Behavior code | ROM `0x369C`, four-byte Thumb pointers indexed by enemy-record byte +3 | The class 1 dispatch pointer at ROM `0x2F90` selects this table. All 244 checked enemy slots hold in-ROM Thumb entry pointers, covering 60 distinct entries. Follow the per-family handlers and attack-state examples in [Attack families](MegaManBattleFields.md#03-attack-families). [Battle-data guide](MegaManBattleData.md). |
| Battle settings and objects | MetalMan settings ROM `0x12BE48`; object list ROM `0x1A11C` | Settings +0 object pointer, +4 optional folder, +8 background, +9 mode, +10 folder order, +12 running, +13 starting HP, +14 field, +15 music/type. Object lists use four-byte ID/x/y/type entries ending in FF. [Battle-data guide](MegaManBattleData.md). |

The GBA pointers stored in these tables use the `0x08000000` ROM base. Runtime
NPC/player addresses are a different address space.

## [12] Battle Network 4 Red Sun

USA, GBA. Table locations are ROM file offsets.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | `0x282FC` group-pointer table | [Source](../../../Scripts/Extract-MegaMan-BN4-Maps.py#L30). Follow group/room pointers into native archives. |
| Enemy stats | ROM `0x11888 + enemy ID * 12`, 253 records checked in Red Sun USA Rev 0 | Packed HP/element u16 +0; actor type +2, sprite-list offset +3, sprite number +4, version +5, base attack u16 +10. HP uses the low 12 bits of +0; its high four bits select the element. The attack word is copied whole. [Battle data](MegaManBattleData.md#03-battle-network-4-red-sun) |
| Bosses | Same enemy records: Roll starts at ID 128; GutsMan at 132 | Roll has base HP 700/attack 30. Their type bytes select original behavior routines; move-specific damage can also be defined in code. [Battle data](MegaManBattleData.md#03-battle-network-4-red-sun) |
| Items and pickups | Original chip table `0x197EC + chip ID * 44`; world pickups remain in field object/event scripts | Codes +0..3, element +4, MB +6, icon kind +7, library +8, flags +9, power/lookup u16 +26. The full 44-byte layout is in the [field guide](MegaManBattleFields.md#02-chip-records). [Battle data](MegaManBattleData.md#03-battle-network-4-red-sun) |
| Field graphics | Each 12-byte room record contains GBA ROM pointers at +0 graphics tasks, +4 palettes and +8 map layers | Graphics-task entries are word count/source offset/destination, stride 12. Palette colors follow a four-byte size. The map resource has width/height bytes +0/+1, two layer offsets at +4, and compressed tilemaps after its 12-byte header. [Native archive decoder](../../../Scripts/Extract-MegaMan-BN4-Maps.py#L54) |
| Per-room original pointer | `maps/catalog.json` preserves each room record address in `archive_pointer` | This is the original GBA ROM address of the three-pointer record, not a generated image address. Subtract `0x08000000` before using it as a file offset. [Source](../../../Scripts/Extract-MegaMan-BN4-Maps.py#L125) |
| Enemy rewards | ROM `0xF5F50 + selected row * 40`, twenty u16 entries per row | 253 basic rows checked, including Roll R and GutsMan G. Rank, current HP and boss conditions choose the actual row/column; the table alone is not a drop percentage. [Battle data](MegaManBattleData.md#03-battle-network-4-red-sun) |
| Battle settings and formations | ROM `0x17FB8` real-world/network roots; twelve-byte battle records with entity pointer +8 | Four-byte ID/x/y/kind entity records. All 21 network groups, 106 distinct lists, 1,020 records and 785 formation lists were checked for bounds and terminators. [Battle data](MegaManBattleData.md#03-battle-network-4-red-sun) |
| Behavior code | ROM `0x3A24 + actor type * 4`, Thumb routine pointers | Roll type `0x1D` selects `0x080BC0E5`; GutsMan type `0x0A` selects `0x080B73C9`. The native stat getter is CPU `0x08011878`. [Battle data](MegaManBattleData.md#03-battle-network-4-red-sun) |

The GBA pointers stored in these tables use the `0x08000000` ROM base. Runtime
NPC/player addresses are a different address space.

## [13] Battle Network 5 Team Colonel

USA, GBA. Table locations are ROM file offsets.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | `0x331B4` group-pointer table | [Source](../../../Scripts/Extract-MegaMan-BN5-Maps.py#L30). Follow group/room pointers into native archives. |
| Enemy stats | ID triples at ROM `0x14C8C`; version-stat pointer root `0xD17C` | ID stride 3: version/type/behavior. Follow type *4, behavior *4, then version *6; packed HP/element u16 +0, version tag +2, spawn flags +3 and base attack u16 +4. All 377 checked IDs resolve within the exact Team Colonel USA Rev 0 image. [Battle data](MegaManBattleData.md#04-battle-network-5-team-colonel) |
| Bosses | Same version-stat lookup; Colonel enemy ID `0x125`, type 1 and behavior 7 | Version 0 reaches ROM `0xF8000`: base HP 400, attack 30. His state table is `0xF80E4`; attack-specific behavior remains separate from those base fields. [Battle data](MegaManBattleData.md#04-battle-network-5-team-colonel) |
| Items and pickups | Original chip table `0x1E210 + chip ID * 44`; world pickup scripts are separate | Codes +0..3, element +4, icon kind +6, library +7, MB +8, flags +9, power/lookup u16 +26. The full 44-byte layout is in the [field guide](MegaManBattleFields.md#02-chip-records). [Battle data](MegaManBattleData.md#04-battle-network-5-team-colonel) |
| Field graphics | Each 12-byte room record contains GBA ROM pointers at +0 graphics tasks, +4 palettes and +8 map layers | Graphics-task entries are word count/source offset/destination, stride 12. Palette colors follow a four-byte size. The map resource has width/height bytes +0/+1, two layer offsets at +4, and compressed tilemaps after its 12-byte header. [Native archive decoder](../../../Scripts/Extract-MegaMan-BN5-Maps.py#L55) |
| Per-room original pointer | `maps/catalog.json` preserves each room record address in `archive_pointer` | This is the original GBA ROM address of the three-pointer record, not a generated image address. Subtract `0x08000000` before using it as a file offset. [Source](../../../Scripts/Extract-MegaMan-BN5-Maps.py#L130) |
| Enemy rewards | ROM `0x1100D4 + selected row * 40`; battle Mystery Data groups at `0x1D62C` | 377 normal rows checked, twenty u16 entries each. Row 367 is BassAnly F and row 372 BigHook G in every slot. Mystery Data has six groups of eight rewards. [Battle data](MegaManBattleData.md#04-battle-network-5-team-colonel) |
| Battle settings and formations | ROM `0x1C968` random-battle roots; `0x113CD8` story battles; sixteen-byte records, entity pointer +12 | 99 defined maps lead to 81 distinct lists and 856 records/formations; all 105 story records also decode. The two group `0x8B` fragments are incompatible data in an empty map group. [Native format and empty-group proof](MegaManBattleData.md#empty-group-0x8b). |
| Behavior code | ROM `0xF2374`: ten per-behavior arrays, 23 pointers each, `0x5C` bytes apart | State tables, pre-step, traits, stats, post-step, spawn and reaction hooks. Native stat getter CPU `0x0800D158` confirms the nested pointer lookup and six-byte version stride. [Battle data](MegaManBattleData.md#04-battle-network-5-team-colonel) |

The GBA pointers stored in these tables use the `0x08000000` ROM base. Runtime
NPC/player addresses are a different address space.

## [14] Battle Network 6 Cybeast Gregar

USA, GBA. Table locations are ROM file offsets.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | `0x329A8` group-pointer table | [Source](../../../Scripts/Extract-MegaMan-BN6-Maps.py#L30). Follow group/room pointers into native archives. |
| Enemy stats | ID triples at ROM `0x182C4`; stats root `0xF260`; separate traits root `0xF230` | Version/type/behavior stride 3; nested type/behavior pointers then six-byte version records. All 401 checked IDs resolve in the original Gregar USA Rev 0 image, matching its version-pinned SHA1. [Battle data](MegaManBattleData.md#05-battle-network-6-cybeast-gregar) |
| Bosses | Gregar ID `0x173`, type 1, behavior 20: base-stat record ROM `0x104EB8` | The base rows store 2,500 HP and 4,000 HP. The spawn hook uses its own 2,500/3,000/4,000/5,000 table. State table `0x104F9C`, pre-step CPU Thumb entry `0x0801AB41`. [Gregar attack tables](MegaManBattleFields.md#06-gregar-in-bn6) give move-specific powers and timing parameters. [Battle data](MegaManBattleData.md#05-battle-network-6-cybeast-gregar) |
| Items and pickups | Original chip table `0x21DA8 + chip ID * 44`; world pickups remain separate | The full 44-byte layout is in the [field guide](MegaManBattleFields.md#02-chip-records). Cannon 40, HiCannon 100, Gregar chip ID 312 at `0x25348` is 300 power. Variable/SP power words need the native calculation. [Battle data](MegaManBattleData.md#05-battle-network-6-cybeast-gregar) |
| Field graphics | Each 12-byte room record contains GBA ROM pointers at +0 graphics tasks, +4 palettes and +8 map layers | Graphics-task entries are word count/source offset/destination, stride 12. Palette colors follow a four-byte size. The map resource has width/height bytes +0/+1, two layer offsets at +4, and compressed tilemaps after its 12-byte header. [Native archive decoder](../../../Scripts/Extract-MegaMan-BN6-Maps.py#L55) |
| Per-room original pointer | `maps/catalog.json` preserves each room record address in `archive_pointer` | This is the original GBA ROM address of the three-pointer record, not a generated image address. Subtract `0x08000000` before using it as a file offset. [Source](../../../Scripts/Extract-MegaMan-BN6-Maps.py#L130) |
| Enemy rewards | ROM `0xAC718`, twenty u16 entries per selected row; battle Mystery Data groups `0x211A0` | 401 normal reward rows checked against the original ROM. Row/column selection still follows native ranking, HP and special conditions. [Battle data](MegaManBattleData.md#05-battle-network-6-cybeast-gregar) |
| Battle settings and formations | ROM `0x20170`: four story stages, each with real-world/network roots | Group/map pointers reach sixteen-byte records, entity pointer +12. All four stages/92 network-group arrays checked: 779 distinct records/formations, no unresolved lists. [Battle data](MegaManBattleData.md#05-battle-network-6-cybeast-gregar) |
| Behavior code | ROM `0xF36D4`: thirteen per-behavior arrays, 25 pointers each, `0x64` bytes apart | All 325 pointer entries checked. Native getters CPU `0x080182B4` and `0x0800F23C` confirm ID stride 3 and the type/behavior/version lookup. [Battle data](MegaManBattleData.md#05-battle-network-6-cybeast-gregar) |

The GBA pointers stored in these tables use the `0x08000000` ROM base. Runtime
NPC/player addresses are a different address space.

## [15] Oracle of Ages

USA, GBC. Paths below are in the reference disassembly, not files inside the
cartridge.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | `rooms/ages/` room layouts, `data/ages/tilesets.s`, `tileset_layouts/ages/` mappings and collision data | [Source](../../../Scripts/Extract-Oracle-Ages-Maps.py#L724) |
| Enemy placements and graphics | `objects/ages/enemyData.s` placements; `data/ages/enemyData.s` definitions | [Source](../../../Scripts/Extract-Oracle-Ages-Maps.py#L189) |
| Boss health | `data/ages/enemyData.s`, `extraEnemyData` plus enemy-data index | [Source](../../../Scripts/Extract-Oracle-Ages-Maps.py#L663). The decoder maps boss IDs through those records. |
| Items and chests | `data/ages/chestData.s`, `treasureObjectData.s`; object scripts in `objects/ages/mainData.s` | [Source](../../../Scripts/Extract-Oracle-Ages-Maps.py#L767) |
| Sprites and palettes | `data/ages/objectGfxHeaders.s`, enemy/interaction animation and OAM tables, `paletteData.s` | [Source](../../../Scripts/Extract-Oracle-Ages-Maps.py#L253) |
| Warps | Reference `data/ages/warpSources.s` and `data/ages/warpDestinations.s` | The matching disassembly contains both tables, although the Ages extractor does not export them. Sources select a destination index; destinations provide room, Y/X position, parameter and transition type. [Current map extractor](../../../Scripts/Extract-Oracle-Ages-Maps.py) |

The disassembly gives names to ROM resources. A ROM byte offset requires the
matching assembled symbol/map file; these source paths are useful labels, not
literal cartridge filenames.

## [16] Oracle of Seasons

USA, GBC. Paths below are in the reference disassembly, not files inside the
cartridge.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | `rooms/seasons/` room layouts, `data/seasons/tilesets.s`, `tileset_layouts/seasons/` mappings and collision data | [Source](../../../Scripts/Extract-Oracle-Seasons-Maps.py#L873) |
| Enemy placements and graphics | `objects/seasons/enemyData.s` placements; `data/seasons/enemyData.s` definitions | [Source](../../../Scripts/Extract-Oracle-Seasons-Maps.py#L207) |
| Boss health | `data/seasons/enemyData.s`, `extraEnemyData` plus enemy-data index | [Source](../../../Scripts/Extract-Oracle-Seasons-Maps.py#L798). The decoder maps boss IDs through those records. |
| Items and chests | `data/seasons/chestData.s`, `treasureObjectData.s`; object scripts in `objects/seasons/mainData.s` | [Source](../../../Scripts/Extract-Oracle-Seasons-Maps.py#L917) |
| Sprites and palettes | `data/seasons/objectGfxHeaders.s`, enemy/interaction animation and OAM tables, `paletteData.s` | [Source](../../../Scripts/Extract-Oracle-Seasons-Maps.py#L271) |
| Warps | `data/seasons/warpSources.s` and `warpDestinations.s` | [Source](../../../Scripts/Extract-Oracle-Seasons-Maps.py#L627) |

The disassembly gives names to ROM resources. A ROM byte offset requires the
matching assembled symbol/map file; these source paths are useful labels, not
literal cartridge filenames.

## [17] A Link to the Past GBA

USA Definitive. The [Zelda GBA table guide](ZeldaGbaData.md#01-a-link-to-the-past)
gives the exact image hash, field layouts, native readers and boss examples.
ROM offsets below apply to that patched image.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | ROM overworld selectors `0x14FC30`, pointer pool `0x14FCC0`; room roots `0x1618D8`, `0x161D98`, `0x162258` | [Original resources and overlapping room indices](ZeldaGbaData.md#original-overworld-maps); [live background decoder](../../../Android/source/com/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpBackground.java). |
| Enemy stats | Initial HP at ROM `0x22769D`; contact-damage class at `0x227796` | Parallel byte arrays indexed by sprite ID. The initializer at CPU `0x080CEB84` loads them into live actors. [Sprite fields](ZeldaGbaData.md#sprite-definitions). |
| Bosses | The same sprite arrays, followed by individual boss routines | [Stored boss HP](ZeldaGbaData.md#boss-hp-examples) includes sprite IDs and this patch's values. Phase code can change the initialized state. |
| Attack damage | ROM `0x17D924`, 256 rows of 16 selectors; lookup at `0x17E924`, 16 groups of eight values | The working matrix is in RAM `0x0200BBA0`. [Damage and effects](ZeldaGbaData.md#attack-damage-and-effects). |
| Chests and room objects | ROM `0x1532FE`, 168 three-byte contents records; room-object pointer root `0x162768` | Contents store room/big-chest flag plus item ID. Object commands and room events supply coordinates. [Chest and object format](ZeldaGbaData.md#chest-contents-and-room-objects). |
| Enemy prizes | ROM `0x227B7A` selection bytes; masks `0x17216F`; packs `0x17217A` | Seven packs of eight pickup sprite IDs. The ordinary pack path cycles through entries. [Prize selection](ZeldaGbaData.md#enemy-prizes-and-pickup-packs). |
| Sprites and properties | Bee-selection flags `0x227988`, miscellaneous properties `0x227A81`, deflection flags `0x227C73` | These share the sprite-ID index. [Tracking view](../../../Android/source/com/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView.java) and [state reader](../../../Android/source/com/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState.java) connect live actors to the app. |

Room resources, placed chest contents and enemy-prize arrays use separate
lookups. The detail guide follows each one back to the original ROM.

## [18] The Minish Cap

USA `BZME`, matching SHA1 `b4bd50e4131b027c334547b4524e2dbbd4227130`.
Table locations below are ROM file offsets unless marked RAM.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | ROM area/room geometry `0x11E214`, room map pointers `0x107988`, tilesets `0x10246C`, tiles `0x10309C`; resource base `0x324AE4` | Four 144-entry area directories lead to room-specific resources. [Original room maps](ZeldaGbaData.md#original-room-maps); [loaded-map decoder](../../../Android/smali_classes13/com/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder.smali#L217). |
| Enemy stats | ROM `0xD2C58`, 102 main definitions at 16 bytes each; 38 form arrays follow | A `0xFFFF` graphics word selects a form-array pointer at +4. Resolved records hold health byte +11, speed s16 +12, damage type +14 and collision mask +15. Native getter CPU `0x0804A554`. [Definition fields](ZeldaGbaData.md#enemy-definitions-and-forms). |
| Bosses | Same form lookup: Chuchu Boss ID `0x13` at form root `0xD3508`; Gleerok ID `0x24` at `0xD3648` | The behavior table at `0xD3BF8` has 102 Thumb entries. Boss state code handles phases and damage windows separately from the initial health byte. [Boss forms and behavior](ZeldaGbaData.md#boss-forms-and-behavior). |
| Items | ROM `0xFD5B4` pickup metadata and `0xFD964` shop data, each 118 eight-byte records; equipped-item definitions `0x11BE48`, 32 twelve-byte records | `GiveItem` CPU `0x08053FF0` reads pickup effects/text, `GetItemPrice` CPU `0x08053FE0` returns the price, and the equipped-item reader uses a 12-byte stride. Individual chest placements remain in room/object data. [Item fields and code](ZeldaGbaData.md#item-pickup-data-and-prices). |
| Room objects and chests | ROM `0xD50FC`, area/room property pointers; property 3 selects eight-byte tile entities | Type 2 is a small chest, type 3 a big chest. Entity lists and callbacks supply other placements and behavior. [Room properties](ZeldaGbaData.md#room-objects-and-chests). |
| Graphics | Original tileset/tile directories and twelve-byte resource commands; destination can be RAM or VRAM | [Resource format](ZeldaGbaData.md#original-room-maps); [layer/graphics decoder](../../../Android/smali_classes13/com/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder.smali). |

For a file-level investigation, start from the resource pointers the decoder
reads; do not subtract the GBA ROM base from a RAM buffer address.

## [19] Golden Sun

USA Rev 0, GBA. ROM file offsets unless marked live RAM.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | `0x320000 + index * 4` file index; `0x13784 + field ID * 12` field resource references | [Source](../../../Scripts/Extract-GoldenSun.py#L31) |
| Enemy battle graphics | `0xC7420 + enemy ID * 8` | Sprite/animation/flags/height lookup, not the enemy-stat table. [Source](../../../Scripts/Extract-GoldenSun-Battle.py#L37) |
| Enemy live stats | Live unit records, stride 332 bytes | Max HP u16 +`0x34`, max PP +`0x36`, HP +`0x38`, PP +`0x3A`, attack +`0x3C`, defense +`0x3E`, agility +`0x40`; luck is a byte at +`0x42`. [Battle reader](../../../Android/source/com/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState.java) |
| Bosses | The same original enemy-definition table and the encounter-selected enemy IDs | Original `GetEnemyInfo` resolves the definition; `InitEnemyUnit` copies it into a battle unit. This locates base definitions without claiming a separate universal boss-only table. [Battle extraction entry](../../../Scripts/Extract-GoldenSun-Battle.py) |
| Pickups | `0x9F1A8..0x9F810`, eight-byte pickup-event records | [Source](../../../Scripts/Extract-GoldenSun.py#L60) |
| Field sprites | `0x185024 + sprite ID * 20` sprite info | [Source](../../../Scripts/Extract-GoldenSun.py#L66) |
| Enemy definitions | ROM file offset `0x80EC8 + (enemy ID - 8) * 0x54` | Original `InitEnemyUnit` reads level byte +`0x0F`, HP u16 +`0x10`, PP +`0x12`, attack +`0x14`, defense +`0x16`, agility +`0x18`, luck byte +`0x1A`. The later stat calculation produces the live values below. [Public battle resource path](../../../Scripts/Extract-GoldenSun-Battle.py) |
| Item definitions | ROM file offset `0x7B6A8 + (item ID & 0x1FF) * 0x2C` | 44-byte records: price u16 +0, type byte +2, flags +3, equip mask u16 +4, icon u16 +6, attack u16 +8, defense byte +`0x0A`, use effect +`0x0C`, equipment effects +`0x18`. Names are decoded separately. [Source](../../../Scripts/Extract-GoldenSun-Battle.py#L28) |

The static enemy/item roots were checked in the matching USA Golden Sun
decompilation: `GetEnemyInfo`, `InitEnemyUnit`, `GetItemInfo` and the original
data declarations. The public battle tool currently exports graphics/names; it
does not decode every stat field in those tables. The field extractor runs the
original decompressor in an isolated ARM interpreter. `0x08002544` is a code
address for that routine, not a map-table offset.

## [20] Chain of Memories

USA, GBA.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | Original world-room root ROM `0x1EF70D0`; generated layout in live RAM | Fourteen pointers reach 13 world definitions; slot 13 reuses slot 0. Native initializer CPU `0x080E49DC` selects the current world. [World resources and generated rooms](KingdomHeartsData.md#04-worlds-and-room-definitions) |
| Room resources | World root `0x1EF70D0`; 60-byte room definitions | Palette/tiles, three layer resources, decoration rules, animation and Sora/Riku event tables. World 0 definition is CPU `0x0984D2D8`. [Layout](KingdomHeartsData.md#04-worlds-and-room-definitions) |
| Enemy stats | ROM `0x133E5C`, 54 records of eight bytes | Base HP/attack/experience; getter CPU `0x0800FB14` bounds IDs 0-53. The initializer applies floor scaling and boss overrides. [Original stats](KingdomHeartsData.md#01-enemy-and-boss-stats) |
| Bosses | Shared base-stat table plus native overrides; deck pointers at ROM `0x1EE275C` | Fifty-four enemy/boss deck lists have counts at `0xF7DAC4`. Axel's first fight overrides the base row with HP 320. [Fight setup](KingdomHeartsData.md#01-enemy-and-boss-stats); [decks](KingdomHeartsData.md#03-enemy-and-boss-decks) |
| Items | ROM `0xF70AB0..0xF7CBA8`, 950 card definitions of 52 bytes | The catalog includes attack, magic, item and enemy cards. Kind, flags and move selector lead to the effect code. [Card fields and CP cost](KingdomHeartsData.md#02-battle-cards-and-item-cards) |
| Graphics | Room definition pointers, native tile chunks and loaded layers | [Resource decoder](../../../Android/smali_classes11/com/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer.smali) |

The generated-map state at RAM `0x0203C590` describes the current generated
layout. It is not an original cartridge filename.

## [21] The Precursor Legacy

PS2 USA, RA Debug Patch. Live tracking is implemented for this profile.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps and terrain | Original DGO archives, recorded per scene in `maps/atlas.json` as `discArchives` | Examples: beach `BEA.DGO`, jungle `JUN.DGO`, training `TRA.DGO`, citadel `CIT.DGO`. The GLB is the later geometry export. [Map pack and provenance](../../../Maps/PS2/jak_and_daxter/jak_precursor_legacy_ps2/usa-r1/jak_precursor_legacy_ps2_maps_usa_part01.zip); [Source](../../../Scripts/Prepare-PrecursorWorldSurface.py#L18) |
| Enemy stats | `DGO/BEA.DGO`: `lurkercrab`, `lurkerworm`, `lurkerpuppy`; class settings and state code are in the GOAL objects | Follow the static `nav-enemy-info` and `init-defaults!` in each class. [Enemies and source paths](JakData.md#01-the-precursor-legacy) |
| Bosses | `JUB.DGO` / `plant-boss`; `OGR.DGO` / `ogreboss`; `FIN.DGO` / `robotboss` and its weapon/support objects | The native exports preserve the plant and robot actor classes. `JUB.DGO` holds the plant fight; `JUN.DGO` is the main jungle. [Boss archive and code index](JakData.md#01-the-precursor-legacy) |
| Items and progress | `CGO/GAME.CGO`: `collectables`, `collectables-part`, `powerups`, `crates`; placements are in level actor resources | `money` means orb, `fuel-cell` means power cell, and `eco` consumes the placement's `eco-info`. [Pickup definitions and placements](JakData.md#01-the-precursor-legacy) |
| Water and world surfaces | Extracted native liquid meshes and level geometry | [Water preparation](../../../Scripts/Prepare-PrecursorWorldWater.py); [World layout reader](../../../Android/source/com/chimeragaming/pixelnavigator/games/jak/PrecursorWorldLayout.java) |

The recorded OpenGOAL extraction associated each native scene with its
original DGO archive through `dgo.txt`. The packaged atlas retains those
associations and actor exports. GLB, PNJ3 and the atlas are later files; the
DGO names above are the original archive names.

## [22] Jak II, Jak 3 and The Lost Frontier

Separate PS2 profiles. The current source documents launch routes for these
three games.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | Jak II/III: original `DGO/*.DGO` scene archives; Lost Frontier: ISO `GAME/*.WAD` | Jak 3 names and positions survive in the original extraction log, including `COMBA.DGO` and `COMBB.DGO`. [Per-game file index](JakData.md) |
| Enemy stats | Jak II/III: shared `CGO/GAME.CGO` enemy code plus class objects in the level archives | Examples: Jak II `grunt`; Jak 3 `MIC.DGO` / `grunt` and `SEA.DGO`, `FACTORYA.DGO` / `kg-grunt`. [Jak II](JakData.md#02-jak-ii); [Jak 3](JakData.md#03-jak-3). Lost Frontier BOG object fields still need their executable readers. |
| Bosses | Jak II: `CAB.DGO` / `castle-baron` defines Krew, `NEB.DGO` / `metalkor-*` defines Metal Kor; Jak 3: `FACD.DGO` / `factory-boss-*`, `DESBOSS1.DGO` / body, `DESBOSS2.DGO` / head | Lost Frontier boss levels are `GAME/08.WAD` (`108BrinkBoss`), `27.WAD` (`305SkyheedBoss`) and `29.WAD` (`307EcoCoreBoss`). [Code, archive positions and WAD object offsets](JakData.md) |
| Items | Jak II/III `CGO/GAME.CGO`: `collectables`, `collectables-part`, `powerups`, `crates`; Lost Frontier uses `GAME/*.WAD` placements and `BIN/*.REL` classes | The first two games' pickup classes cover eco, health, gems and ammo. Lost Frontier's class guide locates crate contents, building HP, damage zones and linked boss objects. [Jak II pickups](JakData.md#02-jak-ii); [Jak 3 pickups](JakData.md#03-jak-3); [Lost Frontier](JakData.md#04-the-lost-frontier) |
| Graphics | Jak II/III original level geometry/material exports; Lost Frontier GIM texture sections inside WADs | `01.WAD` has a GIM section at decompressed offset `0x558940`; navigation begins at `0x70BC40`. Other archives have different section offsets. [WAD-to-level atlas](../../../Maps/PS2/jak_and_daxter/jak_lost_frontier_ps2/usa-r1/jak_lost_frontier_ps2_maps_usa_part01.zip) |
| Jak II archives | `ATO.DGO` atoll, `ATE.DGO` atoll exterior; boss scenes `CAB.DGO` casboss and `TBO.DGO` tombboss | The public pack records each association in `maps/atlas.json` / `discArchives`, with original actor exports alongside scenes. These are scene archives, not a full stat-table decoder. [Jak II atlas and provenance](../../../Maps/PS2/jak_and_daxter/jak_ii_ps2/usa-r1/jak_ii_ps2_maps_usa_part01.zip) |
| Jak 3 archives | Original `COMBA.DGO` at ISO byte `0x47E50000`, length `0x3C0000`; `COMBB.DGO` at `0x48210000`, length `0x240000` | The atlas's empty `discArchives` fields do not mean the archive names are lost. The retained extraction log and matching scene/object manifests identify them. [Original archive positions](JakData.md#03-jak-3) |
| Lost Frontier archives | ISO `GAME/*.WAD`: HIG! version 7; 96 archives, 53 named level containers including `00.WAD` / `levelstartup` | `GAME/01.WAD` is `101BrinkTraining`; decompressed COL collision starts at `0x147300`, BOG objects at `0x1D5500`. Each WAD has its own directory. [Level and boss object offsets](JakData.md#04-the-lost-frontier) |

The Jak II/III maps came from the recorded OpenGOAL extraction. Lost Frontier
used a separate HIG!/WAD decoder with decompressed collision, objects, GIM and
navigation sections. Its embedded development paths name the original
authoring sources; they are not ISO paths. Each game stays separate in the
main lookup. These data-location notes do not change any tracking status.

## [23] Super Mario Bros Deluxe

GBC v1.1. Numeric locations are ROM file offsets.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps and tiles | `0x12 * 0x4000` tile table; interactions at `3 * 0x4000 + (0x6D16 - 0x4000)` | [Source](../../../Scripts/Extract-Super-Mario-Deluxe-Maps.py#L22) |
| Enemies | ROM behavior pointers `0x1A336` init, `0x1A462` update; 100 three-byte entries each | Five parallel 101-byte property arrays at `0x167F1`, `0x16856`, `0x168BB`, `0x16920`, `0x16985`. [Behavior and property fields](SuperMarioDeluxeData.md#02-behavior-and-property-tables). |
| Bosses | Bowser sprite ID `0x1A`; bank 2 CPU `0x6405` init, `0x64AC` update; hit handler `0x69AE` | Handler increments RAM `0xD0FF + slot` and checks for five accepted fireball hits. [Counter and defeat state](SuperMarioDeluxeData.md#03-bowsers-fireball-counter). |
| Items | Level object/interaction records | The interaction table above is not a general item-name/stat database. |
| Sprites | `5 * 0x4000 + (0x5217 - 0x4000)` normal pointers; `0x12 * 0x4000 + (0x6B14 - 0x4000)` Super pointers | [Source](../../../Scripts/Extract-Super-Mario-Deluxe-Maps.py#L24) |

The tool also uses PyBoy to capture decoded graphics. A captured image is an
export, not a raw map file found by name in the cartridge.
