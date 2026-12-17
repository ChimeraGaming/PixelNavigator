# Final Fantasy - Battle records and scripted rewards

[Series locations](FinalFantasy.md) | [All games](../GameDataIndex.md)

## Contents

- [01] [Final Fantasy I - named battle records](#01-final-fantasy-i---named-battle-records)
- [02] [Final Fantasy II - NPCs and scripted rewards](#02-final-fantasy-ii---npcs-and-scripted-rewards)
- [03] [Final Fantasy VI Advance - event battle groups](#03-final-fantasy-vi-advance---event-battle-groups)
- [04] [Final Fantasy IV Advance - named formations](#04-final-fantasy-iv-advance---named-formations)
- [05] [Final Fantasy V Advance - formation and name IDs](#05-final-fantasy-v-advance---formation-and-name-ids)

## [01] Final Fantasy I - named battle records

Matching image SHA256: `05137e12553f973460858ef7cb1bb490bbf808ff1cea1258032c781969205ec2`.

The Mod of Balance 2.2 image keeps the monster names at ROM `0x1DDD38`: 195
GBA pointers, indexed by monster ID. The native battle initializer at CPU
`0x08040518` selects the name here, then loads the same ID's 32-byte stat
record from `0x227054`.

The [formation index](Tables/FF1Formations.csv) covers all 369 battle records at ROM `0x2288B4`,
stride 20. The loader at CPU `0x080749E6` calculates `formationId * 20` before
reading the record. Four groups begin at `+4`, `+8`, `+12` and `+16`; each
stores monster ID, minimum count, maximum count and a final byte. ID `0xFF`
leaves the group empty. A group with maximum zero does not add that monster to
the fight.

The index gives the record numbers needed to look up the original bosses and
the Soul of Chaos encounters. It records the formations, not a separate
boss-only table or a claim that every stored record is reached by a map event.

Selected battle records:

| Formation ID | Monster ID | Stored name |
|---|---|---|
| 115 | 120 | Lich |
| 116 | 122 | Marilith |
| 117 | 124 | Kraken |
| 118 | 126 | Tiamat |
| 119 | 125 | Tiamat |
| 120 | 123 | Kraken |
| 121 | 121 | Marilith |
| 122 | 119 | Lich |
| 123 | 127 | Chaos |
| 124 | 60 | Vampire |
| 125 | 113 | Astos |
| 127 | 105 | Garland |
| 214 | 118 | WarMECH |
| 256 | 128 | Echidna |
| 257 | 129 | Cerberus |
| 258 | 130 | Ahriman |
| 259 | 131 | 2-Headed Dragon |
| 260 | 132 | Scarmiglione |
| 261 | 133 | Scarmiglione |
| 262 | 134 | Cagnazzo |
| 263 | 135 | Barbariccia |
| 264 | 136 | Rubicante |
| 265 | 137 | Gilgamesh |
| 266 | 138 | Omega |
| 267 | 139 | Shinryu |
| 268 | 140 | Atomos |
| 269 | 141 | Typhon |
| 270 | 142 | Orthros |
| 271 | 143 | Phantom Train |
| 272 | 144 | Death Gaze |

These are named examples from the formation table. The index also keeps
ordinary encounters and groups whose stored maximum count is zero.

## [02] Final Fantasy II - NPCs and scripted rewards

Matching image SHA256: `05137e12553f973460858ef7cb1bb490bbf808ff1cea1258032c781969205ec2`.

NPC lists are selected by the map descriptor's halfword at `+0x4E`. It indexes
the pointer/count records at ROM `0x243528`, stride eight. Each NPC definition
is 20 bytes. The sprite is at `+0`; the native initializer copies the position
from `+8` and `+10` and the script selector from `+18`. Selector `0xFFFF` is
empty. The word at `+2` controls visibility through flags; it is not another
script ID.

The original FF2 script index is at ROM `0x83B810`. Its count word, at
`0x83B80C`, is 817. Each 32-bit offset selects a script relative to ROM
`0x83C4D4`. Consecutive offsets bound the first 816 scripts. The last script,
ID 816, starts at `0x852691` and ends with command `0x00` at `0x8526A0`. The
command table at `0x25EAA0` uses eight bytes per command, with the function
pointer at `+4`. Argument lengths are at `0x25F1B4`. The native dispatcher is
at CPU `0x0815B860`.

Command `0x42` awards one item. Its single argument is an item ID. The handler
at CPU `0x0815E1BC` passes that ID and quantity one to the inventory routine
at `0x0816F454`. The stored script index contains 12 such commands, listed
below. An award inside a script still depends on that script's conditions;
these rows do not by themselves establish hidden pickup coordinates.

| Script | Command offset | Item ID | Stored reward name |
|---|---|---|---|
| 34 | `0x840fbf` | 191 | Ultima Tome |
| 35 | `0x8412f1` | 14 | Wyvern |
| 42 | `0x8421e3` | 14 | Wyvern |
| 42 | `0x8421ed` | 191 | Ultima Tome |
| 169 | `0x8458cf` | 2 | Canoe |
| 240 | `0x8467e6` | 6 | Goddess’s Bell |
| 246 | `0x846a9f` | 8 | Sunfire |
| 274 | `0x847085` | 95 | Excalibur |
| 280 | `0x847353` | 10 | Wyvern Egg |
| 287 | `0x847428` | 9 | Pendant |
| 474 | `0x848e38` | 1 | Ring |
| 810 | `0x85210a` | 191 | Ultima Tome |

### NPC interaction and award routes


The NPC definition's halfword at decimal `+18` is its interaction script.
The initializer copies it to actor +`0x0C`. The interaction paths at CPU
`0x080D6B56` and `0x080D8A50` pass that selector to the global script field
at +`0x117A`; the dispatcher at `0x0815B828` uses it to index the original
script offset table. The path at `0x080D8A50` skips selector `0xFFFF`.

These commands control the reward routes:

| Command | Arguments after opcode | Effect |
| --- | --- | --- |
| `0x40` | Script ID, u16 | Jump to that script |
| `0x60` | Script ID, u16 | Call that script, saving the current script and return position |
| `0x41` | Expected result byte, item ID byte, target offset u16 | Test whether the inventory contains that item; a mismatch jumps to the offset from the current script's start |
| `0x42` | Item ID byte | Add one of that item |

The jump and call handlers are at CPU `0x0815E21C` and `0x081589C4`.
Command `0x41` uses the inventory helper at `0x0814E86C`, which scans 194
inventory slots. Item ID zero tests for an empty slot. A matching result
continues after the command; its mismatch target is script-relative, not
relative to the command position.

For example, script 616 checks item zero before jumping to reward script 34.
With no free slot, its inventory-full dialogue runs. With a free slot, the
condition redirects execution to the script-34 jump at file `0x84C4EF`.

All 12 stored single-item award commands have the following NPC routes.
Map IDs, row numbers and tile coordinates are decimal. These are authored
NPC spawn positions. Conditions inside each script still control whether
the reward is given during that interaction.

| Reward | Award script | Map | NPC row | Spawn tile X,Y | Interaction script route |
| --- | --- | --- | --- | --- | --- |
| Ultima Tome | 34 | 173 | 4 | 12,14 | 616, then 34 |
| Wyvern | 35 | 32 | 0 | 8,5 | 617, then 35 |
| Wyvern | 42 | 210 | 0 | 15,4 | 572, then 42 |
| Ultima Tome | 42 | 210 | 0 | 15,4 | 572, then 42 |
| Canoe | 169 | 16 | 1 | 3,4 | 551, then 169 |
| Goddess's Bell | 240 | 74 | 0 | 26,23 | 583, then 240 |
| Sunfire | 246 | 78 | 0 | 22,16 | 603, then 246 |
| Excalibur | 274 | 95 | 1 | 14,15 | 632, then 274 |
| Wyvern Egg | 280 | 96 | 1 | 7,4 | 580, then 280 |
| Pendant | 287 | 101 | 0 | 28,15 | 605, then 287 |
| Ring | 474 | 270 | 0 | 21,23 | 588, then 474 |
| Ultima Tome | 810 | 392 | 4 | 35,14 | 810 |


## [03] Final Fantasy VI Advance - event battle groups

Matching image SHA256: `98bbf0bc252e197d4e317d1db215ffea8f5129b0a3085187a5f44d33bc9ddc42`.

Event battles use a group number before they reach the monster stat table. In
the Europe Sound Restoration v2.1 image, the 256 groups start at file
`0x7FF88E`. Each four-byte group holds two little-endian formation words. The
getter at CPU `0x0800932C` uses `groupId * 4`; it selects the second word when
the random byte is at least `0xC0`.

A word's low 10 bits select a formation. Bit `0x8000` asks the native loader
to add `randomByte & 3`, choosing among four consecutive formations. The
native flag handling is at CPU `0x0808EE58`.

The 645 formation records start at file `0x61C33C`, with a 15-byte stride.
Byte `+1` marks the six occupied slots. The monster ID for slot `n` is byte
`+2+n`, plus bit `n` of byte `+14` shifted into ID bit 8. ID 511 is empty. The
loader at CPU `0x0808EF6E` computes `formationId * 15`; the following 16-byte
copy does not change the stored stride.

The [event group index](Tables/FF6EventGroups.csv) lists all 256 groups,
both choices and their enemy names. It
describes the stored groups; it does not claim that every group is called by a
playable event.

Selected event groups:

| Group | First / second formation | Stored enemy names |
|---|---|---|
| 57 | 505 / 505 | Kefka |
| 64 | 432 / 432 | Ymir |
| 66 | 435 / 435 | Vargas, Ipooh |
| 80 | 450 / 450 | Ultima Weapon |
| 83 | 453 / 453 | Kefka |
| 93 | 463 / 463 | Deathgaze |

## [04] Final Fantasy IV Advance - named formations

Build: USA, Bit Improvement 1.0a.

SHA-256: `2319fde2cfb612f926ae3516a9a090dea8339af683607df48e6381202bdcf1c2`.

The 751 battle-property records start at ROM `0xFC740`, eight bytes each.
The corresponding GBA pointers at `0xFDEB8` select variable monster lists.
The native getters at CPU `0x080B6A88` and `0x080B6A98` use battle ID times
eight and times four respectively.

Each list contains eight-byte entries. The first halfword is a type word;
`0x00FF` ends the list. The monster ID is the halfword at +2, followed by
the stored position bytes at +4 and +5. Keep the type word intact: this
image contains values `0`, `1`, `2`, `0x10` and `0x11`.

The [formation index](Tables/FF4Formations.csv) lists all 751 stored lists
and their names. Monster names use text IDs `0x112B + monster ID`. The
pointer index at `0x2E3680` contains offsets relative to `0x2E3670`.

| Formation | Monster IDs | Stored names |
| --- | --- | --- |
| 222 | 161 | Mist Dragon |
| 223 | 162 | Octomammoth |
| 228 | 167,168,169 | Baigan, Right Arm, Left Arm |
| 229 | 170 | Cagnazzo |
| 243 | 176 | Golbez |
| 436 | 216 | Zeromus |
| 438 | 180,181 | Golbez, Shadow Dragon |
| 439 | 200,201 | Zeromus, Zeromus |
| 725 | 235 | Specter |
| 726 | 282 | Specter |

Formation 726 matters when reading the stat table. Its monster ID 282
selects a valid Specter row at ROM `0xFAFE8`. The retained editor's count
of 282 stops before this row. The original stat getter at CPU `0x080AB768`
still uses `0xF9110 + monster ID * 28`; the formation index reaches IDs
0..282. The two Specter IDs above are separate definitions.


## [05] Final Fantasy V Advance - formation and name IDs

Build: USA, Ian's Balance Hack 1.21 + Treasure Table Fix.

SHA-256: `9395195c3b4dc171b23e73647b09a9912c7bc29f582c08076a3cc95046004a63`.

The [event group index](Tables/FF5EventGroups.csv) covers 144 four-byte
groups at ROM `0x13A374`. Each stores two u16 formation numbers. The
[formation index](Tables/FF5Formations.csv) covers 639 records at
`0x14FAA8`, 28 bytes each. The native initializer at CPU `0x080820F0`
calculates `formation ID * 28`.

Byte +3 is the occupied-slot mask: bit 7 is slot 0, through bit 0 for slot
7. The eight member words begin at +4, two bytes per slot. Byte +23 bit
`0x20` chooses the boss namespace. The original loader at CPU
`0x0808216C..0x0808220C` resolves the words as follows:

| Mode | Runtime member ID | Row in the 512-record stat table |
| --- | --- | --- |
| Ordinary | Full stored u16 word | `224 + stored word` |
| Boss bit set | Stored word OR `0x0200` | Low byte of stored word |

The stat table begins at ROM `0x14B2A8`, stride 36. Ordinary IDs above 255
are present in this patch; truncating them changes the selected stat row.
The editor's display offset of 256 is also different from the native
runtime bit `0x0200`.

Names are a further lookup. The halfword at stat row +30 supplies the name
ID. The ordinary text lookup is `0x12FB + name ID`, using the pointer table
at `0x36DD64` and relative base `0x36DD54`. Native code at
`0x08070908..0x080709A2` also handles name IDs 304..307 and 367 specially.
The CSV uses those branches, including their runtime-member-ID tests.
Names are therefore resolved from the actual patched stat row, rather
than inferred from an editor's monster display number.

| Group | Formations | Stored name | Stat row |
| --- | --- | --- | --- |
| 1 | 439,439 | Wing Raptor | 0 |
| 2 | 440,440 | Karlabos | 2 |
| 36 | 473,473 | Exdeath | 55 |
| 58 | 495,495 | Exdeath | 19 |
| 59 | 503,503 | Exdeath | 77 |
| 77 | 509,509 | Omega | 477 |
| 81 | 433,433 | Exdeath | 55 |
| 93 | 600,600 | Omega | 152 |
| 110 | 437,437 | Shinryu | 105 |
| 112 | 608,608 | Wing Raptor | 160 |

These indices retain repeated names and separate stat rows. They describe
the stored formations and groups; map scripts and battle conditions
decide when a particular row is used.
