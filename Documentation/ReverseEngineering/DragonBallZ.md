# Dragon Ball Z native tracking

These notes record earlier implementation and captured-state tests. They cover
the cases listed below, rather than a complete playthrough. Paths under
`build/` refer to local fixtures and reports that are not included in the
repository. Later corrections are identified in the relevant section.

## Contents

- [01] [The Legacy of Goku II](#01-the-legacy-of-goku-ii)
- [02] [The Legacy of Goku I native sprites and health](#02-the-legacy-of-goku-i-native-sprites-and-health)

## [01] The Legacy of Goku II

The original USA revision 0 ALFE ROM now has a live tracker under
`Android/source/com/chimeragaming/pixelnavigator/games/legacy2`. Library and
companion dispatch use LIVE support with the shared Hub, Map, Settings and
waiting-screen actions. `Scripts/Extract-Legacy2.py` extracts 334 field maps
and one complete world map, 8,477 native character frames represented by 7,450
unique original PNGs, 710 map-object images, and 97 native pickup image
resources. Sprite assets live under
`Assets/app-assets/games/dragon_ball_z_legacy_of_goku_ii/sprites`; the map ZIP
lives under `Maps/GBA/dragon_ball_z/dragon_ball_z_legacy_of_goku_ii/usa-rev0`.
One menu descriptor with no field layers is excluded. ROMs, memory captures
and reference research remain in local research storage.

The controlled player pointer at 03001FA8 identifies the player independently
of the rotating actor update cursor at 0300132C. Each read validates the ROM,
map, native actor list and player pointer before accepting a snapshot. Actor
selected-frame pointers at +3C supply original animation and facing
immediately, without waiting for uploaded graphics at +20. World coordinates
at +158/+15C use signed fixed-point values. The serial worker waits 8 ms after
completion, coalesces presentation onto the next animation frame, and retains
a valid snapshot through brief partial reads. Native sprite feet anchor to the
map; characters and map objects retain their original world proportions and
grow with map zoom. Dragging suspends following, stationary updates preserve
the browsed position, and player movement resumes centered following at the
retained zoom. Only the controlled player receives a locator pulse.

Each original BG plane uses its authored translation. Map flattening follows
the descriptor's BG priorities, BLDCNT first/second target flags, and 5-bit
EVA/EVB blend coefficients. Lighting masks therefore preserve the floor and
furniture below them. Animated backgrounds use a representative frame; weather
parallax and changing background palettes are not replayed. All 22 original
arrow flight-circle placements across 18 maps are included in the map artwork,
using the original brown, blue and snow variants in both directions. Capsule
save pads and ladders are separate object types.

Breakable controllers with vtable 08025720 and positive native health at +0C
resolve their visual child at +28. That child supplies the original map-object
record at +14 and current visual rectangle at +18 through +24. Distant rocks
are read from the native object list rather than camera-limited OAM. Broken
controllers disappear from the overlay; reentering a scene follows the game's
reset state. Direct map visuals with vtables 08025974 and 08024EE4 also
provide chairs, save pads and chest parts. Both direct and child visuals must
have the native visibility flag at +10 set. Closed and opened chest parts
remain allocated together, so the flag selects exactly one state and excludes
destroyed rock visuals that remain in the actor list.

`Scripts/Test-Legacy2-Device.ps1` runs the installed code on Thor. It checks
100 alternating actor cursors without losing the controlled player, wrong-ROM
and partial-read rejection, captured three-rock to two-rock removal, retention
of an off-screen rock, native chair placement, closed/open chest state
selection, book pickup placement and collection removal, four native facing
frames at 1x and 8x zoom, immediate selected-frame changes, pulse identity,
panning and movement following. The HUD bounds and navigation checks include
all three Castlevania games and Legacy II at both 1240 x 1080 and 1920 x 1080.
Two 300-read live runs passed completely: the opening scene with rocks
measured 9 ms median, 12 ms p95 and 13 ms maximum; a later scene without rocks
measured 7 ms median, 9 ms p95 and 10 ms maximum. These times exclude the 8 ms
polling interval and UI presentation. `Scripts/Test-Legacy2-Assets.py`
verifies every circle's artwork and placement pixels, both chest sprites and
the book against captured native object graphics, map ZIP CRC and scope, and
all 38,400 visible bedroom background pixels against captured native VRAM,
layer order and blending. All field maps and character animations have not
been physically visited in gameplay.

Level-door labels use native vtable 08025BE0. The attached barrier pointer at
+10 controls visibility, while the original 8-byte record at +14 supplies
world coordinates, character color and level requirement. The tracker reads
the original 32 x 16 number or question-mark texture from the allocated OBJ
tiles at +0C, preserving the game's character colors and level formatting.
Labels use their native draw depth and sine-table bobbing (087FD104 with the
frame counter at 03000E20). The current map's distant labels are included.
Opening a barrier excludes both its hidden visual and its still-allocated
label. Other character/level combinations follow their current native
generated graphics rather than a single hardcoded number. Only the captured
level-1/level-2 pair has been physically verified so far.

ROM descriptors and the original sine table are cached; changing child visuals
and label textures are prefetched with the next globals and checked against
current actor pointers. A stable scene therefore needs two memory batches,
while newly encountered allocations fall back to a third batch. Texture
content is read afresh each time, and bitmaps are reused only when all indexed
pixels remain equal. Incomplete door reads retain the last valid snapshot
through the existing brief-read grace.

Native enemies share character vtable 080252A4 and compose their behavior
separately. Actor +180 points to the original enemy definition; definition +4
is maximum HP, while actor +188 is current HP. The native constructor, damage
and healing routines use those fields. Actor reads now include 0x190 bytes,
and original definitions are cached after the first read, retaining two memory
batches in a steady scene. All living enemy sprites receive an HP bar above
their first opaque row, with a fixed screen width/height and a world position
that follows movement and zoom. Player, friendly NPC, scenery and native HUD
actors never receive enemy HP. Death at zero removes the bar and enemy count.

The existing status header displays Items and Enemies without reserving
additional map height. All 97 scripted pickup resources are items. Original
pixels identify seven closed chest placements, covering wooden and purple/gold
variants; native visibility selects the closed or opened state. Only closed
chests count as available items, while the opened chest artwork remains on the
map. Chairs, flight circles and barriers are excluded from loot
classification. The extractor maintains this metadata in the sprite catalog.

Captured-state checks verify the robot's 59/130 HP, fresh
damage/healing/death, an original definition with a 6400 maximum,
missing-health rejection, and NPC/player/HUD exclusions. Replay mutations
affect only copied test fixtures, never running game memory. Chest opening and
book collection both remove the item count. The installed-code rendering
checks verify HP fill ratios, fixed bar size, visible-sprite anchoring at
1x/4x zoom, and friendly/dead bar exclusion on both Thor layouts. Individual
boss fights have not been physically visited for HP verification.

Available items also have a gold locator pulse centered around their original
sprite. Its radius accommodates the sprite's zoomed dimensions, and its
brightness/expansion follows the same clock as the cyan player pulse. Closed
chests and all scripted pickups share this behavior; native hiding/removal
clears their pulse as well as their item count. Device renders check gold
pixels outside both a chest and book, animation without new snapshots, and
removal of the pulse on both layouts.

World mode uses descriptor 085C0814 and the native flying-player class at
vtable 08025F28. Its selected frame and +158/+15C coordinates follow the same
native format as the field player. World destination classes 08025E5C and
08025FB8 provide original building records, world rectangles and live
unlock/visibility at +10. The complete original 4096 x 3328 terrain replaces
the former sky-only crop for this descriptor. Terrain resource 085BE7B8
contains 16 x 13 compressed 256-pixel chunks, each with 32 x 32 byte tile
indices. Original world terrain and a representative animation frame are
included in the map ZIP. Destination/flyer sprites have a minimum visible size
when fitting the full world; zoomed views retain native proportions. The
player pulse, free pan and movement-triggered following also apply to the
world map. The header displays World map.

World terrain checks compare 502,656 static pixels from all nine native chunks
currently cached around the flyer against the captured RAM tile IDs, uploaded
VRAM graphics and palette. Animated tiles use an original first frame. Replay
checks verify flying-player identity, native destination placement, newly
unlocked visibility, immediate movement, two-batch reads, world-to-field
landing, and both display layouts.

The native Start menu uses descriptor 08673804 with an empty actor list and a
cleared player pointer. Two consistent validated reads identify this menu
state. The tracker retains its latest map, sprites, pan and zoom with Paused
status until gameplay resumes. A disconnected or invalid-ROM read does not
count as a confirmed menu. Entering the tracker with no prior map while
already paused still waits until gameplay provides a map. Both-layout tests
hold the last world map beyond the normal 500 ms brief-read grace and check
resume/disconnect behavior.

## [02] The Legacy of Goku I native sprites and health

The USA revision 0 ALGE tracker now has maintained Java sources under
`Android/source/com/chimeragaming/pixelnavigator/games/legacyofgoku`.
`Scripts/Compile-Helpers.ps1` places these classes in the existing classes11
package, preserving the activity route and shared waiting-screen detector.
Sprite metadata and original frames load from builtin assets; the existing
downloaded asset pack still supplies the 42 field maps. Legacy I now uses the
same expanded Hub, Map and Settings panel as Legacy II and the Castlevania
games.

`Scripts/Extract-Legacy1-Sprites.py` reads the original ROM and the existing
map ZIP. It extracts 109 character resources, 331 animation tables, 3,832
native poses represented by 3,489 unique PNGs, all 34 pickup types and four
destructible scenery types. The original four-direction animation table at
actor +08, direction at +13, image index at +12, and resource at +1C select
the current pose directly. The 16-byte native frame descriptor supplies
offsets, size, tile bank and horizontal/vertical flips. Palette, flip and
frame identity remain specific to the original resource. Assets live under
`Assets/app-assets/games/dragon_ball_z_legacy_of_goku`; the public map ZIP
includes the sprite catalog and original PNGs, without ROMs, memory captures
or source code.

The reader validates the ALGE header, map and scene descriptors, map
dimensions, complete 96-slot actor pool and pointer list. A confirming second
batch checks the current scene and actor list. The controlled player at
030007B8 must identify 02003880; NPC updates cannot steal its cyan pulse.
Native callback 08005D05 identifies active pickups, including the two island
magazines absent from authored placements. Their original prop type and world
coordinates select the sprite and gold pulse. Native removal callback 08002553
excludes collected actors. Destructible callback 0800689B resolves original
graphics resources separately from loot. Native world coordinates and frame
offsets anchor all sprites to the map. Sprites grow with map zoom, while
player movement resumes centered following at the retained zoom and stationary
updates preserve manual browsing.

Native combat callback 08005605 and combat type 2 identify enemies. Their
combat allocation contains current HP at +4C and maximum HP at +50. The native
constructor initializes these from original definition +38; the damage routine
subtracts from +4C and clamps death to zero. Ki at +54/+58 is separate. Every
living enemy receives a fixed 32 x 4 dp bar above its first opaque sprite row.
Friendly NPCs, scenery, items and the player have no enemy bar. The original
invulnerable definition with maximum 2147483647 remains a valid scene.
Available items and living enemies also appear in the existing status row
without additional map height.

`Scripts/Test-Legacy1-Assets.py` verifies captured Goku, two NPCs and magazine
artwork against original OAM, OBJ tiles and palettes, including horizontal
flips. It checks all extracted image dimensions, all 42 maps, ZIP CRC, sprite
catalog equality and public upload scope. `Scripts/Test-Legacy1-Device.ps1`
runs installed-code replay and rendering checks on Thor. Captured island
states verify player identity, native idle changes, the two magazines,
wrong-ROM/disconnect rejection and original facing selection. Mutations to
copied captures verify collection removal, all 35 original enemy HP
definitions, damage/death and friendly exclusion; they never write live game
memory. Both 1240 x 1080 and 1920 x 1080 pass health fill ratios, fixed bar
dimensions, visible-head anchoring, gold item pulses/removal, drag/pinch,
twenty stationary updates and movement-triggered following. Shared HUD bounds,
clipping and navigation pass for both Legacy games and all three Castlevania
games.
