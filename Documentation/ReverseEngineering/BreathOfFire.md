# Breath of Fire runtime findings

For the original geometry, camera and map drawing code, see the
[BOF III/IV map walkthrough](../Development/BreathOfFireMaps.md).

## Contents

- [01] [BOF1 GBA identity and inventory](#01-bof1-gba-identity-and-inventory)
- [02] [BOF3 field objects](#02-bof3-field-objects)
- [03] [Version limits](#03-version-limits)

## [01] BOF1 GBA identity and inventory

The maintained ABFE USA revision 0 reader is `Bof1GbaState.java` under
`Android/source/com/chimeragaming/pixelnavigator/games/breathoffiregba/`. Its
read path validates the cartridge header, layout and display state before
publishing field/battle data. The catalog contains 496 IDs; this does not mean
all 496 maps were physically visited. See the
[map catalog](../../Romhacking/GBA/BOF1/MAPS.md).

Historical native-code research used SHA-256
`3289aec193497c86c3c769b42c1024a1d491d48f15b90fcb58910dca0a79647a`. DrWarp
item ID is `0x36`. Its name pointer at ROM offset `0x14f608` points to
`0x0814f360`. The dispatcher at `0x0806b314` indexes the table at
`0x08150830`. The original DrWarp handler is `0x0806b1ed`; isolated execution
changed menu bytes `0x03004623` to 12 and `0x03004627` to 0, returned 0, and
did not change map/player coordinates. Granting that original item alone does
not establish working teleportation.

Native inventory begins at `0x0202ddd4`. Entries are 16-bit values: item ID in
the low byte, quantity in bits 8..11. Available capacity depends on game
state. The SNES code `7E514036` is not a GBA address, and SNES warp number 71
was not verified against GBA numbering in that investigation.

The current `Bof1DrWarp.java` has additional patch/mailbox and action logic.
The original-handler finding above is historical and must not be read as a
claim that later source contains only an item grant. Inspect that current code
and its matching patched ROM before testing a write action.

## [02] BOF3 field objects

`Bof3FieldState.java` defines core memory offsets `AREA=0x143f00`,
`OBJECTS=0x146888`, `FLAGS=0x144e88`, `CAMERA=0x1492e8`, and `CLOCK=0x143e6c`.
These are PS1 core-memory offsets, not GBA bus addresses. The field reader
accepts scene modes 2, 4 and 6; mode 6 is native R1 camera control. Field
objects are separate from stale enemy records retained after battle.

Object records are scanned in 152-byte steps. Dynamic bank pointers are
checked against native ranges before conversion to core offsets. Visibility
conditions depend on flag kind, phase, entry and geometry state. Preserve
those game-specific rules rather than treating every allocated record as
visible.

See [BOF3 research](../../Romhacking/PS1/BOF3/README.md) and
[rendering](../Technical/Rendering.md) for collision/native geometry work.

## [03] Version limits

BOF1 GBA, BOF2 GBA, BOF3, BOF4 and Dragon Quarter have distinct readers,
extractors and map layouts. Do not reuse offsets between them. Region,
revision and patched-ROM requirements are listed in the
[profile inventory](../GameSupport/SupportedGames.md). Historical native
execution and captured-state checks do not establish complete campaign or
every-map coverage.
