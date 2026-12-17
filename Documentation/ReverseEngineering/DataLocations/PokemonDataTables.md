# Pokemon species and item tables

[All games](../GameDataIndex.md) | [Pokemon maps and graphics](Pokemon.md) | [Trainer teams](PokemonTrainers.md)

Use the row for the exact build. These are original cartridge tables, not
live party records. Numeric roots below are ROM file offsets. A stored GBA
pointer uses CPU address space, so subtract `0x08000000` to reach its bytes
in the cartridge image. Crystal uses banked GBC addresses instead.

## Contents

- [01] [Species and base stats](#01-species-and-base-stats)
- [02] [Item definitions](#02-item-definitions)
- [03] [Names, aliases and special routes](#03-names-aliases-and-special-routes)
- [04] [Rogue revision stats](#04-rogue-revision-stats)
- [05] [Odyssey and SoulGold map groups](#05-odyssey-and-soulgold-map-groups)
- [06] [Build fingerprints](#06-build-fingerprints)

## [01] Species and base stats

For a GBA row, use `root + species ID * record size`. Except for Crown, the
first six bytes hold HP, attack, defense, speed, special attack and special
defense, followed by the two type bytes at +6/+7. The larger records also
contain names, graphics and other species data. Their extra fields differ
by build. Crown and Crystal use the layouts in their linked sections.

The ID column gives the finite span read from this image. It includes
empty or disabled slots, where present; it is not a count of catchable
species or a promise that every ID can enter a battle. A native reader
without its own global ID check does not establish a larger table.

The reader column identifies the lookup or stat-read sequence. Some
addresses start inside the stat calculator rather than at a function entry.

| Game / version | ROM root | Bytes per record | ID span read | Native reader, ROM |
| --- | --- | --- | --- | --- |
| Clover 1.3.3 | `0x254784` | 28 | 0..411 | `0x3E568` |
| Crown Beta 1 v9 | `0x1BD18DC` | 112 | 0..258 | [Crown layout](Pokemon.md#01-crown) |
| Crystal Awakening 1.2.8 | `0x51389` | 32 | 1..251 | [GBC layout](Pokemon.md#06-crystal-awakening) |
| Dark Rising 1 (Kaizo) | `0x254784` | 28 | 0..411 | `0x3E568` |
| Dreamstone Mysteries, provided build | `0x7B0160` | 260 | 0..1523 | `0x1A6E0` |
| Eclat Pourpre 2.0.1 | `0xB35500` | 28 | 0..860 | `0x3E440` |
| Elite Redux 2.65 Beta 2 | `0xBF5B0C` | 44 | 0..1120 | `0x1AA98` |
| Elysium Part A 2.5.0 | `0x254784` | 28 | 0..411 | `0x3E568` |
| Elysium Part B 2.5.0 | `0x9EA560` | 28 | 0..515 | `0x3E568` |
| Emerald Rogue 2.2.1-EX | `0x105BC40` | 152 | 0..1574 | `0x1B9ACC` |
| Emerald Seaglass 3.0 | `0x8F0780` | 208 | 0..1488 | `0x23C24` |
| Evolved, provided build | `0x256E8C` | 28 | 0..411 | `0x3F480` |
| Gaia 3.2 | `0xACD000` | 28 | 0..911 | `0x3E568` |
| Glazed 9.1.0 | `0x3203CC` | 28 | 0..411 | `0x68DF8` |
| Heart & Soul 2.0.4 | `0x7E24DC` | 268 | 0..1573 | `0x1BFA5C` |
| Hearth 0.1.22 | `0x75893C` | 272 | 0..1538 | `0x19DB44` |
| HLW 0.3.19 | `0x6874B8` | 260 | 0..1524 | `0x1A4E20` |
| Hyper Emerald 5.7 EN + QoL 1.2 | `0xF186E0` | 28 | 0..1196 | `0x68DF8` |
| Lazarus v2 | `0xC7A338` | 212 | 0..1560 | `0x24568` |
| Mariomon 1.5.1 Anniversary | `0x439060` | 36 | 0..1060 | `0x16DD20` |
| Monomyth 1.0 | `0x4F6DBC` | 24 | 0..400 | [Original extractor](../../../Scripts/Extract-Monomyth-Dex.py#L101) |
| Odyssey 4.1 | `0x254784` | 28 | 0..411 | `0x3E568` |
| Odyssey II Demo 0.1.2 | `0x19778E0` | 28 | 0..1151 | `0x3E568` |
| Palimpsest 1.2 | `0x38E458` | 252 | 0..1523 | `0x14FB8` |
| Radical Red 4.1 | `0x17B98EC` | 28 | 0..1226 | `0x3E568` |
| SoulGold 1.1.4 | `0x7D44A8` | 280 | 0..1578 | `0x1EF1B0` |
| Sunset 1.0.5 | `0x2547D0` | 28 | 0..411 | `0x3E57C` |
| Team Rocket Edition, Johto 2025-04-30 | `0x5AD350` | 36 | 0..1395 | `0x1794C4` |
| Unbound 2.1.1.1 | `0x19E0C9C` | 28 | 0..1045 | `0x3E568` |
| Water Blue 1.4ml | `0x772BD4` | 28 | 0..416 | `0x11904A` |
| Wishes of Tomorrow 1.2.5 | `0x702108` | 260 | 0..1581 | `0x1B75E0` |

Crown indexes a 112-byte custom record and reads HP at +`0x29`. Crystal
uses `0x51389 + (species ID - 1) * 32`; its first byte is the species ID
and its six base stats are at +1..6. [Crown](Pokemon.md#01-crown) and
[Crystal](Pokemon.md#06-crystal-awakening) give the remaining fields.

Hearth, Heart & Soul, HLW, SoulGold and Wishes have explicit native upper
IDs of 1538, 1573, 1524, 1578 and 1581 respectively. Heart & Soul has 145
zero-HP slots that enter its assertion branch, and Wishes has one, ID 413.
The table bytes were read for those slots; they were not treated as normal
species definitions. Water Blue has 417 coherent 28-byte records through
ID 416; the next bytes are not another record in this format.

## [02] Item definitions

GBA item IDs normally index from zero, including the no-item entry. The
name column shows how the native name reader reaches text. An empty name
or a fallback name does not establish whether an item can be obtained.

| Game / version | ROM root | Bytes per record | Name | Stored/name-reader span |
| --- | --- | --- | --- | --- |
| Clover 1.3.3 | `0x3DB028` | 44 | Inline at +0 | 0..375 |
| Crown Beta 1 v9 | `0x1BC6DD0` | 68 | Pointer at +8 | IDs 1..132 |
| Crystal Awakening 1.2.8 | `0x6747` | 7 | Separate reference names | 256 |
| Dark Rising 1 (Kaizo) | `0x3DB028` | 44 | Inline at +0 | 0..374 |
| Dreamstone Mysteries, provided build | `0x72F6B8` | 80 | Inline at +20 | 0..855 |
| Eclat Pourpre 2.0.1 | `0xBA8F00` | 44 | Inline at +0 | 0..499 |
| Elite Redux 2.65 Beta 2 | `0xAB9674` | 40 | Pointer at +0 | 0..1022 |
| Elysium Part A 2.5.0 | `0x3DB028` | 44 | Inline at +0 | 0..374 |
| Elysium Part B 2.5.0 | `0x3DB028` | 44 | Inline at +0 | 0..374 |
| Emerald Rogue 2.2.1-EX | `0xB935AC`; custom `0xB9DD54` | 40 / 48 | Main +16; custom +0 | Main 0..1072; custom 827..1027 |
| Emerald Seaglass 3.0 | `0x67E768` | 84 | Inline at +20 | 0..827 |
| Evolved, provided build | `0x3E2B78` | 44 | Inline at +0 | 0..374 |
| Gaia 3.2 | `0x3DB028` | 44 | Inline at +0 | 0..374 |
| Glazed 9.1.0 | `0x5839A0` | 44 | Inline at +0 | 0..376 |
| Heart & Soul 2.0.4 | `0x78AF84` | 44 | Pointer at +20 | 0..900 |
| Hearth 0.1.22 | `0x6FF700` | 44 | Pointer at +20 | 0..859 |
| HLW 0.3.19 | `0x632344` | 44 | Pointer at +20 | 0..828 |
| Hyper Emerald 5.7 EN + QoL 1.2 | `0xFC2C7C` | 44 | Inline at +0 | 0..800 |
| Lazarus v2 | `0x868548` | 80 | Inline at +20 | 0..866 |
| Mariomon 1.5.1 Anniversary | `0x80C8DC` | 40 | Inline at +0 | 0..823 |
| Monomyth 1.0 | `0x9F15CC` | 32 | Inline at +6; berry names separate | 0..446 |
| Odyssey 4.1 | `0x3DB028` | 44 | Inline at +0 | 0..374 |
| Odyssey II Demo 0.1.2 | `0x13C0000` | 44 | Inline at +0 | 0..749 |
| Palimpsest 1.2 | `0x3506C8` | 80 | Inline at +20 | 0..828 |
| Radical Red 4.1 | `0x13C0000` | 44 | Inline at +0 | 0..749 |
| SoulGold 1.1.4 | `0x75208C` | 44 | Pointer at +20 | 0..929 |
| Sunset 1.0.5 | `0x3DAED4` | 44 | Inline at +0 | 0..374 |
| Team Rocket Edition, Johto 2025-04-30 | `0xC834F0` | 44 | Inline at +0 | 0..922 |
| Unbound 2.1.1.1 | `0x876200` | 44 | Inline at +0 | 0..728 |
| Water Blue 1.4ml | `0x6F9F20` | 80 | Inline at +0 | 0..374 |
| Wishes of Tomorrow 1.2.5 | `0x6B06A0` | 44 | Pointer at +20 | 0..923 |

For ordinary 44-byte FireRed-style rows, the name is inline at +0, the
stored item ID is a u16 at +14, price is a u16 at +16, description is a
pointer at +20 and pocket is byte +26. The modern 44-byte layout used by
Hearth, Heart & Soul, HLW, SoulGold and Wishes is different: name pointer
+20, description pointer +12 and pocket in byte +30 bits 3..7. Its icon
and palette pointers are at +36/+40.

Dreamstone, Lazarus and Palimpsest keep inline names at +20 in their
80-byte records. Seaglass does the same in 84-byte records. These are
inline text, not pointers. [Item-reader layouts](../../../Android/source/com/chimeragaming/pixelnavigator/ui/PokemonRamReader.java#L846)
show the app-side fields and build guards.

Monomyth has a second name route for berries: IDs 133..193 read the
seven-byte berry name at `0x9F8F5C + item ID * 28` before appending
"Berry". [Original item decoder](../../../Scripts/Extract-Monomyth-Actors-Items.py#L114).

## [03] Names, aliases and special routes

Water Blue stores three 14-byte names at +0, +14 and +28 in each 80-byte
item record. Native reader ROM `0xD2CAC` chooses +14 when the language bits
are `0x10`, +28 for `0x20`, and +0 otherwise. The ID is u16+42 and price
is u16+44. All three name routes cover IDs 0..374.

Radical Red and Odyssey II can put a text pointer in the first four bytes
of an otherwise 44-byte item row. Their native readers recognize high
pointer byte `0x08`. Unbound recognizes `0x08` or `0x09`, so text can
reside in either half of its 32MB image. Read through this alias before
decoding a name. Hyper Emerald maps item ID 377 to the no-item row.

Rogue has 1073 main 40-byte slots and a second table of 201 custom
48-byte records for IDs 827..1027. Its name reader maps IDs 693..700 to
the no-item name. Zero-filled stored slots are preserved; they are not
advertised as additional named items.

Hearth item IDs 582..689 use move names. IDs 582..652 read a move ID from
`0x6FF5E0 + (item ID - 581) * 4 + 2`, with a u16 read. A move ID above
940 becomes zero; IDs 653..689 also use zero. The resulting move-name
pointer is at `0x7273F4 + move ID * 52`. The native branch is at
ROM `0x14B6EE`; the ordinary item-name pointer is not used on this route.

Team Rocket Edition has an ID 0 row at `0xC834F0`. The earlier location
`0xC8351C` is its ID 1 row, 44 bytes later. Use the former as the indexed
table base. In this build, header field `0x1C4` holds the item pointer;
header `0x1C8` belongs to a different table. Elite Redux instead has its
40-byte item root at `0xAB9674`; the conventional header `0x1C8` points
to ball graphics in that build.

Eclat stores 500 item rows. Row 375 and rows 430..499 have stored item ID 0
and placeholder names. Its native sanitizer has no upper-ID clamp, so
500 is a stored span, not a native range guarantee. Gaia has 375 coherent
44-byte records at the listed root. Its sanitizer accepts through 700,
but neighboring data begins at row 375; accepted IDs alone do not extend
that table.

## [04] Rogue revision stats

Emerald Rogue 2.2.1-EX reads its regular 152-byte species records from
`0x105BC40`. Revision mode adds a second source: 40-byte profiles at
`0x59E36C`. The first 16 bytes of each profile hold the revised stats,
types and three u16 ability IDs. The native builder at ROM `0x1B9ACC`
copies those fields when revision mode is selected. A zero revised HP
falls back to the regular six base stats; type 0 = `0xFF` falls back to the
regular types; ability 0 = 0 falls back to the regular three abilities.

Across IDs 0..1574, 1335 profiles supply revised base stats and 240 take
the base-stat fallback. The current stat calculator calls the builder
through ROM `0x1B9AB0`. Its selector at ROM `0x1BD1E0` reads the cached
revision bit during a run and the revision setting outside a run. The
two tables therefore describe real alternate routes rather than a
retained copy that can be substituted without checking the mode. The
[upstream stat builder](https://github.com/Pokabbie/pokeemerald-rogue/blob/expansion/src/rogue_baked.c)
and [revision selector](https://github.com/Pokabbie/pokeemerald-rogue/blob/expansion/src/rogue_controller.c)
provide the matching field names; the roots above come from this image.

## [05] Odyssey and SoulGold map groups

| Build | Group root | Groups | Map-header slots | Native lookup, ROM |
| --- | --- | --- | --- | --- |
| Odyssey 4.1 | `0x3526A8` | 43 | 425 | `0x55238`; root literal `0x5524C` |
| SoulGold 1.1.4 | `0x1587364` | 27 | 617 | `0x1BD030`; root literal `0x1BD040` |

Each group pointer leads to an array of map-header pointers. A map
header points to its layout, events, scripts and connections. Layout
+0/+4 are width/height, +12 is the cell array, and +16/+20 point to the
two tilesets. The stored pointer-array span ends at the group root in
both images. These are original ROM directories; live map buffers are
separate. The native lookup itself has no independent global map limit.

## [06] Build fingerprints

Match the complete ROM MD5 before using a root from this page. An equal
game title or a shared reader does not establish equal table locations.

| Game / version | ROM MD5 |
| --- | --- |
| Clover 1.3.3 | `11de281e6d25ab281169588763d3bd2f` |
| Crown Beta 1 v9 | `2f344190e3c288fea360fa3e13f2c614` |
| Crystal Awakening 1.2.8 | `967a0b5b33089515033fe4000c80362f` |
| Dark Rising 1 (Kaizo) | `923609e3ff562cbed0ff9c4aae7618bc` |
| Dreamstone Mysteries, provided build | `9accb8a1e8cec1c263575679aa0de502` |
| Eclat Pourpre 2.0.1 | `0af3fcfe67525183ea36753659feae1c` |
| Elite Redux 2.65 Beta 2 | `5cfc389c1e6849dc7aa76093aa5c619e` |
| Elysium Part A 2.5.0 | `b16d27ee00538824ad70cdbed976b763` |
| Elysium Part B 2.5.0 | `fdec9ab03f8c165872ad22ba2277fce2` |
| Emerald Rogue 2.2.1-EX | `bf0e043f0e16119a2d6d7fa217080cdb` |
| Emerald Seaglass 3.0 | `fe5f3a1995ca8bb26c68b5f74360d798` |
| Evolved, provided build | `e69f125e67ec18d1c530b8b7894f7c9d` |
| Gaia 3.2 | `bc7ef5d26a4523e88ab52a0ad1cfdf4a` |
| Glazed 9.1.0 | `9b6cb066345ac85122ffcb6af8309335` |
| Heart & Soul 2.0.4 | `78e11918ad1f07e5d86515721139bec7` |
| Hearth 0.1.22 | `136ad124515896e9e219d7c1a2faa9ca` |
| HLW 0.3.19 | `781e971b406c305ea07e13ed1e259c50` |
| Hyper Emerald 5.7 EN + QoL 1.2 | `10678f513b451cf6d0b17942d4c3e679` |
| Lazarus v2 | `65581ef54ca858242db11429f469295f` |
| Mariomon 1.5.1 Anniversary | `0b1ea12c364366c69b0393e74bff864a` |
| Monomyth 1.0 | `673a904315bba74a836b84a87d999b1b` |
| Odyssey 4.1 | `c2f1f0d5a1659c05e2686c23a448b48c` |
| Odyssey II Demo 0.1.2 | `fa9f53c78a39fd633852e1503ac9e4f7` |
| Palimpsest 1.2 | `ea5208b43b1e9d6f5ce70772e4d3d5fe` |
| Radical Red 4.1 | `8529f3a45d32bce4da637976fcf269d4` |
| SoulGold 1.1.4 | `e89879f18b7b99139aa449601efc281f` |
| Sunset 1.0.5 | `2667aee4769f74249dafa48a2bbe481f` |
| Team Rocket Edition, Johto 2025-04-30 | `940b2d5aa219c7d377b89922844bb704` |
| Unbound 2.1.1.1 | `9cad8e771940e7f7094d13911552cef0` |
| Water Blue 1.4ml | `4d2b66192d692c9c9f3fffdd72218469` |
| Wishes of Tomorrow 1.2.5 | `0ac1ca7c2e9a9006d71a5251d3afcf62` |
