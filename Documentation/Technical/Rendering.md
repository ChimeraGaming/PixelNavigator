# Rendering and coordinates

For a source walkthrough of the original geometry and camera paths, see
[Breath of Fire III and IV maps](../Development/BreathOfFireMaps.md).
[Pokemon maps](../Development/PokemonMaps.md) covers catalogs, live positions
and layers for the Pokemon implementations.

## Contents

- [01] [Implementation locations](#01-implementation-locations)
- [02] [Breath of Fire III](#02-breath-of-fire-iii)
- [03] [Jak terrain and world stitching](#03-jak-terrain-and-world-stitching)
- [04] [Zoom, FOV and displays](#04-zoom-fov-and-displays)
- [05] [Rendering tests](#05-rendering-tests)

## [01] Implementation locations

Rendering is game-specific. Maintained code is under
`Android/source/com/chimeragaming/pixelnavigator/games/`; recovered
implementations also live in the corresponding `Android/smali_classes*/`
package paths. Do not force games with different collision, coordinate or
binary formats into a single decoder. `GameAssetOpener` resolves bundled
assets and installed game packs.

## [02] Breath of Fire III

The `breathoffireiii` package separates map loading (`Bof3MapPack`), grid and
actor projection (`Bof3NativeMap`), original geometry (`Bof3Geometry`) and
native feature handling (`Bof3RuntimeFeatures`, `Bof3SmokeFeatures`).

`Bof3MapStyle` stores `game.breath_of_fire_iii.map_style` in
`pixelnavigator_settings`. Its default is `collision`; `rendering` selects the
3D Rendering Map. The selector is attached only to `breath_of_fire_iii`.

The geometry reader loads
`games/breath_of_fire_iii/maps/rendering/geometry/%03d.bin`, where `%03d` is
the area number. `Bof3Geometry.load` reads little-endian data with magic
`0x31473342` (bytes `B3G1`), followed by material, quad and palette-cycle
counts. A material contains texture identity/position, 65,536 pixel-index
bytes and a 16- or 256-color palette. Quad records include room, condition,
material, shade, blend and twenty floating-point vertex values. The reader
validates texture references and rejects trailing or incomplete data. Native
feature additions use magic `0x32463342` (bytes `B3F2`). Follow the reader and
extraction code for the remaining fields; these descriptions do not claim a
general PlayStation file format.

`Bof3NativeMap.point` retains an isometric fallback projection:

```text
screenX = ((x - y) * 16 - minX) * scale + margin
screenY = ((x + y) * 11.2 - height(x, y) - minY) * scale + margin
```

`height(x, y)` interpolates four grid-corner bytes and multiplies by two.
Current rendered pictures use the sampled camera path, which projects `x *
16`, `y * 16` and height and uses depth to sort actors. The separate
`collisionNavigation` path uses the asset's `OriginX`, `OriginY` and
`PixelsPerCell`. Do not treat the retained isometric branch as the active
collision-map formula. Preserve these distinct coordinate paths, the existing
byte interpretation and actor origins.

## [03] Jak terrain and world stitching

`games/jak/PrecursorTerrainView` uses an OpenGL ES 3 context and renders on
request. Terrain layers accept ASCII headers `PNJ3` and `PNJ4` (`0x504e4a33`
and `0x504e4a34` when read by `DataInputStream.readInt`). Numeric payload
helpers reverse integer bytes; do not assume the header's read order applies
to the payload. Six extent values define the bounds. Non-transition layers
must agree with the main X/Z bounds within 0.001. Transition layers retain
their own bounds. Shared-texture and ordinary layers follow separate loading
paths.

`PrecursorWorldLayout.Surface` reads `jak_precursor_world/` index data with
`covered`, `tiles` and optional `water` arrays. A tile names a WebP image and
`boundsXZ`. Tile bounds must be finite and ordered. `PrecursorWorldView` uses
those bounds to place the pieces, while `PrecursorWorldSeams` contains seam
work.

`PrecursorWorldSurface.layer` clears matching ocean pixels connected to the
artificial crop border, preserving enclosed pools. This is a border-connected
mask, so replacing it with global color removal would discard legitimate
water. Original image formats, transparency and tile bounds are part of the
stitching behavior and should be preserved.

## [04] Zoom, FOV and displays

The Jak terrain renderer currently uses a fixed 35-degree perspective FOV,
overview yaw 205 degrees, pitch 50 degrees and crop factor 2.12. Its zoom
range is `1 / 2.12` through `12`. Zoom changes camera distance; it is distinct
from changing the emulated game's FOV. `PrecursorTrackingView` stores top-down
and terrain zoom separately under `top_down_zoom` and `terrain_zoom` in
`jak_precursor_companion`. Preserve these keys when changing rendering
controls.

Rendering uses the actual view size and aspect ratio. For Thor changes, verify
both 1920 x 1080 and 1240 x 1080 in landscape, including gestures, labels,
item popups, camera fit and clipping. A map that fits one aspect ratio may
crop or leave controls offscreen on the other.

Pokemon FOV and widescreen work must be described per game and player
implementation. A viewport zoom control or a camera parameter in another
game's renderer is not evidence that the emulated game's FOV can be changed.

## [05] Rendering tests

Rendering tests compare extracted assets and captured state with the native
game frame. Collision, height, camera movement and scene transitions need
fixtures for the relevant state as well as a valid asset file.

Start with [BOF IV geometry](../../Scripts/Test-Bof4-Geometry.py), the game's
map tests, Jak fixtures under `Scripts/tests/`, or the device replay/probe
harnesses listed in [Testing](../Development/Testing.md). Check each harness's
local inputs and device actions before running it.
