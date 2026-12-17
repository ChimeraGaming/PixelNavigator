# Golden Sun native state

## Contents

- [01] [Identity and geometry](#01-identity-and-geometry)
- [02] [Sprites and lighting](#02-sprites-and-lighting)
- [03] [Battle and item state](#03-battle-and-item-state)
- [04] [Evidence and limits](#04-evidence-and-limits)

## [01] Identity and geometry

The maintained reader targets original GBA Golden Sun USA revision 0, AGSE.
Recorded SHA-1: `5c4695205413df7db52b9a184815a07783999971`. Runtime code lives
under `Android/source/com/chimeragaming/pixelnavigator/games/goldensun/`;
extraction uses `Scripts/Extract-GoldenSun.py` and related tools.

Earlier extraction recorded 186 field resources, 205 map records and 5,727
indexed sprite candidates. These are different counts. Native field pointers
and allocation identity are rechecked after dependent reads. Terrain bounds
also identify room changes because multiple rooms can share map ID 16.

Terrain must be sampled at the true pixel origin. The recorded statue room
starts at X 1455, seven pixels into an eight-pixel tile; rounding the origin
misaligns statues and wall arches.

## [02] Sprites and lighting

Native five-bit blending uses independent alpha weights and target masks.
Lighting updates terrain and actors together. For visible actors, native OBJ
VRAM supplies the displayed sprite tiles. Some ROM frames span both edges of a
32 x 32 canvas and cannot be drawn as an ordinary preassembled character.

Affine actors require native OAM matrices; an ordinary flip bit alone is
insufficient. Offscreen frame ID 255 and reused OBJ tile slots also prevent
using visible VRAM indiscriminately for distant actors. Original direction
tables and animation frame IDs supply offscreen ROM frames when the displayed
native frame is unavailable.

## [03] Battle and item state

The combat flag is `0x103`; flag `0x169` can remain set after battle. Check
enemy allocations, unit arrays and encounter identity again after dependent
reads. Cached records are not enough to prove a valid active encounter. The
arena decoder reads native tile data at `0x06008000` with the BG palette.

A recorded Vale map 8 coin event used target `0x65`, flag `0xF48`, tile center
`(424,136)` and action `0x200005`. Small Jewel chests on maps 16/14 used flags
`0xF01` / `0xF02` and item `0xE1`, at `(280,56)` / `(248,168)`. Tile pickup
kind `0x13` can have target IDs above the actor-slot range. Collection flags,
not current inventory, determine whether a marker remains.

## [04] Evidence and limits

Historical investigation compared a 38,400-pixel native background, captured
sprite movement and foreground alignment, item-before/after states, and both
screen layouts. Those checks were targeted, not a complete map or encounter
audit. Synthetic crowded battle layouts are layout stress tests, not actual
encounters. Later areas, world-map behavior and animation modes must be
checked against current source and matching game states before claiming full
coverage.
