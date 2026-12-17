# Dragon Warrior I & II native tracker

## Contents

- [01] [Engine and coordinates](#01-engine-and-coordinates)
- [02] [Chest state and brightness](#02-chest-state-and-brightness)
- [03] [Map names and rendering tests](#03-map-names-and-rendering-tests)
- [04] [Maintained files](#04-maintained-files)

## [01] Engine and coordinates

The implementation targets Dragon Warrior I & II (USA) (SGB Enhanced) and
handles native cartridge identity, the I/II selection cursor and part changes.
Recorded extraction covers 175 local maps and four native world variants.

Player draw positions come from `FF92/FF95`, not movement targets at `CC38`.
NPC actual positions use record offsets `24/26`, also distinct from targets.
Native graphics types, palettes, direction, animation, hidden flags and party
members come from the engine. Selection artwork is 160 x 144 and retains that
aspect ratio with nearest-neighbor scaling.

## [02] Chest state and brightness

Live background objects use status bit `0x20`. Closed chest tile `0x22`
pulses; collected tile `0x23` does not. Other terrain and actors are not chest
markers. Chest dialogs report collection state rather than unverified reward
names.

Brightness comes from `C835/C83A`, using exact five-bit clamping through two
Canvas color-filter stages. This avoids rebuilding large map bitmaps during
fades. Batched memory reads stop at Gambatte descriptor boundaries. Battle
state suppresses field publication and retains the last field map.

The atlas can show adjacent room geometry that the game blanks with its
checkerboard tile. Do not count that known presentation difference as an
unexplained terrain decoder error.

## [03] Map names and rendering tests

Areas without a separate display name use their native map IDs. The atlas also
retains adjacent-room geometry that the game can blank; the terrain and live
overlay are separate drawing layers.

The captured-state tests cover player and NPC positions, chest changes,
brightness, part selection and memory-read boundaries. See the test files
below and the [testing guide](../../Development/Testing.md) for their inputs.

## [04] Maintained files

- Extractor: `Scripts/Extract-Dragon-Warrior-Maps.py`.
- Packaging: `Scripts/Prepare-Dragon-Warrior-Pack.py`.
- Runtime:
  `Android/source/com/chimeragaming/pixelnavigator/games/dragonwarrior/`.
- Tests: `Scripts/tests/dragonwarrior/` and
  `Scripts/tests/device/DragonWarriorProbe.java`.
