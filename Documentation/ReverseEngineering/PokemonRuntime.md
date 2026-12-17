# Pokemon runtime and latency

These notes record earlier implementation and captured-state tests. They cover
the cases listed below, rather than a complete playthrough. Paths under
`build/` refer to local fixtures and reports that are not included in the
repository. Later corrections are identified in the relevant section.

## Contents

- [01] [ROM language and version selection](#01-rom-language-and-version-selection)
- [02] [Shiny starter defaults and Unbound object visibility](#02-shiny-starter-defaults-and-unbound-object-visibility)
- [03] [Unbound badge artwork and menu regressions](#03-unbound-badge-artwork-and-menu-regressions)
- [04] [Unbound party text and map layers](#04-unbound-party-text-and-map-layers)
- [05] [Unbound responsiveness and battle animations](#05-unbound-responsiveness-and-battle-animations)
- [06] [Unbound emulator stutter correction](#06-unbound-emulator-stutter-correction)

## [01] ROM language and version selection

The version-selection implementation keeps the existing Download button. Games
listed with multiple entries in `Assets/app-assets/rom_versions.json` show the
available versions before downloading. Unbound offers English and French. The
supplied French MEGA link was checked through its encrypted file metadata:
`Pokemon Unbound (v2.1.1.1) (French).gba`, 33,554,432 bytes. The app saves it
as `Pokemon Unbound (French).gba` so it coexists with the existing English
filename.

`Android/source/com/chimeragaming/pixelnavigator/ui/RomVersions.java` binds
each transfer to a copied profile with the original game ID and tracker
configuration. The downloader and import target use that transfer's URL and
filename. Successful downloads retain a path and hash for each version.
Existing English selections migrate before a French download replaces the
current selection. The active ROM path takes precedence over folder matching,
including explicitly selected files with custom names.

Library launches and the companion Launch Game action offer a version chooser
when both catalog files are installed. The last selected file is highlighted.
A single installed version continues without a chooser; missing or deleted
files are omitted. Folder discovery runs off the UI thread. The existing
launch display chooser, emulator configuration and game tracker identity are
preserved. To add future versions, add entries with distinct IDs, labels, URLs
and filenames to the JSON catalog.

`Scripts/Test-RomVersions-Device.ps1` loads the local APK into a temporary
Thor shell process without installing it or modifying real app preferences.
Isolated test files and in-memory preferences verify independent equal-profile
transfers, distinct filenames, URLs, tracker identity, English migration,
retained English/French paths, launch path precedence, hash switching,
deleted-file handling and single-version fallback. Download and launch dialogs
are rendered and visually inspected at 1240 x 1080 and 1920 x 1080, including
text, radio selection and Cancel. Captures are under
`build/tests/rom-versions/`. The build passed signing, alignment and version
checks. The French ROM was subsequently downloaded for comparison, and
read-only capture confirmed its party layout and working shiny starter
enforcement. End-to-end French downloading through the app has not been
exercised.

## [02] Shiny starter defaults and Unbound object visibility

Shiny starter now defaults to enabled for supported games without a saved
preference. Explicit per-game and legacy global values, including false,
retain precedence. `Scripts/Test-Unbound-Shiny-Device.ps1` checks all 25
supported game defaults and replays a captured French Beldum through an
isolated memory server. Shiny personality changes preserve the personality low
byte, nature and evolution roll, maximize IVs, and keep unrelated fields
unchanged. Disabled, completed, party-count, species and level guards pass. A
read-only live capture after enabling the existing setting confirmed French
Beldum shiny XOR 0 and maximum IVs.

Unbound's object reader no longer suppresses every authored NPC. Original NPC
artwork supplies the distant fallback when no live sprite is available.
Existing story flags continue to hide removed characters. Active objects with
explicit native invisibility are suppressed separately from distance culling,
and removed from the live sprite cache. Unmatched large OAM graphics are
rebuilt for each read rather than retained as permanent map props; this clears
the VS battle graphic when its native sprite disappears. No extra memory
requests or polling delays were added.

`Scripts/Test-Unbound-Objects-Device.ps1` runs isolated UDP replays with no
live writes. It verifies distant fallback, native hiding and removal from the
cached live NPC list, other-map isolation, distance-culling separation, and
disappearance of a large unmatched battle graphic on the next read. Original
NPC artwork renders at both 1240 x 1080 and 1920 x 1080; captures were
visually inspected. `-Live` uses read-only access to the running French game.
All 30 overworld samples succeeded, with 82 ms median, 98 ms p95 and 102 ms
maximum, including state, player-frame and live-object reads with up to seven
sprites. These timings exclude the existing polling interval and UI
presentation. The post-battle disappearance was verified by replay rather than
a new live fight.

## [03] Unbound badge artwork and menu regressions

The HUD badge strip now contains the eight full original 32 x 32 Trainer Card
sprites. `Scripts/Extract-Unbound-Badges.py` reads the native four compressed
sprite sheets and their palettes, preserving badge order and transparency.
English and French v2.1.1.1 produce identical pixels. The previous asset
incorrectly split old Trainer Card graphics into eight truncated cells. The
existing square HUD rendering and earned/dim behavior are preserved.

Authored distant-object fallback excludes protagonist graphic templates 0 and
1 and script-only movement 255. Native live objects retain their existing
rendering. This prevents the three inactive protagonist templates in map 4:1
from appearing as extra bedroom players while preserving distant NPC fallback
and native/story visibility.

Unbound requires a current hardware OAM opponent sprite before entering
battle. The existing 64 x 64 size and opponent-screen-position checks are
preserved. A confirmed battle stays open through animations that hide the
opponent or temporarily clear its data. A confirmed native overworld player
returns to the map on the next poll. Stale species data in a menu cannot enter
a new battle. This updates the earlier hardware-only exit check, which
switched to the map during moves.

## [04] Unbound party text and map layers

The Generation III party reader now retains the saved name from bytes 8
through 17. The Unbound HUD uses that name, preserving nicknames, accents and
gender symbols, with the species name as a fallback. `GbaPokemonText.java`
decodes the original Western game character set. The running ROM's first
species name identifies English or French, independently of the device
language or the last selected filename. This adds one 11-byte read to the
existing party refresh without adding a polling delay.

`Scripts/Extract-Unbound-Localization.py` extracts 1,045 native French species
names, 898 Dex categories/descriptions and 290 ability-name pairs from the
matching English/French ROM tables. The French Dex retains the original
species IDs, numbers, stats, types and artwork. Translated evolution records
retain an explicit native target species ID so duplicated form names cannot
change their targets. English entries retain their original data and lookup
behavior. Dex pages recreate their lookup catalog when reopened after a
language change. Some names and evolution methods remain English where native
text has not been translated or the UI uses existing method text.

`Scripts/Repair-Unbound-MapLayers.py` restores the four upper tiles of native
layer-type 3 metatiles. Tileset attribute pointers are at header +20; the
extra tile entries follow the normal eight tile entries. The shared root
Unbound ZIP now contains the repaired original maps and 129 sparse upper-layer
overlays. The APK bundles those overlays so previously downloaded maps receive
the same repair without another download. The computer and TV are background
tiles, not missing OAM sprites. English and French produce pixel-identical
overlays for all 129 maps.

`Scripts/Test-Unbound-Language-Device.ps1` uses isolated preferences and
copied party data. It verifies actual saved names, nicknames with
accents/punctuation, native French descriptions and abilities, search, number
lookup, English/French switching, identical stats/types/species IDs and every
evolution target across the 884-entry roster. The index, detail and repaired
room render at both Thor landscape sizes and were visually inspected.
Visibility refresh is invoked directly in the detached rendering harness.
`-Live` performs read-only checks against the emulator: French is recognized,
the current party name is Terhal, and 30 language reads cost 2 ms median, 3 ms
p95 and 4 ms maximum. Timings exclude the existing party refresh interval and
UI presentation.

`Scripts/Test-Unbound-MapLayers.py` verifies 599 computer/TV pixels against
independently captured native background VRAM and palettes, preserves all
pixels outside the sparse overlays across 129 maps, and checks the exact
overlay set in the APK. Both ROMs were also independently re-extracted and
compared against the shared package. The shiny-starter default/enforcement
replay and the NPC, stale VS/menu, badge and placeholder regressions pass. The
unreleased 0.4.0.1 build retains code 401 and the current signing key.

## [05] Unbound responsiveness and battle animations

`UnboundMemoryFrame.java` batches fresh save pointers, map/event state,
software sprites, hardware OAM, OBJ palettes/VRAM, party and flags at the
start of each Unbound poll. Missing ranges use the existing fresh memory reads
and are prefetched in subsequent polls. The bounded range plan now retains
only ranges used in the preceding poll; it no longer requests all 32 KB of OBJ
VRAM. The thread-local snapshot ends after that poll, is isolated to the same
memory client and invalidates ranges after writes. It does not retain game
bytes across polls or change other trackers. A changed save pointer is reread
and checked before its new save data is accepted.

Player and battle detection run on every poll. Party, badge and language
refresh runs every four polls. The single worker now uses
`UnboundPollLoop.java` to schedule at most one update per game/display frame,
capped at 60 Hz. Poll execution time counts toward that frame budget. Slow
polls do not queue catch-up work. The worker runs at background thread
priority and skips windows whose root is hidden. Switching companion tabs
keeps HUD tracking active. Native map/location coherence and hardware player
validation remain in place. UI invalidation publishes the latest state without
blocking the worker.

`Scripts/Test-Unbound-Timing-Device.ps1` runs the complete tracker against
copied native memory and original maps. Eight consecutive movement polls all
publish the current position. It verifies actual battle entry, twelve polls
with a hidden opponent during a move, four polls with temporarily empty
opponent data, immediate exit on confirmed overworld OAM, and captured Trainer
Card OAM with retained valid species data. Snapshot freshness, write
invalidation, client isolation and a missing batch OAM response with fresh
fallback pass. The full tracker renders at both Thor sizes. `-Live` measures
complete read-only polls with shiny writes disabled in isolated preferences.
Display vsync and emulator scheduling remain separate from these timings.

Read-only live measurements in the reported route historically took 319 ms
median, 374 ms p95 and 377 ms maximum for serial state/player/NPC reads. The
first batched route probe took 19 ms median, 32 ms p95 and 37 ms maximum. The
final complete tracker run completed 40/40 overworld updates at 8 ms median, 9
ms p95 and 43 ms maximum in the then-current running game. These runs have
different emulator timing conditions, so the final figures are not a
controlled end-to-end comparison. They exclude display presentation; the
complete tracker figures include its polling work and state publication.
Original NPC/menu/badge and shiny-default/enforcement replays also pass.
Signature, alignment, package version 0.4.0.1 and code 401 are verified.

## [06] Unbound emulator stutter correction

The initial low-latency update transferred all 32 KB of sprite graphics on
every poll and could poll faster than the game/display cadence. Two active
tracker workers were observed while only one window was visible.
PixelNavigator consumed 117.8 percent of one CPU core in a six-second
read-only sample, with 94,079 minor faults. Emulator presentation intervals in
the final SurfaceFlinger buffer had a 42.39 ms p95 and 254.36 ms maximum.

Sprite prefetch now requests only recently used pages and discards unused
ranges after each poll. A complete copied route poll requests 13,817 native
bytes rather than the old fixed payload of at least 44,921 bytes. All
requested state and graphics remain fresh. New graphics still use a fresh
fallback immediately. `UnboundSpriteBitmaps.java` keeps a bounded per-thread
cache of decoded artwork, reusing a bitmap only when dimensions and every
decoded pixel match. Changed graphics or palettes produce a new bitmap.
Eviction does not recycle bitmaps still held by the displayed scene.

`Scripts/Test-Unbound-Timing-Device.ps1` additionally checks hidden-window
suspension, visible-window resumption, display/game cadence, no catch-up
scheduling, background worker priority, reduced payload, fresh sprite pages
and removal of unused prefetch ranges. It checks exact bitmap reuse, changed
pixels and preservation of published bitmaps after eviction. Movement, battle
animation retention, immediate overworld exit, menu isolation,
missing-response fallback and both render sizes pass. Original
NPC/badge/placeholder/VS regression replays also pass; both full tracker
renders were visually inspected.
