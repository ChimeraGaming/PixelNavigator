# Pokemon trainer data - Game formats

[Trainer lookup](PokemonTrainers.md#02-build-lookup) | [Other Pokemon data](Pokemon.md) | [All games](../GameDataIndex.md)

Each section follows one build's trainer data back to the records and native
code that read it. Fixed parties, difficulty choices and generated teams are
identified separately. Use the [trainer lookup](PokemonTrainers.md#02-build-lookup)
for all 31 profiles and the other documented layouts.

Table locations are ROM file offsets. Stored GBA pointers and explicitly
labelled CPU addresses use the game's address space. Field offsets count bytes
from the start of the header or member, as stated. All multibyte values are
little-endian. The hashes identify the matching game images.

## Contents

- [01] [Mariomon](#01-mariomon)
- [02] [Elite Redux](#02-elite-redux)
- [03] [Elysium Part A](#03-elysium-part-a)
- [04] [Emerald Rogue](#04-emerald-rogue)
- [05] [Evolved](#05-evolved)
- [06] [Hyper Emerald](#06-hyper-emerald)
- [07] [Monomyth](#07-monomyth)
- [08] [Odyssey II](#08-odyssey-ii)
- [09] [Palimpsest](#09-palimpsest)
- [10] [Team Rocket Edition](#10-team-rocket-edition)
- [11] [Water Blue](#11-water-blue)

## [01] Mariomon

Version: v1.5.1 Anniversary. MD5 `0b1ea12c364366c69b0393e74bff864a`. SHA-256
`11b8e7d582276cde05f6df8ed636afadd265315db2b6665406c636c445eb45f3`.

The original trainer headers start at ROM `0x417360`. Each header is 44 bytes.
There are 758 stored slots, IDs 0..757, ending before `0x41F5A8`. This
includes an empty ID 0, 480 all-zero stored slots and 277 headers with a
default party. The all-zero ranges are 78, 173, 200, 227-236, 260-269 and
292-748. Keep those gaps when looking up a trainer ID.

| Header field | Offset |
| --- | --- |
| Decision flags | `+0`, u32 |
| Default party pointer | `+4`, GBA ROM pointer |
| Class / encounter music and gender / picture | `+16` / `+17` / `+18` |
| Name | `+19`, eleven bytes of inline game text |
| Double-battle request | `+30`, bit 0 |
| Default / first alternate / second alternate counts | `+31` / `+32` / `+33`, bytes |
| First / second alternate party pointers | `+36` / `+40`, GBA ROM pointers |

### Member record and team selection

Each member is 32 bytes:

| Bytes | Field |
| --- | --- |
| +0..3 | Optional nickname pointer |
| +4..7 | Optional pointer to six EV bytes: HP, Attack, Defense, Sp. Attack, Sp. Defense, Speed |
| +8..11 | Six packed IVs, five bits each in the low 30 bits |
| +12..19 | Four u16 moves |
| +20..21 | Species u16 |
| +22..23 | Held item u16 |
| +24..25 | Ability ID u16, matched against the species' three ability IDs |
| +26 | Stored level byte |
| +27 | Ball override; zero uses the trainer-class ball |
| +28 | Friendship byte, including zero |
| +29 | Packed nature, gender and shiny requests |
| +30..31 | Alignment bytes, zero throughout the checked members |

At +29, bits 0..4 are a nature code: zero preserves the generated choice;
values 1..25 request nature ID `code - 1`. Bits 5..6 use 1 for male, 2 for
female, and otherwise preserve the generated choice. Bit 7 requests a shiny.
The 1,030 declared slots contain 136 male requests, ten female requests and
ten shiny requests. The IV word stores HP in bits 0..4, Attack 5..9, Defense
10..14, Speed 15..19, Sp. Attack 20..24 and Sp. Defense 25..29. Bits 30..31
are not copied by the native setter. All stored high bits and alignment bytes
are zero.

For one opponent, flag `0x29` selects the first alternate when its count is
nonzero. Otherwise flag `0x885` selects the second alternate when its count is
nonzero; otherwise the default applies. The native reader is at ROM `0x3D060`
for counts and `0x3D11C` for pointers. With two opponents, the count path
first limits the default count to three; follow the later pointer selection
separately.

Script helpers set or clear `0x885` according to progression flags `0x869` and
`0x86A`, including the helper at `0x2CEEB1`. It is a script-controlled team
selector. Flag `0x29` also chooses the level-reference table: ROM `0x81D846`
when set or `0x81D83C` when clear. Variable `0x40FD` supplies the index and
routine `0x123E70` writes the result to variable `0x800D`.

The native header reader at ROM `0x3D4B8` multiplies a trainer ID by 44, loads
the original root through literal `0x3D4EC`, and calls the builder. The
builder selects alternate pointers at `0x3D134` and `0x3D152`, indexes members
by 32 at `0x3D160`, and reads the byte level at `0x3D202`. For a concrete
script example, the trainer-battle command at `0x2D00AA` uses ID 104, whose
header contains WARIO.

The [Mariomon translation
project](https://github.com/alexandrelt44/super-mariomon-ptbr/releases)
independently identifies the source version by SHA-1
`831fe0f97301f17b24a9cd4a64ef0520835c4dde`, which matches this ROM. Its tools
supplied version and text-table leads; the trainer locations above were
checked in the original binary.

### Mariomon's double-battle request

For Mariomon v1.5.1 Anniversary, trainer header `+30` bit 0 requests a double
battle. The other bits are zero in all 758 stored headers; 36 headers have
this bit set.

After the party builder returns, native code at ROM `0x3D4D0..0x3D4E2`
checks `(battleFlags & 0x043F0908) == 8`. When that condition holds, it
merges header `+30` bit 0 into battle flags bit 0 at RAM `0x02024B5C`.
Other battle contexts leave the flags unchanged. The header byte is therefore
a request handled by this trainer setup path, rather than an unconditional
change to every battle type.

## [02] Elite Redux

Version: 2.65 Beta 2. MD5 `5cfc389c1e6849dc7aa76093aa5c619e`. SHA-256
`d86e6ac909e4abdef9159ed20b75a684a9b2ee2fe874f388122e00a5749d2d37`.

Trainer headers start at ROM `0x9A2FFC`, with 932 slots of 56 bytes, ending
before `0x9AFBDC`. The native name/class lookup guards IDs against 932. Names
are behind a GBA ROM pointer at header `+4`; they are not inline text.

### Elite Redux's difficulty names

Elite Redux 2.65 Beta 2 stores its difficulty in the high nibble of save
block 2 byte `+0xC89`. The pointer to that block is at RAM `0x03003410`.
The original menu and name reader use these values:

| Saved value | Name | Header count / party pointer | Stored EVs |
| --- | --- | --- | --- |
| 0 | Easy | `+24` / `+28` | Skips copying the stored EV bytes |
| 1 | Ace | `+24` / `+28` | Copies member `+17..+22` |
| 2 | Elite | `+32` / `+36` | Copies member `+17..+22` |
| 3 | Hell | `+40` / `+44` | Copies member `+17..+22` |

Easy and Ace share the default party pointer, but differ in EV handling.
Hell also adds five levels when flag `0xB4B` is set, subject to the level
limits in the member-level rules below.

The original name reader at ROM `0x172640` selects Easy Mode, Ace Mode,
Elite Mode or Hell Mode from that same saved nibble. The introductory
selection handler at `0x16AA68` writes values 0-3; the trainer builder at
`0x8A964` then selects the matching count and pointer. These compiled paths
establish the labels for this build. Older source field names such as
`partyInsane` do not change the menu's names.

The introductory menu also retains an Insanity entry. Its choice index 4
falls through this selection handler without changing the saved byte. It
does not select another party list through this handler. Keep that stored
entry separate from the four values accepted here.


The battle builder indexes each 56-byte header by trainer ID. Values beyond
0..3 fall back to the default count/pointer pair in this builder. Each of
the three stored lists has 894 nonempty parties, containing 3,726 / 4,088 /
4,378 declared member slots.

### Member record

The 28-byte member record has no stored absolute level or stored six-IV array.
Creation starts with IV 31. The signed byte +0 adjusts the highest eligible
player-party level; all 12,192 stored adjustments are zero in this build.

| Bytes | Field |
| --- | --- |
| +0 | Signed level adjustment |
| +1 | Alignment padding, zero |
| +2..3 | Species u16 |
| +4..5 | Held item u16 |
| +6 | Ability selector, 0..2 in the checked members |
| +7 | Retained zero byte; not read by this ordinary builder |
| +8..15 | Four u16 moves |
| +16 | Hidden Power type selector |
| +17..22 | Six EV bytes: HP, Attack, Defense, Sp. Attack, Sp. Defense, Speed |
| +23 | Nature byte |
| +24 | Zero-Speed-IV request |
| +25 | Alpha request |
| +26..27 | Alignment padding, zero |

Difficulty value 3 adds five levels when flag `0xB4B` is set. The level is
bounded below at 1 before that addition and capped at 100 afterward. Native
reads are at ROM `0x8AAF0` and `0x8AB2C..0x8AB58`. Difficulty values 0/1, 2
and 3 select the default, second and third header count/pointer pairs. The
extra-level flag does not select a different party pointer.

The native setters read the nature, Speed-IV, alpha and Hidden Power bytes
directly. There are 322 nonzero Speed-IV requests and no nonzero alpha
requests in these stored teams. EV totals reach 1,512, so preserve the stored
EV bytes instead of applying a team-builder total cap.

Difficulty value 0 skips copying the stored EV bytes. Values 1..3 copy +17..22
before recalculation, even though values 0 and 1 share the default party
pointer.

Native readers: difficulty cases at `0x8A9A2`; count reads at `0x8A9BA`,
`0x8AA42` and `0x8AA62`; party reads at `0x8AAF2`, `0x8AD8C` and `0x8AD92`;
member index times 28 and species `+2` at `0x8AB04`; signed level load at
`0x8AB34`. The helper at `0xBA5E0` scans the six player-party slots for the
highest eligible level. The native ID limit is visible at `0x1AD510`.

The [Elite Redux source](https://github.com/Elite-Redux/eliteredux) gives
background for the trainer builder. Use the native offsets above for the
2.65 Beta 2 image; the table root and header layout belong to this version.

## [03] Elysium Part A

Version 2.5.0, MD5 `b16d27ee00538824ad70cdbed976b763`.

The [classic F40 table](PokemonTrainers.md#classic-format-f40) starts at ROM
`0x23EAC8`. IDs 0..742 were checked: one empty header and 742 party headers,
referencing 1,924 member slots. Headers are 40 bytes, with count byte +32 and
party pointer u32 +36. Members use 8/16 bytes according to the flags; species
is u16 +4 and the native level read is byte +2.

The builder at ROM `0x112E0` uses root literal `0x1133C`. Its pointer read and
8/16-byte branches match every checked party span.

Five stored slots are entirely zero: trainers 717, 718 and 719 slot 2, and
trainers 720 and 721 slot 3, counting slots from zero. Preserve them without
assigning a species. This is a checked stored region, not a count of reachable
battles or a proven maximum trainer ID.

## [04] Emerald Rogue

Version **2.2.1-EX**, MD5 `bf0e043f0e16119a2d6d7fa217080cdb`. SHA256
`1a15b0b5bc273ae6576a937e721df64058c7bf278bf232da6091e8976c7ddcf7`. All table
locations below are ROM file offsets. Add `0x08000000` for this image's usual
CPU ROM address. Values in pointer fields already include that base.

### Trainer records

`0x5B7860` holds **351 records of 56 bytes**: the empty ID 0 record, then
350 configured trainers. The array ends at `0x5BC528`, where the stored
count is 351. ID 1 is PROF. OAK at `0x5B7898`; ID 350 is JOEY.
The native code uses `ID * 56`, with a root literal at ROM `0x1EB968`.
The creator's [trainer structures](https://github.com/Pokabbie/pokeemerald-rogue/blob/expansion/include/rogue.h#L404-L448)
give the field names used here.

| Byte offset | Size | Contents |
| --- | --- | --- |
| +0 | 4 | Name pointer |
| +4 | 4 | Encounter-text pointer array |
| +8 | 4 | Flags within the trainer's class |
| +12 | 4 | Trainer category, region and Rainbow flags |
| +16 | 2 | Overworld object graphics ID |
| +18 | 2 | Assigned type |
| +20 | 2 | Type-assignment group |
| +22 | 2 | Preferred Poke Ball item |
| +24 | 2 | Species allowed for the shiny-trainer roll |
| +26 | 1 | Level override |
| +27 | 1 | Trainer class |
| +28 | 2 | Trainer portrait ID |
| +30 | 1 | Preferred weather |
| +31 | 1 | Music entry |
| +32 | 1 | Encounter-text variant count; four pointers per variant |
| +33 | 3 | Padding |
| +36 | 4 | Query-override script pointer |
| +40 | 4 | Post-query script pointer |
| +44 | 4 | Weight script pointer |
| +48 | 4 | Team-subset array pointer |
| +52 | 1 | Subset count |
| +53 | 1 | Stored preferred gender |
| +54 | 2 | Padding |

The flags at +12 use bits 0-5 for boss, rival, route, team, team boss and
special trainer; bits 6-15 select Kanto through Paldea and Rogue; bits 16-17
mean Rainbow-only and Rainbow-excluded. Read +8 according to the trainer's
class: boss bits 0-7 are Gym 1-8, bits 8-11 Elite 1-4 and bit 12 Champion.
Team and special trainers reuse those bits for their own categories.
See the creator's [flag definitions](https://github.com/Pokabbie/pokeemerald-rogue/blob/expansion/include/constants/rogue.h#L288-L363).

### Team subsets

A trainer describes a pool and selection rules. It does not store a finished
six-Pokemon party. Each subset is **24 bytes**; its address and count come
from trainer +48/+52. The table references 840 subset entries and 41
additional-species slots across all trainers. A slot count includes shared
arrays each time a trainer references them.

| Byte offset | Size | Contents |
| --- | --- | --- |
| +0 | 4 | Additional-species list pointer |
| +4 | 4 | Included-type mask |
| +8 | 4 | Excluded-type mask |
| +12 | 4 | Included-generation mask |
| +16 | 4 | Excluded-generation mask |
| +20 | 2 | Additional-species count |
| +22 | 1 | Maximum samples |
| +23 | 1 | Bit 0: diversity subset; bit 1: allow duplicate species |

The three script fields are optional. Across the trainer records, 327 of those
fields are non-null; encounter-text arrays account for 1,664 pointer slots.
The subset reader at CPU `0x081EE64E` reads the count, loads the array at
`0x081EE65A`, and uses a 24-byte stride at `0x081EE676`.

### Original and revised Pokemon profiles

There are two **40-byte profile arrays**, both in this EX image:

| Mode | ROM start | End, not included | Profile slots | Preset references |
| --- | --- | --- | --- | --- |
| Original | `0x53645C` | `0x545A4C` | 1,574 | 20,793 |
| Revised | `0x59E35C` | `0x5AD94C` | 1,574 | 21,102 |

These are the original and revised rule sets. The getter at CPU
`0x081B9A64` calls the revision-mode check, multiplies species by 40 and
chooses one of these roots. The run setting can cache that choice during
a run. See [profile selection](https://github.com/Pokabbie/pokeemerald-rogue/blob/expansion/src/rogue_baked.c#L2094-L2167)
and [revision-mode selection](https://github.com/Pokabbie/pokeemerald-rogue/blob/expansion/src/rogue_controller.c#L563-L588).

| Byte offset | Size | Contents |
| --- | --- | --- |
| +0 | 4 | Evolution-list pointer |
| +4 | 4 | Competitive-preset array pointer |
| +8 | 4 | Level-up move-list pointer |
| +12 | 4 | Tutor move-list pointer |
| +16 | 6 | HP, Attack, Defense, Speed, Sp. Atk, Sp. Def base stats |
| +22 | 2 | Two type bytes |
| +24 | 6 | Three 16-bit ability IDs |
| +30 | 2 | Padding inside the base-stat structure |
| +32 | 2 | Pokemon selection flags |
| +34 | 2 | Competitive-preset count |
| +36 | 1 | Evolution count |
| +37 | 3 | Padding |

The nested base-stat structure occupies **16 compiled bytes**. CPU
`0x081B9B2A` supplies 16 to the copy routine, so +30/+31 are padding,
and the following fields stay at +32/+34/+36. The creator's
[build flags](https://github.com/Pokabbie/pokeemerald-rogue/blob/expansion/Makefile#L177)
use the APCS ABI. The native readers independently confirm flags at +32
(`0x081BA1D8`), preset count at +34 (`0x081EE9EE`) and evolution count
at +36 (`0x081B9EFA`). The revised-stat getter can fall back to the ordinary
species data when an override is absent; a profile is not itself the
Pokemon's battle stats.

### Competitive presets

Each preset is **20 bytes**, not a saved party member. The selector uses the
profile's pointer and count and multiplies the selected index by 20. Across
both profile arrays there are 41,895 preset references covering 24,813
distinct stored records.

| Byte offset | Size | Contents |
| --- | --- | --- |
| +0 | 8 | Four 16-bit move IDs |
| +8 | 2 | Preset selection flags |
| +10 | 2 | Held-item ID |
| +12 | 2 | Ability ID |
| +14 | 1 | Hidden Power type |
| +15 | 1 | Tera type |
| +16 | 1 | Nature |
| +17 | 3 | Padding |

The profile and preset flags use bit 0 for singles-strong, bit 1 for
doubles-strong and bit 2 for strong-wild selection. The native preset
application starts at CPU `0x081C49D8`: it reads ability at
`0x081C4A56`, nature at `0x081C4A9E`, item at `0x081C4AAC`,
Tera type at `0x081C4BDC` and Hidden Power type at `0x081C4BEA`.
Nature 0 leaves the existing nature alone; type `0xFF` skips that type
setting. Rules supplied by the caller can skip individual fields. The
creator's [preset application](https://github.com/Pokabbie/pokeemerald-rogue/blob/expansion/src/rogue_controller.c#L7747-L7905)
shows those choices in C.

## [05] Evolved

Provided build, MD5 `e69f125e67ec18d1c530b8b7894f7c9d`.

The [classic F40 table](PokemonTrainers.md#classic-format-f40) starts at ROM
`0x23F860`. IDs 0..742 contain one empty header and 742 party headers,
referencing 1,769 member slots. Headers are 40 bytes, with count byte +32 and
party pointer u32 +36. Flags select 8/16-byte members; species is u16 +4 and
the native level read is byte +2.

The builder at ROM `0x11318` reads the root from literal `0x11374`. The
pointer read at `0x11408` and member-size branches at `0x11412` and `0x11498`
agree with the stored definitions.

All checked slots have nonzero species, with stored levels 5..85, and every
referenced party fits inside the image. These are stored definitions;
encounter use, script selection and a hardcoded maximum ID are not established
by this check.

## [06] Hyper Emerald

Version 5.7 English + QoL 1.2. MD5 `10678f513b451cf6d0b17942d4c3e679`.

The active party setup begins with the hook at ROM `0x385E8`. It reaches
wrapper `0x1F04CA0` and builder `0x1F048A8`. The builder's literal at
`0x1F04C20` points to the same header table, ROM `0x10019F8`, but it does not
use the old routine's IV-scale interpretation.

Headers are 40 bytes, with count byte +32 and party pointer +36. Members are
eight bytes without custom moves and 16 with custom moves:

| Member bytes | Active interpretation |
| --- | --- |
| +0 | Preset selector when either party-format flag is set |
| +1 | Not an IV high byte in this builder |
| +2 | Stored level byte; zero selects the player-level reference |
| +3 | Not part of the level passed to creation |
| +4..5 | Species u16 |
| +6..7 | Held item u16 when flag bit 1 is set |
| +8..15 | Four u16 custom moves when flag bit 0 is set, including flag 1 |

The preset directory is ROM `0x1F0ACA0`, with 256 eight-byte entries:

| Preset byte | Field |
| --- | --- |
| +0 | EV allocation increment, reused by the stat-allocation passes |
| +1 | Starting IV for all six stats; later rules can clear Attack or Speed |
| +2 | Ability selector, 0..2 |
| +3 | Nature, used to select personality |
| +4 | Ball selector, converted by native helper `0x1F059D0` |
| +5 | Shiny request; a nonzero byte makes the supplied OT ID equal the personality |
| +6..7 | Retained bytes not read by this consumer, zero in all 256 entries |

Flags 0 bypass this preset application. Member `+1` is outside the
preset index; reading `+0/+1` together as a retail IV scale would misinterpret
entries such as trainer 921. Level zero is an automatic-level request, not a
level-zero opponent. Flag `0x268` supplies level 50 in the builder.

### EV and IV allocation

The ordinary allocation starts with a 508-point budget and limits each stat
to 252. Nature, moves, held item, ability and party context affect the result.
An increment of 50 can assign 100 to a stat across multiple passes.

A Speed-lowering nature can clear Speed's IV. The move scan checks all four
move slots for a qualifying physical attack. Without one, the allocator
clears Attack's IV and EV. This scan excludes move IDs `0x2F7` and `0x203`,
and moves whose effect byte is 1. A cleared Attack allocation is not always
redistributed, so the final EV total can be below 508.

The builder supplies the EV/IV inputs at `0x1F04BB4..0x1F04BC4`. The
allocator writes IV fields `0x27..0x2C` at `0x1F044B0..0x1F044C8` and EV
fields `0x1A..0x1F` at `0x1F04500..0x1F04510`. These are generated stats;
the two stored bytes alone do not identify the complete team faced in game.

### Hyper Emerald's difficulty choices

In the registered 5.7 English + QoL 1.2 image, variable `0x409B` stores the
selected difficulty. The original menu supplies these names:

| Value | Menu name | EV and IV path in this allocator |
| --- | --- | --- |
| 1 | Standard | Clears all six IVs and EVs |
| 2 | Hard | Uses the ordinary allocation, with a 508-point EV budget |
| 3 | Challenge | Uses the same ordinary allocation branch here |
| 4 | Lunatic | Starts each EV stat at the preset increment; the later stat rules still apply |

The four menu branches buffer their names from ROM `0x1879B56`,
`0x1879B64`, `0x1879B72` and `0x1879B80`. Their `setvar` instructions at
`0x1879A0A`, `0x1879A2E`, `0x1879A52` and `0x1879A81` write values 1-4 to
`0x409B`. Command `0x16` resolves through the original table at `0x1DB67C`
to handler `0x99720`. The allocator reads that same variable through
`0x9D694`.

Hard and Challenge sharing this stat-allocation branch does not make their
other battle rules identical. With the common increment 252, Lunatic starts
with 1,512 EV points. The no-physical-attack rule can then clear Attack's IV
and EV; the Speed-lowering-nature rule can clear Speed's IV and EV.
Standard keeps both arrays zero in these cases.

The exception for trainer IDs `0x483..0x487` remains separate: when the
battle-type mask `0x003F0100` is zero, their adaptive path bypasses this
ordinary difficulty branch.

#### Difficulty and battle context

Variable `0x4083` is a separate, temporary battle context. It controls
whether the hooked trainer builder runs at all; it is not the four-choice
difficulty setting above. Values 1 and 4 skip that builder. Value 2 skips
it except for trainer ID 1043. Values 0, 3 and 5 continue past this gate.

For example, the card-slot game script writes context 1 at `0x1882CBC` and
clears it at `0x1882CD7`; its original description states that both teams
are forced to level 50. The tournament script writes context 4 at
`0x184DDDA`, starts its prepared battle at `0x184DDE4`, then clears the
context at `0x184DDE5`. These examples locate the script-owned contexts;
they do not assign a universal menu name to every use of `0x4083`.

Reserved ID 1024 is checked separately in the wrapper.

The populated stored region reaches ID 1354, with 1,336 party headers and
3,785 referenced slots. Positions 902..918 contain map-event scripts rather
than ordinary headers. IDs 1355..1453 are 99 empty default headers. Their
checked tail ends at `0x100FD28`. Parties 957 and 958 contain seven slots that
do not fit ordinary species, item or move ranges; use the stored bytes as
format exceptions rather than generating a team from them. A header position
alone does not prove a reachable battle.

## [07] Monomyth

Version 1.0, MD5 `673a904315bba74a836b84a87d999b1b`.

| Data | Original location | Layout |
| --- | --- | --- |
| Trainer headers | `0x4B6C84 + trainer ID * 40` | Flags +0, encoded name +4, count byte +32, party pointer u32 +36. |
| Stored span | IDs 0..5114 | 5,115 headers checked; 1,914 have a stored party, containing 6,150 member slots. The empty headers are retained slots, not additional opponents. |
| Member records | Follow the header's party pointer | Flags 0/1/2/3 select 12/20/16/24 bytes respectively. These are not the ordinary 8/16-byte FireRed records. |
| Core member fields | Relative to each member | Personality override u32 +0, IV input u16 +4, stored level byte +6, species u16 +8. A zero personality override selects the builder's generated value. |
| Items and moves | Flag-dependent | Held item u16 +10 with flag bit 1. Custom moves begin +10 without an item, +12 with an item. The packed ball/ability and activation bytes follow the item/move fields; see below. |

The original builder at ROM `0x1763C` computes the 40-byte header index and
uses root literal `0x17714`. Its four branches explicitly compute the member
sizes above. This is why a stock party reader produced invalid species and
levels even though the header shape looked familiar.

Each member starts with personality u32 +0, IV input u16 +4, level byte +6, an
alignment byte +7 and species u16 +8. A zero personality value selects the
builder's generated personality. The IV input is scaled as `input * 31 / 255`.

| Flags | Size | Item | Four u16 moves | Ball/ability byte | Activation byte | End padding |
| --- | --- | --- | --- | --- | --- | --- |
| 0 | 12 | None | None | +10 | +11 | None |
| 1 | 20 | None | +10 through +17 | +18 | +19 | None |
| 2 | 16 | u16 +10 | None | +12 | +13 | +14 through +15 |
| 3 | 24 | u16 +10 | +12 through +19 | +20 | +21 | +22 through +23 |

The packed byte's low seven bits select a ball. Zero uses the trainer class's
u16 entry in ROM `0x4EFFA6`; a zero class entry falls back to ball ID 4. All
6,150 stored members use this fallback. Bit 7 forces ability selector 2, the
third species ability; clear leaves the ability chosen during creation.
Sixteen stored members set this bit.

All alignment bytes in the stored members are zero.

### Stat-boost requests

Monomyth v1.0 enables a member's boost request only when header +33 bit 0
and that member's activation byte are both nonzero. The six headers that
enable it are trainer IDs 640..645, covering 16 requested members.

The request is based on species EV yields. The native reader takes the
first two nonzero yields in this order: Attack, Defense, Speed, Sp. Atk,
Sp. Def. If none of those five yields is nonzero, it chooses Attack and
Defense instead. The trainer path supplies strength 1, so each selected
stat receives a one-stage boost request. Ordinary battle rules can still
modify or cap the resulting change.

For example, trainer 640 slot 4 requests Defense +1; slot 5 requests Attack
+1 and Sp. Atk +1. Trainer 642 slot 2 uses the Attack/Defense fallback.
Slots start at zero. The activation byte is a yes/no request; the species
record supplies the stat choices.

The chooser is ROM `0x285FC`. It reads the 24-byte species records at
`0x4F6DBC`: HP yield is +17 bits 6..7; the next byte holds Attack, Defense,
Speed and Sp. Atk as successive two-bit fields; +19 bits 0..1 hold Sp. Def.
The ordinary EV-gain code reads these same fields at `0x5BDFC..0x5BF20` and
writes EV fields `0x1A..0x1F` at `0x5BF72..0x5BF78`.

The chooser writes the first packed request to live RAM `0x020257F2` and
the second to `0x020257ED`. Script `0x451CB1` applies the first, copies the
second into the first request byte, and applies that one if present.
Command `0x89` resolves through the original table at `0x4F083C` to reader
`0x40D6C`; the positive stat-stage branch adds and clamps the change at
`0x40CE2..0x40D12`.

Stenvard ID 763 points to party ROM `0x4AAC94`; Magnus ID 764 to
`0x4AAD0C`. The header span ends at `0x4E8BBC`, where the separate
species-name table used by the [Dex extractor](../../../Scripts/Extract-Monomyth-Dex.py)
begins.

### Monomyth's preloaded enemy parties

The builder at ROM `0x1763C` gives trainer IDs 0 and `0x355` special treatment
before loading a normal trainer header:

| Trainer ID | Native behavior |
| --- | --- |
| 0 | Returns without constructing a party |
| `0x355` (853) | Keeps the existing enemy party if any slot contains a nonzero, non-egg member; otherwise continues to the ordinary header |
| Other IDs | Continues to the ordinary header |

The `0x355` check scans six 100-byte records starting at RAM `0x02025B60`.
At `0x17698..0x176BC`, it calls getter `0x576F0` for species identity
(selector `0x41`) and the egg bit (selector `0x2D`). Species zero and egg
identity `0x195` are excluded. A qualifying member sends the function to its
return at `0x17C2C` without rebuilding any of the six records.

This check does not test HP. A non-egg member at zero HP still preserves
the preloaded party. Selector `0x2D` reads the secure miscellaneous block's
egg bit; it is not the HP field. HP uses selector `0x39` in this image.

The stored header for `0x355` is named `the Fleece`. That name does not
explain how a particular encounter supplied its preloaded team. Use the
existing party when the guard succeeds, and the normal header when it
falls through. A raw export of header 853 alone cannot show both paths.

## [08] Odyssey II

Demo 0.1.2, MD5 `fa9f53c78a39fd633852e1503ac9e4f7`.

The ordinary stored trainer table is ROM `0x23EAC8`, using the [classic
40-byte header](PokemonTrainers.md#classic-format-f40). IDs 0..742 were
checked: one empty header and 742 party headers, with 1,942 member slots.
Flags select 8/16-byte members; species is u16 +4 and the native fallback
reads a u16 stored level at +2, passing its low byte to creation. All checked
high bytes are zero; the stored levels are 5..75. Every referenced party and
member stayed within the image.

This location was followed through the patched battle setup, rather than
copied from FireRed. The hook at ROM `0xFF7E` reaches CPU `0x09439F28`, then
the custom party-building code. Its ordinary fallback at CPU `0x094563D0`
multiplies the trainer ID by 40 and dereferences the root stored at ROM
`0xFC00`. The native count and pointer reads agree with the checked headers.

The ordinary fallback reads the level word at member +2 and passes its low
byte to creation. Flag `0x90E` or battle flag `0x00080000` selects the highest
player-party level instead. The helper at ROM `0x145332C` starts with the
first slot's level and compares the next five nonempty, non-egg slots. The
stored level high bytes are zero throughout the checked parties.

The first member word has two native uses. The ordinary branch writes its low
five bits into all six IV fields. For flag-3 parties whose header decision flags are
greater than 1, a low-byte value from 1 through 120 selects a preset at ROM
`0x14BBFC9 + value * 10` instead.

| Preset bytes | Field |
| --- | --- |
| +0 | Nature |
| +1, bits 0..4 | Uniform IV value |
| +1, bits 5..7 | Not used by this consumer; zero in the checked directory |
| +2..7 | HP, Attack, Defense, Speed, Sp. Attack, Sp. Defense EVs |
| +8 | Ball selector: `0xFE` uses the trainer-class ball, `0xFF` chooses a random value below 27, other values are capped at 26 |
| +9 | Ability mode: 0 third/hidden ability, 1 first, 2 second, 3 random first/second, 4 random among all three |

The preset path applies to 82 referenced slots, using 20 preset IDs. The other
1,860 slots have zero in the ordinary branch's five-bit IV input. The checked
directory contains entries 0..120; nonzero preset IVs are 31, and EV totals
reach 514. Keep those values intact. The nature/ability helper regenerates
personality to match the request while preserving gender.

Trainer IDs 917..921 use the separate custom builder; 1024 is reserved by the
ordinary path. Custom definitions for IDs 919..921 begin at ROM `0x14C10D8`,
with 52-byte records selected through runtime variables `0x501C` or `0x501D`
for the first or second opponent. These routes are separate from the 743
checked ordinary headers.

### Odyssey II's scripted battle rules

In Demo 0.1.2, a trainer header and a battle script supply different parts
of the encounter. Marion provides a concrete example:

| Trainer ID | Stored format | What this script branch sets |
| --- | --- | --- |
| 87 | Format 0 | Does not set either flag here |
| 88 | Format 3 | `0x90E`: match the player-party level reference |
| 89 | Format 3 | `0x90E` plus `0x915`: disable item use in battle |

The level-matching flag is set at ROM `0x841D27` for trainer 88 and at
`0x841D49` for trainer 89. The script clears it after each battle. Trainer
89's branch also sets `0x915` at `0x841D46` and clears it at `0x841D60`.
These are rules attached to those script branches, rather than new bytes
inside the ten-byte spread record.

The native level gate at `0x14565C8` tests `0x90E`, then battle flags bit
`0x00080000`. Either condition reaches the player-level reference branch at
`0x1456752`. The stored level remains the source when both conditions are
clear.

The item-use predicate at `0x147F344` returns true when `0x915` is set or
when battle flags masked by `0x06000902` are nonzero. The original command
selection hook at `0x1439710` then takes the item-denial route at `0x143E0`.
It selects battle script `0x1D96A4`, which requests message 323. The local
message text at `0x3FC5CC` says that items cannot be used now. This connects
the numeric flag to its actual battle effect. The matching
[framework setting](https://github.com/Skeli789/Complete-Fire-Red-Upgrade/blob/master/src/config.h)
uses the same flag value for disabling the bag.

Marion 88 and 89 each store six members, using spread IDs 36, 39, 31, 36,
51 and 62. Both headers have decision word `0x87`, so their format-3
members can enter the documented preset branch. The separate script flags
still change the battle rules even when the stored spread selectors agree.


## [09] Palimpsest

The active table is at ROM `0x25E190`: seven 44-byte headers, including empty
ID 0, six named trainers and 14 stored party members. The checked image is 32
MiB, code `TARC`, revision 0. SHA-256:
`be2864da219ba835bcf5989fdaf9a03fc4faa4568b8b1cb94324e7afe71c1cfa`.

IDs: 1 Fionn, 2 Sora, 3 Rune, 4 Dante, 5 TENJIN, 6 Berus. The creator's [ID
list](https://github.com/KittyPBoxx/tarc2/blob/main/include/constants/opponents.h#L6)
agrees with the local headers. `TRAINERS_COUNT` is 7; `MAX_TRAINERS_COUNT` 15
reserves save/flag capacity and does not mean 15 stored trainers.

| Data | Checked layout |
| --- | --- |
| Trainer header | 44 bytes; decision flags u64 +0, party pointer +8, name +23, party count +36, pool size +37 |
| Party member | 36 bytes; IVs +8, four u16 moves +12, species +20, item +22, ability +24, level +26 |
| Optional member data | Nickname pointer +0, EV pointer +4; packed nature/gender/shiny +29, tags +32 |

Native setup checks ID <= 6 at CPU `0x08062D1E`, multiplies by 44, and calls
party builder `0x08062780`. The builder reads these fields and indexes members
by 36. Higher ordinary IDs fall back to ID 0; secret-base and facility paths
are separate. All pool sizes are 0, so stored party order applies.
[Builder](https://github.com/KittyPBoxx/tarc2/blob/main/src/battle_main.c#L1150),
[structures](https://github.com/KittyPBoxx/tarc2/blob/main/include/data.h#L57).

All 14 members matched the creator's [party
definitions](https://github.com/KittyPBoxx/tarc2/blob/main/src/data/trainers.party#L86)
for species, level, item, ability, moves, IVs, nature and EVs. This verifies
these fields in the checked image, rather than the entire source build.

The real `trainerbattle` opcode is 0x5A; the table's 0x5C comment is stale.
Seventeen checked ROM commands cover all six IDs. Dispatch entry `0x16BEC0`
stores `0x0A118AC1`: a Thumb pointer through Game Pak ROM mirror 1,
representing file offset `0x118AC0`. That mirror marks commands for effect
tracking, not an additional file offset. The handler calls loader
`0x08087688`, which copies 39 argument bytes, including trainer ID at +2.
[Command
table](https://github.com/KittyPBoxx/tarc2/blob/main/data/script_cmd_table.inc#L115),
[mirror
check](https://github.com/KittyPBoxx/tarc2/blob/main/src/script.c#L416).

## [10] Team Rocket Edition

Dragonsden, Johto release April 30, 2025. MD5
`940b2d5aa219c7d377b89922844bb704`.

Trainer headers start at ROM `0x57F6B0`, with 40 bytes per header. IDs 0..2558
were checked: ID 0 is empty, while 2,558 headers reference 8,357 member slots.
Count is byte +32 and the party pointer is u32 +36.

The builder at ROM `0x4D3D0` uses root literals `0x4D44C` and `0x4D46C`. Its
custom-move members are 24 bytes each. Read them with this build's layout:

| Member field | Flags 0/2 | Flag 1 | Flag 3 |
| --- | --- | --- | --- |
| Size | 8 bytes | 24 bytes | 24 bytes |
| IV input | u16 +0 | u16 +0 | u16 +0 |
| Stored level | byte +2 | byte +2 | byte +2 |
| Species | u16 +4 | u16 +4 | u16 +4 |
| Held item | u16 +6 for flag 2 | None | u16 +6 |
| Six EV bytes | Not supplied here | +6 | +8 |
| Nature | Not supplied here | byte +12 | byte +14 |
| Four custom moves | None | u16 values from +14 | u16 values from +16 |

The EV order is HP, Attack, Defense, Speed, Sp. Attack and Sp. Defense. Stored
EV totals reach 1,512. Also preserve the 433 stored level bytes above 100,
which reach 130; this check does not establish final battle levels.

Trainer 1608 slot 1 has species and level zero, but its record is not entirely
zero. The builder skips reserved ID 1024 despite its stored header. Repeated
names are retained. The stored span does not establish how many distinct
battles are reachable. It ends at the species-name block `0x598688` used by
the [species
extractor](../../../Scripts/Extract-Team-Rocket-Dragonsden-Species.py).

## [11] Water Blue

Version 1.4ml, MD5 `4d2b66192d692c9c9f3fffdd72218469`.

The trainer table starts at ROM `0x2EAFC4`. This build uses 68-byte headers
with three name fields. IDs 0..756 were checked: one empty header and 756
party headers reference 1,807 member slots at 1,795 distinct member locations.

| Header field | Offset |
| --- | --- |
| Party-format flags | byte +0 |
| Three encoded name strings | +4, +17 and +30; 13 bytes each |
| Party count | byte +60 |
| Party pointer | u32 +64 |

Flags 0/2 select eight-byte members; flags 1/3 select 16-byte members. The IV
input is u16 +0, species is u16 +4, and the native level read is byte +2. Held
items use u16 +6 when flag bit 1 is set. Four custom move IDs begin at +6
without a held item, or +8 with an item.

The builder at ROM `0x52274` reads root literal `0x525F4`, computes `trainer
ID * 68`, then reads count +60 and pointer +64. Its separate name paths read
all three strings. Their language selection is described below.

All party pointers and member spans fit inside the checked image, and every
slot has a nonzero species. Trainer 331 slot 1 stores level 119; preserve that
value without inferring the final battle level. The checked header region ends
at `0x2F78D8`, where the following species strings begin. This does not prove
a hardcoded maximum ID or which parties are reachable. Build context is in the
[map extractor](../../../Scripts/Extract-WaterBlue-Maps.py).

The three 13-byte name strings follow the game's language setting:

| Saved language value | Language | Name offset |
| --- | --- | --- |
| 0 | English | +4 |
| 1 | Spanish | +17 |
| 2 | Portuguese | +30 |

The language value occupies bits 4 through 6 of save-block byte +0x15. The
trainer builder reads it at ROM `0x52324`; the option menu reads the same bits
and displays the English, Spanish and Portuguese choices through label
pointers at `0xFC424`. All three name fields are terminated in every checked
header. Keep all three strings when copying a header.
