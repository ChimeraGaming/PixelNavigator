# Dawn of Souls rendering

This page follows FF1 terrain, doors and actor placement into the native
frame. The pixel comparisons require matching local ROMs and captures.

## Contents

- [00] [Terrain, doors and actor placement](#00-terrain-doors-and-actor-placement)
- [01] [Current weapon-shop player and foreground correction](#01-current-weapon-shop-player-and-foreground-correction)

## [00] Terrain, doors and actor placement

FF1 asset staging revision 2 is `build/ff1-atlas-stage-v2`. Its manifest
contains 2,139 files. Use `Scripts/Test-DawnOfSoulsAtlasPackage.py` with the
matching local ROM to check the package.

The original graphics and draw records provide these resources:

- All 200 field sprite records, 1,722 sprite/frame variants and four chest
  frames extract without unsupported OAM formats. All 893 native actor spawn
  IDs are covered. The eleven captured Cornelia NPC frames and player
  149/084a8730 resolve exactly.
- Native map record labels are pointers at +0x0C/+0x10/+0x14. Decode cp932 and
  normalize fullwidth Latin with NFKC. Prefer +0x10 where nonzero, otherwise
  +0x0C. These populate the staged map names.
- Native alternate terrain selects both the second TSA bank and tileset
  palette pointer +0x0C. Normal terrain uses palette +8. Twenty-six tilesets
  have different normal and alternate palettes. Revision 2 regenerated all 125
  alternate maps with the correct palette.
- The world terrain renderer applies a native 512-entry metatile remap. When
  event 11 is true, no remap is used (the raw layout). Otherwise event 3
  selects 0x216B70; without event 3 it selects 0x216770. Initial world changes
  twelve authored cells, while the middle variant changes six. Bridge cells
  are x144..146/y144..145 and canal cells x94..96/y156..157. The selectors are
  preserved as map0.variantFiles beforeBridge/bridgeBuilt/canalOpen. Event
  flags are VarMem+0x174, LSB first.
- There are 410 authored door placements over 41 door resource sets. Map
  record +24 points to four-byte records (tileX,tileY,frameIndex,zero); +28 is
  the count. Tileset +32 points to shape, graphics, palette-bank-index array,
  and palette-bank count. Door colors always come from the second terrain
  palette, exactly as native routine 0x067ED4 copies them. Door graphics do
  not receive the actor -3 pixel Y adjustment.
- Native closed-door rendering at 0x0594E0 skips the two currently
  animated/open door coordinates held at field+0x90C4 and +0x90C8.
  DawnOfSoulsDoors.java exposes authored closed-door drawings with those
  exceptions and the native mode mask. The returned x/y are world pixel
  anchors (tile*16+8); add Frame.x/y when drawing. Closed doors draw before
  NPCs/player.
- Player draw allocation rule is bit0 at player+0x88, verified at native
  0x058FD8. It does not require the NPC visibility bit1 or the NPC mode mask.
  Visible captured player flags are 0x9501. The movement-mode2/flagbit2 branch
  at 0x05907C changes the draw path rather than hiding the player.

Pixel verification:

Scripts/tests/dawnofsouls/Test-DawnOfSoulsPixels.py reconstructs terrain,
doors and native sprite frames from copied captures. On
build/ff1-offline-native-frame/00-none, all 38,400 original-resolution pixels
match at native RGB555 precision. This verifies terrain palettes, TSA, layer
order, door resources, actor frame orientation and draw anchors together. The
report and reconstructed image are
build/ff1-pixel-audit/native-frame.json/.png.

Moving capture caveat: build/ff1-offline-world-town2/01-right has queued scene
camera2223/scroll15 while uploaded BG2HOFS is14 and displayed terrain is at
camera2222. Native RAM has already advanced one frame beyond the uploaded
picture. The stationary castle NPC keeps correct world2328, while its queued
screen anchor105 differs from the uploaded OAM anchor106. Do not apply one
global camera delta to actor world coordinates: moving actors advance,
stationary actors do not. Canonical native world coordinates remain
geometry-correct. A per-frame OAM/video comparison needs matching uploaded
frame state. The remaining world pixel differences also include original
animated water, represented by an authored static animation frame in the
atlas. Town transition capture02-none includes an area-name banner in OAM at
screen y4..31; it is UI, not an atlas feature. The current audit does not
reconstruct that banner and must not report it as a terrain failure.

Repeatable commands (Python and matching local inputs):

```text

python Scripts/Test-DawnOfSoulsSprites.py ROM build/ff1-sprites --ewram build/ff1-base-atlas/ff1-cornelia-ewram64.bin
python Scripts/Test-DawnOfSoulsAtlasPackage.py ROM build/ff1-atlas-stage-v2
python Scripts/tests/dawnofsouls/Test-DawnOfSoulsPixels.py build/ff1-atlas-stage-v2 build/ff1-offline-native-frame/00-none --report build/ff1-pixel-audit/native-frame.json

```

## [01] Current weapon-shop player and foreground correction

The captured fixture is
`build/ff1-player-fix-20261030/backup/current-shop.state`; only disposable
offline copies were inspected. Its native map is 60, player world position
(200,136), direction 1. The visible player is sprite 149, frame 084A8710. That
frame already existed in the original catalog and final FF1 ZIP, with 174
opaque original pixels. The actor's first byte is the legitimate selected
sprite ID: native setup 0x066CAC stores it at 0x066CCA, and replacement setter
0x066D04 stores it at 0x066D0E. Adjacent 0x333333 padding does not invalidate
the byte.

The missing player was caused by applying NPC-only offsets to the separate
player structure. Player +0x64/+0x66 contain 0x2222 sentinels in this
checkpoint, placing its otherwise valid artwork 8,738 pixels away. The
player's published native screen anchor is at +0x34/+0x36. Relative to
viewport center (120,80), it supplies visual offsets (0,-3) in this capture.
The reader now uses those published player fields. NPC offsets remain valid:
native 0x0593A6 through 0x0593BC reads the NPC draw record's +0x30/+0x32,
equivalent to actor +0x64/+0x66, for the full 38-slot loop. They must not be
removed from NPC handling.

The current native pool has one vendor NPC, sprite 64/frame 0849A144, plus the
player. The armor display is authored terrain, not a second missing pooled
NPC. Every current frame resolves correctly. A complete reference audit still
passes all 200 sprite IDs, 1,722 frame variants and 893 authored actor spawns.
Report: `current/all-sprite-coverage.json` under the new checkpoint folder. No
existing terrain or sprite PNG was replaced.

With the player restored, only five vendor-foot pixels differed at native
screen X 117 through 121, Y 52. All five match the original BG2 counter
foreground, entry 5077, palette 5/index 1, RGB555 (2,4,4). BG2 priority is 1,
while player/vendor OAM priority is 2. The OAM priority comes from each
actor's published +0x3C low two bits. FF1 sprite actors at priorities 2 and 3
therefore draw behind BG2; priorities 0 and 1 draw in front. The captured
world player uses priority 1, so foreground work must preserve that front
relationship.

FF1 doors and chests are original OAM sprites, not opaque BG patches. At
native 0x0594C6 through 0x0594D6 their shared flags inherit `(player+0x3C)&3`,
with 0x10000 added. The closed-door loop at 0x0595F2 and chest loop at
0x05970A both call the common OAM compositor without replacing those priority
bits. Their transparency is preserved, and their foreground phase follows that
current player/object priority.

`Extract-DawnOfSoulsForeground.py` creates the original BG2 alpha mask from
TSA layer +0x40 and actual nonzero graphics indices, including native tile
flips and reserved blank tile 1023. Colors are retained directly from the
verified full composite image. Output `build/ff1-foreground-v1` contains 339
original foreground PNGs: 212 normal maps, 125 alternate TSA/palette maps and
two additional world story profiles. Metadata keys are `foregroundFile`,
optional `alternateForegroundFile`, and map 0 `variantForegroundFiles` with
beforeBridge/bridgeBuilt/canalOpen. Paths are relative to maps/. All retained
opaque pixels match their source composite; all transparent pixels are zero
RGBA.

Foreground catalog SHA256:
b1888b974a49b3d28bca07dcf981470f426fa35bc78bc3ed88faf366c8224286. Source ROM
SHA256: 05137e12553f973460858ef7cb1bb490bbf808ff1cea1258032c781969205ec2.
Source FF1 archive SHA256 before adding foregrounds:
f6e8be29493d17f7cf2b3a65bbe4a3ac9b68edf53ac13603d4114792ef881377. Full
339-image audit: `build/ff1-foreground-v1/audit.json`.

The corrected captured-state pixel audit uses the published player anchor and
native actor/OAM priorities. Weapon shop map 60 now matches 38,400 of 38,400
pixels, including the player and all five counter-covered vendor pixels. The
Cornelia map 58 regression also matches 38,400 of 38,400 pixels with all 12
actors and original door resources. Reports:
`build/ff1-player-fix-20261030/current/pixel-proof-foreground.json` and
`build/ff1-pixel-audit/cornelia-foreground.json`. Repeat either command with
`--foreground-assets build/ff1-foreground-v1` until the new foregrounds are
merged into the final staged package.
