# Final Fantasy IV Advance

## [01] Supported implementation

The maintained USA tracker is in
`Android/source/com/chimeragaming/pixelnavigator/games/finalfantasyiv/`. The
recorded package contains 499 map IDs with native player/NPC graphics and
positions, foreground priority, treasure names and collection switches.
Uncollected treasure markers pulse; collected markers do not. Pan, zoom,
recenter and the shared pickup preference are separate view behaviors.

The existing profile distinguishes USA / Bit Improvement 1.0a. The historical
prepared-ROM MD5 was `9f5913c0b6cd4f7bb243fe2e1f0cae77`. Other restoration
patches must not be treated as interchangeable USA versions. Recheck any
external achievement hash listing before claiming current achievement
compatibility.

## [02] Rendering tests

The rendering fixtures cover castle terrain, opened chest tiles, OAM priority,
live palettes, chunk visibility and native collection flags. They require
matching game images and captured states; private captures and device logs are
not distributed with the source.

Use the reader, extractor and test sources below to reproduce a comparison.
The [testing guide](../../Development/Testing.md) describes local inputs and
device requirements.
