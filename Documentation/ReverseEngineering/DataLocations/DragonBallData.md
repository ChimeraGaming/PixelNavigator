# Dragon Ball Z - Original Game Data

[Back to the game index](ActionGames.md)

## Contents

1. [The Legacy of Goku](#01-the-legacy-of-goku): [movement fields](#movement-and-target-responses), [movement planes](#movement-bitmap-plane)
2. [The Legacy of Goku II](#02-the-legacy-of-goku-ii)
3. [Buu's Fury](#03-buus-fury)

The addresses in the tables are ROM file offsets. Add `0x08000000` for the
GBA CPU address. Addresses marked CPU name the original code which reads the
data. A live actor's current HP belongs to RAM and can change during a fight.

## [01] The Legacy of Goku

USA, `ALGE`, revision 0, 8 MiB. SHA-1:
`a3c8c76742f11fc6a3f6e3fcca20992458cac0b5`.
This matches the image named by the
[Legacy of Goku disassembly](https://github.com/siruiusamory-cmyk/legacyofgoku-disasm).

For live health bars, [Legacy1State](../../../Android/source/com/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State.java#L64) follows each combat object's pointer and reads current/max HP at live offsets +0x4C/+0x50. The field-object record supplies position, direction, animation and graphics. [The tracking view](../../../Android/source/com/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView.java#L223) draws the health bars from those values.

### Enemies and bosses

The combat table starts at `0x6B6094`. There are 35 slots of 64 bytes:
34 named rows and an empty final slot. The constructor at CPU `0x08006D90`
accepts IDs 0-34, loads the root at `0x08006E68`, then multiplies the ID by
64. Ordinary enemies and bosses use this same table.
[Original table layout](https://github.com/siruiusamory-cmyk/legacyofgoku-disasm/blob/53daea5dce101411f42575d4efda0488273de3fb/tools/research/actor_rows.py).

| Offset | Size | Contents |
| --- | --- | --- |
| +0x00 | u32 | Stored actor ID |
| +0x04 | pointer | Original ASCII actor name |
| +0x08 | u16 | Actor class |
| +0x0C | u32 | Experience reward, copied to actor +0x84 |
| +0x10/+0x12/+0x14 | Three s16 | Movement and opponent-response selectors; [field details](#movement-and-target-responses) |
| +0x1A | u16 | [Movement-bitmap plane](#movement-bitmap-plane) |
| +0x1C..0x26 / +0x2A..0x30 | Halfwords | Distances and coordinate defaults; [field details](#movement-and-target-responses) |
| +0x28 | s16 | Overlap-priority selector; original update table at ROM `0x116A4` |
| +0x34 | u32 | Energy value, copied to actor +0x54 and +0x58 |
| +0x38 | u32 | HP, copied to current/max HP at actor +0x4C/+0x50 |
| +0x3C | u32 | Guard amount for reducing incoming damage, copied to actor +0x60 |

For a direct example, ID 4 is `raditz`, with stored HP 8,000. The four
Frieza rows are IDs 26-29; `frieza_4` stores 1,000,000 HP. These are the
original combat values, without a conversion to an on-screen stat scale.
The HP copies are at CPU `0x08006E76..0x08006E84`.

### Experience and guard

The experience field is used on the normal defeat path. CPU
`0x0800751C..0x08007528` adds the defeated actor's reward to the player's
experience, then calls `0x08005C32` to compare the total with the level
thresholds at ROM `0x114A8`. The wolf, ID 2, stores 70 experience, 350 HP
and a guard amount of 200. Several story bosses store zero experience in
this table.

The last word is a defensive value, rather than the actor's attack power.
The incoming-damage reader at CPU `0x0800737A` loads it from the victim.
When the ordinary guard path is reached and the amount is nonzero, the
game draws a number from 0 through 10,000 and selects one of these results.
Here, `D` is incoming damage and `G` is the stored guard amount.

| Draw | Damage after guard |
| --- | --- |
| 9,001-10,000 | `max(0, D - G)` |
| 7,501-9,000 | `max(0, D - (G >> 1))` |
| 5,001-7,500 | `max(0, D - (G >> 2))` |
| 4,801-5,000 | Hit rejected with zero damage |
| 0-4,800 | `D` |

The constructor and the damage reader use the same actor field. The
table's earlier `damage` label should not be read as outgoing attack
damage.

The overlap selector chooses from the priorities `8, 10, 12, 14, 16, 18,
19, 20` at ROM `0x116A4`. CPU `0x0800866E` writes the selected value to
actor +0x0C. On this actor-update path, rectangle overlap is tested before
the branch at `0x0800856C` compares those priorities and resets the lower-priority actor
to state 0. On a tie, it resets the other actor in that comparison. The
wolf uses selector 6, priority 19; Raditz uses selector 4, priority 16.
This is the overlap branch's ordering value, rather than a movement speed.
[Original record definitions](https://github.com/siruiusamory-cmyk/legacyofgoku-disasm/blob/53daea5dce101411f42575d4efda0488273de3fb/tools/research/actor_rows.py),
[original combat paths](https://github.com/siruiusamory-cmyk/legacyofgoku-disasm/blob/53daea5dce101411f42575d4efda0488273de3fb/docs/COMBAT_RUNTIME.md).

### Movement and target responses

The halfwords between the experience and energy fields belong to several
different parts of the actor's movement state. The selected fields below
are inside the same 64-byte record at ROM `0x6B6094`; gaps do not change
that record size.

| Offset | Size | Contents |
| --- | --- | --- |
| +0x10 | s16 | Movement mode when no opponent is selected |
| +0x12 | s16 | Response to a newly selected nearby opponent |
| +0x14 | s16 | Response to an already tracked opponent |
| +0x1A | u16 | Movement-bitmap selector: exactly 1 selects plane 1; other values select plane 0 |
| +0x1C | s16 | Shared movement and engagement distance |
| +0x1E/+0x20 | Two s16 | Default home X/Y for movement mode 5 |
| +0x22 | s16 | Home-distance threshold for movement mode 5 |
| +0x24/+0x26 | Two s16 | Default goal X/Y for movement mode 2 |
| +0x2A/+0x2C | Two s16 | Initial movement-coordinate cache X/Y |
| +0x2E/+0x30 | Two s16 | Initial remembered route endpoint X/Y |

The distance and coordinate defaults at +0x1E..+0x26 and +0x2A..+0x30
are zero in every stored row. They are starting values, not the placed
actor's final map position.
For example, placement initialization at CPU `0x080085B4..0x080085BE`
replaces the coordinate cache with the supplied position, shifted right
three bits. The route reader at `0x08006F4E` compares a new destination
against the remembered endpoint before rebuilding a route.

#### Movement-bitmap plane

Row +0x1A selects a **movement-bitmap plane**. The constructor copies it
to actor +0x46. Placement setup at CPU `0x0800865A..0x0800866C` writes
plane 1 to actor +0x10 only when the value is exactly 1. Every other value
selects plane 0. The two pterodactyl rows store 1; the other 33 rows store
zero.

The movement test at `0x080078AC` passes this plane to `0x0800F358`, which
calls the rectangle checker at `0x08004FFA`. That checker reads packed
map bits from RAM `0x02005040 + plane * 0x1D4C`. It checks the rectangle
against the map bounds, then requires each covered tile's bit to be set.
For tile coordinates `(x, y)`, its bit index is `y * map width + x`.
The plane selects a separate map bitmap, not a sprite size or an extra
height added to the actor's position.

#### Movement without a selected opponent

CPU `0x08007748` dispatches +0x10 through a six-entry table. The stored
records use modes 0..4; mode 5 is implemented in the reader but absent
from these 35 rows.

| Mode | Request made by this branch |
| --- | --- |
| 0 or 1 | No new movement request |
| 2 | Move toward the goal at actor +0x70/+0x74 |
| 3 | Follow the local waypoint list, with a wandering fallback |
| 4 | Choose a nearby wandering destination |
| 5 | Return toward the home point at actor +0x68/+0x6C when its Manhattan distance is at least actor +0x64; otherwise wander |

The three mode-5 defaults come from row +0x1E/+0x20/+0x22. Their role is
visible in the original branch at `0x0800782E`; their presence does not
mean a stored enemy currently uses that mode. Modes 0 and 1 can still
take the separate opponent-response branches below.

#### Nearby and already tracked opponents

The original distance helper, CPU `0x0800F570`, returns
`abs(x1 - x2) + abs(y1 - y2)`. In the nearby-target branch at
`0x0800767C`, the player is eligible when that distance is no greater
than +0x1C. The comparison uses the actor's movement coordinates.

For a newly selected opponent, +0x12 chooses the following response.
These are numeric descriptions of the original branches, rather than
names recovered from a menu.

| Value | Response |
| --- | --- |
| 0 | Use the retreat helper |
| 1 | Use the approach/attack helper |
| 2 | Approach only if the target appears in the actor's five-entry candidate list; otherwise retreat |
| 3 | Approach if the target's actor +0x25C pointer is nonzero; otherwise retreat |
| 4 | Retreat, including when the actor already has a tracked opponent |

Value 2 has a native branch but is absent from the stored +0x12 values.
The approach/attack helper is CPU `0x0800F774`; the retreat helper is
`0x0800F9AC`. They still perform their own movement, attack and map tests.

For an already tracked opponent, +0x14 selects an HP-based policy:

| Value | Policy |
| --- | --- |
| 0 | Approach/attack |
| 1 | Approach when `target HP + (target HP >> 3) < target max HP`; otherwise retreat |
| 2 | Approach when own current HP exceeds target current HP; otherwise retreat |
| 3 | Approach normally. Below `max HP >> 1`, retreat when the original 0..100 draw is 0..5 |

CPU `0x08007598..0x08007666` contains these tests. The wolf uses policy
3; the snake uses policy 2. A +0x12 value of 4 takes priority over this
table and sends the actor to the retreat helper.

The distance at +0x1C also bounds wandering and supplies retreat spacing.
The wandering helper at `0x0800F6A0` caps it at 14 and, for a positive
value `R`, tries offsets `R / 2 - draw(0..R)` on both axes, using integer
division. It then clamps the destination to the map limits and checks
the route. This shared field should not be described as a sprite width
or a guaranteed attack reach.
[Original record definitions](https://github.com/siruiusamory-cmyk/legacyofgoku-disasm/blob/53daea5dce101411f42575d4efda0488273de3fb/tools/research/actor_rows.py).

### Pickups

The pickup definitions start at `0x5C224C`, with 34 records of 24 bytes.
The map pickup reader at CPU `0x08005D74` takes a placed object's type byte,
multiplies it by 24, and calls the definition's +0x0C handler. The same
definitions supply the app's pickup sprites.
[Sprite extractor](../../../Scripts/Extract-Legacy1-Sprites.py).

| Offset | Size | Contents |
| --- | --- | --- |
| +0x00/+0x02 | Two u16 | Width and height |
| +0x04 | u32 | Stored display/control value |
| +0x08 | pointer | Original graphics/frame data |
| +0x0C | Thumb pointer | Collection handler |
| +0x10 | Thumb pointer | Inventory-use handler |
| +0x14 | pointer | Optional text |

Health herbs are types 11-13. Type 19 is the Senzu Bean; its use handler at
CPU `0x08001730` restores current HP to max HP. Types 31-33 are the green,
yellow and red flight charges. Their handler at `0x0800D20A` supplies 5,
10 and 20 respectively. This table includes scenery and quest objects as
well as consumable pickups.

### Maps and placed objects

The map package retains the original address for each of the 42 maps in
`objects/catalog.json`. For map 0, the descriptor is CPU `0x081C7C48`, its
subdescriptor is `0x081C9214`, and its actor list is `0x081C84D0`.
Follow each map's actor, prop and effect pointers rather than applying a
single fixed placement count to every map.

## [02] The Legacy of Goku II

USA, `ALFE`, 8 MiB. SHA-1:
`18e0715dec419f3501c301511530d2edcd590f8b`.

| Data | ROM offset | Layout |
| --- | --- | --- |
| Maps | `0x409368` | 327 records, 56 bytes each |
| Enemy and boss stats | `0x6D56AC` | 109 records, 24 bytes each |
| Scouter entries | `0x6F8E40` | 128 records, 20 bytes each |
| Items | `0x6ADE24` | 50 records, 56 bytes each |
| Shared level thresholds | `0x1D9834` | 50 u32 entries |
| Quest log | `0x6D68DC` | 43 records, 16 bytes each |

These roots are named in the
[ALFE profile](https://github.com/Arefu/Legacy/blob/514d7e07f4ac65365b063a0c780b2b69e51e8f9f/DBZKit/Dragon%20Radar/games/ALFE.json).
The map renderer also uses the original world-map descriptor at `0x5C0814`.
[Map extractor](../../../Scripts/Extract-Legacy2.py).

### Enemy stats and Scouter names

The spawn handler at CPU `0x0800E77E` reads stat ID +0x08 from a placed
enemy record, then computes `0x086D56AC + ID * 24`. Its constructor at
`0x0800E280` copies +0x04 into live HP and sends +0x08 to the behavior state
initializer. The 327 map records contain 666 placements using this handler.
[Enemy records](https://github.com/Arefu/Legacy/blob/514d7e07f4ac65365b063a0c780b2b69e51e8f9f/DBZKit/DrGero/Enemies.cs),
[stat fields](https://github.com/Arefu/Legacy/blob/514d7e07f4ac65365b063a0c780b2b69e51e8f9f/DBZKit/DrGero/EnemyStats.cs).

| Stat offset | Size | Contents |
| --- | --- | --- |
| +0x00 | s32 | Base experience reward |
| +0x04 | s32 | Starting/max HP |
| +0x08 | s32 | Initial behavior state |
| +0x0C/+0x0D/+0x0E | Bytes | STR, POW and END |
| +0x0F/+0x10 | Bytes | Physical and ki damage multipliers; 128 means normal |
| +0x14 | pointer | Defeat-node descriptor |

A Scouter record has name and description pointers at +0/+4, sprite ID at
+8, portrait index at +12, and combat-stat ID at +16. Use that last link
to name a combat row. The stat row's behavior state is a different index.
For example, Scouter entry 11 names Cell and links to stat ID 60, whose HP
is 5,210. The later Perfect Cell entries link to several different stat
rows for separate fights.
[Name links](https://github.com/Arefu/Legacy/blob/514d7e07f4ac65365b063a0c780b2b69e51e8f9f/DBZKit/DrGero/ScouterNames.cs).

The base experience reward is adjusted in native code at CPU `0x0800E4D6`.
Rewards 1-5 are given directly. Larger rewards use the active character's
next-level requirement and are clamped between one 128th and one half of
that requirement; level 50 stops these larger rewards.

### Items

Item IDs 0-49 index the 56-byte table. The native menu loop at CPU
`0x080043E0` compares against 50; five code literals name the same root.

| Item offset | Size | Contents |
| --- | --- | --- |
| +0x00 | byte | Keep in inventory or apply on pickup |
| +0x02 | byte | Hold-up pickup animation |
| +0x03 | byte | Carry limit |
| +0x04/+0x06 | Two u16 | Name and description indices |
| +0x08..0x2C | Display records/pointers | Field, bouncing and menu graphics |
| +0x30 | Thumb pointer | Menu-use effect; zero means no menu use |
| +0x34 | Thumb pointer | Pickup effect |

The effects live in the pointed-to code. Examples include Senzu healing,
stat boosts, partial HP/EP recovery and opening the world map.
[Item layout and effect pointers](https://github.com/Arefu/Legacy/blob/514d7e07f4ac65365b063a0c780b2b69e51e8f9f/DBZKit/DrGero/Items.cs).

## [03] Buu's Fury

The supplied image is `BG3E`, revision 0, 8 MiB. SHA-1:
`e65738e9d67688309f09811a54f495523ec9aada`.
Its hash differs from the retail image named by the public disassemblies.
The roots and readers below were read directly from this supplied image.

### Map directory

The directory is `0x8E2E0..0x945C0`: 452 records of 56 bytes. CPU
`0x080089FC` calls `0x080125E0` for the count 452, walks the records at a
56-byte stride and compares zone +0 and area +1. Each map's +0x2C pointer
leads to its content stream, whose first word points at the map descriptor.
[Map record research](https://github.com/siruiusamory-cmyk/postboy-advance/blob/c32942473d4dd0ab351fadf86ffe7d482365de5a/docs/research/LOGX_MAP_RECORD_PROVENANCE.md).

The script count is byte +4 and the script-pointer list is at +0x14.
Across those lists, 1,559 records use enemy-spawn handler CPU
`0x0800FD54`. Their stat IDs are at +8, positions at +0x0C/+0x0E,
sprite IDs at +0x10 and behavior lists at +0x18.

### Enemy and boss stats

The table is `0x711274..0x7122DC`: 150 records of 28 bytes. Record 150,
immediately after that range, is all zero. The native spawn handler
computes `ID * 28` from the placed record's stat ID. The map placements
reach IDs 0-149 and use 125 distinct stat rows; scripted constructors can
use further rows from this same table.
[Table extent](https://github.com/siruiusamory-cmyk/buusfury-disasm/blob/91d367a9b81de83c80dc8da35f13db6b54696c80/tools/mapcontainer/enemystats.py).

| Offset | Size | Contents |
| --- | --- | --- |
| +0x00 | u32 | Base experience reward |
| +0x04 | u32 | HP in ordinary hit points |
| +0x08 | u32 | Initial behavior-state selector |
| +0x0C | byte | Level |
| +0x0D/+0x0E/+0x0F | Bytes | STR, POW and END |
| +0x10/+0x11 | Bytes | Physical and ki damage multipliers |
| +0x14 | pointer | Defeat-node descriptor |
| +0x18 | pointer | Optional script used by the defeat work object |

CPU `0x0800F700` loads stored HP and shifts it left ten bits for the live
actor's HP at +0x28C. The Scouter reader at `0x08024E70` reads the
unshifted HP plus STR/POW/END from the same row. A ROM HP value and the
live fixed-point HP therefore need different units. The native death path
at `0x0800FA6A` follows +0x14 and calls its third word as the defeat
callback; `0x0800F8AE` reads the extra script at +0x18.

### Food, key items and exhibits

Item definitions are at `0x3BD2F8..0x3BE3D4`: 83 records of 52 bytes.
The inventory builder at CPU `0x080164D0` multiplies the item ID by 52
and stops at ID 83. All 332 text references resolve through the original
text-pointer table at `0x6BCE8`.
[Item ownership and native readers](https://github.com/siruiusamory-cmyk/postboy-advance/blob/c32942473d4dd0ab351fadf86ffe7d482365de5a/docs/research/BUU_SCRIPT_OWNERSHIP.md).

| Offset | Size | Contents |
| --- | --- | --- |
| +0x00 | u16 | Flags; bit 0 selects one of the two inventory lists |
| +0x02..0x08 | Four u16 | Original item name, display text, plural and description indices |
| +0x0A | u16 | Zero in all 83 definitions |
| +0x0C..0x18 | 16-byte block | First graphics piece: dimensions, attributes and frame pointer |
| +0x1C..0x28 | 16-byte block | Second graphics piece with the same fields |
| +0x2C | u32 | Price |
| +0x30 | pointer | Optional per-item script |

ID 0 is Miso Soup, 21 Senzu Bean and 41 Ninja Key. IDs 43-67 are
Hercule exhibits; 68-82 are Z-Fighter exhibits. There are 23 nonzero script
pointers in `0x3BBBB0..0x3BBE6F`. CPU `0x0801E14C` reads +0x30 and passes
it to the bytecode interpreter at `0x08004038`.

### Equipment

Equipment has its own table at `0x6F82EC..0x6F9EC4`, with 162 records
of 44 bytes. There are 158 equipment definitions and four `-None-`
definitions: IDs 0 body, 44 hands, 77 feet and 112 accessories.
The native inventory builder starts at zero and compares the
index with 162 at CPU `0x08031FA8`. Seventeen literals name this root.
[Original native code](https://github.com/siruiusamory-cmyk/buusfury-disasm/blob/91d367a9b81de83c80dc8da35f13db6b54696c80/asm/buu.s).

| Offset | Size | Contents |
| --- | --- | --- |
| +0x00/+0x02 | Two u16 | Name and description text indices |
| +0x04/+0x08 | Two u32 | Graphics width and height |
| +0x0C | u32 | Graphics attributes |
| +0x10 | pointer | Graphics/frame data |
| +0x14 | byte | Slot: 0 body, 1 arms, 2 feet, 3 accessory |
| +0x15 | byte | Minimum level, using the status screen's level number |
| +0x16/+0x17 | Signed bytes | STR and POW bonuses |
| +0x18/+0x19 | Signed bytes | Physical and ki END bonuses |
| +0x1A | Signed byte | Speed bonus |
| +0x1B | byte | Zero in all 162 definitions |
| +0x1C | u32 | Addition to the experience multiplier, whose normal value is 256 |
| +0x20 | s32 | Price; the shop path handles negative values separately |
| +0x24 | byte | Stat-rebuild control; bit 0 requests another rebuild after HP changes |
| +0x25..0x27 | three bytes | Zero in all 162 stored slots |
| +0x28 | pointer | Optional equipment script |

Crisis Ring, ID 153, is the only stored definition with control bit 0.
The equipment routine ORs this byte into the character's control byte
when it runs a nonzero equipment script. HP setters at CPU `0x0800046C`
and `0x080004AE` test that bit and call the stat builder again. This lets
the ring's effect follow the character's changing HP.

The equipment screen at CPU `0x08016F1A` follows an equipped ID through
this 44-byte table and reads the name and description through `0x6BCE8`.
The level test at `0x0801D10C` compares +0x15 with the character's derived
level. The getter at `0x080135D2` searches the XP thresholds and adds 50;
zero XP gives level 50. The status menu passes that same result unchanged
to its `LVL %d` text at `0x0801519E..0x080151C0`. The equipment byte uses
this displayed level, so a stored minimum of 51 means level 51.
The stat builder at `0x08013CC8` follows four equipment slots and
passes each definition to `0x08013C02`, which applies the signed bonuses.
Fifteen definitions also carry scripts in `0x6F3BC8..0x6F3C30`.

Cotton Gi is ID 5: minimum level 51, END +1 for physical and ki defense,
price 100. White Belt is ID 116: minimum level 50, END +3 for both.
The 1 Ton Armbands and Boots are IDs 49 and 83. Each gives speed -5 and
adds 26 to the experience multiplier. Together they add 52 to its normal
256; the reward code at CPU `0x0800F82E` applies that combined multiplier
before the reward is queued.
