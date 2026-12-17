# Castlevania native tracking

These notes record earlier implementation and captured-state tests. They cover
the cases listed below, rather than a complete playthrough. Paths under
`build/` refer to local fixtures and reports that are not included in the
repository. Later corrections are identified in the relevant section.

## Contents

- [01] [Circle of the Moon tracking](#01-circle-of-the-moon-tracking)
- [02] [Aria of Sorrow and Harmony of Dissonance](#02-aria-of-sorrow-and-harmony-of-dissonance)
- [03] [Harmony gates and drawbridge states](#03-harmony-gates-and-drawbridge-states)
- [04] [Castlevania sprite library and Aria enemies](#04-castlevania-sprite-library-and-aria-enemies)
- [05] [Castlevania navigation, player markers and zoom](#05-castlevania-navigation-player-markers-and-zoom)
- [06] [Circle of the Moon castle entities](#06-circle-of-the-moon-castle-entities)

## [01] Circle of the Moon tracking

`Android/source/com/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates.java`
reads the USA game's native room-grid table and Nathan's 16.16 world
coordinates. Castle-sheet coordinates are `roomGrid * 64 + worldPosition / 4`,
with the sheet crop offset `(-188, -60)`. It covers all 257 room records,
including the 25 Battle Arena records. Background-image guesses and OAM sprite
selection are no longer used by the tracker.

Each poll batches the ROM header, gameplay state, room ID, player position,
and layer dimensions. Immutable room origins load once per memory connection.
Polls run on the existing worker, 50 ms after completion, without overlapping
requests. Menus, invalid positions, and disconnected readers clear the marker.
The shared waiting screen supplies its text and buttons when the HUD is
embedded.

Run `./Scripts/Test-Cotm.ps1` with the local Thor fixtures in
`build/issues/research`, or pass `-FixtureRoot` and `-CastleImage`. The replay
checks captured coordinates, movement scaling, camera wrap, loading recovery,
wrong ROMs, identical corridors, and all native room origins. ROMs and memory
fixtures stay in local research storage.

## [02] Aria of Sorrow and Harmony of Dissonance

The original USA revision 0 ROMs (A2CE and ACHE) now have native room trackers
under `Android/source/com/chimeragaming/pixelnavigator/games/castlevaniadsv`.
The game registry, ROM download catalog and companion dispatch include both
games, with original cover art. Shared ROM selection and launch/display
chooser handlers are preserved.

`Scripts/Extract-Castlevania.rb` uses the MIT-licensed DSVEdit reader to
extract original foreground layers, ROM item names and icons, placed items,
candle drops and enemy metadata. It follows alternate room pointers and both
Harmony castles. The packages contain 356 Aria room images and 485 Harmony
room images with no extraction failures. Run `Scripts/Package-Castlevania.py`
after extraction to rebuild the two single-part map ZIPs and bundled manifest.
ROMs, private research fixtures and source are excluded from the APK and
public map packages.

Coordinate reads validate the ROM header, native gameplay state and active
room descriptor. Aria uses room pointer 02000088, not the pending pointer at
020003CC. Screen coordinates plus the native camera give room coordinates.
Pickup flags hide collected fixed items. A second batch reads active entity
slots and checks native update functions against ROM enemy metadata. Invisible
spawn timers are excluded from live enemies. Items and enemy overlays can be
toggled; enemy reference spawns are a separate mode.

The entire room fits by default without stretching on both Thor displays.
Pinch and drag remain available; double tapping resets the whole-room view.
Harmony candles use their original room IDs and the ROM height offset so
off-screen markers remain at wall height. Loose drops remain live actors. The
Entrance statue/ramp uses the native BG2 affine matrix at 03002B38 and
original sprite frames. Its draw pointer and native state distinguish the
intact object, rotation and restored fallen state.

`Scripts/Test-Dsv.ps1` verifies captured coordinates, camera scrolling, active
room changes, ROM revisions, partial reads, disconnects, pickup flags, live
actor removal, candle identity and platform sprite/affine states. The
installed 0.4.0 APK was checked on both Thor layouts with a live Harmony
session. Twenty read-only probes succeeded; combined coordinate/entity reads
measured 35 ms median and 51 ms maximum. Polls wait 50 ms after completion and
do not overlap. These numbers exclude UI presentation time. The full extracted
room set and Aria live markers have not all been exercised in gameplay.

## [03] Harmony gates and drawbridge states

The same native affine reader now includes object 27 (Entrance drawbridge) as
well as object 1E (statue/ramp). All three drawbridge room descriptors and
both ramp descriptors contain their original rotating layer. Unloaded objects
use the native pivots and saved event flags; an active controller overrides
that fallback with the live affine matrix, including intermediate rotation.

Original sprite frames and room placements were extracted for object 0A (tall
gate), 0D (stone gate) and 14 (iron gate). The five placements in this ROM use
their native event flags. Active gates use the real sprite frame and movement
value. Stone/iron gates clip within their native 48-pixel opening; opened iron
gates disappear, and tall gates rise 96 pixels. Off-screen stale actor
positions do not override ROM placement and saved opening state. Torch
anchoring is unchanged.

Replay tests compare the closed drawbridge fallback against its captured
native affine matrix and verify lowered/raised pivots, partial gate movement,
open/closed flags and unloaded gate state. The signed APK was installed as an
update with the emulator left on its current display. The live bottom-screen
map showed the raised drawbridge at the correct location. Original-asset
renders were inspected at both tracker aspect ratios for raised/lowered states
without moving the emulator or companion. A read-only probe completed 20 of 20
samples with 9 ms median and 11 ms maximum for combined coordinate/entity
reads in the idle Entrance room. The other gate placements have not all been
visited physically in gameplay.

Aria of Sorrow follow-up: candle anchors now use the native placement ID at
entity +0x37, confirmed in LoadRoomEntity at 0800F29C and a live Castle
Corridor capture. Deleted actors (+0x59 bit 8) disappear before slot clearing.
Coordinate reads also check the gameplay/menu state at 02000064 so room
transitions, pause and Hammer's shop do not report stale live positions.
Replay tests cover these states and the native candle capture. Harmony's
bridge position was preserved in Thor state slot 99 and copied with SRAM to
build/imports/thor-before-aria before switching games.

## [04] Castlevania sprite library and Aria enemies

Original assets are stored in each game's
`Assets/app-assets/games/<game>/sprites` folder. Aria contains 113
representative enemy sprites, extracted directly from the USA revision 0 ROM.
Harmony contains 230 representative sprites, including alternate-castle
variants; 20 invisible controller records have no sprite.
`Scripts/Extract-Castlevania.rb` maintains these files and their indexes. Map
packages also include the enemy sprites so downloaded tracker data stays
self-contained. Circle of the Moon preserves 114 original PNG/GIF sheets and a
source/hash index, imported by `Scripts/Import-Cotm-Sprites.py` from
https://www.castlevaniacrypt.com/cotm-sprites/. Nathan's existing marker is
preserved. Circle now also has 141 original representative enemy frames: 131
decoded from native ROM palettes, tiles and frame pieces, and 10 boss frames
cropped from the preserved original sheets. `Scripts/Extract-Cotm-Sprites.py`
maintains these frames and their native offsets. `Scripts/Extract-Cotm.py`
packages them with the castle catalog.

Aria and Harmony use original representative sprites for live enemies. Aria
also shows faint original room placements for enemies not currently loaded by
the game. A solid marker follows the live actor. Observed defeats suppress
unloaded placement markers until the room changes, while native boss defeat
flags persist. Conditional boss spawns respect event/death flags. Live bosses
permit the game's hidden-controller bit; Creaking Skull is one controller with
HP rather than 12 independent body parts. Its marker uses the original
skull-head frame. Enemy HP at actor +0x34 supplies the Aria name, current HP
and health bar, prioritizing bosses and otherwise the nearest loaded enemy.
Aria has no native enemy level field. Soul drops use the correct native index.
The boss recovery orb update at 080D61F4 supplies its live position and a
labeled item marker, including removal when collected.

Both DSV trackers now poll 16 ms after completion, without overlapping
requests. On Thor, 20 of 20 read-only Aria samples completed with 34 ms median
and 58 ms maximum for combined coordinate/entity reads. These measurements
exclude rendering and the polling delay. Captured Creaking Skull state was
rendered using installed app code at both tracker dimensions, confirming its
sprite, name and 240/240 HP without restoring old game state. Replay checks
also cover damage, death, deletion, soul indices and boss recovery-orb actors.
The current Aria bottom-screen session showed Buer and Skull Archer sprites,
unloaded spawn references and live HP. All 356/485 room records and individual
enemy types have not been physically visited.

## [05] Castlevania navigation, player markers and zoom

All three Castlevania HUDs use Hub, Map and Settings. Hub invokes the existing
library-return action. The old bottom Hub row is hidden, its artwork is
covered, and content extends to the bottom margin. Status fields use measured
widths so long game and room names do not overlap. Aria's nearest live enemy
or active boss name and HP appear to the right of the Enemies counter, without
reserving map height below.

Original Soma, Julius, Juste, Simon and Maxim representative frames are
maintained with `Scripts/Extract-Castlevania-Players.rb`; Nathan's existing
original marker artwork is retained. Aria reads the active character at
02013266, independently of the difficulty/mode byte at 020000A1. Soma is
character 0 and Julius is character 1. Harmony reads the full native character
word at 020184F8: 0 Juste, 1 Simon, 2 Maxim. Both coordinate readers include
character selection in the same eight-request batch. Aria and Harmony player
and actor facing use the native sprite bits 40 and 80 at entity offsets 58 and
60 respectively. Circle of the Moon reads Nathan's native horizontal facing
from the IWRAM sprite record at wrapper +0x38, graphics +2; movement inference
remains a fallback when graphics are unavailable. These are representative
sprites, not full native animation playback.

Sprites retain their game proportions while zooming. Circle of the Moon's
castle sheet uses quarter-resolution coordinates, so Nathan's original
dimensions use one quarter of the sheet zoom. Player markers have an expanding
red locator pulse driven by UI animation frames independently of memory
polling. Dragging suspends player following at any zoom. Stationary coordinate
updates and locator-pulse redraws preserve the browsed position. Pinching
while browsing preserves the gesture's map focus. Player movement or a room
transition resumes following at the current zoom; Aria/Harmony preserve the
zoomed scale across room changes. Double tapping returns to the whole-room
fit.

Captured-state rendering with the installed app code checked all three HUDs at
1240 x 1080 and 1920 x 1080 without moving the running emulator. Hub
callbacks, hidden footer controls, expanded content bounds, sprite rendering
and zoom were exercised. Aria/Harmony replay checks cover native player and
actor facing; Circle of the Moon replay checks cover movement direction and
retained facing while stopped. Twenty live Aria combined coordinate/entity
reads completed successfully, with 34 ms median and 60 ms maximum; these
timings exclude UI presentation and the 16 ms polling delay. All individual
sprite types and gameplay animation states have not been visited on hardware.

The Harmony and Circle follow-up audit checked ZIP CRCs and bundled entries,
all 485 Harmony room-image dimensions, enemy-art references, 233 Harmony
sprite PNGs and 115 Circle PNG/GIF files. Replay checks pass for native
coordinates, transitions, menus and disconnects. Harmony's alternate-character
selection was corrected and tested for all three valid characters, invalid
values and incomplete reads. Captured-state renders using the updated
installed APK checked original player pixels, Hub callbacks and map bounds on
both Thor layouts. Direct pixel checks cover original sprite dimensions at two
zoom levels and native horizontal/vertical flips; the locator pulse changes
without polling memory. Circle stays centered on Nathan after movement on both
axes even with stale pan offsets. Harmony still has no live enemy HP panel.
Circle has the castle-wide overlay described below, including native
stationary facing.

## [06] Circle of the Moon castle entities

Circle combines 1,931 original enemy, candle and item placements across all
257 native room records with the current loaded actors. Placements come from
the USA ROM descriptor table at 080D9A40; spawn controllers are resolved to
their native enemy identities. The current object pools run from 02004460 to
their native end pointers at 02025B74 and 02025B78, in 0xBC-byte wrappers.
Wrapper +0x3C points to the gameplay record, which supplies world coordinates
at +8/+0x0C, signed current HP at +0x18 and native enemy ID at +0x1C. The
separate boss allocation pool is included. Actor sprite facing is read at
IWRAM graphics record +2 using masks 0x10 and 0x20.

The nearest loaded living enemy supplies its native name, HP and health bar
beside the counters. Distant enemies and bosses remain visible as faint spawn
references, without fabricated current HP. Live actors replace matching
placement references. Boss body records replace the boss controller reference
in the current room. Native saved event flags remove collected upgrades and
defeated bosses. Runtime placement mask 0x04 consumes a room reference, while
camera unload mask 0x02 retains the distant marker. Enemy deaths observed at
HP zero also suppress their reference until the room changes.

Stationary candles, relics, cards and max upgrades use original placement
data. Loose hearts, subweapons and other drops use their current runtime
position; native type 0x1E3 is the boss recovery orb. Type 0x1E9 is a dialogue
controller and is excluded. Items use yellow markers, bosses have a ring when
zoomed out, and original enemy sprites appear at readable zoom levels. Item
and enemy counters toggle overlays; the enemy counter cycles castle-wide,
loaded actors and hidden. Zoom follows Nathan on both axes, with native sprite
proportions and the expanding player pulse. Double tapping restores the full
castle view.

`Scripts/Test-Cotm.ps1` replays captured Thor RAM for eight enemies, one max
upgrade and one candle, including an Axe Armor at 23/55 HP. It checks
allocation pointers, pickup and orb recognition, consumed references versus
camera unload, native facing, boss HP records and disconnects.
`Scripts/Test-Cotm-Device.ps1` runs captured-state rendering through the
installed app code on both Thor layouts without changing the emulator game. It
checks collection and boss flags, live/spawn deduplication, nearest HP,
original player and enemy pixels, native flips, Hub navigation and centered
follow. A Cerberus fixture checks 412/600 HP; it does not constitute a live
boss battle test.

The free-pan follow-up is applied to all three Castlevania trackers. The
camera no longer resets a manually browsed view on every Circle redraw or
blocks zoomed scroll gestures. Native player-coordinate changes resume
following; changes only to HP, entities, camera scroll or animation do not.
`Scripts/tests/device/CastlevaniaPanProbe.java` sends real Android drag and
two-finger pinch events through the installed app's views at both Thor
layouts. All six game/layout combinations passed zoomed panning, twenty
stationary position-update and pulse redraws, pinch focus retention,
movement-triggered following and retained zoom. The APK was rebuilt and
installed with the same signing key; the emulator continued running on its
existing display.

The Castlevania frame now extends with the content instead of stopping at the
old footer. The original panel artwork is stretched using nine slices to
preserve its corners and border. Content has safe side/bottom insets and clips
to a rounded panel outline. On the wide layout, Hub, Map and Settings divide
the full sidebar height evenly with consistent gaps; their hit areas use the
same bounds as their artwork and labels. The compact layout retains its
horizontal navigation row.

`Scripts/tests/device/HudBoundsProbe.java` runs against the installed APK
through `Scripts/Test-Cotm-Device.ps1`. All three games pass at 1240 x 1080
and 1920 x 1080: oversized child drawing stays inside the panel, the original
side/bottom border remains visible, wide sidebar buttons have equal
heights/gaps, touch bounds match layout, and Hub/Map/Settings actions work.
Captured-state renders were visually checked on both layouts, and camera
gesture/sprite regression checks passed.
