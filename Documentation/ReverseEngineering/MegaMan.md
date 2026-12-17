# Mega Man Battle Network native tracking

These notes record earlier implementation and captured-state tests. They cover
the cases listed below, rather than a complete playthrough. Paths under
`build/` refer to local fixtures and reports that are not included in the
repository. Later corrections are identified in the relevant section.

For original enemy, Navi, chip and battle-setup records in BN2-6, see the
[battle-data guide](DataLocations/MegaManBattleData.md).

## Contents

- [01] [Mega Man Battle Network 1 map and sprite repair](#01-mega-man-battle-network-1-map-and-sprite-repair)
- [02] [Mega Man world sprites and following](#02-mega-man-world-sprites-and-following)
- [03] [Complete Mega Man Battle Network 1 overworld map coverage](#03-complete-mega-man-battle-network-1-overworld-map-coverage)
- [04] [NPCs and pickups](#04-npcs-and-pickups)
- [05] [Mega Man background priority and PET HUD correction](#05-mega-man-background-priority-and-pet-hud-correction)

## [01] Mega Man Battle Network 1 map and sprite repair

`Scripts/Extract-MegaMan-BN1-Maps.py` takes the USA Rev 0 ROM and the existing
map ZIP. It uses the native archive tables at 0x12bf4 and 0x12c0c,
decompresses all three graphics archives into their VRAM destinations, and
reads BG3 tiles from character block 1. Offline maps retain all three original
layers; online maps omit BG1's decorative scrolling backdrop. All 47 existing
catalog maps retain their names and dimensions. Definitions were checked
against the original disassembly at https://github.com/Silenthal/bn1. ROM
bytes are not packaged.

`MegaManBn1Sprites.java` reads the player animation frame, subframe object
list, draw/exclusion flags and flip attributes. It matches every expected
visible piece against the complete hardware OAM list instead of interpreting
the software list index as a hardware index. A partial frame is rejected. The
same snapshot supplies live NPC pieces without removing nearby parts.
Immutable ROM pages have a bounded cache; mutable OBJ graphics and palettes
are freshly read. World anchors use the native camera at 0x02004950 and the
player's screen position, preserving integer rounding and the two-pixel sprite
baseline. The existing reader entry points call this helper. The tracker
retains its gestures and shared HUD, uses one worker at background priority,
waits 8 ms after each poll and skips hidden views.

`Scripts/tests/device/NativeGbaCapture.java` captures read-only native state
and display registers. `Scripts/Test-MegaMan-BN1-Map.py` compares 36,108
phase-independent path pixels with the captured GPU viewport and confirms a
black backdrop. `Scripts/Test-MegaMan-BN1-Device.ps1` replays the staged
`/data/local/tmp/megaman-start` and `megaman-native` captures plus a matching
local ROM and repaired Internet 1 map. It verifies all 370 native player
pixels in six snapshots, complete ownership with four interleaved NPC pieces,
unused-OAM rejection and both 1240 by 1080 and 1920 by 1080 renders.
`-Movement` reads the staged 80-snapshot `megaman-movement` capture; the
current capture remained in standing pose 2. `-Live` checks 30 installed
native sprite/state reads: 49 ms median, 90 ms maximum, excluding the header
request, worker delay and presentation. Both render sizes and the actual
bottom-screen companion were inspected. All 47 rebuilt map entries match the
signed APK bytes.

## [02] Mega Man world sprites and following

`MegaManBn1TrackingView.java` keeps a fixed reference size after pinching so
differently sized maps retain the same uniform pixel scale. Movement and map
changes recenter the player. Dragging remains stable during stationary
animation; movement resumes following. Double tapping fits the current whole
map. The view retains the shared HUD and waiting controls and uses one
background worker, suspending reads when hidden.

`MegaManBn1Sprites.readScene` decodes all active native NPC and effect slots
using the original frame/subframe graphics, palettes, flips and exclusion
flags. NPC positions begin at +36; effect positions begin at +40. Native
per-piece flips use bits 64 and 128. Loaded world actors are reconstructed
beyond the hardware sprite viewport. Mystery Data uses native sprite ID 227
and its pulse clears when its entity is removed. RAM sprite pages are freshly
batched for each scene, with missing pages read immediately; unused pages
leave the next batch. ROM pages and immutable decoded bitmaps have bounded
caches.

The installed device replay checks six NPCs, three items, copied
collection/gate removal, changed RAM palettes, preservation of already
published bitmaps and the visible NPC's exact GPU pixels. Following, manual
pan and fixed scale across movement/map dimensions pass at both 1240 by 1080
and 1920 by 1080. The native player regression remains green. Thirty installed
complete world scenes passed at 48 ms median and 276 ms maximum, including
initial archive reads but excluding the header request, worker delay and
presentation. The actual bottom-screen companion was inspected.

## [03] Complete Mega Man Battle Network 1 overworld map coverage

The earlier package contained 47 maps and omitted valid map IDs such as ACDC
Yai PC, 0x0288. `Scripts/megaman-bn1-maps.json` now records every valid
offline and online background archive, with names checked against the original
`assets/data/maps/bg_data.inc` reference. `Extract-MegaMan-BN1-Maps.py`
extracts all 119 valid walkable map IDs and verifies their exact archive
pointers against the local USA Rev 0 ROM. Existing names and dimensions are
preserved. Native tables contain 126 slots, of which seven are empty. The
output includes 54 offline maps and 65 online maps, adding 72 maps. All
entries are included in the maintained bundle allowlist. Original repeating
online backdrops remain omitted.

`Test-MegaMan-BN1-Coverage.py` independently walks the native area-pointer
tables to their next table boundary. It checks the exact catalog ID set, map
dimensions, nonempty artwork, complete bundle allowlist and, with `--apk`,
every packaged map and catalog byte against the signed APK. The native GPU
comparison for the reported Yai PC room checks 61,443 stable pixels. Device
replay decodes every installed map and renders Yai PC with its captured world
sprites and player following at both Thor sizes. Map coverage is audited
across the whole native map list; physical playtesting of every room and
sprite type is still incomplete.

The scene also batches the 32 native overworld attack objects at 0x02008410,
alongside the 16 NPC and 32 effect slots. This covers Power Plant batteries
and dungeon hazards stored outside the NPC pool. Effect routine 56 identifies
the WWW pass; attack routine 64 identifies batteries. An occupied battery has
the native draw flag set; an empty battery slot remains allocated but is
hidden. All three Mystery Data palettes share NPC sprite ID 227. Item
indicators follow those native object states.

The device replay test decompresses original sprite archives from the local
ROM into copied replay RAM. It checks representative visible frames from 53
named NPC archives, distinct blue/green/purple Mystery Data palettes, the WWW
pass and Power Plant batteries. It verifies item classification and clearing
after native removal or empty-slot state. These archive checks supplement the
captured NPC GPU pixel comparison; they do not simulate every story state or
replace physical playtesting. No replay state is written into the running
game.

## [04] NPCs and pickups

`Audit-MegaMan-BN1-Objects.py <rom> <bn1-reference> <inventory.json>` reads
the local original disassembly's 210 map source files, all 335 native NPC
lists and their actual ROM programs. It checks 876 programs and 8,829
commands, explores both sides of story/item flag branches, and validates all
204 Mystery Data creation/collection templates against unique ROM instances.
It emits private inventory, sprite and visual-state fixtures beside the output
file. Every NPC sprite reference, all 79 map-object table entries, named world
graphics and the shared world-object sprite range are covered, totaling 141
archives, 2,919 animation steps and 23,352 pixel cases. The native archive
header's byte 3 is the animation count; compressed graphics contain an
additional leading header. Expected pixels are independently composed from
original tile and palette bytes.

`Test-MegaMan-BN1-Device.ps1 -Full` checks those cases against the installed
APK, then checks 1,828 visual states across every NPC program and all 88
native object slots. This includes 217 visible pickup states, 459
hidden/destroyed states and 264 per-slot hide/removal transitions. The native
actor pool at 0x020066b0 has eight 192-byte slots, sprite state at +144 and
positions at +40; NPC positions remain at +36. PET sprite 224 and breakfast
sprite 232 are pickups alongside Mystery Data sprite 227, effect routine 56's
WWW pass and attack routine 64's battery. Visible entities must have
allocated/draw flags set and suppression clear. Bitmap cache keys include the
effective first-piece/shadow exclusion mask.

The visual-state audit explores both branches without enforcing correlations
among story flags; positions are authored starting coordinates. It validates
rendering across all discovered native definitions, not every
gameplay/dialogue path or a physical playthrough. Replay fixtures are not
written into the running game.

## [05] Mega Man background priority and PET HUD correction

Native map BG priorities are BG1=3, BG2=2 and BG3=1. The extractor now draws
BG1, BG2, then BG3; online maps still omit decorative BG1. All 119 entries
were rebuilt. Lan-room background task 0x0802a1ec restores 896 original bytes
at VRAM 0x20 for the empty window, and task 0x0802a204 restores the initial
160-byte computer strip at 0x2860. `direct_tasks` in the maintained map
manifest identifies these actual native programs. The extractor validates task
type, destination, length and source before applying each initial frame,
without live palette changes.

The GPU comparison now uses captured BG priority registers and removes the old
image-color availability filter. Explicit `--ignore-tiles` byte ranges and
`--ignore-banks` identify actual animated graphics/palettes. The old
incorrectly layered Lan room fails this stronger check. The corrected room
passes 75,744 stable pixels with `--ignore-tiles 0x2860:0x2900 --ignore-banks
''`; the fixed empty-window pixels are included. Internet 1 passes 33,333
stable pixels and Yai PC passes 61,443.

After PET collection, new HUD sprites widen the complete hardware OBJ tile
range to 29,792 bytes. `RetroArchMemoryClient` rejects individual requests
above 0x4000 bytes. `MegaManBn1Sprites.capture` now splits this range into
valid chunks in one batch, checks every returned chunk and retains the
complete sprite data. `Test-MegaMan-BN1-Device.ps1 -Reported` replays six real
post-PET snapshots using a client that enforces the actual limit. Player
pixels match native GPU output and the collected indicator clears. It renders
Lan's room at both Thor sizes. The corrected helper passed 30 live scene reads
at 14 ms median and 45 ms maximum before the final installation. Full
sprite/state, map coverage and ordinary following/player regressions remain
green. A final live physical pickup was not observed with that installed
build.
