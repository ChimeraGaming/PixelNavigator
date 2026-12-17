# Battle Network record fields

[Battle-data index](MegaManBattleData.md) | [All games](../GameDataIndex.md) | [Map and tracking code](../../Development/GameCodeIndex.md#08-mega-man)

## Contents

- [00] [Battle Network 1 fields](#00-battle-network-1-fields)
- [01] [Enemy records](#01-enemy-records)
- [02] [Chip records](#02-chip-records)
- [03] [Attack families](#03-attack-families)
- [04] [GutsMan in BN4](#04-gutsman-in-bn4)
- [05] [Colonel in BN5](#05-colonel-in-bn5)
- [06] [Gregar in BN6](#06-gregar-in-bn6)
- [07] [BN2/3 encounter selection](#07-bn23-encounter-selection)

All table addresses are ROM file offsets unless marked CPU. The
[battle-data guide](MegaManBattleData.md) identifies the matching images:
BN1 USA `AREE`, BN2 Relocalized 1.01, BN3 Blue USA, and USA revision 0 of Red Sun `B4WE`,
Team Colonel `BRKE` and Gregar `BR5E`. Resource pointers can carry the
compression flag described below; chip graphics can also point to RAM.
Field tables list selected entries. Keep the stated record size when
indexing records, including gaps between the listed offsets.

## [00] Battle Network 1 fields

USA Rev 0, game code `AREE`, 8 MiB. MD5
`9ff40cf640575211202b7bda5487abbb`; SHA256
`87bc7257f2f9ed0acc9f4874177e474e3d339d1e23a0b621d2d8edd73c1a09ed`.
Locations below are ROM file offsets; add `0x08000000` for CPU ROM addresses.

### Enemy records

The table starts at **`0x9DD4`**. It contains 161 records, IDs `0x00..0xA0`,
at **32 bytes each** and ends before `0xB1F4`. CPU `0x08009DC4`
multiplies the enemy ID by 32 and adds this root. This is
`arrayEnemyDetails` in the [original disassembly](https://github.com/Silenthal/bn1/blob/develop/source/enemy_detail.S#L8-L19).

| Offset | Size | Contents |
| --- | --- | --- |
| +0x00 | u16 | Base HP |
| +0x02 | byte | Element: 0 Null, 1 Elec, 2 Fire, 3 Aqua, 4 Wood |
| +0x03 | signed byte | HP-label vertical offset |
| +0x04 | byte | Actor routine index |
| +0x05 | byte | Compressed-sprite selector; `0xFF` occurs in special and Navi records |
| +0x06 | 2 bytes | Zero padding |
| +0x08 | u32 | Family parameter passed to the actor initializer |
| +0x0C | 20 bytes | Ten u16 battle rewards, arranged as five pairs |

HP and element occupy separate fields here. CPU `0x08009B6C` loads the
whole HP word and copies it to current/max HP. The actor routine index
selects a four-byte Thumb pointer from **`0x3200`**, an 83-entry actor table;
the native dispatcher reads it at CPU `0x080033DA` to `0x080033E4`.
The full family parameter is passed from the enemy record, so it should not
be reduced to a single version byte.

GutsMan V1/V2/V3 are IDs `0x60..0x62` at `0xA9D4`, `0xA9F4` and
`0xAA14`, with base HP 200/400/600. Their routine index 12 selects
`0x0805C0F9`. Their stored family parameters are 0/0/2; the ID and encounter
also matter. The [enemy definitions](https://github.com/Silenthal/bn1/blob/develop/assets/data/enemy/attribute.inc#L1635-L1685)
include boss parts and zero-HP helper records as well as ordinary enemies.

### Battle rewards

Rewards are part of each enemy record, starting at +0x0C. The native picker
at CPU **`0x0807D80E`** uses the busting level to select a 16-entry weight
row at ROM `0x7D858`. The random low nibble chooses one of the five reward
pairs; random bit 4 chooses one of that pair's two words.

For BN1, **bit 15 means zenny** and the low 15 bits give the amount.
Otherwise the low byte is the chip ID and the high byte its code. For
example, Mettaur1's row includes 60 zenny, MetGuard G and ShokWave C.
See the [native reward picker](https://github.com/Silenthal/bn1/blob/develop/source/effect/battle_result.S#L1425-L1481)
and [record macros](https://github.com/Silenthal/bn1/blob/develop/include/macros/enemy_detail.inc#L1-L16).
This is a different reward encoding from the BN2-6 format.

### Chip records

The chip table is **`0x7D70 + chip ID * 28`**, with 240 stored records,
IDs `0x00..0xEF`, ending before `0x97B0`. The getter is CPU
**`0x08007D60`**. Its fields come from
[`dataChipDetailList`](https://github.com/Silenthal/bn1/blob/develop/source/battle/battle_util2.S#L154-L180).

| Offset | Size | Contents |
| --- | --- | --- |
| +0x00 | 5 bytes | Available letter codes; `0xFF` means no code |
| +0x05 | byte | Attack element |
| +0x06 | byte | Attack-family selector, stored as family index * 4 |
| +0x07 | byte | Attack subfamily |
| +0x08 | byte | Rarity, stored as stars minus one |
| +0x09 | byte | Library position; `0xFF` marks no library entry |
| +0x0A | byte | Alphabetical sort position |
| +0x0B | byte | Zero in all 240 stored definitions |
| +0x0C | u16 | Stored attack power |
| +0x10 | pointer | Icon tiles |
| +0x14 | pointer | Card image |
| +0x18 | pointer | Card palette |

Cannon, chip ID 1, starts at `0x7D8C` and stores 40 power; HiCannon, ID 2,
starts at `0x7DA8` and stores 80. Internal and special records also occupy
this array. A stored power value is not a complete description of every
attack routine's result.

## [01] Enemy records

### BN2 and BN3 enemy fields

The original enemy records are eight bytes each: BN2 Relocalized 1.01
uses ROM `0x15154`, and BN3 Blue US uses `0x19618`.

| Offset | Field |
| --- | --- |
| `+0..+1` | Packed `u16`: base HP in bits 0-11, element in bits 12-15. |
| `+2` | Upward offset, in screen pixels, for the enemy's HP-number display. |
| `+3` | Behavior-family index into the original function-pointer table. |
| `+4` | Byte offset into the graphics-bank pointer table. The checked records use 0, 4 or 8. |
| `+5` | Graphics-resource index within that bank's pointer array. |
| `+6` | BN2: conditional HP multiplier divided by 16. |
| `+7` | Behavior version passed to the actor initializer. |

Byte `+2` positions the HP digits, rather than defining an enemy hitbox.
The display code reads the enemy's live HP, smooths the displayed number,
projects its position to the screen and subtracts this byte from screen Y
before drawing the digits.

The graphics selector is a pair. For BN2, load the bank pointer from
`ROM 0x1E9D8 + byte[enemy + 4]`, then load the resource pointer at
`bank + 4 * byte[enemy + 5]`. BN3 uses the same formula with bank root
`0x24764`. This is why values 0, 4 and 8 in byte `+4` should not be
multiplied by four again. The preload path recognizes compression from
the resource pointer's high bit and loads its LZ77 data. Every compressed-resource pointer
referenced by the 185 BN2 or 244 BN3 records points within the image
and has the expected LZ77 header. These spans contain 58 and 60 distinct
bank/index pairs respectively.

In BN2, flag `(8,0x64)` controls the alternate HP initializer at ROM
`0x10DE8`. When the flag is set, the initializer computes
`floor(base HP * byte[enemy + 6] / 16)`; otherwise it keeps base HP.
Stored 16 preserves HP and 24 applies a 1.5 multiplier.

BN3's initializer at CPU `0x080147B0` copies base HP directly to actor
+0x24/+0x26. Its helper at `0x080103C4` registers the actor in one of three
HP-display slots, keeping the enemy ID, a display flag, current HP and the
actor pointer. If all three slots are occupied, it leaves them alone.

### BN4 enemy fields

BN4 keeps one 12-byte record per enemy ID at `0x11888`. The native getter is
CPU `0x08011878`. The table has 253 enemy-ID records.

| Offset | Size | Field |
| --- | --- | --- |
| +0x00 | u16 | HP in bits 0-11; element in bits 12-15 |
| +0x02 | byte | Actor type, selecting its behavior routine |
| +0x03 | byte | Battle sprite list as a byte offset: 4 for virus list 1, 8 for Navi list 2 |
| +0x04 | byte | Sprite number within that list |
| +0x05 | byte | Family version |
| +0x06 | signed byte | Horizontal status-effect attachment offset, mirrored with facing |
| +0x07 | signed byte | Status-effect attachment height |
| +0x08 | signed byte | Horizontal held-chip display offset, mirrored with facing |
| +0x09 | byte | Held-chip display height; negated when stored in the display queue |
| +0x0A | u16 | Base attack word |

The attachment reader is CPU `0x080133EE` to `0x080133FE`. The held-chip
reader is `0x080167E2` to `0x080167F2`; its queue checks the actor's chip
field at `0x08014AFE`. These four bytes are display placement data.
[BN4 record reference](https://github.com/saschb2b/Mega-Man-Battle-Network-Cyberworld-Endless/blob/main/src/emu/bn4.h#L255).

### BN5 and BN6 version stats

BN5 and BN6 separate identity from version stats:

| Game | Three-byte ID entry | Stat pointer root | Native stat getter |
| --- | --- | --- | --- |
| BN5 | `0x14C8C + ID * 3` | `0xD17C` | CPU `0x0800D158` |
| BN6 | `0x182C4 + ID * 3` | `0xF260` | CPU `0x0800F23C` |

The ID bytes are version, actor type and behavior index. Follow the stat root by
actor type * 4, then behavior index * 4, then version * 6.

| Stat offset | Size | Field |
| --- | --- | --- |
| +0x00 | u16 | HP in bits 0-11; element in bits 12-15 |
| +0x02 | byte | Stored version tag; it matches the ID-entry version for all 377 BN5 and 401 BN6 IDs checked |
| +0x03 | byte | Spawn and movement flags |
| +0x04 | u16 | Base attack word |

For flags +0x03, `01` gives SuperArmor, `02` AirShoes, `04` FloatShoes and
`08` the ice-affected flag. The native setup also handles `10` by setting
object flag `0x08000000`, but no checked row sets it. Bits 5-7 are clear in
all checked rows. The readers are CPU `0x08013C4E` onward in BN5 and
`0x08016FD4` onward in BN6.
[BN5 roots](https://github.com/saschb2b/Mega-Man-Battle-Network-Cyberworld-Endless/blob/main/src/emu/bn5.h#L12),
[BN6 native structure](https://github.com/dism-exe/bn6f/blob/master/asm/asm00_2.s).

The attack word does not hold a second element nibble. Native spawn copies it
whole to the actor's damage field, and all checked base values are below
`0x1000`. Individual attacks can replace it. Gregar's own power and HP hooks
below are a concrete example.

## [02] Chip records

BN4, BN5 and BN6 use 44-byte records. BN4's fields +0x06 through +0x08 and the
meaning of +0x15 differ from later games.

| Game | Root | Records | Native getter |
| --- | --- | --- | --- |
| BN4 Red Sun | `0x197EC` | 389 | CPU `0x080190D0` |
| BN5 Team Colonel | `0x1E210` | 424 | CPU `0x0801DF0C` |
| BN6 Gregar | `0x21DA8` | 411 | CPU `0x08021AA4` |

| Offset | Size | BN4 | BN5 | BN6 |
| --- | --- | --- | --- | --- |
| +0x00..0x03 | 4 bytes | Available codes | Same | Same |
| +0x04 | byte | Attack element | Same | Same |
| +0x05 | byte | Rarity | Same | Same |
| +0x06 | byte | MB cost | Icon element/kind | Icon element/kind |
| +0x07 | byte | Icon element/kind | Library class | Library class |
| +0x08 | byte | Library class | MB cost | MB cost |
| +0x09 | byte | Effect/display flags | Same | Same |
| +0x0A | byte | Mood damage and counter eligibility: low seven bits supply the normal mood amount; bit 7 prevents a counter hit | Same | Same |
| +0x0B | byte | Attack family | Same | Same |
| +0x0C | byte | Attack subfamily | Same | Same |
| +0x0D | byte | DarkSoul use behavior | Same | Retained DarkSoul behavior metadata |
| +0x0E | byte | DarkSoul decision flags | Same | Retained DarkSoul behavior metadata |
| +0x0F | byte | - | - | Lock-on enable |
| +0x10..0x13 | 4 bytes | Family-specific attack parameters | Same | Same |
| +0x14 | byte | Chip-use lockout/delay | Same | Same |
| +0x15 | byte | Karma requirement | Karma requirement | Library number |
| +0x16 | byte | Library/behavior flags | Same | Same |
| +0x17 | byte | Target-range class | Target-range class | Lock-on type |
| +0x18 | u16 | Alphabetical sort position | Same | Same |
| +0x1A | u16 | Power or computed-power index | Same | Same |
| +0x1C | u16 | ID/library sort position | Same | Same |
| +0x1E | byte | Chip Gate usage limit | Same | Same |
| +0x1F | byte | Reserved, zero in all 389 records | Special attack setup selector; 255 means none | DarkChip replacement selector; 255 means none |
| +0x20 | pointer | Small icon | Same | Same |
| +0x24 | pointer | Card image | Same | Same |
| +0x28 | pointer | Card palette | Same | Same |

The +0x0A byte travels with the attack's damage. It is not the length of
the enemy's counter window. The hit routine tests that window separately.
With bit 7 clear and a nonzero low-seven-bit amount, a hit during the
window can set the counter-hit result. Setting bit 7 skips that result.
On an ordinary hit, the low seven bits also supply the amount removed
from the target's nonzero mood value, stopping at 1. Cannon stores 30 in
all three games.

The original readers are CPU `0x08012BF4` and `0x0800F546` in BN4, and
`0x08016A40` and `0x08012818` in BN5. In Gregar, the corresponding hit
code is stored at ROM `0x1D785A`; its mood updater is CPU `0x08015C12`.
A counter hit replaces the gain bookkeeping: BN4 uses `0xFF`, while
BN5/6 use the separate `0x8000` marker. The common mood-loss step still
processes the resulting low seven bits. That contributes 127 in BN4 and
zero in BN5/6 through this step. These counter results are separate from
the ordinary mood amount stored in the chip.
[Collision fields](https://github.com/dism-exe/bn6f/blob/d57c1968d27452de1042eff78b5dfbf124922666/include/structs/CollisionData.inc),
[original hit routine](https://github.com/dism-exe/bn6f/blob/d57c1968d27452de1042eff78b5dfbf124922666/asm/asm38.s#L3419).


Codes are 0-25 for A-Z, 26 for `*`, and 255 for no code. Attack element is
0 Null, 1 Fire, 2 Aqua, 3 Elec, 4 Wood. Icon kinds use a different numbering.
Karma values are 0 neutral, 1 light and 2 dark. Do not read BN6's library
number as karma.
[BN4 fields](https://github.com/StraDaMa/mmbn-chip-tables/blob/master/bn4r_chip_table.asm),
[BN5 fields](https://github.com/StraDaMa/mmbn-chip-tables/blob/master/bn5c_chip_table.asm),
[BN6 structure](https://github.com/dism-exe/bn6f/blob/master/include/rom_structs/ChipData.inc).

Effect flags +0x09 are `01` screen dim, `02` show power, `04` Navi chip,
`08` bonus-reward chip, `10` question-mark attack, `20` DarkChip,
`40` show in Library, and `80` variable/computed attack. DarkSoul flags +0x0E use `01` AreaReturn,
`02` PanelRepair and `04` learnable in the older definitions.
[Flag definitions](https://github.com/StraDaMa/mmbn-chip-tables/blob/master/bn5_chip_macros.asm).

Library flags +0x16 include `01` secret, `02` Rush trigger, `04` first-version
chip, `08` second-version chip, `10` untradable, `20` hide from pack, and `40`
attack modifier. In BN5/6, `80` skips a class-dependent use deduction in the
native chip-use path: CPU `0x0802D84A` and `0x0800EEC2`. This describes the
observed branch without assigning the deducted working value a new name.

The native attack-variable builders read +0x10..0x13 together, then +0x0A,
+0x14, +0x0C and +0x0B: BN4 CPU `0x0800D40E`, BN5 `0x0800FE84`, BN6
`0x080126FE`. Native DarkSoul readers use +0x0D/+0x0E in BN4/5; the retained
BN6 bytes should not be treated as a separate, demonstrated BN6 behavior feature.
BN5's +0x1F reader at CPU `0x080100C6` dispatches six setup callbacks from
`0xEC78`; 255 skips the callback. BN6's reader at `0x080127FC` selects a
DarkChip replacement through `0x08010D58`.

Graphics pointers can point at RAM. BN4 Duo/PrixPowr, IDs 311/312, name EWRAM
for all three art fields. BN5 LeadRaid/ChaosLrd, IDs 311/312, name EWRAM
palettes. All other checked art pointers, including every BN6 one, point
inside the supplied ROM. Preserve these entries when writing a parser.

## [03] Attack families

The four parameter bytes do not have one meaning shared by every chip.
The family and subfamily select code which interprets them. For example,
BN4 FlmLine1, ID 12, stores parameters `0,40,0,0`; its flame family uses the
second parameter as its lifetime. BN6 BusterUp, ID 175, stores `1,0,0,0`;
its routine at CPU `0x08010820` adds the first parameter to battle Attack.
[Flame family](https://github.com/saschb2b/Mega-Man-Battle-Network-Cyberworld-Endless/blob/main/src/emu/bn4_chips.h),
[BusterUp routine](https://github.com/saschb2b/Mega-Man-Battle-Network-Cyberworld-Endless/blob/main/src/emu/bn6_chips.h#L325).

A power value of 1000 or above selects a native computation by value - 1000.
The routine-pointer tables are BN4 `0x19380` (51 entries), BN5 `0xE728` (76),
and BN6 `0x109DC` (45). These are code selectors, not damage values.

Enemy attacks also have state-specific tables and immediate values in code.
The examples below show the original parameter blocks and the consumers which
make their meaning clear. Timer constants are native update counts; pauses and
state transitions can change their elapsed wall-clock duration.

## [04] GutsMan in BN4

His eleven-entry state table is `0xB7458`. State 6 reaches CPU `0x080B7484`;
states 7-10 reuse routines at `0x080F0434`, `0x080F050A`, `0x080F05BA`
and `0x080F069A`.
[State-table reference](https://github.com/saschb2b/Mega-Man-Battle-Network-Cyberworld-Endless/blob/main/src/emu/bn4_navis.h#L115).

The decision's movement-count table at `0xB75B4` holds 5,4,3,2 for versions
0-3. Its movement recovery table at `0xB73AC` holds 50,42,36,30, read by CPU
`0x080B7718`. State 8 starts a 40-count wind-up at `0x080F0540`, spawns the
attack when the count reaches 20 at `0x080F0550`, then starts a 30-count
recovery at `0x080F059C`.

## [05] Colonel in BN5

His twelve-entry state table is `0xF80E4`, selected by Navi behavior index 7.
The state dispatcher at CPU `0x0801857A` makes r6 the state variables
(AIData +0x80) and r7 the attack variables (AIData +0xA0). This distinction
matters: r7 +0x08 is damage, while r7 +0x10 is a timer.
[Navi arrays](https://github.com/saschb2b/Mega-Man-Battle-Network-Cyberworld-Endless/blob/main/src/emu/bn5.h#L297).

| Attack-power row | Version 0 | Version 1 | Version 2 | Version 3 | Version 4 multiplier |
| --- | --- | --- | --- | --- | --- |
| `0xF8114` | 20 | 120 | 140 | 200 | 20 |
| `0xF811E` | 20 | 160 | 180 | 240 | 25 |
| `0xF8128` | 10 | 50 | 60 | 75 | 7 |
| `0xF8132` | 15 | 90 | 120 | 150 | 15 |
| `0xF813C` | 5 | 30 | 40 | 50 | 5 |
| `0xF8146` | 15 | 60 | 90 | 150 | 10 |
| `0xF9254`, `0xF925E`, `0xF9268` | 30 | 60 | 120 | 200 | 20 |

Each row is five u16 values. Native reader `0x0800DB98` selects ordinary
versions directly; version 4 multiplies the fifth value by AIData +0x0C. The
first block's consumers include CPU `0x080F82DA`, `0x080F84D2`, `0x080F8476`,
`0x080F8504` and `0x080F81D6`, which put these values into attack fields. For
an immediate timing example, state 9 at `0x080F8C18` starts an eight-count
wait at `0x080F8C50` and decrements it at `0x080F8C72`.

## [06] Gregar in BN6

His fifteen-entry state table is `0x104F9C`, Navi behavior index 20. The post-spawn
hook at CPU `0x08105074` replaces current/max HP from `0x1050DC`:
2500,3000,4000,5000 for selector values 0-3. Its selector is CPU
`0x0800FE36`. Thus the base stat row does not always give final battle HP.
[Navi hooks](https://github.com/saschb2b/Mega-Man-Battle-Network-Cyberworld-Endless/blob/main/src/emu/bn6_navis.h#L19).

Gregar's real attack-power table is `0x105418`, seven rows of four u16 values,
eight bytes per row:

| Row | Version 0 | Versions 1-3 |
| --- | --- | --- |
| 0 | 50 | 150 |
| 1 | 100 | 300 |
| 2 | 100 | 300 |
| 3 | 60 | 180 |
| 4 | 100 | 300 |
| 5 | 70 | 210 |
| 6 | 180 | 540 |

The companion table at `0x10546C` has the same shape and supplies 10 for every
secondary control value. CPU `0x081053A6` selects attack * 8, reads both words
through `0x0800FE12`, and stores control <<16 | damage at AttackVars +0x08.
Its callers select rows 0,1,2,3,5,6; `0x081053D4` returns row 4's packed value
to its caller. This is separate from the base row's attack value of 10.

| Parameter block | Shape | Native getter |
| --- | --- | --- |
| `0x10518C` | Four vectors of four version bytes | CPU `0x08105152` |
| `0x1051C8` | Three vectors of four version bytes | CPU `0x0810519C` |
| `0x105200` | Three vectors of four version bytes | CPU `0x081051D4` |
| `0x10521C` | One vector of four version bytes | CPU `0x0810520C` |
| `0x10524C` | Three vectors of four version bytes | CPU `0x08105220` |
| `0x105274` | Two vectors of four version bytes | CPU `0x08105258` |

For example, `0x1051C8` contains vectors 10/10/10/10, 30/26/20/16 and
60/60/40/40. Preparation at CPU `0x081052A8` uses this block for state 10
(`0x08105636`). That state's code also supplies a three-count opening wait at
`0x0810567A` and seven rising updates at `0x0810572C`.

These Gregar tables use selectors 0-3. The generic selector has a separate
version-4 path; higher enemy IDs do not add rows to these tables. Follow that
path before extending the boss-version list.

## [07] BN2/3 encounter selection

The eight-byte encounter rows hold both selection information and battle
settings. Their panel-layout field selects the 24 original panel bytes,
separate from the object list that places MegaMan, viruses and obstacles.

| Offset | BN2 Relocalized 1.01 | BN3 Blue US |
| --- | --- | --- |
| `+0` | Selection weight. | Battlefield/panel-layout ID. `0xFF` ends the encounter list. |
| `+1` | Encounter-suppression threshold, compared with twice MegaMan's derived growth score. | Selection weight. |
| `+2` | Battlefield/panel-layout ID. | Encounter-suppression threshold, compared with `(100 + 20 * byte[0x02001A20]) / 10`. |
| `+3` | Music ID. The checked random lists use `0x1B` or `0x1C`. | Eligibility mask, ANDed with the caller's requested mask. |
| `+4` | `u32` pointer to the object/formation list. | `u32` pointer to the object/formation list. |

BN2's layout loader uses `ROM 0x8DEC + layout ID * 24`; BN3 uses `ROM 0xBFDC +
layout ID * 24`. Both copy the 24 bytes into panel records at a sixteen-byte
stride. BN2's music byte reaches the song-start wrapper at ROM `0x5A8`, then
the audio engine's song table at `0xF3898`.

The suppression fields are used after an encounter is selected. A larger
player-side value can cancel the encounter when the suppression branch is
active. They are separate from the formation's enemy IDs and HP records. The
BN3 caller obtains its requested mask from byte getter `0x47334` with index
`0x1B`: `0xFF` supplies zero, otherwise the mask is `1 << value`.

BN2's picker at ROM `0x50AC` uses the low random byte. It selects the current
row when the remaining roll is less than or equal to that row's weight;
otherwise it subtracts the weight and continues. The first row includes roll
zero; a first row with weight zero can still be chosen on that roll. Later
rows use the remaining ranges. This is why the table walker covers rolls 0-255
and stops once the cumulative stored weights reach at least 255, rather than
looking for a terminator or assuming all weights add to 256.

BN3's picker at `0x5C5E` scans to `0xFF`, collects rows matching the mask,
sums their weights, and uses the random high word modulo that sum. Its
subtraction test selects on a strict borrow. A zero input mask becomes `0x1F`;
if no rows qualify, the picker retries with `0x1F`. The largest checked
eligible set has 20 rows, within its 32-entry temporary array.

Both pickers first choose the real-world or network root from the pair at ROM
`0x5148` in BN2 or `0x5DF0` in BN3. BN2's roots are `0x50F0` and `0x50F4`;
BN3's are `0x5CF0` and `0x5D70`. The group then selects a map directory, and
the map ID selects an encounter-list pointer.

BN2's network groups `0x80..0x8F` use sixteen pointers per directory;
`0x90..0x93` have two sixteen-map banks. Group `0x94` has four banks, so its
directory at `0x1AD78` contains 64 pointers. Helper `0x5154` dispatches the
five special groups through the table at `0x5170`. For group `0x94`, helper
`0x5214` dispatches map handlers through `0x5228`. Its map 9 handler at
`0x52EA` adds `0x40` when flag `(0,0xCF)` is set and `(0,0xCC)` is clear.
Independently, it adds `0x80` when `(0,0xB1)` is set and the value from helper
`0x25514`, minus one when flag `(3,0xAB)` is set, is at least 247. Thus bank
offsets 0, `0x40`, `0x80` and `0xC0` are native possibilities.

BN3's map directories contain 32 pointers: sixteen normal and sixteen
alternate slots. Helper `0x5DFC` dispatches 23 network-group handlers through
`0x5E18`; their returned byte offset selects the normal or alternate bank.

The stored directories contain 85 lists, 914 encounter rows and 765 formations
in BN2, and 106 lists, 951 rows and 827 formations in BN3. These counts
include shared map-directory references once per stored list. Scripted battles
use their own selection paths.

### Alternate encounter banks

In the tables below, `(bank, ID)` identifies an argument pair to the native
flag getter. An entry selects the alternate bank when its first flag is set
and its second flag is clear. Other map slots use bank offset zero.

| BN2 network group | Map | Set flag | Clear flag | Bank offset |
| --- | --- | --- | --- | --- |
| `0x90` | 0 | `(0,0x54)` | `(0,0xF5)` | `0x40` |
| `0x91` | 0 | `(0,0x55)` | `(0,0xF6)` | `0x40` |
| `0x92` | 1 | `(0,0x56)` | `(0,0xF7)` | `0x40` |
| `0x93` | 0 | `(0,0x7E)` | `(0,0xF9)` | `0x40` |
| `0x94` | 1 | `(0,0x7F)` | `(0,0xFA)` | `0x40` |
| `0x94` | 4 | `(0,0x57)` | `(0,0xF8)` | `0x40` |
| `0x94` | 6 | `(0,0x80)` | `(0,0xFB)` | `0x40` |
| `0x94` | 7 | `(0,0xD1)` | `(0,0xCE)` | `0x40` |
| `0x94` | 8 | `(0,0xD0)` | `(0,0xCD)` | `0x40` |

Group `0x94` map 9 uses the combined `0x40`/`0x80` conditions described above.
Its two conditions can select any of the four stored banks.

| BN3 network group | Map | Set flag | Clear flag | Additional condition for offset `0x40` |
| --- | --- | --- | --- | --- |
| `0x82` | 2 | `(1,0x14)` | `(1,0x84)` | None |
| `0x8C` | 0 | `(1,0x08)` | `(1,0x81)` | Byte getter `0x47334(0x1A)` or word `[global +0x78] +0x3C` is nonzero |
| `0x8C` | 15 | `(1,0x10)` | `(1,0x83)` | None |
| `0x8D` | 0 | `(1,0x40)` | `(1,0x88)` | None |
| `0x90` | 1 | `(1,0x04)` | `(1,0x80)` | None |
| `0x92` | 0 | `(1,0x18)` | `(1,0x85)` | None |
| `0x93` | 0 | `(1,0x0C)` | `(1,0x82)` | u16 at field-state `+0x20` is at most one quarter of u16 `+0x22` |
| `0x93` | 3 | `(1,0x1C)` | `(1,0x86)` | None |
| `0x94` | 5 | `(1,0x3C)` | `(1,0x87)` | Helper `0x3B784` returns nonzero |

Here `global` is the native global-pointer structure held in register r10;
field state is the pointer at `global +8`. The group handlers at
`0x5E74..0x5FCC` apply these conditions before the weighted picker runs.
