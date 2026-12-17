# Kingdom Hearts: Chain of Memories - Original Game Data

[Back to the game index](ActionGames.md#20-chain-of-memories)

## Contents

1. [Enemy and boss stats](#01-enemy-and-boss-stats)
2. [Battle cards and item cards](#02-battle-cards-and-item-cards), [field rewards](#field-card-reward-tables), [shop packs](#moogle-shop-card-packs)
3. [Enemy and boss decks](#03-enemy-and-boss-decks)
4. [Worlds and room definitions](#04-worlds-and-room-definitions)

These locations are for the 32 MiB USA `B8CE` image with SHA-1
`10729bd884f8fdca7a310b6d606c52e46657aa48`. The retained image's SHA-256
is `6f6e7b61bb7b6ef7e2bea6e9dd01e70570a715835cc3713abe86186fd2c4e28d`.

All table addresses below are ROM file offsets. Add `0x08000000` to get
their CPU ROM address. For example, file offset `0x1EF70D0` is CPU
`0x09EF70D0`. The `0x09` addresses are still ROM, beyond the first 16 MiB.
CPU addresses marked as readers identify original game code.

## [01] Enemy and boss stats

The base-stat table is `0x133E5C..0x13400C`: 54 records of eight bytes.
CPU `0x0800FB14` rejects IDs above 53 and returns `root + ID * 8`.
All 432 table bytes match the USA values in
[player_progression.c](https://github.com/Pheenoh/khcom/blob/5dc49b75068bfe24e07bdaf365570d64682680c3/src/player_progression.c).

| Offset | Size | Contents |
| --- | --- | --- |
| +0 | s16 | Base HP |
| +2 | s16 | Base attack |
| +4 | s16 | Base experience |
| +6 | s16 | Retained final field; zero in all 54 rows |

The table supplies a starting point. `InitEnemyBtlObj`, CPU
`0x0801B37C`, applies the floor's scaling and several boss-specific
overrides. Through floor 9, the multipliers are `256 + floor * 25` for
HP, `256 + floor * 102` for attack and `256 + floor * 384` for experience.
Later floors use 51, 76 and 640. The multiplied results are shifted right
eight bits.
[Enemy initialization](https://github.com/Pheenoh/khcom/blob/5dc49b75068bfe24e07bdaf365570d64682680c3/src/btl/battle_runtime.c#L1487).

Shadow, ID 0, has base HP 33, attack 2 and experience 3. Guard Armor,
ID 32, has base HP 200, attack 5 and experience 48. Several named boss
fights use explicit values in the initializer: Axel's first fight, for
example, sets 320 HP, attack 2 and experience 75. Riku, Axel, Larxene,
Vexen, Marluxia, Ansem and Lexaeus should be followed through that branch
before quoting their base rows as final fight stats.

`SetEnemyHpFromStats`, CPU `0x0801C7FC`, provides another HP path. It reads
the same base HP, multiplies it by the supplied scale and shifts right eight
bits, with a minimum of one. Individual enemy and boss tasks hold the
animation, movement and attack behavior.
[Enemy IDs](https://github.com/Pheenoh/khcom/blob/5dc49b75068bfe24e07bdaf365570d64682680c3/include/btl/enemy_ids.h),
[battle types](https://github.com/Pheenoh/khcom/blob/5dc49b75068bfe24e07bdaf365570d64682680c3/include/btl/battle.h).

## [02] Battle cards and item cards

`gCardDefs` starts at `0xF70AB0` and ends at `0xF7CBA8`: 950 records of
52 bytes. All 19,000 bytes of scalar fields and trailing parameters match
the USA source definitions. The seven pointer fields in each record were
also checked against the supplied ROM's bounds, allowing null fields.
The field table below is selective; the full record stride remains 52 bytes.
[Card definitions](https://github.com/Pheenoh/khcom/blob/5dc49b75068bfe24e07bdaf365570d64682680c3/src/card/card_catalog.c),
[CardDef layout](https://github.com/Pheenoh/khcom/blob/5dc49b75068bfe24e07bdaf365570d64682680c3/include/card/card_types.h).

| Offset | Size | Contents |
| --- | --- | --- |
| +0x00/+0x04/+0x08 | Pointers | Main frame/graphics, tiles and palette |
| +0x0C | pointer | Card name |
| +0x10/+0x14/+0x18 | Pointers | Secondary frame/graphics, tiles and palette |
| +0x1C | u16 | Card kind |
| +0x1E | u16 | Flags |
| +0x20 | byte | Printed value |
| +0x24 | u32 | Move/effect selector |
| +0x28 | u16 | Catalog number |
| +0x2A | byte | Category: attack, magic, item or enemy |
| +0x2C | u16 | Base CP cost |

The same catalog includes item and enemy cards. Item behavior is selected
by the card's kind and move, together with its flags. Flag `0x02` marks an
item, `0x04` a summon, `0x08` a friend and `0x10` a gimmick. Struct alignment
leaves +0x21..0x23 and +0x2B outside the named fields.

Card ID 0 is Kingdom Key with printed value 0 and base CP 10; ID 1 is
its value-1 entry. `GetCardCpCost`, CPU `0x080609AC`, masks the card ID
with `0x0FFF` and uses this 52-byte stride. Premium cards use the stored
base CP. For valued cards through ID 449, ordinary CP is
`base + (base / 10) * (value - 1)`, with value 0 treated as 10 and integer
division. Other cards use the stored cost.
[CP and Moogle-point readers](https://github.com/Pheenoh/khcom/blob/5dc49b75068bfe24e07bdaf365570d64682680c3/src/card/card_catalog.c#L7563).

### Field card reward tables

For battle cards found in the field, follow these original USA locations.
These are ROM file offsets, separate from the map-card reward tables.

| Data | ROM location | Layout |
| --- | --- | --- |
| World reward lists | `0x1EF8388` | Fourteen pointers to per-world lists |
| Reward definitions | `0x185814C` | 40 records, 4 bytes each; +0 is the obtained-kind check, +2 is the base card ID |
| Printed-value weights | `0x1858238` | Ten u16 weights, in printed-value order 0..9 |

Each world-list row is eight bytes. Byte +0 selects the reward definition;
u16 +2 is its normal weight, and u16 +4 is the alternate weight used when
the caller's `worldPrize` argument is nonzero. Index 41 ends the list.

CPU `0x080E8E74` draws 0..9,999, walks the chosen weight column and
subtracts each passed row's weight. If the selected kind has not been
obtained, it substitutes reward definition 0, 20 or 31 according to the
selected index's range. Those are the fallback entries in this reader.

CPU `0x080E8F0C` selects the printed value using these separate weights:

| Printed value | Weight out of 10,000 |
| --- | --- |
| 0 | 500 |
| 1 | 1,500 |
| 2 | 1,500 |
| 3 | 1,600 |
| 4 | 1,400 |
| 5 | 1,000 |
| 6 | 1,000 |
| 7 | 600 |
| 8 | 500 |
| 9 | 400 |

These are the value roll's weights before inventory limits and other
caller rules. The field spawn path adds the rolled value to eligible base
card IDs and checks the owned count before creating the pickup.
[Reward definitions and weights](https://github.com/Pheenoh/khcom/blob/5dc49b75068bfe24e07bdaf365570d64682680c3/src/map/map_data.c#L742),
[field selection and spawn code](https://github.com/Pheenoh/khcom/blob/5dc49b75068bfe24e07bdaf365570d64682680c3/src/map/map.c#L2225).

### Moogle shop card packs

The shop has its own card weights. These ROM file offsets belong to the
same USA image as the catalog above:

| Data | ROM location | Stored entries |
| --- | --- | --- |
| Printed-value weights | `0x1993334` | Ten u16 weights |
| Attack-pack cards | `0x1993348` | 17 records |
| Magic-pack cards | `0x1993458` | 14 records |
| Item-pack cards | `0x1993538` | 7 records |
| Pack-table directory | `0x19935A8` | Three eight-byte pointer/count records |

Each card record is 16 bytes: u16 +0 is the base card ID, u32 +4 is the
obtained-kind check, and four u16 weights at +8 select pack tiers 0..3.
The directory stores the list pointer at +0 and its s16 count at +4.

`RollMooglePackCards`, CPU `0x08103F94`, uses category 0 for attack,
1 for magic, 2 for items and 3 for the assorted pool. It leaves out
zero-weight rows, totals the selected tier's weights, then makes five
weighted selections. Assorted packs combine all three lists before the
roll; a weight is relative to that combined total.

Each selection checks whether its kind has been obtained. A failed check
substitutes Kingdom Key, Cure or Potion according to the selected card's
category. The reader then adds the printed-value roll. Attack and magic
cards have a separate 10-in-100 premium roll; item cards skip that roll.
If the collection cannot accept the card, its Moogle-point value is
credited instead.

The value reader is CPU `0x08103F3C`. Its weights for values 0..9 are
`5, 15, 15, 16, 14, 10, 10, 6, 5, 4`, out of 100. These shop tables,
the kind check and the premium roll supply the decisions here.
[Shop tables](https://github.com/Pheenoh/khcom/blob/5dc49b75068bfe24e07bdaf365570d64682680c3/src/menu/mode_ms.c#L92),
[pack and value selection](https://github.com/Pheenoh/khcom/blob/5dc49b75068bfe24e07bdaf365570d64682680c3/src/menu/mode_ms.c#L945).

## [03] Enemy and boss decks

The deck-pointer table is `0x1EE275C`, with 54 pointers. The matching
54 count bytes are at `0xF7DAC4`. Each pointer leads to its original list
of 32-bit card IDs. Every stored list and every card ID was compared with
the USA definitions in
[boss_card_data.c](https://github.com/Pheenoh/khcom/blob/5dc49b75068bfe24e07bdaf365570d64682680c3/src/card/boss_card_data.c).

CPU `0x08090EA0`, `EnemyUsecard_0`, selects the list by enemy variant,
reads its count, chooses an entry and indexes `gCardDefs` at a 52-byte
stride. The root and count loads are at `0x08090ED8` and `0x08090EE2`.
[Enemy card reader](https://github.com/Pheenoh/khcom/blob/5dc49b75068bfe24e07bdaf365570d64682680c3/src/card/card_enemy.c#L490).

| Enemy/boss | ID | Card-ID list | Stored entries | Active count |
| --- | --- | --- | --- | --- |
| Shadow | 0 | `0xF7D638` | 3 | 3 |
| Guard Armor | 32 | `0xF7D76C` | 10 | 10 |
| Darkside | 38 | `0xF7D6A8` | 10 | 10 |
| Lexaeus | 53 | `0xF7DAA0` | 9 | 0 |

Keep stored length and active count separate. The Lexaeus source retains
nine IDs while the count table supplies zero; that does not establish that
the generic random-deck path runs for that fight. Boss-specific tasks can
request cards through their own logic.

## [04] Worlds and room definitions

The original world-to-room-definition pointer table is `0x1EF70D0`, with
14 entries. It reaches 13 distinct definitions; world slot 13 reuses slot
0's definition. CPU `0x080E49DC` reads the current world, loads the pointer
and stores it in the field state before allocating generated map cells.
[World pointer table](https://github.com/Pheenoh/khcom/blob/5dc49b75068bfe24e07bdaf365570d64682680c3/src/map/map_data.c#L22).

A room definition is 60 bytes. It supplies a world's graphics, decoration
rules, tile animations, event tables and song. The current room's generated
layout is built in RAM from those resources and the selected map card.

| Offset | Size | Contents |
| --- | --- | --- |
| +0x00/+0x04 | Pointer/u16 | Palette and byte length |
| +0x08/+0x0C | Pointer/u16 | Main tiles and byte length |
| +0x10/+0x14 | Pointer/u16 | Secondary tiles and byte length |
| +0x18/+0x1C/+0x20 | Pointers | Three authored map/layer resources |
| +0x24/+0x28 | Pointers | Decoration rules for the first and second layers |
| +0x2C | pointer | Tile animations |
| +0x30/+0x34 | Pointers | Sora and Riku event tables |
| +0x38 | u16 | Song |

World 0's definition is CPU `0x0984D2D8`; world 1's is
`0x0984DFD8`. The palette and tile lengths in all 14 pointer slots fit
inside the supplied ROM.
[Room structure](https://github.com/Pheenoh/khcom/blob/5dc49b75068bfe24e07bdaf365570d64682680c3/include/map/map_room_types.h),
[authored room resources](https://github.com/Pheenoh/khcom/blob/5dc49b75068bfe24e07bdaf365570d64682680c3/config/assets/map_rooms.yaml).
