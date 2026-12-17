# Zelda GBA - Maps, enemies and items

The two games use different formats. Each section identifies the image,
original ROM offsets and the native code that reads them. For live maps and
PixelNavigator's readers, see the [Zelda entries](ActionGames.md#17-a-link-to-the-past-gba)
in the action-game guide.

## Contents

- [01] [A Link to the Past](#01-a-link-to-the-past)
- [02] [The Minish Cap](#02-the-minish-cap)

## [01] A Link to the Past

USA Definitive, game code `AZLE`, 8 MiB. SHA256:
`53b9da0a2d0ad45ed22adeb695ed5311ca974af64f05f7043368f9fd792fd87c`.
These values come from that patched image. Another patch can retain the
same table addresses while changing their contents.

Addresses below are ROM file offsets. Add `0x08000000` for a CPU ROM
address. RAM addresses are labelled separately.

### Original overworld maps

The overworld map index selects a byte at ROM `0x14FC30`. There are 144
stored selectors. Native loader ROM `0x77848` uses that byte, `s`, to read
four pointers from `0x14FCC0`, at indices `s`, `s+1`, `s+8` and `s+9`.
The pointer pool has 160 slots. Each selected LZ77 resource expands to
8,192 bytes.

| Pointer index | Destination, live RAM |
| --- | --- |
| `s` | `0x02018000` |
| `s+1` | `0x0201A000` |
| `s+8` | `0x0201C000` |
| `s+9` | `0x0201E000` |

These roots locate the original resources behind the app's live
background buffers. The 144 selectors reach 138 pool slots; shared
pointers are preserved. Later story and event code can change the loaded
map. [Original GBA loader](https://github.com/camthesaxman/zeldaalttp/blob/d3802f5bc354e4e70309bb5f6c606e8c4b731317/asm/rom3.s#L53245-L53279).

### Original room resources

The dungeon loader starts at ROM `0x7FF10`. Its room-indexed lookups are:

| Original pointer root | Destination, live RAM | Decoded resource size |
| --- | --- | --- |
| `0x1618D8 + room * 4` | `0x02018000` | 8,192 bytes |
| `0x161D98 + room * 4` | `0x0201A000` | 8,192 bytes |
| `0x162258 + room * 4` | `0x0201C000` | 8,192 bytes |

The native selection was followed for room indices 0..319. Keep the
indexed lookup: the first two 320-index spans overlap the following
named root by 16 pointer slots. The reference's next label is therefore
not an independent upper-ID check. The third lookup ends at `0x162758`;
the next word is not a ROM pointer.

Room 151 has a saved-state override. When live room-state bit `0x1000`
is set, it loads ROM `0x38C224` into `0x0201C000` and `0x32C90C` into
`0x02018000`. Its `0x0201A000` resource still comes from the ordinary
directory. [Room-resource loader](https://github.com/camthesaxman/zeldaalttp/blob/d3802f5bc354e4e70309bb5f6c606e8c4b731317/asm/rom3.s#L71431-L71538).

Room properties are separate. ROM `0x164020` contains 320 header
pointers, ending at `0x164520`; they select 249 distinct headers. Native
reader ROM `0x80E3A..0x80F40` consumes 14 bytes from each selected
header. [Header reader](https://github.com/camthesaxman/zeldaalttp/blob/d3802f5bc354e4e70309bb5f6c606e8c4b731317/asm/rom3.s#L75232-L75364).

### Chest contents and room objects

Ordinary chest contents are stored at ROM `0x1532FE`: 168 records of
three bytes, ending at `0x1534F6`.

| Offset | Field |
| --- | --- |
| +0 | Room number, u16 bits 0..14. |
| +1, bit 7 | Big-chest flag, the high bit of that u16. |
| +2 | Item ID, one byte. |

There can be several records for one room. The native search at ROM
`0x8418A` advances three bytes at a time, compares the room after masking
the high flag, then counts matching rows to reach the requested chest
ordinal. ROM `0x841D6` reads the item byte. The table contains 106 room
numbers, 11 big-chest records and up to five entries per room. Its largest
room number is 317. A row's ordinal is its order among that room's rows,
not the physical table index. [Chest search](https://github.com/camthesaxman/zeldaalttp/blob/d3802f5bc354e4e70309bb5f6c606e8c4b731317/asm/rom3.s#L82015-L82090).

Positions come from the room-object route. The loader reads an object
stream pointer at `0x162768 + room * 4`. After two header bytes, it
processes three command layers. Commands are three bytes; the native
layer reader at `0x7FD84` handles the two-byte terminators and calls
decoder `0x7FC20`. The first 304 indexed streams contain 2,232 decoded
commands, including 164 calls to the chest/lock constructors at ROM
`0x7D468`, `0x7D71C` and `0x7D7F0`.

Those constructors write packed chest locations to live RAM
`0x03002E82`, with counters kept separately. Chest-opening code reads
that array before consulting the contents table. A location's bit
`0x8000` takes the big-key-lock route before the item search; it is a
different field from the contents record's big-chest flag. Room events
and revealed chests can change the live locations, so the initial object
commands alone do not give every later chest position.
[Command reader](https://github.com/camthesaxman/zeldaalttp/blob/d3802f5bc354e4e70309bb5f6c606e8c4b731317/asm/rom3.s#L71051-L71285),
[chest-location writer](https://github.com/camthesaxman/zeldaalttp/blob/d3802f5bc354e4e70309bb5f6c606e8c4b731317/asm/rom3.s#L65677-L65755).

Tile type `0x63` enters the separate minigame-chest branch at ROM
`0x842D8`. The 168 fixed contents rows do not describe that minigame's
random rewards.

### Sprite definitions

The game keeps several parallel byte arrays indexed by sprite ID. The
249 stored slots in each array cover IDs `0x00..0xF8`; those slots include
actors other than monsters. CPU `0x080CEB84` initializes an actor by
copying the selected entries into its live fields.

| Data | ROM file offset | Record lookup | Native pointer literal |
| --- | --- | --- | --- |
| Initial HP | `0x22769D` | One byte per sprite ID | CPU `0x080CEC28` |
| Contact-damage class | `0x227796` | One byte per sprite ID | CPU `0x080CEC48` |
| Bee-selection flags | `0x227988` | One byte per sprite ID | CPU `0x080CEC30` |
| Miscellaneous properties | `0x227A81` | One byte per sprite ID | CPU `0x080CEC50` |
| Prize selection | `0x227B7A` | One byte per sprite ID | CPU `0x080CEC38` |
| Deflection flags | `0x227C73` | One byte per sprite ID | CPU `0x080CEC40` |

These are starting values. An actor's own routine can change its health,
properties or behavior after initialization. A value of `0xFF` in the HP
array alone does not establish how a boss takes damage.

The original table locations were described in
[Assassin's Monster/Attack Stats Guide](https://gamefaqs.gamespot.com/snes/588436-the-legend-of-zelda-a-link-to-the-past/faqs/39556).
The pointer literals, native loads and values above also match the
Definitive image identified here.

### Boss HP examples

Bosses use the sprite arrays and their individual behavior routines.
These are the HP bytes stored in this image, before any phase-specific
code runs. Keep the sprite ID with the value when comparing patches.

| Boss | Sprite ID | Stored initial HP |
| --- | --- | --- |
| Moldorm | `0x09` | 12 |
| Armos Knights | `0x53` | 48 |
| Lanmolas | `0x54` | 16 |
| Mothula | `0x88` | 32 |
| Arrghus | `0x8C` | 32 |
| Helmasaur King | `0x92` | 48 |
| Kholdstare | `0xA2` | 64 |
| Vitreous | `0xBD` | 128 |
| Blind | `0xCE` | 90 |
| Ganon | `0xD7` | 255 |

### Attack damage and effects

The first lookup is **`0x17D924 + sprite ID * 16 + attack class`**.
It contains 256 rows of 16 bytes. Every entry in this image is a selector
from 0 through 7.

CPU `0x08077FA4` copies the full 4,096-byte matrix into RAM
`0x0200BBA0`. It passes a count of `0x400` words to the BIOS copy routine,
through the `CpuFastSet` wrapper at CPU `0x08135B78`.
[BIOS transfer format](https://gbadev.net/libtonc/tonc__bios_8h.htm).

CPU `0x080C52A0..0x080C52C6` reads that RAM copy and performs a second
lookup:

```text
selector = damage_matrix[sprite_id * 16 + attack_class]
value = ROM[0x17E924 + attack_class * 8 + selector]
```

The second table has **16 groups of eight bytes**, ending at `0x17E9A4`.
Its high values include effect commands. Treat the returned byte as a
damage/effect value, then follow CPU `0x080C414C` for handling. For
example, that routine has separate branches for `0xF9` and `0xFA`.
Do not read the GBA lookup as 16 values per attack class.

### Enemy prizes and pickup packs

The low nibble of the sprite's prize-selection byte controls the ordinary
prize-pack path. CPU `0x080C6980..0x080C6994` masks with `0x0F`: zero
skips that path; values 1-7 select packs 0-6 after subtracting one.
Other branches handle special drops.

| Data | ROM file offset | Layout |
| --- | --- | --- |
| Ordinary prize gate | `0x17216F` | Seven one-byte masks |
| Prize-pack contents | `0x17217A` | Seven packs, eight pickup sprite IDs each |

The gate at CPU `0x080C69E4..0x080C69F4` accepts when the RNG result
AND the selected mask is zero. This image stores masks
`1, 1, 1, 0, 1, 1, 1`.

CPU `0x080C6F08` selects an entry with `pack * 8 + counter`, then
increments the counter and wraps it with `& 7`. The caller supplies
the counter used for this cycling lookup. The 56
stored pickup IDs are within `0xD8..0xE3`.

These tables describe enemy prizes. Chest contents and inventory behavior
have their own readers. The app's [state reader](../../../Android/source/com/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState.java)
and [tracking view](../../../Android/source/com/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView.java)
show how live actors and pickups reach the display.

## [02] The Minish Cap

USA, game code `BZME`, 16 MiB. SHA1
`b4bd50e4131b027c334547b4524e2dbbd4227130` matches the decompilation's
[USA checksum](https://github.com/zeldaret/tmc/blob/master/tmc.sha1).
SHA256: `bedc74df62755f705398273de8ed3bc59be610cf55760d0b9aa277f1f5035e73`.
Table addresses below are ROM file offsets. Add `0x08000000` for CPU ROM
addresses; stored pointers already include that base.

### Original room maps

Four **144-entry map directories** select area resources. A separate
room-property lookup supplies entity lists and callbacks. Geometry, map
layers and tilesets have separate lookups; an area number
does not point to one self-contained map file.

| ROM root | Directory | Selected data |
| --- | --- | --- |
| `0x11E214` | `gAreaRoomHeaders` | Ten-byte room geometry records |
| `0x107988` | `gAreaRoomMaps` | Room pointers to map-resource descriptor lists |
| `0x10246C` | `gAreaTileSets` | Tileset resource lists |
| `0x10309C` | `gAreaTiles` | Tile resource lists |
| `0xD50FC` | `gAreaTable` | Room properties, entity lists and callbacks |

The [room geometry](https://github.com/zeldaret/tmc/blob/beaf1ade00984b666fd625ba0c76686eae75cc69/data/map/room_headers.s)
contains 738 records across 92 stored arrays. Each record has five u16
values: map X, map Y, pixel width, pixel height and tileset index. A first
u16 of `0xFFFF` ends an array. CPU `0x08052CA4` uses `room * 10` to select
the record. These are stored entries, including placeholders.

The [room-map directory](https://github.com/zeldaret/tmc/blob/beaf1ade00984b666fd625ba0c76686eae75cc69/data/map/map_headers.s)
leads through room-pointer arrays to **12-byte resource descriptors**.
CPU `0x08052E10` combines the selected geometry and resource pointers
into a 32-byte room-information structure.

| Descriptor offset | Meaning |
| --- | --- |
| +0, u32 | Low 31 bits: offset from `gMapData`, ROM `0x324AE4`; bit 31: another descriptor follows |
| +4, u32 | Destination RAM or VRAM address |
| +8, u32 | Low 31 bits: unpacked byte count; bit 31: LZ77 compression |

The native loader at CPU `0x080197D4..0x0801983C` processes these records
12 bytes at a time. When destination is zero, the record instead requests
a palette using its first u16. That command is not a map-data offset.
Some room lists also include graphics and palette commands alongside the
two map layers. Room geometry counts and room-pointer counts can differ;
use the selected directory's own bounds.

For example, Minish Woods room 0 uses geometry at ROM `0x11C488` and a
1008 by 1008 pixel map. Its descriptor list at `0x1032DC` loads LZ77
resources from `0x32F1E4` and `0x330290`. Each expands to 7,938 bytes,
at RAM `0x02025EB4` and `0x0200B654`. The app's bottom-map structure
starts four bytes earlier, at `0x02025EB0`.

### Room objects and chests

`gAreaTable` at ROM `0xD50FC` selects an area, then a room-property
list whose first eight slots hold the standard properties. Properties 0
and 1 select entity lists;
property 3 selects tile entities. Other properties supply callbacks and
room-specific behavior. See the
[property reader and tile loader](https://github.com/zeldaret/tmc/blob/beaf1ade00984b666fd625ba0c76686eae75cc69/src/room.c).

An ordinary entity placement is 16 bytes: kind +0, flags +1, ID +2,
type +3, a four-byte secondary type/value at +4, X/Y u16 at +8/+10,
and sprite pointer +12. Entity behavior interprets the type fields.

Tile entities are eight bytes, ending at type 0. The common tile loader
handles type 2 as a small chest. Type 3 is named `BIG_CHEST` in
[the room header](https://github.com/zeldaret/tmc/blob/beaf1ade00984b666fd625ba0c76686eae75cc69/include/room.h),
but that common switch does not handle it. Other types include signs, bomb walls, location
markers and room effects. The record contains type +0, local flag +1 and
packed tile position u16 +4. Chest state and room scripts determine the
remaining behavior; the eight-byte placement is separate from the general
item definitions below.

### Enemy definitions and forms

**`gEnemyDefinitions` starts at `0xD2C58`**, with 102 entries of 16 bytes,
covering enemy IDs `0x00..0x65`. The main table ends at `0xD32B8`.
Its 39 form-selector entries lead to 38 distinct form arrays. Those arrays
contain another 147 records, ending before `0xD3BE8`.
See the [definitions](https://github.com/zeldaret/tmc/blob/master/src/enemy.c#L48-L177)
and [record structure](https://github.com/zeldaret/tmc/blob/master/include/definitions.h#L8-L26).

CPU **`0x0804A554`**, `GetEnemyDefinition`, starts with `ID * 16`.
When the record's first u16 is `0xFFFF`, +4 points to a form array, and
the entity's type byte selects `form * 16` within it. Otherwise +4 is the
hitbox pointer. A selector record's zero HP byte is not an enemy's base HP.

| Offset | Size | Definition field |
| --- | --- | --- |
| +0 | u16 | Graphics selector, or `0xFFFF` for a form-array entry |
| +2 | u16 | Palette index |
| +4 | pointer | Hitbox, or form array when +0 is `0xFFFF` |
| +8 | u16 | Sprite index |
| +10 | byte | Bits 0-2 priority, bit 3 collision, bits 4-5 draw, bits 6-7 shadow |
| +11 | byte | Initial health |
| +12 | s16 | Initial movement speed |
| +14 | byte | Damage type used by collision handling |
| +15 | byte | Collision mask |

`EnemyInit` at CPU **`0x0804A57C`** resolves the form before copying these
fields into the entity. At `0x0804A624` it reads health from definition +11;
at `0x0804A62A` it stores that value at entity +`0x45`. Peahat, ID 3,
uses the direct record at `0xD2C88` and starts with health 4. Keese, ID 8,
uses `0xD2CD8` and starts with health 2.
[Initialization code](https://github.com/zeldaret/tmc/blob/master/src/enemyUtils.c#L59-L135).

### Boss forms and behavior

Bosses use the same definition and form mechanism. Their state code can
manage damage windows and phases separately from the initial health byte.
For example, the Chuchu Boss and Gleerok definitions store `0xFF`; that
value alone does not describe the whole fight.

| Enemy | ID | Form-array start | Forms | CPU Thumb behavior entry |
| --- | --- | --- | --- | --- |
| Chuchu Boss | `0x13` | `0xD3508` | 9 | `0x08025CA1` |
| Gleerok | `0x24` | `0xD3648` | 8 | `0x0802D019` |
| Mazaal head | `0x36` | `0xD3788` | 5 | `0x08033ED5` |
| Big Octorok | `0x39` | `0xD3828` | 8 | `0x080351BD` |
| Vaati Transfigured | `0x4F` | `0xD3978` | 6 | `0x0803F771` |
| Vaati Wrath | `0x51` | `0xD39D8` | 4 | `0x08041331` |

The 102-entry behavior table is **`gEnemyFunctions` at `0xD3BF8`**.
`EnemyUpdate` selects its four-byte Thumb pointer by enemy ID. The
[dispatcher](https://github.com/zeldaret/tmc/blob/master/asm/src/enemy.s#L8-L48)
and [function table](https://github.com/zeldaret/tmc/blob/master/src/enemy.c#L430-L536)
show that route. Follow the selected boss routine for its phase counters and
damage rules; form counts are the stored array bounds, not a count of boss phases.

### Item pickup data and prices

General item metadata is **`0xFD5B4 + item ID * 8`**, with 118 records,
IDs `0x00..0x75`, ending at `0xFD964`. `GiveItem` at CPU **`0x08053FF0`**
uses this table to choose the pickup effect, its parameter and its text.
[Item metadata](https://github.com/zeldaret/tmc/blob/master/src/itemMetaData.c#L6-L125),
[pickup handling](https://github.com/zeldaret/tmc/blob/master/src/itemUtils.c#L51-L194).

| Offset | Size | Contents |
| --- | --- | --- |
| +0 | byte | Inventory menu slot; 99 means no ordinary slot |
| +1 | byte | Pickup-effect selector |
| +2 | byte | Parameter for that effect |
| +3 | byte | Pickup flags; bit 0 is tested by `IsMinishItem` |
| +4 | u16 | First-acquisition text index |
| +6 | u16 | Text index when already owned |

The effect selector dispatches cases 0-18. Examples include health, rupees,
bottles, keys, dungeon items, bombs, arrows, shells and wallet upgrades.
The parameter's meaning depends on that case. The native text readers use
+4 and +6, and CPU `0x080542B2` reads the flag byte before masking bit 0.

Shop data is a separate **118-entry, eight-byte table at `0xFD964`**,
ending at `0xFDD14`: price u16 +0, unused u16 +2, sale-confirmation text
u16 +4, and item-received text u16 +6. `GetItemPrice` at CPU
**`0x08053FE0`** returns the price. In this USA table the Bomb Bag,
ID `0x65`, has price 600.
[Shop records](https://github.com/zeldaret/tmc/blob/master/src/itemMetaData.c#L128-L265).

### Equipped-item behavior

The **32 active-item definitions at `0x11BE48`** cover IDs `0x00..0x1F`.
Each is 12 bytes; the array ends at `0x11BFC8`. These govern using an
equipped item. They are separate from pickups, shop prices and chest placements.
[Definitions](https://github.com/zeldaret/tmc/blob/master/src/itemDefinitions.c),
[structure](https://github.com/zeldaret/tmc/blob/master/include/itemDefinitions.h#L6-L20).

| Offset | Size | Contents |
| --- | --- | --- |
| +0 | byte | Create behavior on the first active frame only |
| +1 | byte | Item priority |
| +2 | byte | Creation-function selector |
| +3 | byte | Player-item behavior ID |
| +4 | u16 | Animation frame index |
| +6 | byte | Animation priority |
| +7 | byte | Changes attack status |
| +8 | byte | Usable while Minish |
| +9 | 3 bytes | Padding |

The native reader at CPU `0x0807788C` uses `item ID * 12` and reads the
first-frame flag and priority. At `0x080779CE`, the creation selector
chooses a function from `0x11BFC8`. Smith's Sword, ID 1, has priority 7,
creation selector 3, player-item ID 1 and frame index `0x108`.
