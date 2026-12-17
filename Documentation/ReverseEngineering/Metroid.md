# Metroid native tracking

These notes record earlier implementation and captured-state tests. They cover
the cases listed below, rather than a complete playthrough. Paths under
`build/` refer to local fixtures and reports that are not included in the
repository. Later corrections are identified in the relevant section.

## Contents

- [01] [Classic NES Series: Metroid and Zero Mission](#01-classic-nes-series-metroid-and-zero-mission)
- [02] [Metroid Fusion native sprites](#02-metroid-fusion-native-sprites)
- [03] [Zero Mission native tracker in 0.4.2](#03-zero-mission-native-tracker-in-042)

## [01] Classic NES Series: Metroid and Zero Mission

`Scripts/Extract-Classic-Metroid.py` reads the decoded NES banks from a local
FMRE capture, extracts 193 room definitions, five CHR sets, enemy frame
programs and placements, health tables, and fixed power-up coordinates. The
compact catalog is downloaded from
`Maps/GBA/metroid/metroid_classic_nes/usa-europe-rev0/` before launch.
Fixtures and ROMs remain in local research storage.

`ClassicMetroidState` batches the ROM header, NES CPU RAM, cartridge RAM and
palettes. Native name-table selection identifies both loaded world cells;
Samus supplies the camera offset. Onscreen sprite tiles preserve live
animation and projectiles. Native enemy animation frames reconstruct loaded
enemies and drops outside the camera, deduplicating matching screen tiles.
Unloaded corridor cells use original enemy spawn poses and initial HP until
native objects take over. Defeated loaded objects do not fall back to their
room placements. Both native power-up slots and saved unique-item history
control item sprites and pulses. Maps retain their palette after the first
valid read in each region. Pause retains the last map, and another ROM clears
it.

Polling uses one worker with no overlapping memory requests. Map and sprite
caches are prepared off the UI thread. Sprite pieces use the FMRE GBA
six-pixel vertical pitch while retaining eight-pixel tiles and native sprite
priority. Samus frame pieces are identified through the native frame program,
preserving the live screen palette and visibility. Pinch and drag use a fixed
reference scale across room changes; double tapping explicitly fits the
current corridor. Both axes use the same scale. Loaded buffer changes update
the map. Native door byte A0 denotes a right door and B0 a left door; corridor
bounds use those sides. Both loaded backgrounds also draw outside the overview
bounds so objects crossing a portal retain their room backdrop. Shared HUD,
waiting and launch handlers remain intact.

Run `Scripts/Test-Classic-Metroid-Device.ps1` against the captured fixtures.
Checks cover room identity, coordinates, onscreen tile deduplication,
offscreen frame pieces without any screen sprite list, damage/death, loose
drop removal, both power-up slots, distant item history, pause, wrong ROM, 20
changing animation captures, pixel-identical Samus composition against
captured GBA OAM/VRAM, constant zoom through different corridor dimensions,
the captured internal cell-4/cell-5 handoff, loaded portal backgrounds outside
the overview, explicit fit, and both Thor HUD sizes. Only copied replay bytes
are changed. The probe's `live` mode performs 20 read-only samples; the
installed update completed 20/20 at 18 ms median and 38 ms maximum on Thor.
These numbers exclude rendering. The live Brinstar map showed distant enemies,
their health bars and an offscreen power-up. All five regions and every
individual enemy have not been visited in live gameplay. RetroArch's running
process was preserved during installation.

## [02] Metroid Fusion native sprites

The USA revision 0 AMTE tracker reads the 24-slot sprite pool, Samus's
selected body and cannon frames, 16 projectile slots, 16 particle slots and
environmental effects. `Scripts/Extract-Metroid-Sprites.py` extracts 5,452
original OAM frames, 1,534 animation tables, 207 primary and 130 secondary
definitions, 641 Samus/cannon graphics resources, 71 particle mappings and
original background palettes for all 382 rooms. The original room package and
native catalog are bundled under `Maps/GBA/metroid/metroid_fusion/usa`. ROMs,
source references and memory captures remain in local research storage.

Sprites use original 2D OBJ tiles, live palettes, native quarter-pixel
positions and OAM ordering. Samus uses the exact original DMA sources selected
by the captured pose instead of mixing a later VRAM upload with an earlier
body/cannon frame. This corrects the reported helmet/cannon glitch.
Projectiles use their selected animation table, frame, palette and
horizontal/vertical flips; impact, trail and absorption effects use the
particle state. Enemy health comes from sprite +14 and the original enemy
definitions. Living damageable enemies receive a fixed 32 x 4 dp bar above
their visible head; projectiles and collectible abilities receive no enemy
bar. Absorbable X and native missile, energy and power-bomb tank clipdata
receive gold pulses. Room colors stay fixed to the original PNG artwork
regardless of live lighting, palette fades or flashlight effects. Persistent
collected-tank records update only their 16 x 16 cells using the original
tileset palette and background layers without the lighting overlay. All
unrelated pixels remain identical to the original PNG, including on room
reentry. Samus alone receives the cyan locator.

The tracker retains the latest map during pause, preserves manual panning
while Samus is stationary, and resumes following on movement at the retained
zoom. Reads run serially with an 8 ms completion delay and coalesce display
updates onto animation frames. Fusion uses the same three-button Hub, Map and
Settings layout as the Castlevania and Legacy trackers.

`Scripts/Test-Fusion-Device.ps1 -LiveRoom` verifies captured Samus/Hornoad
placement and animation, copied native 4/4 to 2/4 to death/despawn, facing
changes, original catalog references, all tank clipdata types, and coherent
Samus pixels even with copied stale VRAM. A captured live diagonal shot and
copied original horizontal/vertical/diagonal shot states verify all eight
directions, shot removal and beam impact animation. Both 1240 x 1080 and 1920
x 1080 pass sprite renders, fixed health fill ratios, dragging and
movement-follow checks. The shared HUD bounds, touch controls and navigation
pass for all six native adventure trackers. Persistent collected-tank records,
room isolation, all 382 fixed palettes and exact pixel preservation outside
collected cells also pass. A read-only copied collection state exercises the
fixed-palette native patch on the device without writing game memory. The
reported dark room, Main Deck 0:20, now matches its original PNG outside
collected cells. A live capture observed 76 Samus poses and seven effect/frame
combinations. Installed-code reads completed 80/80 with 31-33 ms median, 45-48
ms p95 and 54-62 ms maximum. Timings exclude the completion delay and UI
presentation. Remaining enemy types, boss phases, upgrades and item
collections have not all been physically visited; the full original catalog is
available for continued story testing.

## [03] Zero Mission native tracker in 0.4.2

`Scripts/Extract-Zero-Mission.py` accepts the verified USA Rev 0 ROM, the
local `mf-zm-info/json/zm` metadata folder and the `mzm` reference folder. It
extracts original graphics into
`Maps/GBA/metroid/metroid_zero_mission/usa-rev0/metroid_zero_mission_maps_usa_rev0_part01.zip`.
The package contains 315 rooms, 5,448 OAM frames and Samus graphics blocks.
Original reference definitions are from https://github.com/metroidret/mzm and
https://github.com/biosp4rk/mf-zm-info. The ROM is not distributed in the
package.

The maintained helpers in
`Android/source/com/chimeragaming/pixelnavigator/games/metroidzero/` read Zero
Mission's own memory structures. Samus data is at IWRAM 0x13d4, graphics
pointers at 0x1588, the 24 sprite slots at 0x1ac and the 16 projectile slots
at 0xa2c with a 28-byte stride. Original OAM programs, flips and animation
graphics provide body, cannon, enemies, shots and effects. Health comes from
the native sprite slots; original definitions distinguish enemies from
pickups. Temporary drops disappear with their active slots. Tank indicators
use native clip data and collected foreground blocks update their original map
cells.

Room artwork uses authored ROM palettes and retains its colors during live
lighting effects. The view starts with a 512 by 384 native-pixel reference
around Samus. Room transitions retain this reference and selected zoom. Double
tapping explicitly fits the current whole room. Dragging remains stable during
stationary animations. The latest map remains visible while paused.

`Scripts/Test-Zero-Mission-Device.ps1` replays 20 captured shooting states,
coherent Samus graphics, eight shot directions, 12 enemies including offscreen
actors, a later defeated-enemy capture, copied native damage/despawn, pickup
classification and 20 tank codes. It verifies block changes, palette
independence, pause/transition rejection and both 1240 by 1080 and 1920 by
1080 layouts. Initial tall and wide rooms retain equal sprite scale; explicit
whole-room fit remains available. `-InstalledOnly` checks the installed
classes and `-Live` performs read-only emulator measurements. Thirty live
reads took 33 ms median and 61 ms maximum, excluding composition, the 8 ms
worker delay and display presentation. The worker is single threaded, uses
background priority and skips hidden windows.

The Zero Mission extractor now restores the sixteen separately loaded animated
background graphics slots at VRAM 0x4000, their four copies near 0xff60 and
the collectible tank graphics at 0x4820. It uses each original program's
initial frame; the room map does not advance background animation phases. This
restores missing water, lava and acid artwork without using live fading
palettes. All 315 rooms and their tileset atlases were re-extracted.
`Scripts/Test-Zero-Mission-Liquid.py` verifies 7,320 phase-independent liquid
pixels across 200 tiles in captured Brinstar room 9 against native VRAM and
palette data. The complete installed replay covers that room at both Thor
sizes as well as the existing sprite, HP, pickup, block, pause and zoom
checks.
