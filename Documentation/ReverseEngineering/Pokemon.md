# Pokemon native data differences

For the extraction, catalog, reader and drawing code behind these findings,
start with the [Pokemon map walkthrough](../Development/PokemonMaps.md).

For the original trainer headers and party records, see the
[trainer-data guide](DataLocations/PokemonTrainers.md).

## Contents

- [01] [Crown Beta 1 v9](#01-crown-beta-1-v9)
- [02] [Unbound 2.1.1.1 English](#02-unbound-2111-english)
- [03] [Extension rules](#03-extension-rules)

## [01] Crown Beta 1 v9

Historical Crown research used ROM MD5 `2f344190e3c288fea360fa3e13f2c614`. Map
headers follow the FireRed layout at group table `0x711468`, but scripts come
from Crown's override table: `0x127B198 + (group * 124 + map) * 16`. Word 0
points to 16-byte object script entries ending with an all-zero entry; word 1
is sign/background scripts and word 2 coordinate triggers. FireRed item IDs
must not be substituted.

The item table is `0x1BC6DD0 + id * 68`, IDs 1..132. Byte 0 is pocket, `+8`
name, `+12` description, `+0x3C` compressed 32 x 32 4bpp icon, and `+0x40`
palette. Potion is ID 33. Native Bag slots begin at `0x0203B9C8`.

Item balls use script flags; some differ from object-template flags. Recorded
extraction found 32 confirmed balls across 17 maps and 13 objects without
reward scripts. Old FireRed background hidden items were not accepted as Crown
items. No guessed hidden pickup locations should be added.

The party supports up to nine 36-byte records at `0x0203B788`: species low
nine bits at `+4`, HP at `+6`, held item at `+0x0C`, level at `+0x0E`,
nickname at `+0x12`. Max HP uses `base + base * level * 40 / 100`, with base
from `0x09BD18DC + species * 112 + 0x29`. Registered item is `0x0203C102`.

Native remove/add Bag routines are `0x09239A70` / `0x092399D8`; limits are 99
Poke Balls and 999 other items. Historical action guards require callbacks
`0x08056535` / `0x080565B5` and script lock `0x03000F9C == 0`. Captured action
fixtures are distinct from live verification of every action.

## [02] Unbound 2.1.1.1 English

Recorded party count is `0x02024029` and party records begin at `0x02024284`,
100 bytes each. Bag descriptors at `0x0203988c` have five pointers with
capacities 450, 75, 50, 128 and 75. Historical field callbacks at `0x030030f4`
/ `0x030030fc` were `0x080565b5` / `0x08056a15`; native script lock is at
`0x03000f9c`. These observations require matching version and current-state
guards before writes.

The extracted relocated map table had 645 maps, 2,148 warps and 267
connections. Preview browsing does not move the live player or write RAM.
Dynamic return exits need a known previous preview. Unused map 1:64 had no
picture and must not receive invented replacement artwork. Icicle Cave's seven
original passage metatiles use story variable `0x5019 >= 3`.

Native Bag/Party loading, captured pixel matches and action fixtures do not
establish full native menu parity. Preserve partial and unfinished work and
describe its tested scope. See [runtime/latency findings](PokemonRuntime.md).

## [03] Extension rules

Fan games can relocate party records, graphics tables, quantities, flags,
callbacks and species metadata. Do not assign one game's menu permissions,
coordinate conversion or memory offsets to all games. Active Pokemon fan-map
work and Kirin integrations have their own project scope; see
[Pokemon fan maps](../GameSupport/PokemonFanMaps.md).
