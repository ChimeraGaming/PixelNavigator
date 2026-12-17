# Dawn of Souls FF2 visual research

These notes record earlier extraction and captured-state tests for the ROM
identified below. They cover the listed cases, rather than a complete
playthrough. Paths under `build/` refer to local captures and reports. Supply
matching private inputs to repeat those checks; later corrections take
precedence over earlier findings.

## Contents

- [01] [Native sprites and actors](#01-native-sprites-and-actors)
- [02] [Normal field visual layers](#02-normal-field-visual-layers)
- [03] [Closed and opened chest patches](#03-closed-and-opened-chest-patches)
- [04] [Native pixel comparisons](#04-native-pixel-comparisons)
- [05] [Interactive door patches](#05-interactive-door-patches)
- [06] [Original world objects and story flags](#06-original-world-objects-and-story-flags)
- [07] [Native foreground occlusion](#07-native-foreground-occlusion)
- [08] [Package reference files](#08-package-reference-files)
- [09] [Android device rendering evidence, 2026-10-30](#09-android-device-rendering-evidence-2026-10-30)
- [10] [Party, Soul of Rebirth and vehicle resources](#10-party-soul-of-rebirth-and-vehicle-resources)
- [11] [FF2 routing padding correction from the current Altair checkpoint](#11-ff2-routing-padding-correction-from-the-current-altair-checkpoint)

The modified ROM remains unchanged. FF2 uses an independent field engine and
resource layout. Verified FF1 files and staging were kept stable during this
investigation.

## [01] Native sprites and actors

FF2 has 100 graphics pointers at ROM 0x243208 and 100 shape pointers at
0x243398. Both use the shared native type 1 graphics and type 4 shape formats.
Graphics use ordinary GBA 0x10 LZ compression. The 100 normal actor shapes use
relative palette bank 0. The ten separate world-object shapes use original
relative banks 0 through 4.

`Extract-DawnOfSouls2Sprites.py` exports 1,152 logical indexed frames across
110 IDs under `build/ff2-sprites-v2`, including the ID 45 late-slot
graphics/shape override at ROM 0x25A2A8. The catalog follows the existing
frames interface. A frame with `indexed=true` stores its native 4-bit pixel
index in the red channel and uses alpha 0 for transparency. The live OBJ
palette supplies the original colors. Intended installed namespace:
`sprites/ff2/catalog.json`, with frame filenames relative to `sprites/ff2/`.

Entry 99 points to a native graphics resource containing zero tiles while its
shape references tile 33 and above. It remains explicitly
`externalGraphics=true` with no invented frame. All 393 map descriptors were
audited through their NPC list selector at +0x4E, using table 0x243528 with
stride 8 (pointer and u16 count). The 212 unique lists contain 769 authored
20-byte NPC definitions; none references ID 99. Party selection masks to a
4-bit ID with A mapped to 45, and the sole late-slot override is ID 45. Every
authored map NPC sprite ID has original extracted frames. Script-only use of
the zero-graphics entry has not been proven, so metadata stays explicit.

The persistent field actor list has 24 slots at `*(field+0x1562C)+0x44`, with
stride 0x34. Native renderer 0x0E2EF4 verifies this independently of viewport
OAM:

- ID: u16 at +0; IDs FFFF and FF do not draw.
- Normal visibility: byte +4 bit 0.
- Current top-left coordinates: u16 at +0x0E and +0x10, shifted right 4.
- Visual offsets: signed halfwords at +0x1C and +0x1E.
- World anchor: top-left X + 8 + offset X; top-left Y + 5 + offset Y. This is
  common canonical center plus offset Y minus 3.
- Direction: native bitfield in byte +9.
- Current frame descriptor: `field+0x8490+slot*32+0x0C`.
- Native OBJ palette bank: actor byte +0x2F.
- Global mirror bits: actor +0x32 bits 0 and 1 in normal field mode
  (`field+0x14DB4==0`). These apply in addition to piece flips baked into the
  extracted frame.

`Test-DawnOfSouls2Sprites.py` reconstructs the preserved hospital actors using
their native palettes and frame pointers. All 451 nontransparent pixels match
native video at original RGB555 precision. Captured visible slots: 0 / ID 0 /
frame 0867CAAC / bank 8; 2 / ID 9 / frame 086645BC / bank 13; 3 / ID 3 / frame
0867D948 / bank 8. Reports: `build/ff2-sprites-v2/hospital-audit.json` and
`world-audit.json`.

Normal native draw ordering first groups actors using actor +0x2D. Default
group is 1; bit 0 selects 4, otherwise bit 3 selects 7. Thus bit 0 takes
precedence when both are set. Bit 2 decrements the group and bit 1 increments
it. Groups iterate from 0 through 8. The ordinary renderer's E31BE nested loop
swaps two entries if the first raw top-left X+Y sum is smaller, or if the
second slot number is smaller. Visual offsets are not included. The reader
preserves this exact loop rather than relying on a general comparator.

Coordinate sorting runs only when field+0x14DB4 and field+0x15643 are both
zero. When the latter is nonzero, native group iteration starts from the
linked list whose head pointer is field+0x15644. Nodes contain previous
pointer at +0, next pointer at +4 and slot byte at +8. The 24-node pool comes
from game VM +0x1C8. The linked mode preserves node order within each group.
OBJ priority is normally 3; +0x2D bit 0 selects 2, then bit 3 independently
overrides it to 1. Both bits therefore give group 4 and priority 1. Canvas
draws descending OBJ priority and reverses native call rank within each
priority. The reader's final 79 captured/order/transition checks include
group/priority precedence, exact swaps and linked ordering.

## [02] Normal field visual layers

Normal renderer 0x0E1474 draws only the first two decoded grids. At 0x0E1540,
`field+0x4D70` is read into BG3 tile buffer `field+0x12134`. At 0x0E15A6,
`field+0x5F70` is read into BG2 buffer `field+0x13140`. The third grid at
`field+0x7170` contains map attributes, not a normal visual overlay. Drawing
it caused false black occlusion over Hilda's hall and obscured 236 chest state
changes. On map 16 tile (6,6), live VRAM has BG3 entry 4286 matching layer 0
TSA 0xB1 and BG2 entry 2FF matching layer 1 blank 1. The third grid's TSA 2 is
absent.

The terrain renderer was corrected to draw the first two grids while retaining
all three raw grids for logic and audits. Native horizontal grid flips at
layer-selector bit 8000 exchange X with 47-X in each 48-cell row. They do not
mirror tile artwork or XOR tile attributes. Native routine 0x0E60A4 proves
this; the correction aligns all 12 mirrored chest maps.

Palette selector FFFF retains prior native palette state rather than
specifying a new zero palette. No fabricated fallback was added. The
independent complete audit covers all 392 normal maps and all 3,048 missing
palette slots. All 724 TSA references into those slots point to explicitly
loaded original graphics containing only zero nibbles. No nontransparent pixel
uses an unspecified palette, and no referenced graphics slot is missing.
Report: `build/ff2-items/palette-audit.json`. All 258 chest-placement maps
also have a valid palette bank 0. The normal fields where FFFF bank 0 first
looked problematic were exposing the incorrectly rendered third grid.

## [03] Closed and opened chest patches

The items audit independently executed native collection update 0x0D5EA8 and
setter 0x0DF180 for all 258 placements. Only the target logical layer 0 cell
changes from 2 to 3.

`Extract-DawnOfSouls2ChestArt.py` exports an opaque final 16x16 patch for each
map, placement and state. It uses the original palette backdrop and the two
normal visual grids. The layer 0 ID is 2 or 3; the upper visual layer is
retained. All 258 closed patches match their corrected base-map crop, all 258
state pairs differ visibly, and all 516 patches have alpha 255 at every pixel.
An opened patch therefore erases every closed pixel from the base map. The
earlier three-grid art was invalid and has been regenerated.

Artifacts: `build/ff2-item-art/ff2_art.json` and `ff2_chests/*.png`. Intended
installed namespace: `items/ff2_art.json`; filenames are relative to `items/`.
Schema: `maps[mapId][chestId].closed` and `.opened`, each with `file`,
`offsetX=-8`, `offsetY=-8`, `width=16`, and `height=16`.
`Test-DawnOfSouls2ChestArt.py` verifies every item reference, opacity and
visible state change. A preserved original A-button interaction now verifies
the opened Potion chest 16 on map 13. Its available flag changes to 0 and
logical tile to 3. All 235 visible patch pixels match native video; the other
21 pixels are covered by player OAM. Test: `Test-DawnOfSouls2ChestVideo.py`;
report: `build/ff2-pixel-audit/opened-chest.json`. The fixture explicitly
changes only local actor position before the native interaction. Its initial
closed display has a circular BG cache alias after teleporting by 256 pixels,
so no closed-video match is claimed from that fixture. All 258 authored closed
crops remain independently verified. This visual work issued no device inputs.

## [04] Native pixel comparisons

`Scripts/tests/dawnofsouls/Test-DawnOfSouls2Pixels.py` compares preserved
native frames at RGB555 precision. It uses the extracted normal-map PNG, or
the ROM world grid/mappings/TSA with captured world graphics, and composites
uploaded native OAM. Uploaded OAM is intentional: queued actor RAM may already
contain the next frame and position. This test independently verifies terrain
and display composition; the indexed sprite test above verifies actor
extraction and live palette lookup.

Verified captures:

| Capture | Terrain pixels matched | Full frame pixels matched | Report |
| --- | --- | --- | --- |
| Hospital, map 12 | 37,949 / 37,949 | 38,400 / 38,400 | `build/ff2-pixel-audit/hospital.json` |
| Hilda's hall, map 16 | 37,524 / 37,524 | 38,400 / 38,400 | `build/ff2-pixel-audit/throne.json` |
| World, map 0 | 38,263 / 38,263 | 38,400 / 38,400 | `build/ff2-pixel-audit/world.json` |

The hall capture also verifies four stationary actors directly against current
ROM frame pointers: all 678 pixels match. The walking guard demonstrates
native frame timing: queued RAM has frame 086660DE at image top Y 89, while
uploaded OAM and video have original frame 086660C2 at Y 88. That displayed
frame matches all 198 pixels. No global tracking-coordinate offset was
introduced to compensate for this one-update difference.

World renderer 0x0E1E90 reads a 256x256 u16 grid at ROM 0x8A89F8. The high
byte maps through u16 table 0x25239C; the low byte maps through 0x252468. Both
results index four u8 quarter-tile indices at 0x88CC10. The high-byte layer is
BG2, 8bpp character base 0, priority 3. The low-byte layer is BG3, 8bpp
character base 0x4000, priority 2, and composites in front. Pixel index zero
is transparent on each plane. Native screen-map indices use world 8-pixel
coordinates modulo 32. In the world capture, queued camera (1330,1784) and
uploaded scroll (307,248) identify displayed camera (1331,1784). The world
graphics-ROM loading pipeline remains owned by terrain extraction; this
independent audit uses captured native VRAM and palette.

## [05] Interactive door patches

Native routine 0x0D5D84 checks map-attribute bit 0x20 before opening a door.
It uses visual grid 0 if that cell contains closed ID 4, 6, 8 or 12, otherwise
grid 1. IDs 4 and 6 become 5 and 7. ID 8 becomes 10, with the cell above
becoming 11. ID 12 becomes 14, with the cell above becoming 15. Reserved
graphic IDs without the attribute bit are decorative and are excluded.

`Extract-DawnOfSouls2Doors.py` exports all 251 interactive placements across
74 maps to `build/ff2-doors-v3`. Every closed patch matches the authored
two-layer base crop; every pair changes visibly. There are 504 opaque patches,
including two reclosed variants, plus two dynamic foreground frames. Simple
patches are 16x16 with offsets (-8,-8). Compound patches include the upper
tile and are 16x32 with offsets (-8,-24), anchored at the lower door tile's
canonical center. Intended installed namespace: `doors/ff2/catalog.json` and
relative `frames/` files.

`Test-DawnOfSouls2Doors.py` independently executes the original native door
routine for all 251 placements in Unicorn with all three original grids. The
exact mutated cells and values match every exported opened patch; no unrelated
cell changes. Only the original BIOS Div operation is supplied by the harness.
The native closing branch at 0x0D9F9C is also executed for all 251 doors. Maps
2 and 314 have a compound ID 8 door at (15,13) with authored upper tile 109 or
120. Native closing restores upper tile 9, so those two placements have a
separate `reclosed` pose and `upperCellKey` probe. All other original upper
cells match the native closing value. Report: `build/ff2-doors-v3/audit.json`.

`DawnOfSouls2Doors` loads those original patches. Its `probes()` returns map
IDs mapped to cell keys `(layer<<12)|(tileY*48+tileX)`. The reader supplies
current native tile IDs in `Snapshot.doorTiles`. The helper selects closed,
opened or reclosed artwork and returns canonical world anchors through the
shared door drawing class. The 251 opaque patch footprints do not overlap each
other or any of the 258 chest cells. `foregroundDrawings(state)` returns the
one native upper-layer door described below.

## [06] Original world objects and story flags

Native world objects are independent of the 24 normal actors. Renderer
0x0E4E2C reads ten 12-byte records at `field+0xB988`, initialized from ROM
0x25A2FC. Their ten type 4 shapes are at pointer table 0x25A2D4. Catalog IDs
100 through 109 map directly to native kinds 0 through 9. Original native
frame addresses are 085BEBAA, 085BEBE2, 085BEC06, 085BEC2A, 085BEC4E,
085BEC7E, 085BECA2, 085BECC6, 085BECF2 and 085BED16.

World OBJ initialization copies decoded resource 0x5C20EC to OBJ byte offset 0
and resource 0x5C232C to 0x380. If native story bit 0x20 is clear, resource
0x5C387C overwrites offset 0xB80. If bit 0x40 is set, resource 0x5C3B4C
overwrites offset 0x300. The extractor reconstructs all four profiles and adds
each record's original tile base. Variant PNG red bytes store
`relativeBank*16+colorNibble`, including original palette banks 0 through 4.
Recoloring uses `(nativeBaseBank+relativeBank)&15`; the world base bank is 0.
`variantFiles` keys 0 through 3 select the two story bits in
`state.worldVariant&3`. Only kinds 4 and 7 require distinct texture variants.

The original profile 1 upload matches all 6,144 captured native OBJ bytes
exactly. Normal world lead-player frame 0867C79C and its palette bank 8 match
all 137 video pixels through the existing normal animator source. World-object
canonical coordinates are `(recordX*8+8,recordY*8+8)` with draw offsets (0,0),
followed by native shape anchors. A story bit 0x10 omits record 9; otherwise
all ten objects remain eligible outside viewport culling.

The native helper 0x14EB50 adds 0x10 before accessing semantic story offsets
0x4B4 and 0x4BE. Their physical offsets from `*(0x0200099C)` are therefore
0x4C4 and 0x4CE. The preserved world capture has physical story word 0x3036
and profile 1. Reading physical offset 0x4B4 instead would incorrectly select
profile 0. This discrepancy was found during the original upload audit and the
reader was corrected.

The ROM-derived world profile 1 PNG also matches every static pixel in the
original viewport: 32,526 of 32,526, excluding uploaded actor pixels, the
identified animated tile classes, and animated palette indices 12 through 14.
The native VRAM-backed full-frame reconstruction still matches all 38,400
pixels. Reproducible test option: `Test-DawnOfSouls2Pixels.py ...
--world-image build/ff2-probe/world-terrain/ff2_000-v1.png`; report:
`build/ff2-pixel-audit/world-static.json`. This is a static-map proof;
original water animation phases are not claimed to match a static PNG.

## [07] Native foreground occlusion

The complete terrain PNG remains the original two-layer composite for previews
and map display. Repeating the transparent BG2 plane after ordinary priority 3
actors restores native roof and wall occlusion. BG2 priority is 2, so OBJ
priorities 2, 1 and 0 draw afterward. Native Altair capture
`world-entry/01-none` has 64 nontransparent player OBJ pixels covered by BG2;
all 64 video pixels match original foreground colors and none matches the
occluded OBJ color.

`Extract-DawnOfSouls2Foreground.py` uses original TSA entry attributes and
actual nonzero graphics nibbles to create the BG2 alpha mask. Colors come from
the already verified composite PNG at those same foreground pixels. The output
`build/ff2-foreground` contains 392 normal-map images under `foreground/` and
a catalog whose per-map `foregroundFile` is relative to `maps/ff2/`. Every
retained opaque pixel equals the original composite; every transparent pixel
is zero RGBA. The original composite files are unchanged.

Exactly one interactive door uses visual grid 1: map 96 at (7,16), ID 8. Its
static foreground excludes rectangle [112,240,128,272].
`DawnOfSouls2Doors.foregroundDrawings(state)` restores its original native BG2
frame at canonical anchor (120,264), offset (-8,-24), size 16x32. The closed
frame is natively fully opaque. The opened frame preserves native alpha-zero
holes, so actors remain visible through the opening. Both are in
`build/ff2-doors-v3` under `foregroundFrames`.

`Test-DawnOfSouls2Foreground.py` checks all 392 layer files, the sole dynamic
exclusion, and the 64 original Altair occlusion pixels. Report:
`build/ff2-foreground/audit.json`. The exact camera (224,488), pixel
coordinates and native RGB555 colors for Android view testing are saved in
`build/ff2-pixel-audit/altair-occlusion-mask.json`. Those source pixels lie at
screen X 113 through 125 and Y 76 through 84.

A source review of the integrated Atlas and TrackingView found the agreed
layer order intact: full terrain and opaque live patches, priority 3 actors,
static and dynamic foreground, marker pulses, then OBJ priorities 2 through 0.
Sprite recoloring preserves relative palette banks, and world frame variants
select the physical story profile. Native draw ranks replace generic foot
ordering. Actual view tests on both display widths are owned by the device
probe work.

## [08] Package reference files

The independently reviewed FF2 ZIP contains 2,974 unique entries and 2,968
resolved image references. Every per-file hash matches its manifest. All
normal IDs 0 through 98 and world IDs 100 through 109 have valid original
frames; reserved ID 99 has no active authored reference and remains explicitly
external. The shared FF1/FF2 manifest has 5,113 collision-free entries. The
ZIP directly preserves map 96's static foreground hole and the native
closed/open alpha distinction. No missing referenced static field art was
found. Report: `build/ff2-pixel-audit/package-independent.json`.

Archive:
`Maps/GBA/final_fantasy/final_fantasy_i_ii_dawn_of_souls/mod_of_balance_2_2_enhanced/final_fantasy_ii_maps_mob22_enhanced.zip`.
SHA256: `11bc54c4646a366d77898e5c3a68aa7ce6dc5d2d817ca1f907b6d1886d81bd02`.

## [09] Android device rendering evidence, 2026-10-30

The combined original-asset fixture passed the Android device probes on the
Thor. `Scripts/Test-DawnOfSouls-Device.ps1` compiles all five probe classes
and runs the captured FF1/FF2 suites. Its optional `-SecondOnly` reruns only
the two FF2 suites. `DawnOfSoulsLiveProbe` is compiled for separately
controlled live-state checks and is not invoked by this captured suite.

`DawnOfSouls2Probe` passed the complete 38,400-pixel hospital comparison at
RGB555 precision, including all three actors and their captured OBJ palette.
It also passed live-palette cache refresh/isolation, all three parent-mirror
combinations, and whole-frame pixel/anchor checks using the original 32x32 and
48x48 asymmetric resources. At both 1240x1080 and 1920x1080, the complete
authored hospital room and actors remain visible; stationary animation
preserves manual pan/zoom, actual player-coordinate movement resumes
following, and equal numeric map IDs in different game parts refit without
terrain, frame or actor-cache leakage.

The actual Altair fixture `build/ff2-probe/world-entry/01-none` supplies 64
independently verified native OBJ pixels covered by BG2, recorded in
`build/ff2-pixel-audit/altair-occlusion-mask.json`. Both display widths passed
the view test on the 28 interior pixels that avoid the separate player pulse:
native OBJ priority 3 remains behind the original foreground, while a clearly
synthetic priority-2 snapshot exposes the original actor colors. All 64 mask
entries are also checked against the preserved native video and original
foreground PNG.

`DawnOfSouls2ItemsProbe` passed all 258 placements and 516 opaque chest
frames, all 280 independent inverse-polarity collection bits including IDs
above 255, original Potion/Bracers labels, immediate selected-label refresh,
and pulse removal at both widths. Synthetic overlaps additionally verify that
closed and opened terrain patches remain behind original actor pixels. FF2
chest patches are supplied through `Update.terrainOverlays`, rather than the
actor list.

An initial synthetic mirror-gating test changed a normal map into native world
mode while retaining its normal-map identity. The strict decoder correctly
rejected that inconsistent fixture. The test now asserts this rejection; valid
normal-map mirror cases still require correct decoded flags and pixels. No
production reader guard was weakened or changed for this correction. The
device probes read captured fixtures and original assets; these results do not
claim a live FF2 session, game input, installation, or save mutation.

Device images are retained under `build/tests/dawnofsouls/`, including
`ff2-native-composite.png`, both `ff2-hospital-*.png`,
`ff2-foreground-{behind,front}-*.png`, and `ff2-items-*.png`.

## [10] Party, Soul of Rebirth and vehicle resources

`Test-DawnOfSouls2ActorResources.py` executes the original native getters and
selection branches in Unicorn using disposable RAM copies. It passes 495
graphics/shape getter contexts, 5,589 original frame lookups, 64
lead-selection cases, 128 late-party selector cases and 85 original palette
assignments. The test runs against both the hospital fixture and the captured
Altair checkpoint without changing either source file. All 1,142 normal actor
frame images and their original anchors remain mapped. No sprite or ZIP update
is required for these dynamic resources.

The ordinary leader selector at 0x0E25B6 chooses the first eligible party
record, takes its low character nibble and maps A to actor resource 45. The
resource getter condition is `((slot-1)&FFFF)<=18` for the default table, so
the resource 45 override applies to slot 0 as well as slots 20 through 23. The
override shape 08686DFC and graphics 0867B94C exactly equal default resource
97. Existing catalog 45 merges both sources, and catalog 97 contains the same
indexed override art. This is an explicit native alias, not a guessed
fallback.

The special late-party path at 0x0E2888 uses physical global-state offset
0x1394 and selector table 0x2595F0, whose four bytes are [3,10,4,7]. The same
A-to-45 mapping yields visual selectors [3,45,4,7]. Original palette
assignments for those resources are [8,15,10,9]; all are supplied by the
native live OBJ palette. This covers the Soul of Rebirth quartet's native
resource path without assuming hospital player 0.

Vehicle setup 0x0E3C60 selects resources 81, 83, 84, 82, 82 and 86 for modes 4
through 9. The resource replacement routine 0x0E4088 changes the per-slot
cached shape and graphics without necessarily changing the actor's logical ID.
All 100 default shape pointers and graphics pointers are unique. The
authoritative visual resource therefore comes from the cached shape at
`field+0x8370+slot*12+8`; every corresponding vehicle frame and original
anchor already exists in the catalog.

The same replacement routine publishes its palette base into
`field+0xB809+slot*16`, while the actor's logical +0x2F palette can remain
stale. The targeted audit executes 288 original palette decisions and 288
original normal/world publication branches, confirming this distinction
directly. In world mode, ordinary party resources 0 through 8 are forced to
native palette bank 8, so using the published palette also matters for leader
changes without a vehicle. The decoder now uses the effective cached shape and
published palette, with coherence guards across the read batches.

There are eight authored zero-piece frames among resources 40, 41, 53, 65, 66,
71 and 88. Their original descriptors deliberately have no OAM pieces, and
their catalog images remain transparent 1x1 frames. They must not be replaced
with invented visible artwork. Resource 99 remains explicitly unselected by
the audited party, special-party and vehicle paths.

The animator constructor at 0x0E765C initializes its cached frame pointer
+0x0C to ROM sentinel 08EDE198. That is not a valid actor frame. Running bit
+0x10/bit0 is not an initialization marker because valid static poses may
stop. Native frame setters update the current index +6 and cached frame
pointer together. During resource replacement, a transient unmatched old frame
can be skipped until the native frame update completes; no fallback art is
needed.

## [11] FF2 routing padding correction from the current Altair checkpoint

The captured Altair checkpoint has physical word 0x40837400 at 0x02001F20 and
native vtable 08EDC468 at 0x02001F24. Native constructor 0x08014AE8 writes
that vtable at +4 and uses STRB 0 at 0x08014AF0 for the first flag byte. It
never initializes bytes +1 through +3. The former exact u32 FFFFFF00 signature
test incorrectly rejected valid allocator padding and left the previous FF1
scene visible.

The corrected routing tests the actual low flag byte and native vtable while
preserving the existing ROM and state guards. Five original-constructor tests
poison the padding, including exact bytes 74 83 40; the constructor preserves
those bytes and produces the valid current signature 40837400. Both engine
readers have corresponding padding regression coverage.

All six visible actors in the current Altair checkpoint resolve their cached
native shapes, original frame keys and published palette banks. The player is
resource 0, frame 0867C72C, palette 8. Reports:
`build/ff2-current-altair-20261030/current/current-visual-assets.json` and
`dynamic-resource-audit.json`. The reusable targeted report is
`build/ff2-probe/dynamic-resource-audit.json`. No live game input, original
save write, runtime asset replacement or ZIP mutation was performed by this
audit.
