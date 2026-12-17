# Dawn of Souls: Final Fantasy II native atlas research

These notes record earlier extraction and captured-state tests for the ROM
identified below. They cover the listed cases, rather than a complete
playthrough. Paths under `build/` refer to local captures and reports. Supply
matching private inputs to repeat those checks; later corrections take
precedence over earlier findings.

## Contents

- [01] [Engine identity and native state](#01-engine-identity-and-native-state)
- [02] [Original actors and native anchors](#02-original-actors-and-native-anchors)
- [03] [Native actor overlap order](#03-native-actor-overlap-order)
- [04] [Normal maps and compression](#04-normal-maps-and-compression)
- [05] [World grid, regional textures and story profiles](#05-world-grid-regional-textures-and-story-profiles)
- [06] [Chests and doors](#06-chests-and-doors)
- [07] [Actor initialization, resource replacement and current Altair fix](#07-actor-initialization-resource-replacement-and-current-altair-fix)

This document records the **Mod of Balance 2.2 Enhanced USA GBA ROM** used by
the maintained reader and extractor. All addresses are native GBA addresses
unless an offset is explicitly called a ROM offset. The original ROM and
preserved Thor savestate were never modified. Gameplay probes ran in an
isolated local mGBA libretro process.

ROM SHA-256:
`05137e12553f973460858ef7cb1bb490bbf808ff1cea1258032c781969205ec2`.

## [01] Engine identity and native state

FF2 uses a separate field engine from FF1. The global pointer at `0x0200099C`
points to `0x02001F20`. Its vtable at global+4 is `0x08EDC468`; the first
flags word was `0xFFFFFF00` throughout the captured opening battle, hospital,
throne cutscene, hideout, Altair, party menu, world entry and town return.
This is captured evidence, not a proof that a mutable flags word can never
change.

| Native field | Location and interpretation |
| --- | --- |
| Allocation wrapper | `*(0x02001F1C)+0x10`; wrapper first word points to field |
| Native game context | `*(global+0x139C)`; captured `0x02007CE0` |
| Native field | `*(context+0xC4)`; captured `0x02007DD0`; vtable at field+4 is `0x08EDE010` |
| Current descriptor | context+0x94; ID:u16 at+0, width/height in tiles:u16 at+4/+6 |
| Descriptor pointer | `*(field+0x15630)` must equal context+0x94 |
| Position object | `*(field+0x1562C)` must equal global+0xA84; captured `0x020029A4` |
| Current map IDs | descriptor+0, position+0x20, field+0x14DB6 must agree |
| Native mode | byte field+0x14DB4; 0 normal map, 1 world |
| Loaded visual/attribute sources | words field+0x14DBC/+0x14DC0/+0x14DC4 |
| Loaded TSA | word field+0x14DC8 |
| Camera | signed words field+0x14D90/+0x14D94 |
| Logical lead position | position+0x24/+0x26 are unsigned fixed4 top-left coordinates; canonical pixel centers are `(value>>4)+8` |
| Chest flags | global+0x42C, 36 bytes, LSB first; **set means available**, cleared means collected |

The production FF2 reader returns the common `DawnOfSoulsState.Snapshot` shape
with gamePart=2. It checks native ID/pointer agreement and loaded ROM resource
identity, then rereads the roots, IDs, dimensions and texture profile flags
before publishing. Every UDP range is at most1024 bytes. A steady poll uses
two batches. A changed engine root warms up before publication. The FF1 reader
and its existing captured tests are independent.

## [02] Original actors and native anchors

There are24 native actor slots at position+0x44, stride0x34. Actor+0 is sprite
ID:u16. Skip IDs0xFFFF/0xFF and actors whose byte+4 bit0 is clear. ID0xFF is a
native script placeholder, not sprite255. Actor+9 is the original direction
bitfield. Coordinates at+0x0E/+0x10 use the same fixed4 top-left convention.
Signed visual offsets at+0x1C/+0x1E are added after centering; native Y anchor
is3 pixels above the logical center. Therefore common draw offsets are
`(s16(+1C),s16(+1E)-3)`.

The selected current frame pointer is animator `field+0x8490+slot*32+0x0C`;
indexing by actor+0x2C is incorrect. The published palette bank is draw-record
byte `field+0xB804+slot*16+5`; actor+0x2F is only the requested bank and can
remain stale after a native resource replacement. The live512-byte OBJ palette
at `0x05000200` must accompany sprites because native map palettes vary.
Normal-mode mirror bits actor+0x32 bits0/1 are packed into common Actor.flags
bits16/17. Lower16 bits retain the original actor flags.

Captured hospital map12 has lead frame`0x0867CAAC`, NPC frames`0x086645BC`
and`0x0867D948`. The sprite audit matched451/451 visible native pixels. The
moving world capture uses lead frame`0x0867C79C`, palette8; all137 visible
lead pixels matched. Actor0 can be hidden during a cutscene while other slots
display party copies; a null sprite player is valid while logical position
remains available.

## [03] Native actor overlap order

Normal FF2 actors now carry an ascending Canvas `Actor.drawOrder` rank. World
actors retain `Integer.MIN_VALUE` and their existing world behavior. Group and
OBJ priority originate in actor byte+0x2D:

- Group starts at1; bit0 selects4, otherwise bit3 selects7; bit2 decrements
  and bit1 increments. Bit0 takes precedence if both0/3 are set.
- OBJ priority starts at3, bit0 selects2, and a separate bit3 check overrides
  to1. Thus byte0x09 means group4 and priority1.
- Actor.flags preserves lower16 native flags, mirror bits16/17, group
  bits18..21 and priority bits24..25. Normal priority3 belongs behind the
  original BG2 foreground; priority2/1/0 belongs in front.

With byte field+0x15643 zero, original code builds nine groups in slot order,
skipping ID0xFFFF, and sorts each group using the original nested swap
at0x080E31BE. It swaps if current top-left X+Y is lower than the compared sum,
or compared slot is lower. Coordinates come directly from u16 actor+0x0E/+0x10
shifted4; signed visual offsets are not included. The Java reader preserves
this exact operation rather than approximating it with a comparator.

With field+0x15643 nonzero, field+0x15644 is a head pointer for a24-node
linked order. Each node is12 bytes: previous at+0, next at+4, slot byte at+8.
The allocation pool pointer is stored in the native script VM wrapper at
gameRoot+0x1C8. Native script caller0x0815CA6C reads that pointer, and
commands such as0x080DBE50 reorder its nodes. The reader obtains the
entire288-byte pool in the existing second batch, validates the chain, and
rechecks the mode, head and pool pointer before publication. It requires no
per-node round trips. A null head follows the original slot-order fallback
while coordinate sorting remains disabled.

Within each priority, the native compositor reverses call order for Canvas
drawing. The published rank accounts for the group sequence, original
coordinate sort or linked sequence, and priority. Tests cover raw coordinates
versus visual offsets, equal-position ties, group/priority precedence,
combined flag bits, reordered heads, null-head fallback, invalid/cyclic pools
and mid-poll mode/pool changes.

## [04] Normal maps and compression

ROM-offset table `0x24A2A8` has393 descriptors, stride84 (0x54). Its SHA-256
is `ae010d73eb5bd5540cbf0aa54c5991fd7be8d35eb5ea9f5593db83052a04ee63`. ID0 is
the separately rendered world; IDs1..392 are48x48 metatiles,768x768 pixels.
Full images retain native coordinates. `contentBounds:[left,top,right,bottom]`
only controls initial atlas framing; it does not crop the asset. Hospital12
bounds are `[0,0,240,272]`.

| Descriptor field | Source |
| --- | --- |
| +0x00..0x1F |16 signed tile chunk IDs; pointer table ROM0x247EB4; each decoded chunk2048 bytes goes to VRAM slot*2048 |
| +0x20..0x3F |16 signed palette IDs; pointer table0x2484A8; each palette32 bytes; negative IDs retain prior native state |
| +0x40 | TSA ID low15, pointer table0x247D94,72 raw TSA pointers |
| +0x42 | First visual grid selector, pointer table0x2499F4 |
| +0x44 | Second visual grid selector, pointer table0x249E4C |
| +0x46 | Attributes grid selector, pointer table0x249540 |
| +0x50 | Entity list selector; pointer/count table0x25322C, stride8 |

Each normal grid decodes4608 bytes,48x48 little-endian u16. A selector's high
bit0x8000 horizontally reverses each row's48 entries. Native
routine`0x080E60A4` reverses grid entries only: it does not flip metatile
graphics or XOR GBA tile flags.43 descriptors use this bit. After applying it,
all258 native chest entity coordinates match the258 logical tile2 cells
one-for-one;12 maps had previously exposed the missing transform.

Native renderer`0x080E1474` reads only the first grid at field+0x4D70 and
second grid at+0x5F70. The third grid at+0x7170 is attributes and **must not
be composited as terrain**. Drawing it creates false black occlusion, roofs
and fences. A TSA entry is8 bytes/four standard GBA4bpp tile attributes in
TL/TR/BL/BR order. Normal tile ID low14 selects the TSA entry. Transparent
color index0 leaves the previous visual layer/backdrop intact.

The custom compressed resource format begins with0x70 and decoded length in
headerword>>8. `Probe-DawnOfSoulsFF2.py` executes the original
decoder`0x08011814` using Unicorn ARMv4T (`UC_CPU_ARM_TI925T`), with a locally
supplied ROM and EWRAM mapping. The newer default CPU model mishandles the
game's ARMv4T return convention. Hospital's13824 decoded grid bytes exactly
match all three live buffers, and all9 selected graphics chunks exactly match
uploaded VRAM. Native object texture resources can include an8-byte decoded
header before pixel bytes.

Negative palette selectors preserve native palette memory. Do not invent a
global fallback palette from another map. The earlier apparent missing
palette0 issue was caused by incorrectly rendering the third grid; every
placed chest's map provides its required palette0.

## [05] World grid, regional textures and story profiles

World map0 is256x256 metatiles (4096x4096 pixels). The immutable raw u16 grid
is ROM0x8A89F8. Each cell high byte maps through u16 table0x25239C and low
byte through0x252468. The mapped ID indexes a4-byte entry in TSA0x88CC10,
containing four8x8 graphic indices. BG2 uses the high-byte layer,8bpp
character base0; BG3 uses the low-byte layer,8bpp character base0x4000 and
overlays BG2. Color index0 is transparent. Native routine`0x080E1E90`
implements this lookup.

World base texture is custom compressed ROM0x5BED7C. Its decoded8-byte object
header precedes0x7DC0 bytes of8bpp pixels. Original palette resource starts
at0x5C1FE4, with pixel palette bytes at0x5C1FEC. Native initialization
copies0x120 palette bytes and forces backdrop0 to black. Animation later
changes water/flashing texture/palette entries; the atlas uses an original
static phase.

Native initialization`0x080E018C` builds regional BG3 texture banks in scratch
VRAM. Decoded texture0x5C2C60 (after8-byte header) supplies0xF00 bytes. Append
original BG3 first0x680 bytes, then regional bytes0x300..0x5FF,
producing0x1880 bytes. Selection follows native tile-coordinate tests:

| Region | BG3 tile replacement |
| --- | --- |
| y<=41 | First0x300 bytes from regional+0 |
| 42<=y<=129 and x<=84 | First0x300 from regional+0x600; next0x300 from regional+0x300 |
| 42<=y<=129 and85<=x<=122 | First0x300 from regional+0x600; next0x300 from regional+0x1580 |
| 42<=y<=129 and x>122 | First0x300 from regional+0x600; next0x300 from regional+0xC00 |
| y>129 | First0x680 from regional+0xF00 |

Untouched BG3 bytes retain the original base texture. Selecting banks by each
authored world cell lets a single full atlas image retain the native regional
landmarks; native viewport loads the bank for current player region.

The native getter0x0814EB50 adds0x10 before the semantic offsets0x4B4/0x4BE,
so their physical offsets from the global object are0x4C4/0x4CE. Three native
booleans control all initialization substitutions found in this path. Keep
exact numeric semantics instead of guessing plot names:

- Global+0x4C4 bit0x20: zero regional+0xF00..0x12FF.
- Global+0x4CE u16 outside{1,2}: zero regional+0x1300..0x157F.
- Global+0x4C4 bit0x40: load decoded0x5C317C pixels into BG3+0x680 (0x540
  bytes),0x5C3390 into BG2+0x2000 (0x80 bytes),0x5C33D0 into regional+0x600
  (0x900 bytes), and0x5C3760 into regional+0x1580 (0x300 bytes).

`worldVariant=(bit20?1:0)|(bit40?2:0)|((u16(+4CE)==1||==2)?4:0)`. The
extractor emits all8 combinations under map0 `variantFiles` keys`"0".."7"`.
The production reader samples these flags with the rest of native state and
checks them again before publishing. Native mapID and immutable grid do not
change for these substitutions.

The independent live world audit matched38263/38263 terrain pixels using
original uploaded character banks and palette, and38400/38400 pixels with
original OAM. This verifies lookup, palette mode, layer order and camera
alignment. Static atlas water animation phase may differ from the current
native frame. World vehicles and script actors can be native object draws;
they must be supplied by runtime actors rather than baked into a universal
terrain image. A separate 10-object array at field+0xB988 (stride 12) is
initialized from ROM0x25A2FC by native0x080E4DDC and drawn by0x080E4E2C
through shape-pointer table0x25A2D4. It is independent of the 24 party actors.
The reader now publishes these globally, including landmarks outside the
current viewport, as slots 24..33 and sprite IDs 100..109 = native kind 0..9.
Physical global+0x4C4 bit 0x10 omits only record 9 (kind 6); the other nine
records remain eligible. Record u16+2/+4 coordinates are in 8-pixel units:
canonical centers are raw*8+8, draw offsets are (0,0), and palette base is 0.
Original get-frame(0) pointers are selected through the shape table. Native
OBJ priority is packed in Actor.flags bits 24..25: priority 2 normally, or 0
for records 0..4 below the logical player after the native party offset. World
sprite variants use worldVariant&3 because original OBJ texture loading also
depends on physical bits 0x20/0x40. Base tile indices are initialized from the
immutable record table; no mutable base-tile updater was found in this path.

`Test-DawnOfSoulsFF2WorldObjects.py` executes the original world draw loop and
getter with allocation/resource ownership/render-queue boundaries stubbed. It
verifies all ten original frame pointers, anchors, palette and tile bases, the
physical bit0x10 gate, the getter's additional 0x10, and the original priority
branches. This independently verifies the Java reader's interpretation.

## [06] Chests and doors

Entities are12 bytes; kind byte0=4 with subtype u16+4=1 identifies a chest.
TileX/Y are bytes+2/+3, chestID:u16 at+6. The original getter`0x0814E894`
reads36 bytes at global+0x42C with inverse collection polarity. Items tests
execute native getters/setters for all280 IDs and map initialization for
all258 placements. Logical visual grid0 tile2 changes to3 for a collected
chest. All258 opaque closed/open art pairs now differ and each closed patch
matches its two-layer base crop.

Doors are in-place visual grid changes, not separate actor sprites.
Native0x080D5D84 requires the native propertybit0x20 and maps4->5,6->7,8->10
plus tileabove->11,12->14 plus tileabove->15 through native grid setter. The
reader accepts `setDoorProbes(Map<Integer,int[]>)`. Keys are
`(layer<<12)|(tileY*48+tileX)` for visual layers0/1. It copies and validates
metadata, reads only current-map cells before the existing second-batch
publication guards, and exposes `Snapshot.doorTiles:Map<Integer,Integer>`. No
additional round trip is needed. The runtime view selects the corresponding
original opaque door patch from these native cell IDs.

Important local fixtures under `build/ff2-probe`:

- `field/03-none`: first hospital map12, logical player120,120, three visible
  original actors.
- `throne-escape/09-none`: natural hideout map13, after exiting the keyword
  dialogue.
- `exit-west-correct/06-left`: natural town1->world0 transition,
  player1450,1864, world profile1.
- `exit-west-correct/07-none`: natural return to Altair1.
- `chest-native-interaction`: explicitly synthetic local-only actor position
  adjacent to chest16, then original game A interaction. Available flag16
  changes1->0 and logical visual grid tile2->3. `fixture-origin.txt` records
  the setup; all originals/device remain unchanged.
- `chest-upload-settle`: stable before/after video and an additional short
  native walk in the same copied closet.
- `normal-terrain`: all392 normal full images, three decoded grids per map and
  catalog metadata.
- `world-terrain`: all 8 world texture profiles and variant catalog.
- `world-object-native-audit.json`: independently executed original renderer
  output for all ten world-object kinds.

The FF2 captured Java suite passes119 checks covering native pointer/resource
identity, actor visibility and selected frames, palettes, inverse chest flags,
rejected mixed transitions including same-map-ID resource switches, part
switches, natural town/world transitions, all 8 texture profile booleans, the
physical story-state offset, all world objects including the tenth-object gate
and native priority, and copied sparse door probes in both visual grids.
Read-to-display latency exceeds a native frame; a moving raw actor/camera can
lead uploaded video by one pixel. Do not globally offset all actors to
compensate: stationary NPC world coordinates are already correct. The
canonical native positions are maintained.

## [07] Actor initialization, resource replacement and current Altair fix

The generic native constructor `0x08014AE8` writes vtable `0x08EDC468` at
object+4 and a **single zero byte** at object+0 (`STRB` at `0x08014AF0`).
Bytes+1..+3 are untouched padding. The captured Altair checkpoint has first
word `0x40837400`, while the older hospital checkpoint happened to have
`0xFFFFFF00`. Requiring either complete word incorrectly rejects valid
gameplay. Both readers now use the initialized low byte and vtable, followed
by the existing header, global-pointer, field, descriptor and resource guards.
Five original constructor executions with poisoned padding preserve all
upper24 bits and establish this layout independently. The exact preserved
Altair checkpoint decodes map1, player296,424 and six visible actors; it is
included in the119-check regression suite.

Native actor initializer `0x080DEF1C` explicitly writes signed-offset
halfwords actor+0x1C/+0x1E to zero. The FF1 player's unused-padding bug
therefore does not apply to these FF2 fields. It is the shared initializer
called by lead, normal NPC and late-party/Soul of Rebirth paths. The offline
test poisons each actor record and executes the original initializer for100
resource IDs across slots0/1/19/20/23: all500 cases initialize both offsets to
zero.

The controlled lead remains position-object slot0 (`position+0x44`). Loader
`0x080E24D4` selects the first valid party record, maps nibble0xA to
resource45, initializes actor0, and sets its initial fixed coordinates from
the position object. Native refresh `0x080DAA00` again requests actor index0;
`0x080E3A20` updates that same slot using position+0x2C vehicle mode and
position+0x34 direction. Other party members can be displayed in different
scripted slots while actor0 is hidden. Logical `Snapshot.playerX/Y` remain the
position object's fixed coordinates+8; the sprite's current smooth coordinates
independently come from actor0+0x0E/+0x10+8. This preserves the distinction
during native movement and scripted visibility.

A separate bug was found in vehicle and party resource replacement. Native
updater `0x080E3C60` requests visual resource81/83/84/82/82/86 for modes4..9
through `0x080E4088`. The latter changes the native shape cache and the
published draw palette without changing logical actor+0 or requested
actor+0x2F. Executing the complete native update shows logical ID0 and
requested palette8 retained while actual vehicle palette becomes9 (mode6
uses10) and the current frame belongs to the selected vehicle shape. Modes0..3
retain visual0/palette8. The ten native fixtures verify every selected current
frame against its original shape table. BIOS texture decompression alone is
skipped in this field-only audit; original resource, palette, frame, actor and
geometry code executes.

The production reader therefore resolves effective sprite identity from
shape-object `field+0x8370+slot*12+8`, using the100-entry original
shape-pointer table at ROM0x243398. Every default pointer is unique.
Resource45's lead/late-party override is identical to resource97, and the
reader preserves logical45 where that alias is used; the catalog already
contains both original frame families. The published palette comes from
`field+0xB804+slot*16+5`. Animator+0 must point at the corresponding native
shape object, and the native uninitialized-frame sentinel0x08EDE198 is
omitted. No guessed fallback frame is drawn.

The first batch now reads288 shape-object bytes and384 draw-record bytes. The
existing second batch rechecks only the selected shape pointers and published
palette bytes, rejecting mixed resource transitions while allowing ordinary
current-frame animation and walking to advance. It adds no round trip. The
shape-pointer ROM table is validated once by SHA-256
`d486b2258a40bea541154fbd37122796c9fd078f4163e87b685baf3155f98566`. A brief
original E4088-to-animation-update intermediate can carry an old cached frame;
if that frame is absent from the newly selected original resource, the view
skips that transient art until the next native update.

`Scripts/tests/dawnofsouls/Test-DawnOfSouls2ActorState.py` writes only local
build outputs under `build/ff2-probe/actor-state-audit`. It verifies5 global
constructors,500 initializers and10 complete native vehicle updates.
`Scripts/Test-DawnOfSouls2ActorResources.py`, maintained independently by the
sprite audit, verifies495 getter contexts,5589 frame lookups,64 lead
selectors,128 late-party selectors,85 initial palette assignments and288
replacement-palette decisions/publications. These cover party swaps, the Soul
of Rebirth quartet and special45/97 aliases without claiming a newly played
full campaign. No device input or original save writes occur in either audit.
