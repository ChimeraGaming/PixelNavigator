# Super Mario Bros. Deluxe - Sprites and Bowser

[Game locations](ActionGames.md#23-super-mario-bros-deluxe) |
[All games](../GameDataIndex.md)

USA/Europe Rev 1, the registered v1.1 image. SHA256:
`db81dd4acbd0c7a3b9004f169ee278450c764c842ae777abd28073fbedf4078b`.
ROM offsets below start at the first byte of the GBC image.

## Contents

- [01] [Sprite placements](#01-sprite-placements)
- [02] [Behavior and property tables](#02-behavior-and-property-tables)
- [03] [Bowser's fireball counter](#03-bowsers-fireball-counter)

## [01] Sprite placements

The normal-game sprite pointer table is **ROM `0x15217`**, bank 5 CPU
`0x5217`. The Super Players table is **ROM `0x4AB14`**, bank `0x12` CPU
`0x6B14`. Each selected list contains six-byte spawn records and ends when
the next record's first byte is `0xFF`. Sprite ID is record +5.

The [map extractor](../../../Scripts/Extract-Super-Mario-Deluxe-Maps.py)
reads those lists. Its position calculation is:

```text
screen = (record[3] >> 4) + (16 if (record[2] & 15) else 0)
x = screen * 256 + (record[3] & 15) * 16
y = (record[1] & 0x7F) * 16
```

Level object and interaction streams supply blocks and pickups separately.
The [interaction reader](../../../Scripts/Extract-Super-Mario-Deluxe-Maps.py#L22)
starts from bank 3 CPU `0x6D16`, ROM `0xED16`.

## [02] Behavior and property tables

Two **100-entry tables** hold three-byte behavior pointers. IDs `1..0x64`
use entry `ID - 1`. Each pointer stores the little-endian CPU address first,
then the ROM bank byte.

| Table | ROM offset | Native selector |
| --- | --- | --- |
| Initialization functions | `0x1A336` | Fixed-bank CPU `0x18FD` |
| Per-frame functions | `0x1A462` | Fixed-bank CPU `0x1927` |

The [original behavior directory](https://github.com/KarisaAdvynia/smbdx-disasm/blob/b073e07c8742883eea5f2c4dac0087d074fa9dcc/asm/Bank06.asm)
labels these `SprInitPtrs` and `SprMainPtrs`. Some entries share routines
or select an empty handler. A stored slot is not necessarily a distinct
enemy.

Five parallel byte arrays contain **101 entries each**, indexed directly by
IDs `0..0x64`. CPU `0x2723..0x2768` copies their selected values into live
sprite fields. RAM addresses in this table take the sprite slot as an
additional offset, from 0 through 14.

| ROM root | Live RAM base | Use |
| --- | --- | --- |
| `0x167F1` | `0xD276` | Collision-handler property |
| `0x16856` | `0xD285` | Collision-box selector |
| `0x168BB` | `0xD294` | Property copied by the initializer |
| `0x16920` | `0xD2A3` | Collision-response flags, including fireballs; Bowser stores `0x2C` |
| `0x16985` | `0xD2B2` | High nibble: visual Y offset; low nibble: score/event selector |

The [stored arrays](https://github.com/KarisaAdvynia/smbdx-disasm/blob/b073e07c8742883eea5f2c4dac0087d074fa9dcc/asm/LevelBanks.asm)
and [initialization code](https://github.com/KarisaAdvynia/smbdx-disasm/blob/b073e07c8742883eea5f2c4dac0087d074fa9dcc/asm/Bank00.asm)
show the connection. Bowser's value 5 in the first array is a collision
property. His damage counter is elsewhere.

## [03] Bowser's fireball counter

Bowser is sprite ID **`0x1A`**. His initialization function is bank 2 CPU
`0x6405`, ROM `0xA405`; his main function is CPU `0x64AC`, ROM `0xA4AC`.
These are the entries selected by the behavior tables above.

An accepted fireball collision sends him to substate 2. The handler at
bank 2 CPU **`0x69AE`**, ROM **`0xA9AE`**, increments the byte at
**RAM `0xD0FF + sprite_slot`** and compares the result with 5. On the fifth
accepted hit, CPU `0x6A08` advances the substate at `0xD186 + sprite_slot`
from 2 to 3, entering the defeat sequence. Earlier hits return to substate 0.

The spawn-clear loop at fixed-bank CPU `0x26E2..0x26F1` clears this counter
along with the other sprite fields. It starts at `0xD05A + slot` and clears
42 fields spaced 15 bytes apart.

[Bowser's routines](https://github.com/KarisaAdvynia/smbdx-disasm/blob/b073e07c8742883eea5f2c4dac0087d074fa9dcc/asm/Bank02.asm)
contain the counter and substate changes. The five-hit rule counts accepted
fireball hits. Collision rejection and the axe/bridge victory sequence have
their own paths.
