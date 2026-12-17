# Breath of Fire III and IV - How the 3D maps work

Both games use original field geometry and textures, with camera-dependent
projection. The app builds a map picture from that data and places actors and
markers using the same coordinate path. Camera projection, height, foreground
layers and actor alignment all follow that geometry.

For the original EMI paths, enemy records, item sources and sprite banks, see
[where the Breath of Fire data was found](../ReverseEngineering/DataLocations/BreathOfFire.md).

## Contents

- [[01] Follow the two pipelines](#01-follow-the-two-pipelines)
- [[02] BOF III extraction and packaging](#02-bof-iii-extraction-and-packaging)
- [[03] BOF III camera and drawing](#03-bof-iii-camera-and-drawing)
- [[04] BOF III actors and collision maps](#04-bof-iii-actors-and-collision-maps)
- [[05] BOF IV extraction and packaging](#05-bof-iv-extraction-and-packaging)
- [[06] BOF IV camera and drawing](#06-bof-iv-camera-and-drawing)
- [[07] BOF IV actors and world maps](#07-bof-iv-actors-and-world-maps)
- [[08] Rendering tools and related games](#08-rendering-tools-and-related-games)

## [01] Follow the two pipelines

| Stage | Breath of Fire III | Breath of Fire IV |
| --- | --- | --- |
| Decode disc resources | [Extract-Bof3-Maps.py](../../Scripts/Extract-Bof3-Maps.py) | [Extract-Bof4-Maps.py](../../Scripts/Extract-Bof4-Maps.py) |
| Export original geometry | [Export-Bof3-Geometry.py](../../Scripts/Export-Bof3-Geometry.py) | [Export-Bof4-Geometry.py](../../Scripts/Export-Bof4-Geometry.py) |
| Project and draw the field | [Bof3Geometry.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry.java) | [Bof4FieldMap.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap.java) |
| Read live field state | [Bof3FieldState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState.java) | [BreathOfFireIVMemoryReader.smali](../../Android/smali_classes9/com/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader.smali) |
| Connect to the companion | [Bof3NativeMap.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap.java) | [BreathOfFireIVTrackingView.smali](../../Android/smali_classes9/com/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView.smali) |

The formats and camera conversion differ between the games. Follow one column
from extraction to drawing; do not mix a geometry exporter with the other
game's loader. The CPU drawing paths below are separate from the Jak
renderer's OpenGL terrain path.

## [02] BOF III extraction and packaging

[Extract-Bof3-Maps.py](../../Scripts/Extract-Bof3-Maps.py) decodes map resources; [Rebuild-Bof3-Maps.py](../../Scripts/Rebuild-Bof3-Maps.py)
contains the rebuilding work used by the geometry exporter. In
[export()](../../Scripts/Export-Bof3-Geometry.py#L30), original quads, indexed texture data, palettes and CLUT cycle
records are written with the `B3G1` header.

The corresponding runtime format is read by [Bof3Geometry.load()](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry.java#L26).
Additional original feature records are handled by [Bof3RuntimeFeatures.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures.java)
and [Bof3SmokeFeatures.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3SmokeFeatures.java). Package assembly is in
[Package-Bof3-Maps.py](../../Scripts/Package-Bof3-Maps.py); resource access is in [Bof3MapPack.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3MapPack.java).

## [03] BOF III camera and drawing

Read [Bof3FieldState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState.java) for sampled field data, then follow:

1. [camera()](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry.java#L105) converts the sampled fixed-point camera matrix.
2. [projectX()/projectY()/projectDepth()](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry.java#L134) converts native coordinates into
   screen position and draw depth.
3. [render()](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry.java#L137) selects the room geometry and projects its textured polygons.
4. [Bof3NativeMap.draw()](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap.java#L162) places the rendered picture, actors and markers in
   the companion view.

The returned rendered object retains the camera and placement information.
Actor positions therefore follow the map projection instead of an unrelated
screenshot scale. [Rendering notes](../Technical/Rendering.md#02-breath-of-fire-iii) explain the units, heights and
separate retained isometric and collision-coordinate paths.

## [04] BOF III actors and collision maps

- [Bof3FieldPartySprites.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites.java) supplies field party artwork.
- [Bof3Pickups.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups.java) handles pickup data used by the view.
- [collisionNavigation()](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap.java#L254) uses the collision map placement path.
- [Bof3MapStyle.attach()](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3MapStyle.java#L29) adds the Collision Map / 3D Rendering Map selector.

The collision map and rendered map are different views of game data. Their
origins and conversions must stay consistent with their own resources.

## [05] BOF IV extraction and packaging

[Extract-Bof4-Maps.py](../../Scripts/Extract-Bof4-Maps.py) and [Rebuild-Bof4-Maps.py](../../Scripts/Rebuild-Bof4-Maps.py) decode and rebuild
field resources. [export()](../../Scripts/Export-Bof4-Geometry.py#L23) writes the original polygons, texture pages,
palettes, floor/scene groups and prop geometry with the `BFV2` header.

The runtime reader is [Bof4FieldMap.mesh()](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap.java#L224). Asset loading is in
[Bof4MapAssets.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets.java); local pack support is in [Bof4LocalPack.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack.java).

## [06] BOF IV camera and drawing

1. [update()](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap.java#L59) accepts the field camera bytes; the adjacent `matrix()`
   method converts them into the projection matrix.
2. [resolve()](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap.java#L72) requests a picture for the asset/camera combination and
   reuses cached pictures while work is pending.
3. [render()](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap.java#L242) assembles the selected field geometry.
4. [picture()](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap.java#L282) and [triangle()](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap.java#L302) project and rasterize the textured polygons.
5. [project()](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap.java#L155) and the adjacent `depth()` method place live objects in
   the same map projection.

Read the queue and cache code with the drawing code. Field identity and camera
changes determine which picture is reusable; an arbitrary fixed projection
would lose that relationship.

## [07] BOF IV actors and world maps

- Field actors and party: [Bof4FieldActors.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors.java) and [Bof4FieldParty.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldParty.java).
- Original actor sprite decoding: [BreathOfFireIVActorSprites.smali](../../Android/smali_classes9/com/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVActorSprites.smali).
- Rotated treasure/prop pictures: [containerPicture()](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap.java#L108).
- World map: [Bof4WorldMap.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4WorldMap.java).
- Companion integration: [BreathOfFireIVTrackingView.smali](../../Android/smali_classes9/com/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView.smali).

The world map, field geometry and battle presentation use separate paths.
Start with the field files above when investigating 3D map placement.

## [08] Rendering tools and related games

- BOF III: [Audit-Bof3-Rendering.py](../../Scripts/Audit-Bof3-Rendering.py).
- BOF IV: [Test-Bof4-Geometry.py](../../Scripts/Test-Bof4-Geometry.py), [Test-Bof4-Maps.py](../../Scripts/Test-Bof4-Maps.py) and [Audit-Bof4-Maps.py](../../Scripts/Audit-Bof4-Maps.py).

These are entry points, not a command to run every audit against an active
session. Check each tool's inputs and device actions first. Some checks require
matching local game images, existing extracted resources or captured states.
See [Testing](Testing.md) and [Breath of Fire findings](../ReverseEngineering/BreathOfFire.md).

For Dragon Quarter, GBA games, Dragon Quest and Jak, use the
[game code index](GameCodeIndex.md). Those implementations have their own
formats, readers and drawing paths.
