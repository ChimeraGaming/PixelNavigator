# Pokemon trainer data - Original records and parties

[All games](../GameDataIndex.md) | [Other Pokemon data](Pokemon.md)

This guide follows a trainer battle back to its original ROM records. Names,
trainer IDs, party members and species base stats are different tables.
Finding one does not identify the others. The locations here belong to the
exact builds listed; all numeric roots are ROM file offsets unless marked as
live RAM. u16 and u32 mean unsigned 16-bit and 32-bit values, read
little-endian.

## Contents

- [01] [Following a trainer battle](#01-following-a-trainer-battle)
- [02] [Build lookup](#02-build-lookup)
- [03] [Crown's custom teams](#03-crowns-custom-teams)
- [04] [Unbound's stored parties](#04-unbounds-stored-parties)
- [05] [Crystal Awakening](#05-crystal-awakening)
- [06] [Header and member formats](#06-header-and-member-formats)
- [07] [Trainer levels and team selection](#07-trainer-levels-and-team-selection)
- [08] [Trainer pools and selection tags](#08-trainer-pools-and-selection-tags)
- [Per-game formats](PokemonTrainerBuilds.md)

## [01] Following a trainer battle

1. Find the trainer ID passed by the map or battle script. It is not a species ID.
2. Select the correct trainer table and difficulty row, where the game has one.
3. Read the header's party count and pointer using that build's layout.
4. Follow the party pointer with the matching member-record size and fields.
5. Check the original loader for scaling, generated teams, forms and overrides.

These are stored definitions. The engine can change levels, species, equipment
or moves when it builds the live party. Frontier and arena teams can come from
a separate pool. A trainer's stored level should not be advertised as the
level the player will always face.

## [02] Build lookup

The table covers all 31 registered Pokemon profiles. Each link gives the
header or generation directory, member format and native team builder for that
version.

| Game / version | Original trainer root | Layout and reader |
| --- | --- | --- |
| Crystal Awakening 1.2.8 | `0x399AE`, 69 banked group pointers | [GBC trainer groups](#05-crystal-awakening); kept separate from GBA formats. |
| Mariomon v1.5.1 Anniversary | `0x417360`, stride 44; 758 headers | [Game format](PokemonTrainerBuilds.md#01-mariomon). Three team choices; 32-byte members. |
| Clover v1.3.3 | `0x23EAC8`, 743 stored headers | [Levels and random pools](#clover); relative levels and custom stat presets. |
| Crown Beta 1 v9 | `0x1BBEBFC`, stride 82, 49 named entries | [Custom Crown format](#03-crowns-custom-teams); 143 nonempty static units, two generated entries. |
| Dark Rising v1 (Kaizo) | `0x23EAC8`, stride 40; stored spans | [Stored exceptions and script IDs](#dark-rising-kaizo); F40 headers and native script references. |
| Dreamstone Mysteries Provided build | `0x5837E4`, 3 rows of 855 headers | [Format B40](#format-b40); 36-byte members; 2,415 stored member slots. |
| Elite Redux v2.65 Beta 2 | `0x9A2FFC`, stride 56; 932 headers | [Game format](PokemonTrainerBuilds.md#02-elite-redux). Three difficulty teams; 28-byte members and relative levels. |
| Elysium: Part A v2.5.0 | `0x23EAC8`, stride 40; 743 headers | [Game format](PokemonTrainerBuilds.md#03-elysium-part-a). 1,924 member slots; five all-zero slots preserved. |
| Elysium: Part B v2.5.0 | `0x23EAC8`, 742 stored headers | [Classic F40](#classic-format-f40); IDs 0..741; ID 742 has count 200, outside this span. Four species-zero slots. |
| Emerald Rogue v2.2.1-EX | `0x5B7860`, stride 56; 351 generator headers | [Game format](PokemonTrainerBuilds.md#04-emerald-rogue). Trainer definitions and team generators; no fixed party is implied. |
| Emerald Seaglass v3.0 | `0x51C8CC`, 855 headers | [Format A36](#format-a36); 32-byte members; 1,876 stored member slots. |
| Evolved Provided build | `0x23F860`, stride 40; 743 headers | [Game format](PokemonTrainerBuilds.md#05-evolved). 1,769 member slots. |
| Gaia 3.2 | `0x23EAC8`, 743 stored headers | [Classic F40](#classic-format-f40); 1,834 referenced member slots. |
| Glazed Unofficial v9.1.0 | `0x310030`, 849 stored headers | [Classic F40](#classic-format-f40); IDs 0..848; ID 849, Mewtwo, points to live RAM `0x02021DC4`. |
| Heart & Soul v2.0.4 | `0x4BF8B0`, 3 rows of 631 headers | [Format D52](#format-d52); 36-byte members; 1,700 stored member slots. |
| Hearth v0.1.22 | `0x40EC60`, 3 rows of 856 headers | [Format C48](#format-c48); 36-byte members; 1,837 stored member slots. |
| HLW v0.3.19 | `0x3F2F00`, 2 rows of 889 headers | [Format C48](#format-c48); 36-byte members; 2,036 stored member slots. |
| Hyper Emerald: Lost Artifacts v5.7 EN + QoL v1.2 | `0x10019F8`, stride 40; populated region through ID 1354 | [Game format](PokemonTrainerBuilds.md#06-hyper-emerald). Stored exceptions and the empty header tail are listed separately. |
| Lazarus v2 | `0x5DA84C`, 855 headers | [Trainer pools](#08-trainer-pools-and-selection-tags); 36-byte members; 2,874 stored candidates. |
| Monomyth v1.0 | `0x4B6C84`, stride 40; 5,115 stored slots | [Game format](PokemonTrainerBuilds.md#07-monomyth). 1,914 party headers; custom 12/20/16/24-byte members. |
| Odyssey v4.1 | `0x23EAC8`, 743 stored headers | [Classic F40](#classic-format-f40); 743 headers and 2,355 stored members; scaling and scripted variants remain separate. |
| Odyssey II Demo v0.1.2 | `0x23EAC8`, stride 40; 743 headers | [Game format](PokemonTrainerBuilds.md#08-odyssey-ii). Native custom fallback and 1,942 member slots. |
| Palimpsest v1.2 | `0x25E190`, stride 44; 7 headers | [Game format](PokemonTrainerBuilds.md#09-palimpsest). Six trainers, 14 members and the original script IDs. |
| Radical Red 4.1 | `0x23EAC8` fallback; three alternate directories | [Alternate parties](#radical-red-41); 301 entries, 28-byte members and native level controls. |
| SoulGold v1.1.4 | `0x49606C`, 3 rows of 1164 headers | [Format D52](#format-d52); 40-byte members; 1,948 stored member slots. |
| Sunset 1.0.5 | `0x23EB14`, 743 stored headers | [Classic F40](#classic-format-f40); 1,868 referenced member slots. |
| Team Rocket Edition (Dragonsden) johto-2025-04-30 | `0x57F6B0`, stride 40; 2,559 stored headers | [Game format](PokemonTrainerBuilds.md#10-team-rocket-edition). 8/24-byte members; extra EV and nature fields. |
| Unbound 2.1.1.1 | `0x23EAC8`, stride 40, 743 slots | [Stored parties and spreads](#04-unbounds-stored-parties); active ten-byte presets and adaptive selection. |
| Water Blue v1.4ml | `0x2EAFC4`, stride 68; 757 headers | [Game format](PokemonTrainerBuilds.md#11-water-blue). Three name strings and 8/16-byte members. |
| Wishes of Tomorrow v1.2.5 | `0x428F34`, 3 rows of 896 headers | [Format E56](#format-e56); 36-byte members; 1,988 stored member slots. |
| Eclat Pourpre 2.0.1 | `0x238ED4`, 743 stored headers | [Classic F40](#classic-format-f40); [conditional species replacement](#eclat-pourpre-species-selection) covers its 50 species-zero slots. |

## [03] Crown's custom teams

Beta 1 v9, MD5 `2f344190e3c288fea360fa3e13f2c614`.

Crown Beta 1 v9 has 49 named trainer headers at ROM `0x1BBEBFC`, with 82 bytes
per header. Its units are six bytes each:

| Offset | Field |
| --- | --- |
| `+0` | Species ID, little-endian `u16`. |
| `+2` | Stored level, one byte. The loader can raise it from the player's roster. |
| `+3` | Deployment position. The low nibble becomes the unit's first coordinate; the high nibble becomes its second coordinate. |
| `+4` | Held-item ID, little-endian `u16`; zero means no held item. |

The held-item field is copied into live unit `+0x18`. The item-use code then
indexes the original 68-byte item records at ROM `0x1BC6DD0` and calls their
effect functions. This identifies the field as an item rather than a second
species or an unexplained parameter. Among the static trainer units, trainer 1
has Wepear Berry (48) and Leftovers (65). The other populated static units
have item zero.

Header byte `+0x3C` packs three fields: bits 0-3 give the stored pool size,
bits 4-6 give the selected team size, and bit 7 requests the generated record.
The selection code can choose distinct random entries from a larger pool.
Header `+0x42` is a `u16` trainer flag used by the loader; `+0x44` holds the
inline name. Preserve the stored flag: IDs 45 and 46 both contain `0x52D`, so
`0x500 + physical ID` is not a safe replacement for this field.

The generated flags `0x52A` and `0x52B` select the 82-byte RAM record at
`0x0203C410`, rather than using the ten slots in the ROM header. ID 42's
writer chooses species and deployment positions from several original pools,
sets flag `0x52A`, and writes the pool/team-size bits. Its loader sets battle
level 50. ID 43's writer sets flag `0x52B`, one selected unit, a runtime
species from `0x020370B8`, stored level 5 and deployment byte 4. That stored
level still passes through the roster-level helper. These two IDs need their
runtime record to show the actual team.

For ordinary units, the level helper scans nine nonempty roster slots at
`0x0203B788`. Let `H` be their highest level and `A` the integer mean. It
returns the greater of the stored level and `max(0, floor((H + A) / 2) - 2)`.
Other trainer-flag branches can raise levels further. A stored level is
therefore a starting value.

The 47 static headers contain 143 populated units and two all-zero stored
slots: trainer 33 slot 5 and trainer 37 slot 2. Slot numbers here start at
zero.

The source trace starts from the per-map override table at `0x127B198`. There
are 28 checked direct script entries beginning with trainer-battle command
`0x5C`. Map 1:1 / local object 2 uses script `0x125CDFF` and trainer ID 15.
The command table at `0x15F9B4` selects handler ROM `0x1249CF8`, which stores
that ID at live RAM `0x02022AEE`. The battle setup then passes the ID into the
custom team loader. The existing [override decoder](../../../Scripts/Extract-Crown-MapItems.py#L20)
explains the map-to-script lookup.

## [04] Unbound's stored parties

Version 2.1.1.1 English, MD5 `9cad8e771940e7f7094d13911552cef0`.

In Unbound 2.1.1.1 English, normal battle setup reaches ROM `0x9C7008`. It
reads the 743 trainer headers at `0x23EAC8` through the pointer at ROM
`0xFC00`. The member layouts still use eight or sixteen bytes, selected by the
header's move/item flags. Stored level is the byte at member `+2`, and species
is the `u16` at `+4`.

The low byte at member `+0` can select a custom spread. The active table is
ROM `0xA5056E`, with ten bytes per entry. The consumer accepts IDs 1 through
141; entry zero is not selected by this range check.

| Offset | Field |
| --- | --- |
| `+0` | Nature, including Hardy at zero. |
| `+1` | One IV value for all six stats. Zero keeps the base IV selected by the builder. A nonzero value is capped at 31. |
| `+2..+7` | EVs in HP, Attack, Defense, Speed, Special Attack, Special Defense order. |
| `+8` | Ball: `0xFE` uses the trainer-class ball table, `0xFF` chooses a random ball from 0-26, otherwise the value is capped at 26. |
| `+9` | Ability choice: 0 hidden, 1 first, 2 second, 3 random normal, 4 random normal or hidden. |

### Unbound's difficulty names

Unbound 2.1.1.1 English stores its battle difficulty in variable `0x50DF`.
The original menu and name reader give the stored values these meanings:

| Stored value | Name | Effect on this trainer builder |
| --- | --- | --- |
| 0 | Difficult | Uses the class base-IV table and applies the selected spread |
| 1 | Vanilla | Skips the spread's EV and IV assignment; ball, nature and ability handling still follow |
| 2 | Expert | Uses the class base-IV table and applies the selected spread |
| 3 | Insane | Enemy parties start with base IV 31 before spread handling |

The visible menu lists Vanilla before Difficult. Its loader and saver swap
the first two positions, so a menu index cannot be used directly as the
stored value. The original name reader at ROM `0x1EC78B8` reads `0x50DF`
through `0x6E568` and chooses the matching text. The introductory setter at
`0x1EC78F4` makes the same 0/1 exchange before calling `0x6E584`.

Class `0x51` on Expert or Insane, and class `0x59` on Expert, use the
adaptive selector at `0xA10E60`. It can replace the stored spread and
change moves. The difficulty name therefore identifies the builder's
selection rules; a fixed table export still does not show every final team.

For the settings path, ROM `0x1EBDCB8..0x1EBDCCA` reads the saved value into
the menu state, and `0x1EBDD62..0x1EBDDE4` converts it to the displayed
position. The save conversion at `0x1EBD976..0x1EBD988` reverses that swap.


All 141 accepted ten-byte entries fit within the ROM and have valid nature,
IV, EV-byte, ball and ability values. Eleven entries deliberately store EV
totals above 510, reaching 1512. Preserve those bytes instead of applying
retail total limits to the original hack data. Stored member selectors also
include values outside 1-141, which do not enter this spread lookup unless the
adaptive selector replaces them.

The older loader at ROM `0x8BFC98` and its sixteen-byte table at `0x8C46C0`
remain in this image. The current normal battle-initialization hook reaches
the ten-byte path above. Use that path when describing normal trainer
creation; the presence of the older bytes does not make them the active normal
table.

The fixed headers cover 742 nonempty trainers and 2200 nonempty stored
members. Trainer 670 slot 3 is an all-zero stored slot. Frontier teams,
adaptive selection, move replacement and later battle setup can change the
final team.

Joey ID 1 points to party ROM `0x7B33B4`, Mirskle ID 6 to `0x7C0008`, and
Aklove ID 700 to `0x2713D8`. These are stored definitions; use the active
builder's selection rules to find the team for a particular battle.

## [05] Crystal Awakening

Version 1.2.8 uses GBC banked trainer groups, not the GBA header formats
below. The group pointer table is ROM `0x399AE` (bank `0x0E`, CPU `0x59AE`),
with 69 checked u16 pointers. Falkner's party begins at ROM `0x39A38`.

Each trainer has a name and party-format byte, then level/species entries with
optional items and moves. `0xFF` ends the party. The original disassembly calls
these resources `data/trainers/party_pointers.asm` and `data/trainers/parties.asm`.
See the [Crystal data section](Pokemon.md#06-crystal-awakening) for the species,
move and graphics tables used with those parties.

## [06] Header and member formats

These layouts describe the stored headers and members in the listed builds.
Byte offsets are within the trainer header. Follow a stored GBA ROM pointer by
subtracting `0x08000000` before reading the image.

For a table with difficulty rows:

```text
header = root + difficulty * rowStride + trainerId * headerStride
```

Here, `trainerId` is the table index after the native loader handles partner
and special IDs. It may differ from the raw script operand. Keep that logical
index separate from a physical slot in the difficulty matrix. Blank difficulty
entries are meaningful; the game's difficulty selector can choose another row.
Do not label every empty row as an absent trainer.

| Format | Header bytes | Name offset | Party count | Party pointer |
| --- | --- | --- | --- | --- |
| A36 | 36 | +19, 11 bytes | byte +32 | u32 +4 |
| B40 | 40 | +19, 11 bytes | byte +32 | u32 +4 |
| C48 | 48 | +23, 11 bytes | byte +36 | u32 +8 |
| D52 | 52 | +31, 11 bytes | byte +43 | u32 +8 |
| E56 | 56 | +31, 13 bytes | byte +45 | u32 +8 |

Names may contain a runtime substitution token instead of literal text. A
substitution token is not a corrupt name. Where present, the pool-size byte
follows the party-count byte. A stored pool may contain more members than the
final selected team. Read the complete candidate pool before applying its
selection rules.

### Format A36

Emerald Seaglass 3.0 uses 32-byte members; Lazarus v2 uses 36-byte members.
Both tables contain 855 headers. Their native code references the table root
and name fields directly. They do not use the multirow address formula here.

Lazarus header +33 is the pool size; the u16 at +34 selects its pool rule.
Its 263 nonzero pools contain up to 16 candidates. Read the greater of the
party and pool counts to include all 2,874 stored members. See the
[pool fields and lead/ace tags](#08-trainer-pools-and-selection-tags).
Seaglass's adjacent +33 byte remains padding in this layout.

### Format B40

Dreamstone's provided build has three difficulty rows of 855 headers. The row
stride is `0x8598`, read from native literal ROM `0xAD88`; the table root is
loaded from `0xAD8C`. The native access at `0xAD3C..0xAD58` multiplies the
trainer ID by 40 and adds the selected difficulty row. Members are 36 bytes.

### Format C48

Hearth 0.1.22 uses three rows of 856 headers, row stride `0xA080`. Its native
access at ROM `0x65D6..0x65E6` computes that difficulty stride and reads the
root literal at `0x6650`.

HLW 0.3.19 uses two stored rows of 889 headers, row stride `0xA6B0`; native
literals at ROM `0x63D0` and `0x63D4` give the stride and root. Keep its row
indexes separate from the three-mode naming used in other games. Both use
36-byte member records.

### Format D52

Heart & Soul 2.0.4 has three rows of 631 headers, row stride `0x802C`. Native
literals at ROM `0x7D68` and `0x7D6C` supply that stride and the root.

SoulGold 1.1.4 has three rows of 1,164 headers, row stride `0xEC70`. Its
native stride/root literals are ROM `0x9FB0` and `0x9FB4`. Its members are 40
bytes, whereas Heart & Soul's are 36. The SoulGold member's extra held-item
slot moves the ability and level fields; do not decode it with the other
layout.

### Format E56

Wishes of Tomorrow 1.2.5 has three rows of 896 headers, row stride `0xC400`.
The native access at ROM `0x7D6A..0x7D84` computes `difficulty * 49 * 1024`
and reads the table root from `0x7E0C`. Members are 36 bytes.

### Member fields

| Field | 32 / 36-byte members | SoulGold 40-byte members |
| --- | --- | --- |
| Nickname pointer | u32 +0 | u32 +0 |
| EV-array pointer | u32 +4 | u32 +4 |
| Packed IV data | u32 +8 | u32 +8 |
| Four moves | four u16 values +12..19 | four u16 values +12..19 |
| Species | u16 +20 | u16 +20 |
| Held item(s) | u16 +22 | two u16 slots +22/+24 |
| Ability | u16 +24 | u16 +26 |
| Stored level | byte +26 | byte +28 |
| Ball | byte +27 | byte +29 |
| Friendship | byte +28 | byte +30 |
| Nature, gender, shiny | byte +29: nature bits 0-4, gender bits 5-6, shiny bit 7 | byte +31, same bits |
| Tera type, Gigantamax, Dynamax request | byte +30: Tera bits 0-4, Gigantamax bit 5, Dynamax request bit 6 | byte +32, same bits |
| Per-build flag | byte +30 bit 7: Wishes Shadow; stored zero in the other six 32/36-byte builds | byte +32 bit 7: explicit-moves flag |
| Dynamax level | low nibble of byte +31 | low nibble of byte +33 |
| Selection tags | u32 +32 in 36-byte members; absent from Seaglass 32-byte members | u32 +36 |

The packed IV word uses HP bits 0-4, Attack 5-9, Defense 10-14, Speed 15-19,
Sp. Attack 20-24 and Sp. Defense 25-29. The party builder ignores input bits
30-31.

The tail fields belong to the exact builds listed above. Seaglass's 32-byte
member ends after the Dynamax-level byte. The 36-byte format adds a tag word
at `+32`. SoulGold's extra held item shifts its tail by two bytes; its tag
word is aligned at `+36`, after two padding bytes.

Wishes of Tomorrow uses member `+30` bit 7 for Shadow Pokemon. Its native
creator tests that bit and sets the Shadow field. It is set in 20 stored
member slots in this build. SoulGold instead uses member `+32` bit 7 as
`hasExplicitMoves`; the native move builder tests it before deciding whether
an all-zero move array should use automatically chosen moves. That bit is set
in 1,078 stored member slots. Do not reuse the same bit label across these
games.

The native party creators read ball, friendship, packed nature/gender/shiny,
Tera/Gigantamax settings and the Dynamax-level nibble at these positions.
Later handling of a request depends on the battle mode and the mechanics
enabled in that build. The trailing `tags` word controls candidate selection.
Lazarus stores lead/ace tags in 176 members: 71 lead values and 105 ace values.
The six other tag-bearing builds store zero throughout their member tables.
The [pool selector](#08-trainer-pools-and-selection-tags) gives the bit meanings
and the native readers for each build.

Across all eight builds, the 16,674 header-referenced member slots have nature
values 0-24 and Dynamax levels 0-10. Counts include repeated references to
shared party data; they are not counts of unique Pokemon.

The reference [expansion definitions](https://raw.githubusercontent.com/rh-hideout/pokeemerald-expansion/expansion/1.9.0/include/data.h)
explain the older unified member layout. The
[Heart & Soul 2.0.4 definitions](https://raw.githubusercontent.com/PokemonHnS-Development/pokehns-expansion/Release-v2.0.4/include/data.h),
[SoulGold definitions](https://raw.githubusercontent.com/Eemeliri/soulgold/master/include/data.h)
and [Wishes definitions](https://raw.githubusercontent.com/jmaloney95/Wishes-Game/master/include/data.h)
show the difficulty-indexed design. These are format references. The numeric
roots and row sizes above were established from the matching local images and
native code, rather than copied from a newer source build.

### ROM versions

Use these MD5 hashes to select the matching layout. A shared game title does
not make offsets interchangeable.

| Build | MD5 |
| --- | --- |
| Pokémon Emerald Seaglass, v3.0 | `fe5f3a1995ca8bb26c68b5f74360d798` |
| Pokémon Lazarus, v2 | `65581ef54ca858242db11429f469295f` |
| Pokémon Dreamstone Mysteries, Provided build | `9accb8a1e8cec1c263575679aa0de502` |
| Pokémon Hearth, v0.1.22 | `136ad124515896e9e219d7c1a2faa9ca` |
| Pokémon HLW, v0.3.19 | `781e971b406c305ea07e13ed1e259c50` |
| Pokémon Heart & Soul, v2.0.4 | `78e11918ad1f07e5d86515721139bec7` |
| Pokémon SoulGold, v1.1.4 | `e89879f18b7b99139aa449601efc281f` |
| Pokémon Wishes of Tomorrow, v1.2.5 | `0ac1ca7c2e9a9006d71a5251d3afcf62` |


### Classic format F40

Clover 1.3.3 and Odyssey 4.1 use ROM `0x23EAC8` for their 743-header spans.
Elysium Part B 2.5.0 uses the same root for IDs 0..741. Glazed 9.1.0 uses ROM
`0x310030` for IDs 0..848. Their native readers select the roots in their own
images; use the hashes below to choose the matching layout.

| Header field | Offset |
| --- | --- |
| Party-format flags | byte +0 |
| Name | +4, 12 bytes |
| Party count | byte +32 |
| Party pointer | u32 +36 |

The stored parties use eight bytes per member without custom moves and 16 with
custom moves. Species is u16 +4; the native readers use the stored level from
byte +2. The adjacent byte's meaning is build-specific. When held items are
present, the item is u16 +6. Four custom move IDs begin at +6 without an item
or +8 with an item. Packed IV, level or nature rules must still be read from
that game's loader.

Elysium B has four species-zero slots and retains ID 742 with a count of 200
outside the ordinary header span. Glazed's Mewtwo entry, ID 849, points to
live RAM `0x02021DC4` for its party. Read that party from the runtime record
rather than treating the pointer as a ROM offset.

- Pokémon Clover, v1.3.3: MD5 `11de281e6d25ab281169588763d3bd2f`.
- Pokémon Odyssey, v4.1: MD5 `c2f1f0d5a1659c05e2686c23a448b48c`.
- Pokémon Elysium: Part B, v2.5.0: MD5 `fdec9ab03f8c165872ad22ba2277fce2`.
- Pokémon Glazed, Unofficial v9.1.0: MD5 `9b6cb066345ac85122ffcb6af8309335`.


### Gaia, Sunset and Eclat Pourpre

These three exact images also use the classic 40-byte headers and 8/16-byte
party variants. In each image, IDs 0..742 were checked: one dummy header and
742 headers with parties. This is a checked region, not a proven hardcoded
maximum trainer ID. Native party code reads the pointer at +36 and selects the
member size from the header flags.

| Build | Root | Native root literal | Referenced member slots | MD5 |
| --- | --- | --- | --- | --- |
| Gaia 3.2 | `0x23eac8` | ROM `0xfc00` | 1,834 | `bc7ef5d26a4523e88ab52a0ad1cfdf4a` |
| Sunset 1.0.5 | `0x23eb14` | ROM `0xfc14` | 1,868 | `2667aee4769f74249dafa48a2bbe481f` |
| Eclat Pourpre 2.0.1 | `0x238ed4` | ROM `0xfb70` | 1,970 | `0af3fcfe67525183ea36753659feae1c` |

All referenced party pointers and record bounds were checked. Eclat has 50
slots whose species ID is zero; 19 also have a zero stored level. The [replacement hooks](#eclat-pourpre-species-selection) select species
and levels in specific battle contexts. An ordinary path can still pass
the stored zero to the creator.


### Eclat Pourpre species selection

Version 2.0.1, MD5 `0af3fcfe67525183ea36753659feae1c`.
SHA256 `9d7b78c11dc037b78d6cf7f6a2199106171770e936b539fb1ae031c79a8d99c6`.
The trainer headers remain at ROM `0x238ED4`, with 40 bytes per header.

Fifty of the 1,970 referenced member slots store species zero. Two native
hooks can replace the stored species before creation. They apply according
to battle context, not a test for species zero.

| Stored slots | Format | Stored level |
| --- | --- | --- |
| Trainers 16-22, all three slots | Flag 0, eight bytes | 100 |
| Trainers 59-62 and 725, slots 1-2 | Flag 0, eight bytes | 100 |
| Trainers 446-448, slots 1-5 | Flag 3, sixteen bytes | 0 |
| Trainer 663, slots 2-5 | Flag 3, sixteen bytes | 0 |

Slots are counted from zero. The last two rows account for 19 entirely
zero member records. Their stored bytes alone do not identify a reachable
opponent or establish a general species-zero rule.

#### Ascension Combat

The Ascension scripts set flag `0xF03C` at ROM `0xFF84C0` and clear it when
leaving at `0xFF7AD8`. The adjoining exit text at `0xFF7B10` names
`ASCENSION COMBAT`. For flag-0 parties, the hook at `0x981300` checks this
flag first. When set, it replaces the species using the following pool:

- ROM `0x86F200` holds 805 u16 National Pokédex numbers, ending before
  `0x86F84A`.
- RAM `0x0203C2E3` selects a 161-entry starting block. The ascent scripts
  write values 0 through 4 as the player changes floors.
- For values 0, 1, 2 and 4, the index is `floor * 161 + random(161)`.
- Value 3 uses `3 * 161 + random(161) + random(161)`. It therefore reaches
  321 entries with a weighted distribution, rather than choosing uniformly
  from a single 161-entry block.

Here, `random(n)` is the game's 16-bit random result modulo `n`.
Helper `0x9813C8` performs this selection, then `0x430D8` converts the chosen
National number to the internal species ID. All 805 numbers resolve to
nonzero species in this image. Their National numbers range from 1 to 807;
the resulting internal IDs range from 1 to 860.

This path keeps the member's stored level byte and bypasses the ordinary
save-option level adjustment. It does not take the zero-level flag-3
records through the Ascension hook.

#### Tour de Combat (destination 3:65)

RAM `0x02031DBC` is the warp destination: group at +0, map number at +1.
The native warp-copy routine moves this record into the saved location.
The map directory at ROM `0x34CAF8` selects header `0x34B184`; its section
byte at +20 is `0xA7`. The original name getter at `0xC4FF0` subtracts
`0x58` and indexes the pointer table at `0x3EA268`, reading `TOUR DE COMBAT`
from ROM `0x3E765C`.

When the destination contains group 3 and map `0x41` (65), the hooks at
`0x981300` and `0x981500` select a species for flag-0 and flag-3 members
respectively.
The Ascension flag check takes priority in the flag-0 hook.

Let `c` be the progression byte at RAM `0x0203C1C9`. The selection is:

```text
tier = min(c // 5, 9)
index = tier * 73 + random(148)
species = convert(pool[index])
level = max(50, highest player-party level)
```

The player level is the maximum of six stored level bytes, at RAM
`0x020242D8 + slot * 100`. These hooks do not test species or egg status
while taking that maximum. The tier windows overlap: the last one spans
pool indices 657 through 804. Helpers `0x98138C` and `0x981574` choose the
species; the surrounding hooks choose the level.

On an ordinary branch with neither override selected, a stored zero remains
zero at the creation call. A separate save option subtracts
`floor(stored level * 20 / 100)` on this ordinary path. The original code
therefore supports generated
opponents in these specific contexts; it does not make every zero-filled
record a universal random-opponent definition. Custom moves and later battle
setup still follow the selected party format.

### Clover

Clover 1.3.3 uses the trainer headers at ROM `0x23EAC8`. A member's stored
level is one byte at `+2`. Values through 100 are direct levels. For the
normal encoded range 192-209, subtract 200 to get the offset from the highest
current player-party level. Clamp the result to 40-100. For example, stored
195 means five levels below the highest party member, with a minimum of 40.
The native helper is at ROM `0x88DA82`.

There are 899 stored members in that normal encoded range. A separate stored
value 115 occurs in trainer 734's header-referenced data. Do not count that
one as a normal relative-level definition.

Some trainer IDs replace the header party pointer before creating each member.
ROM `0x115A8` jumps to the selector at `0x2B7C20`, which chooses one
sixteen-byte row using `Random() & 255`:

| Trainer IDs | Native pool root | Indexed span |
| --- | --- | --- |
| 736, 737, 741, 742 | `0xEC56E4` | 256 rows, ending before `0xEC66E4`. |
| 734 | `0xEC8454` | 256 possible row addresses, ending before `0xEC9454`. |
| 735 | `0xEC9454` | 256 possible row addresses, ending before `0xECA454`. |

All 256 rows of the shared `0xEC56E4` pool pass ordinary species/level checks
and store level 50. The two other indexed spans fit within the ROM, but at
least 220 and 225 rows respectively fail even the conservative species range
1..4095 and level range 1..100. Those are proven selector destinations, not
complete validated team lists. The header pointer alone also cannot establish
which team these IDs create. This does not establish whether a particular
encounter is reachable in normal play.

The custom item-and-moves creator at ROM `0xA9A920` uses the low byte at
member `+0` as an index into sixteen-byte stat presets at `0xF01000`:

| Preset byte | Field |
| --- | --- |
| +0 | Nature; nonzero constrains the generated personality to that nature. |
| +1 | Hidden Power condition. Zero skips it; otherwise the low five bits give the requested type. |
| +2..+3 | Not read as preset fields by the three traced consumers below. |
| +4 | Uniform IV value. |
| +5..+10 | Six EV bytes: HP, Attack, Defense, Speed, Sp. Atk, Sp. Def. |
| +11 | Ball. |
| +12 | Ability selector; 0..3 select the species' four ability slots, and a larger value is an explicit ability ID in this creator. |
| +13 | Friendship. |
| +14 | Optional nickname index; nonzero selects a twelve-byte name using index minus one. |
| +15 | Not read as a preset field by the three traced consumers below. |

Member `+1` bit 7 requests shiny appearance. The creator copies it through
custom mon field `0x59`; palette readers at `0x44110..0x4411A` and
`0x44190..0x4419A` then select the normal palette table `0x23730C` or shiny
table `0x2380CC`. The flag is set in trainer 345 slot 5, trainer 420 slot 0,
and trainer 708 slot 2. Slots start at zero.

Preset IDs 0..239 are populated; IDs 240..255 are all `0xFF`. Bytes +2, +3
and +15 are zero in the populated rows. The current creator `0xA9A920`,
battle-pool converter `0x2C2FC4`, and older creator `0xF02000` do not read
those bytes as preset fields. This does not establish that no other code can
inspect them.

Eleven stored members under trainer IDs 738 and 739 refer to preset 255.
Preserve those references; the all-FF row does not provide an ordinary
nature/IV/EV preset. Their presence alone does not establish that either
trainer is reached in normal play. The member's preset index and shiny flag
are separate fields, so reading their first two bytes as a retail u16 IV
value would misinterpret the record.

The native level rule agrees with the broad scaling behavior described in the
[official Clover FAQ](https://poclo.net/faq).

### Radical Red 4.1

Radical Red 4.1's three alternate trainer directories use sixty-byte headers
at ROM `0x11259DC` (40 entries), `0x1126340` (108 entries) and `0x112C9B4`
(153 entries). Together they reference 1472 members. These members are 28
bytes each:

| Offset | Field |
| --- | --- |
| `+0` | Species, `u16`. |
| `+2` | Nature byte. |
| `+3` | Ball byte. `0xFF` chooses a random ball; ordinary values are capped at 26. |
| `+4` | Packed `u32` IVs: six five-bit fields in HP, Attack, Defense, Speed, Special Attack, Special Defense order. The creator does not read the upper two bits. |
| `+8..+13` | Six EV bytes in the same stat order. Flags `0x1032` or `0x1033` skip copying these EVs. |
| `+14` | Held item, `u16`. |
| `+16..+23` | Four moves, each `u16`. |
| `+24` | Team-type byte; zero in all 1472 members. This fixed-party creator does not read it. |
| `+25` | Packed flags, described below. |
| `+26` | Stored level or level-control code. |
| `+27` | Initial status byte, copied to the live status word. Stored nonzero cases are three burns (`0x10`) and one poison (`0x08`). |

At member `+25`, bit 0 forces shiny appearance and bits 4-5 choose the
ability: 0 hidden, 1 first, 2 second. The matching CFRU structure names
bits 1, 2 and 3 as singles, doubles and doubles move modification, and
bit 6 as Gigantamax. Bit 6 and the spare bit 7 are zero throughout these
three directories. The fixed-party creator directly consumes the shiny
and ability fields; the battle-format fields belong to the wider spread
selection code. See the public [CFRU spread definition](https://github.com/Skeli789/Complete-Fire-Red-Upgrade/blob/master/include/new/frontier.h).

The level builder reads `+26` and handles codes through a native jump table.
Let `B` be the result of ROM `0x1076EB4`, which finds the highest player-party
level, skips eggs, and subtracts two when Game Clear (`0x82C`) and Hardcore
(`0x1034`) are both clear. Code 101 means `B - 2`; 102 means `B - 1`; 103 means `B`; and 104 means
`B - 3`. Flag `0x90E` replaces the stored value with `B`. Flag `0x1064` sets
level 1. After that, flag `0x1033` applies `max(1, level - 3)`. The stored
byte 250 therefore must not be published as a guaranteed final battle level.

Within each sixty-byte header, `+3` is the battle-mode byte, `+8` is the `u32`
trainer ID, `+16` is the party pointer, and `+44` is the `u16` member count.
Mode 1 enables a double battle when the player has more than one viable party
member. Across all 301 headers, `+0..+2` contain `14,0,0`, `+4..+7` are zero,
`+12` holds `0x090F82A8`, and all bytes `+20..+43` and `+46..+59` are zero.
The fixed-opponent creator does not read the retained name pointer at +12.
The [shared partner layout](#the-retained-pointer-at-header-12) explains
that field; the opponent name still comes from the normal trainer lookup.

ROM `0x107B624` selects these directories before falling back to the
forty-byte trainer table. Flag `0x1065` enables the 108-entry search; flag
`0x1066`, or the enemy-side `0x1034` branch, enables the 153-entry search. The
40-entry directory is searched for enemy parties or trainer
39. Earlier flag `0x1042` and `0x104B` branches handle specific trainer
IDs separately. The [original mode menus](#mode-flags-in-radical-red-41) name the difficulty,
simulator and special-battle flags in this exact image.

All 1472 members fit within the image and have valid stored species, nature,
ball, item, move and EV-byte ranges. Some original EV totals exceed 510, so
total-EV caps should not be used to reject or rewrite them.

### Mode flags in Radical Red 4.1

These names come from the menus and scripts in the same 4.1 image, SHA256
`679d112cdfe699c2793d82c7e7999ac9dfca9e222ad5a85d4f8f1e457cd0283f`.
The numbers remain useful when following the native party selector.

| Flag | Meaning | Original script connection |
| --- | --- | --- |
| `0x82C` | Game Clear | [Original utility-menu setter](#radical-reds-game-clear-and-level-scaling-flags) |
| `0x90E` | Trainer-level scaling | Battle simulator sets it at `0x104EA51`, before the trainer-battle command |
| `0x1032` | Minimal Grinding Mode | Set at `0x104F214`, followed by its confirmation message |
| `0x1033` | Easy Mode | Set at `0x104F18D`, followed by its confirmation message |
| `0x1034` | Hardcore Mode | Set at `0x104F10C`, followed by its confirmation message |
| `0x103C` | Restricted Mode | Set at `0x104F085`, followed by its confirmation message |
| `0x1065` | Normal option in the battle simulator | Confirmation prompt at `0x104EA26`; set at `0x104EA3C` |
| `0x1066` | Hardcore option in the battle simulator | Confirmation prompt at `0x104E9F7`; set at `0x104EA0D` |
| `0x1042` | Puzzle-battle setup | The Move Maniac's Puzzle Battle script sets it at `0x1051D41`; the party selector handles trainer IDs 6 and 7 |
| `0x104B` | Metronome wager battle | The original wager dialogue at `0x1104003` describes Metronome-only teams; its battle script sets the flag at `0x10467DC` |

The Hardcore menu also enables Minimal Grinding Mode. Easy and Restricted
selection clear the Hardcore flag. The Normal option clears Easy,
Hardcore and Restricted; its flag block does not clear Minimal Grinding.
These menu choices explain why several flags can affect one opponent.

For the fixed 28-byte parties, Easy and Minimal Grinding skip the stored
EVs. Easy also applies the final three-level reduction. Hardcore selects
its alternate enemy teams. The simulator has its own Normal and Hardcore
flags, so selecting its Normal option is separate from changing the save's
main difficulty.

### Radical Red's Game Clear and level-scaling flags

In Radical Red 4.1, `0x82C` is the Game Clear flag. The original flag utility
menu loads the label `Game Clear` from ROM `0x10F64CF` at script
`0x1059123`. Its native call at `0x1059166` reaches routine `0x10886C4`.
Option 1 sets `0x82C` through the game's `FlagSet` function at `0x6E680`.
This identifies the stored flag; that utility option alone does not locate
the normal story event that first sets it.

Flag `0x90E` requests trainer-level scaling. The battle simulator sets it at
script `0x104EA51`, immediately before its trainer-battle command at
`0x104EA54`. The fixed-party creator uses the player-level reference in
place of the stored level when this flag is set. The reference helper's
two-level adjustment still depends on the Game Clear and Hardcore flags.
The matching [CFRU setting](https://github.com/Skeli789/Complete-Fire-Red-Upgrade/blob/master/src/config.h)
names `0x90E` as `FLAG_SCALE_TRAINER_LEVELS`; the original simulator script
and compiled creator confirm that role in this image.

### The retained pointer at header +12

The three sixty-byte alternate directories retain CPU ROM pointer
`0x090F82A8` at header +12, or ROM file offset `0x10F82A8`. This points to the encoded name `Xan`, not a behavior routine or
another party. The same 60-byte layout is used by raid partners, whose
native name getter at ROM `0x109A42C` selects the partner array at
`0x1134178`, multiplies by 60 and reads the name pointer at +12. Its
ordinary class-name fallback and the +12 read are visible at
`0x109A51A..0x109A524`.

The shared [partner structure](https://github.com/Skeli789/Complete-Fire-Red-Upgrade/blob/master/include/new/frontier.h)
also names +12 as the name pointer. For the 301 alternate opponent headers,
the fixed-party selector and creator do not use this field. Its retained
name should therefore not replace the opponent name from the normal trainer
lookup.

### Dark Rising Kaizo

MD5 `923609e3ff562cbed0ff9c4aae7618bc`.

Dark Rising Kaizo still reaches the ordinary party creator at ROM `0x112E0`,
using the forty-byte trainer headers at `0x23EAC8`. That creator indexes the
requested ID directly and does not impose a global 743-header limit. Keep the
verified header runs separate from records that do not form ordinary parties.

| Trainer ID | Stored definition |
| --- | --- |
| 19 | Two members, pointer `0x7E7034`; the pointed bytes do not decode as ordinary species/level records. |
| 25 | Five members with custom items/moves, pointer `0x7E7048`; the same format checks fail. |
| 299 | Four members, pointer `0x23B5A8`. The first two slots are all zero; the next two contain species 24 and 128 at level 42. |
| 742 | Stored count 200 and a pointer outside this ROM. Do not extend a validated run through this record. |

IDs 19 and 25 cannot be described as unused solely from those fields. This
image contains formatted `trainerbattle` commands for ID 19 at ROM `0x838F0B`
(double-battle mode 4), and ID 25 at `0x8626F1` and `0x875F98` (single-battle
no-introduction mode 3). Their text pointers are within the image. The native
command handler at `0x6C2C4` calls `0x80228`; modes 3 and 4 copy the supplied
trainer ID without the rematch conversion used by modes 5 and 7. These
commands are evidence of script references, not proof that every script is
reachable in play.

Trainer IDs can also come from variables or script helpers. Keep ID 299's
two zero slots in the stored record; the record itself does not mark them
as unused. The [FireRed battle setup source](https://github.com/pret/pokefirered/blob/master/src/battle_setup.c)
supplies the mode names, while this build's native handler supplies the ID
behavior.

## [07] Trainer levels and team selection

A script's trainer ID, a difficulty-table row and a selected team are three
separate values. First follow the ID into the header, then follow the
builder's difficulty and selection branches. Some builds retain a standard
FireRed table while using another directory for the actual battle.

A stored level can also be a control value. Clover uses relative levels; Elite
Redux applies a signed adjustment; Radical Red has special level controls.
Their build sections explain the native rules. Do not display those bytes as
ordinary levels without applying the matching rule.

Emerald Rogue generates teams from species subsets and move presets. Crown has
static unit pools and generated-team entries. These paths do not imply one
fixed party for each trainer header.

Use the [build lookup](#02-build-lookup) to select a layout and the
[per-game formats](PokemonTrainerBuilds.md) for the game's team builder.

## [08] Trainer pools and selection tags

### Lazarus's trainer pools

Lazarus v2 uses 855 headers at ROM `0x5DA84C`, with 36 bytes per header.
Header +32 is the final party size, +33 is the available pool size, and the
little-endian u16 at +34 selects a 20-byte rule record at `0x572C0C`.
A nonzero pool size enables the shuffled pool path. To read all stored
candidates, follow the header's party pointer for the greater of the party
size and pool size, using 36 bytes per member.

There are 263 headers with nonzero pools, containing up to 16 candidates.
The complete stored span contains 2,874 distinct members, including 669
candidates beyond the final-party counts.

Member +32 is a little-endian u32 selection-tag word:

| Bits | Meaning in the native selector |
| --- | --- |
| 0 | Lead candidate: preferred for slot 0, and slot 1 when battle flags bit 0 is set. |
| 1 | Ace candidate: preferred for the final slot, and the penultimate slot when battle flags bit 0 is set. Lead selection runs first where the positions overlap. |
| 2..7 | Rule-controlled categories. A required category is preferred; its remaining-member counter can remove further candidates after a pick. |
| 8..31 | No category test in the traced eight-category selector. All stored words leave these bits clear. |

The stored values are zero in 2,698 members, 1 in 71 members and 2 in 105
members. Ordinary middle picks avoid the lead and ace bits. The selector
falls back to other eligible candidates if a preferred role is unavailable;
the tag does not promise a fixed battle order by itself.

The 20-byte rule record has these fields:

| Offset | Meaning |
| --- | --- |
| +0 | Nonzero removes candidates with the chosen species ID. |
| +1 | Zero also removes candidates sharing the chosen species' national Dex number; nonzero allows those forms to remain. |
| +2 | Nonzero enables the held-item clause for candidates carrying an item. |
| +3 | Item-exception branch. Zero removes matching held items. Nonzero skips chosen item IDs 520 and 523; otherwise it removes all remaining candidates carrying any nonzero item. Both stored rule records set this byte to zero. |
| +4..+11 | Eight remaining-member counters, one per category bit. |
| +12..+19 | Eight required-category bytes. Nonzero marks a category still needed by the team. |

A counter of zero is unlimited; `0xFF` forbids that category. Picking a tagged member
turns counter 1 into `0xFF`, decrements a larger finite counter and clears
that category's required byte. Candidates matching an exhausted category are
then removed. Stored headers select rule 0 in 849 cases and rule 1 in six.

The current creator calls selector `0x812FC` at `0x81AD4`. Its lead, ace and
middle tag reads are `0x813E2`, `0x815C4` and `0x81366`; rule updates and
candidate removal are at `0x81474..0x81488` and `0x814E6..0x814EE`.
The public [trainer pool code](https://github.com/rh-hideout/pokeemerald-expansion/blob/master/src/trainer_pools.c)
and [tag definitions](https://github.com/rh-hideout/pokeemerald-expansion/blob/master/include/trainer_pools.h)
explain the lead/ace terminology. The offsets, counts and older rule layout
above come from Lazarus v2's compiled reader.

### Pool readers in the other unified formats

The following builds retain native lead/ace/category selectors. Their
stored trainer headers all have pool size zero, and all stored member tag
words are zero. This establishes format support, without claiming their
ordinary trainer definitions use tagged pools.

| Build | Pool routine | Lead / ace / middle word reads | Member tag offset |
| --- | --- | --- | --- |
| Dreamstone Mysteries, provided build | `0x20DBF4` | `0x20DBA8` / `0x20DA48` / `0x20DAF8` | +32 |
| Hearth v0.1.22 | `0x1FF5F0` | `0x1FF59C` / `0x1FF416` / `0x1FF4DA` | +32 |
| HLW v0.3.19 | `0x20340C` | `0x2033C0` / `0x203260` / `0x203310` | +32 |
| Heart & Soul v2.0.4 | `0x22F168` | `0x22F11C` / `0x22EFBC` / `0x22F06C` | +32 |
| SoulGold v1.1.4 | `0x26CF0C` | `0x26CEC0` / `0x26CD60` / `0x26CE10` | +36 |
| Wishes of Tomorrow v1.2.5 | `0x222F4C` | `0x222F00` / `0x222DA0` / `0x222E50` | +32 |

These games keep their existing header and member sizes. Seaglass has
32-byte members and no trailing tag word in this format; Lazarus's header
+33 meaning must not be copied onto Seaglass's padding byte.
