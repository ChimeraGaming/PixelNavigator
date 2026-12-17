# Dawn of Souls atlas research

The FF1 atlas follows the original map, tileset, sprite and actor records.
This page describes their formats and the player/NPC coordinate paths.

## Contents

- [01] [Map and graphics records](#01-map-and-graphics-records)
- [02] [Native actors](#02-native-actors)
- [03] [Player and NPC records](#03-player-and-npc-records)

## [01] Map and graphics records

The modified ROM SHA-256 remains
05137e12553f973460858ef7cb1bb490bbf808ff1cea1258032c781969205ec2. The original
ROM was not changed.

The actual base map table is at ROM offset 0x21F274, with 212 records of 32
bytes. Each record starts with a compressed layout pointer followed by a
32-bit tileset ID. The 60 terrain tilesets start at 0x21DC54, with 36-byte
records.

A decoded layout has a 32-bit field at +0, unsigned 16-bit width at +4,
unsigned 16-bit height at +6, and width * height 16-bit tile IDs at +8. The
stream is padded to a multiple of four bytes. Cornelia (58) is 49 by 38 tiles,
rendered at 784 by 608 pixels. The overworld (0) is a separate 255 by 255 tile
layout. Graphics resource byte +6 selects 4-bit or 8-bit pixels. The final
tile index 1023 is blank; its current native VRAM bytes were checked as zero.
Alternate terrain banks are selected by native map state, not layout tile bit
0x400.

The extraction checks all 212 records against layout, tile graphics and
palette bounds. No malformed records are silently skipped.

The live Cornelia layout matched all 3,732 bytes of the ROM decode, including
the header. The reproducible audit is Scripts/Test-DawnOfSoulsMaps.py; the
captured first 64 KiB of EWRAM and audit.json are in build/ff1-base-atlas. The
capture was read in chunks, so it is not a coherent single-frame actor
snapshot.

The table at 0x1D6908 contains feature resources. It is not the field map
table. The table at 0x2160D0 contains exit metadata, not the terrain tileset
ID. This latter interpretation is corroborated by the approaching_chaos
map_data_table.txt and tables_list.txt sources:
https://github.com/abyssonym/approaching_chaos/tree/master/tables

Native loading routines were independently disassembled. 0x067B24 reads
32-byte records from 0x21F274 and selects a 36-byte tileset. 0x069290 installs
the decoded layout, reading dimensions from +4/+6 and tile entries from +8.

## [02] Native actors

Map feature list pointers are at 0x1E4F40, indexed by map ID. Records
terminate with 0xFFFF. Types 0, 1, 2, 3, 4, 5 have lengths 10, 8, 16, 8, 8, 8.
Type 2 is an actor spawn; +2 is a script ID, +4/+6 are signed tile spawn
coordinates, and +8 is a sprite ID. Spawn pixel centers are tile * 16 + 8.
Catalog output preserves every feature record as raw bytes rather than
guessing item effects. Across the 212 lists there are 893 actor spawns.

At the captured FF1 state, the pointer at EWRAM 0x1F1C is an allocation
header. Add 16 to obtain the field object. It was 0x02002C88. The scene object
is field + 0xBE0, with map ID at +0x0C, ROM layout pointer at +0x14, decoded
layout pointer at +0x18, dimensions at +0x20/+0x24, and tile pointer at +0x28.
Validate these when accepting a map transition.

FF1 variable state has map ID at 0x02001F20 and player signed pixel
coordinates at 0x02001F28/+0x2A. Actor coordinates are at 0x02001F44 + slot *
8 (x, y, direction). Actor slots begin at field + 0x90EC with stride 0xAC.
Sprite ID is at +0, active flags at +0x88 (bit 0), and the current frame
descriptor ROM pointer is at +0x1C. Eleven active Cornelia slots matched their
ROM spawn sprite IDs. They include actors beyond the current viewport.

Sprite records start at 0x21D2F4 with stride 12: shape ID, graphics ID,
palette ID. Shape pointers are at 0x21CCE4, compressed graphics pointers at
0x21CEC4, and palette pointers at 0x21D0AC. Native shapes contain GBA OAM
pieces. Getters 0x014C5C and 0x014C74 resolve animation and frame offsets in
halfwords. A local ff1-sprite-preview.py demonstrates rendering the eleven
captured Cornelia actors from original resources. Its output is a research
preview, not a shipped map or device-tracker validation.

## [03] Player and NPC records

The player record at `field + 0x9050` has a different layout from NPCs.
Initialization at CPU `0x0805A2A6` writes its screen anchor at player
`+0x34/+0x36` to `(120,77)`. Subtract the native camera center `(120,80)` to
obtain draw offsets, normally `(0,-3)`.

Player `+0x64/+0x66` are padding. Reading them as NPC offsets can move the
sprite thousands of pixels offscreen. The sprite ID is one byte, written by
CPU `0x0805A1E4`; padding in the upper three bytes does not invalidate it.

NPCs keep signed draw offsets at actor `+0x64/+0x66`, consumed by CPU
`0x080593A6`. Preserve this distinction when sharing a reader between player
and NPC records.

The original OBJ priority is in the low two bits of draw-record flags at actor
`+0x3C`. The common actor stores it in `Actor.flags` bits 24-25. BG2
foreground priority 1 covers actors at priorities 2 and 3; actors at
priorities 0 and 1 draw in front. This lets shop counters cover the vendor's
feet without hiding the rest of the sprite.

See the [rendering guide](DawnOfSouls-Visual-Audit.md) for terrain, doors,
actor anchors and captured-frame tests.
