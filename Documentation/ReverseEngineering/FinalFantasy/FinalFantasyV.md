# Final Fantasy V Advance native rendering

These notes record earlier implementation and captured-state tests. They cover
the cases listed below, rather than a complete playthrough. Paths under
`build/` refer to local fixtures and reports that are not included in the
repository. Later corrections are identified in the relevant section.

## Contents

- [01] [ROM and treasure table](#01-rom-and-treasure-table)
- [02] [Native atlas staging](#02-native-atlas-staging)
- [03] [Reader and rendering API](#03-reader-and-rendering-api)
- [04] [Validation](#04-validation)
- [05] [Production APK regression](#05-production-apk-regression)
- [06] [Rendering limits](#06-rendering-limits)

## [01] ROM and treasure table

The supplied USA revision 0 cartridge is BZ5E, 8,388,608 bytes:

- Original SHA256:
  `55c5f8222759b556c562fc6f72f54ac01128e077e3dde25035be1158ff704374`.
- Final working copy:
  `build/ff5-advance/roms/Final Fantasy V Advance (USA) - Ians Balance Hack v1.21 + Treasure Table Fix.gba`.
- Final SHA256:
  `9395195c3b4dc171b23e73647b09a9912c7bc29f582c08076a3cc95046004a63`.

Official Ian 1.21 accidentally duplicates four shared treasure entries and
shifts native indices to 341 without extending the original allocation. The
separate repaired copy restores the original 548 index words and 337 record
layout, then retains all seven authored reward changes at native IDs 58, 77,
98, 126, 134, 137 and 244. Every other Ian byte remains unchanged. Original
and official patched copies are preserved. See
`build/ff5-advance/roms/compatibility-treasure-fix.json` and
`Scripts/Prepare-Final-Fantasy-V-Rom.py`.

## [02] Native atlas staging

Frozen stage: `build/ff5-advance/atlas-research/stage`.

- 547 native maps: five 4096 x 4096 worlds and 542 local 1024 x 1024 maps.
- 337 native treasure records, with 341 map references because four references
  intentionally share flags.
- 2,386 authored NPC definitions; exact patched item and spell names.
- 995 files, 12,455,082 uncompressed bytes. The final pack manifest must be
  regenerated from the frozen stage.
- Local maps use 291 deduplicated native source/layout binaries, 44 used
  native background profiles and 21 map-specific operation overrides.
- Five lossless world images remain. The 938 provisional local WebPs were
  removed from staging and preserved privately in
  `atlas-research/provisional-images`.

`maps/catalog.json` references local source/layout data and world images.
Local images are rendered from actual native tile words, current mutable
layouts, current BG VRAM and palette. No replacement map artwork was invented.
FF6Tools was used as a research reference; see NOTICE.md for separate
third-party licensing concerns.

`native/actors/field-tables.bin` contains FF5A, little-endian schema 1 and
count 11, followed by offset/length/data records: 11DEE6/48, 129758/2188,
12A018/2188, 125800/1280, 128FD8/55, 12900F/4, 129013/64, 125D80/480,
125F60/32, 125F74/8, 129336/4. No native executable routines are included.

## [03] Reader and rendering API

Production sources are under
`Android/source/com/chimeragaming/pixelnavigator/games/finalfantasyv/`.

- `FinalFantasyVState.readNative()` returns immutable snapshots. Root pointer
  is at 02000FD4; Root+4360 points to SaveData. Mutable local layouts are
  Root+46/+1046/+2046. Native treasure bits are Save+6AC, indexed by original
  chest ID.
- Snapshot exposes `backgroundProfile`, `backgroundSources[4]`,
  `backgroundCameras[8]`, three current layouts, full local BG/OBJ VRAM,
  palette, OAM, IO and save data. The canonical local camera is the first
  enabled BG whose native source index is 0. Root+14..22 contains displayed BG
  camera pairs; raw Save scroll can lead display by one frame.
- `FinalFantasyVAtlas.map(state)` returns a cached immutable `MapImage.image`,
  four raw BG layers and treasure state. `actors(state)` merges authoritative
  visible OAM with proven fully offscreen native NPC parts.
  `actor(state, actor)` decodes actual native OBJ graphics.
- `FinalFantasyVCompositor` resolves the OAM winner first, then BG priority
  and five-bit GBA color math. Local full-map rendering uses the same tested
  effect helper. Movement with unchanged terrain phase does not rebuild
  backgrounds.
- Native map profile bytes are at ROM 11DC34; dispatch pointers at 129380 have
  129 entries. The SNES-style mapProperties colorMath field does not describe
  GBA routing. Default native blend records use 11DF0E[map] and three
  little-endian halfwords at 11E13E + index*6; current IO overrides defaults.

## [04] Validation

- Original ARM versus actual compiled Java background program: 97,472 vectors,
  zero mismatches. All 542 local maps, blank/priority combinations, all 256
  metatile IDs for 21 exceptions, range/list boundaries and palette-only blank
  tile words were included. See
  `priority-research/test-background-programs.py`,
  `VerifyBackgroundPrograms.java`, `native-bg-programs.bin` and
  `native-bg-vectors.bin`.
- Three native list helpers passed 3,600 independent CPU cases. See
  `state-research/native-tile-list-helper-proof.json`.
- Native displayed-camera placement passed 11,400/11,400 visible BG tile words
  across five captures. See
  `atlas-research/native-visible-tileword-proof.json`.
- Actual Android pixel rendering passed 192,000/192,000 pixels across
  pulse-010,020,040,060,070, including transparent sprites, the large dragon,
  alpha blending, half parallax and a moving camera. See
  `pixel-probe/device-final.log` and ten PNGs under `pixel-probe/output`.
  Initial render cost was 67 ms cold and 18-28 ms warm.
- Actual Thor cache checks: unchanged map mean 51.25 microseconds; subsequent
  cached animated frame 50.77 microseconds. OBJ palette/VRAM changes retained
  map identity. A real 40-tile BG animation change rebuilt in 28.36 ms. See
  `pixel-probe/native-cache-performance.json` and the private cache probe.
  Earlier cache process termination was a missing pulse-030 fixture, not a
  production cache or memory failure.
- Natural fixed-ROM chest 56 pickup in map 122 changed flag Save+6B3 from 0 to
  1 and actual layer-0 tile (52,32) from 2 to 18. No guessed open-chest tile
  rule is used. See `state-research/native-first-chest-proof.json`.

## [05] Production APK regression

Candidate SHA256
`e0c40db1994d2354944d8a361afd0b7a2019cd1f546cf87cf1362d17c4de7d19` passed
13,629 Android checks using production classes loaded from the candidate APK,
with only the test harness in the probe DEX. Six full native viewports passed
230,400/230,400 pixels, including the naturally reached map 122 chest. All six
rendered at both Thor canvas sizes. The production installer verified the
3,306,316-byte native ZIP SHA256
`875a7045f45bfaa303a391f41310a67c7df4ae38946988ce73545d4f87ed4fa7`; all 995
installed assets then matched their ZIP bytes with transport disabled.

Chest 56 retained its Phoenix Down label and native flag transition, changed
native metatile 2 to 18, and matched all 256 opened-cell pixels. Closed and
opened cells differed in 141 pixels. The previous full map image, four BG
planes, snapshot and chest object remained unchanged. See
`build/ff5-advance/production-probe/e0c40db1994d-4ce8ab6d/device.log` and its
19 output PNGs.

Use synchronized fixtures under `state-research/fixed-native-chest-replay` for
pixel assertions. The earlier `fixed-native-chest-path/before-chest.png` was a
stale Python video buffer after BFS state restoration without a new emulation
frame. Its actual RAM/VRAM/OAM/IO reconstructs the production image exactly,
while the stale PNG matches only 10,132/38,400 pixels. Both chest hardware
dumps also passed all 4,800 visible BG tile-word checks. The original
diagnostic fixtures remain preserved; no production or pack change was needed.
The replay fixtures were captured after actual no-input frame execution. See
`atlas-research/native-chest-raw-gpu-proof.json`,
`native-chest-tileword-proof.json`, and
`state-research/fixed-native-chest-replay/replay-proof.json`.

`build/ff5-advance/run-production-probe.ps1` verifies fresh candidate and
helper timestamps, ZIP hash/size agreement, and compiles only
`Scripts/tests/device/FinalFantasyVProbe.java`. Its device phase requires
`-Run`; optional live reader testing requires `-LiveReader` and a confirmed
FFV session. The recorded production probe used captured fixtures, not the
optional live reader.

## [06] Rendering limits

Map 363, Great Forest of Moore, has alternate native actor callback 08035CE5;
all other 546 valid maps use no-op 080365D5. Its visible actors/fire/effects
remain authoritative raw OAM. Fully offscreen NPC augmentation is
intentionally omitted there until that alternate routine is translated. The
staging script asserts this exact callback allowlist.

World terrain images use original static animation frames. World terrain
palette/tile animation and fully offscreen world actors are not reconstructed
dynamically; visible OBJ data remains live. All five raw world BG2 planes were
verified to contain only opaque nonzero palette indices.
