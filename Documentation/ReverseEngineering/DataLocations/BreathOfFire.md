# Breath of Fire - Where the game data was found

[All games](../GameDataIndex.md) |
[Address key](../GameDataIndex.md#01-how-to-read-the-locations)

EMI is an archive/container, not a single kind of map file. An area can carry
geometry, textures, sprite programs and other sections. The loaded addresses
below identify sections in those archives; they are not offsets into the disc.
For the app side, read the
[BOF III/IV map walkthrough](../../Development/BreathOfFireMaps.md).

## Contents

- [01] [Breath of Fire GBA](#01-breath-of-fire-gba)
- [02] [Breath of Fire II GBA](#02-breath-of-fire-ii-gba)
- [03] [Breath of Fire III](#03-breath-of-fire-iii)
- [04] [Breath of Fire IV](#04-breath-of-fire-iv)
- [05] [Breath of Fire Dragon Quarter](#05-breath-of-fire-dragon-quarter)

## [01] Breath of Fire GBA

USA Rev 0, ABFE. All addresses in this table are ROM file offsets.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | `0xF9244` bank descriptors, `0xF91C4` world-sector pointers, `0xF92D4` map descriptors | Nine banks and 496 map IDs. [Source](../../../Scripts/Extract-Bof1-Gba.py#L22) |
| Enemy stats | `0x2D1698 + enemy ID * 31`, 128 records; names via `0x14E47C` | HP is u16 at +9, AP u16 at +11, level byte +13, power/defense bytes +15/+16 scaled by two, speed byte +17. [Source](../../../Scripts/Extract-Bof1-Gba.py#L78) |
| Bosses | Enemy records above | The extractor does not maintain a separate boss-stat table or a complete boss-ID classification. |
| Items and rewards | `0x14F530` item-name pointers; `0x2D4674` reward records | 256 names. Reward record selected by enemy byte +20; rewards also use the scale byte at +26. [Source](../../../Scripts/Extract-Bof1-Gba.py#L75) |
| Chests and hidden pickups | `0x21E97C` chests; `0x2210FC` hidden pickups | [Source](../../../Scripts/Extract-Bof1-Gba.py#L95) |
| Sprites | `0x1E4804..0x1F4ABC` sprite-template range | [Source](../../../Scripts/Extract-Bof1-Gba.py#L53) |

The [ROM research guide](../../../Romhacking/GBA/BOF1/README.md) gives the map
and DrWarp background.

## [02] Breath of Fire II GBA

Europe, AB2P revision 0, with Breath of Fresh Fire 1.0 revision 1 and Sound
Restoration 1.2 Europe. Addresses below are ROM file offsets unless marked
CPU. SHA-256:
`7ca0512eee02d7832f2cef35bc6b14f674894a82cf5d6d8bd221c3e5fe491615`.

[Enemy records](#021-enemy-records) |
[Rewards and drops](#022-rewards-and-drops)

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | `0x21C338..0x21E738` area descriptors; `0x21ED64` layouts | Resource directory `0x20D4D8`, graphics `0x20DAD8`, graphics offsets `0x211D38`. [Source](../../../Scripts/Extract-Bof2-Gba.py#L12) |
| Enemy stats | `0x193874 + enemy ID * 32`, 200 stored rows | Eight-byte encoded name; HP/AP u16 +8/+10, attack/defense/agility u16 +13/+15/+17. [Fields below](#021-enemy-records). |
| Bosses | Same enemy table | Examples: Baba ID 180, Habaruku190, Deathevn191 and the opening Beak196. |
| Rewards and drops | Enemy +20/+22 for XP/zenny; drop item pairs at `0x35BDD0` | The enemy row selects an item pair and a drop threshold. [Selection rules](#022-rewards-and-drops). |
| Pickups | `0x35FFF4` sparse area-offset table | Four-byte x/y/item/flag records after a count; field interaction routine at ROM offset `0xE1A4`. [Source](../../../Scripts/Extract-Bof2-Gba-Items.py#L4) |
| Sprites and poses | `0x2D6AB4` object pages; `0x2AFD44` poses; `0x2FB194` world icons | Object pages are `0x300` bytes each. [Source](../../../Scripts/Extract-Bof2-Gba-Actors.py#L15) |
| Palettes | `0x212338..0x21C338` chunks; `0x23D444..0x243544` index | [Source](../../../Scripts/Extract-Bof2-Gba.py#L20) |

### [02.1] Enemy records

The native initializer reads the table pointer at ROM `0x25BB0`. The reload
routine at `0x89E34` reads an enemy ID, multiplies it by 32 and uses the same
root, CPU `0x08193874`.

| Row offset | Stored value |
| --- | --- |
| +0..7 | Eight-byte name in the game's character encoding |
| +8 | HP, unsigned 16-bit |
| +10 | AP, unsigned 16-bit |
| +13 / +15 / +17 | Attack / defense / agility, unsigned 16-bit |
| +20 / +22 | Base XP / zenny, unsigned 16-bit |
| +24, bits 0..6 | Drop item-set index |
| +26, bits 4..6 | Drop threshold index |

The initializer also copies byte parameters into the runtime enemy record.
These destinations are offsets from that runtime record, not ROM offsets.

| Stored byte | Native use |
| --- | --- |
| +12 | Copied to runtime enemy +`0xAA` at ROM `0x25C56..0x25C62` |
| +19 | Copied to runtime enemy +`0xB6` at ROM `0x25C64..0x25C70` |
| +25 | Copied to runtime enemy +`0xAB` at ROM `0x25C72..0x25C7E` |
| +26, bit 0 | Copied to runtime enemy +`0xAC` |
| +26, bits 1..3 | Indexes the byte table at ROM `0x1342D6`; result goes to runtime enemy +`0x9C` |
| +26, bits 4..6 | Selects the drop threshold described below |
| +27 / +28 / +29 | Copied to runtime enemy +`0x9E` / +`0x9D` / +`0xA1` |
| +30 | Added to source object +5; the byte result is written to destination object +5 |
| +31 | Added to source object +9; the byte result is written to destination object +9 |

The +26..29 reads are at ROM `0x25C80..0x25D0E`. The +30/+31 calculations are
in routine `0x8A118`: the source and destination objects are its two
arguments, and both results are stored as bytes. The +26 masks above describe
this initializer's reads; retain the full stored byte when editing a row.

The 200 stored rows end before ROM `0x195174`, where the following data block
begins. That is the stored span, not a runtime guard: the native index helper
accepts an eight-bit enemy ID.

The initializer at ROM `0x25B04` copies HP and AP to both current and maximum
values. Some initialization paths add a small random amount to agility. Bosses
use these rows too; the IDs above identify examples within the same enemy
array.

### [02.2] Rewards and drops

Enemy +20 and +22 hold base rewards. At ROM `0x25C24..0x25C44`, the
initializer doubles XP and triples zenny when RAM `0x02006EE8` bit `0x2000` is
clear. Keep those battle values separate from the stored amounts.

Drop item pairs start at ROM `0x35BDD0`, two bytes per set. The low seven
bits of enemy +24 select the pair. Enemy +26 bits 4..6 select a byte at
`0x1342DE`:

| Selector | Threshold |
| --- | --- |
| 0 / 1 / 2 / 3 | 1 / 2 / 4 / 8 |
| 4 / 5 / 6 / 7 | 16 / 32 / 64 / 255 |

The check at ROM `0x25CDC` allows a drop when a random byte is below that
threshold. Its low two bits also choose the item: zero selects the second
entry, otherwise the first. Both tests use the same random byte, so the second
item is not an independent one-in-four draw.

The [Fresh Fire author page](https://www.jeffludwig.com/bof2/download.php)
identifies the European base required by this patch. Use the build hash above
when following these locations in a ROM editor.

## [03] Breath of Fire III

PS1 USA 1.1. Paths are on the disc; addresses are section load addresses.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps and terrain | `BIN/WORLD00/AREA007.EMI` is a concrete field-area example; other AREA files are indexed from the disc directory | [Source](../../../Scripts/Extract-Bof3-Field-Sprites.py#L64); [Terrain decoder](../../../Scripts/Extract-Bof3-Maps.py) |
| 3D geometry | AREA EMI section loaded at `0x80104000` | [Source](../../../Scripts/Export-Bof3-Geometry.py#L33). The exported `B3G1` file is PixelNavigator output. |
| Enemy records | AREA EMI section loaded at `0x800E4000`; records at section +72, stride 136; example `BIN/WORLD00/AREA000.EMI` file +`0xB7848` | Name +0..7, zenny u16 +16, XP u16 +18, level byte +20, sprite key u16 +22. Recorded structure also identifies HP/AP u16 +32/+34, power/defense +36/+38, agility/intelligence +40/+42. [Catalog consumer](../../../Scripts/Complete-Bof3-Battle-Catalog.py) |
| Bosses | Enemy catalog and per-area sprite/geometry resources | No universal standalone boss file is established. Torch uses AREA120 flame geometry instead of a normal enemy sprite descriptor. [Source](../../../Scripts/Complete-Bof3-Battle-Catalog.py#L17) |
| Items and genes | `BIN/ETC/GAME.EMI`: items +`0x33964`, key items +`0x33FDC`, weapons +`0x340DC`, armor +`0x348A4`, accessories +`0x34E7C` | Recorded table counts are 92, 16, 83, 68 and 52. Shops are file +`0x3528C`, abilities +`0x3570C`. These are offsets within GAME.EMI. Gene scripts remain in area section `0x801F2C00`. [Source](../../../Scripts/Extract-Bof3-Genes.py#L15) |
| Field sprites | AREA EMI: descriptors `0x800E3800`, programs `0x800D3800`, palettes `0x80033800` | [Source](../../../Scripts/Extract-Bof3-Field-Sprites.py#L47) |
| Party sprites | `BIN/PLCHAR/PL{group}.EMI`; battle banks under `BIN/BPLCHAR/BPLD{group}.EMI` and BPLU files | Compressed section loaded at `0x8003B800`. [Source](../../../Scripts/Extract-Bof3-Party.py#L68) |
| Battle code | `BATTLE.EMI` and `BATTLE2.EMI` | These contain the duplicate damage-clamp routines. This does not establish the location of every enemy stat. [Patch source](../../../Romhacking/PS1/BOF3/patch_bof3_max_damage.py#L6) |
| Chest records | `BIN/WORLD00/AREA005.EMI` +`0xABC89` Skill Ink; AREA006 +`0xC2068` Green Apple; AREA007 +`0xB3565` Vitamin | These are per-file pickup/script descriptors, not one contiguous world table. The recorded three-byte chest structure is memory flag, item index and item type. [Catalog consumer](../../../Scripts/Complete-Bof3-Battle-Catalog.py) |
| Enemy behavior | Same record: initial skills +24..31; four 16-byte blocks at +52, +68, +84 and +100 | [Block fields and native readers](#enemy-behavior-blocks). |
| Steals and drops | Same 136-byte enemy record: steal index/type/rate +44/+45/+46; drop index/type/rate +48/+49/+50 | Indices/types are bytes; rates are u16 fields in the recorded structure. Resolve item categories through GAME.EMI tables. [Catalog consumer](../../../Scripts/Complete-Bof3-Battle-Catalog.py) |

The enemy-section details above come from the recorded original AREA scan.
That scan's research driver is local; `Complete-Bof3-Battle-Catalog.py` reads
its `native-enemies.json` output. The JSON name is not an original disc
filename. The additional stat and item locations come from the retained
`struct_monster.txt`, `tables_list_1.1.txt` and per-file pointer lists. The
item/equipment roots were checked against the original GAME.EMI. The native
behavior readers below explain the four skill-control blocks.

### Enemy behavior blocks

Each 136-byte enemy record contains the initial eight skill IDs at decimal
+24..31, then four **16-byte behavior blocks** at +52, +68, +84 and +100.
These live with the monster definition in the area's section loaded at
`0x800E4000`; they are not separate files inside the EMI.

The native readers in `BIN/BATTLE/BATTLE.EMI` and `BATTLE2.EMI` use
`0x800E4048 + enemy_index * 136 + 52 + block_index * 16`. The two battle files
are identical in the USA 1.1 image. Their SHA256 is
`74c4b1e4e5ab638c5af136e90e9f73cb103c7c11249715108332c59eee59c3cf`.

Offsets in the following table are decimal, relative to one behavior block:

| Block offset | Native use |
| --- | --- |
| +0 | Condition selector: [before-action tests](#conditions-checked-before-enemy-actions) and [reactions](#conditions-checked-after-an-action) |
| +1 | Action selector, 0..7; [effect and parameter meanings](#action-effects) |
| +2 / +3 | Selection mask or pattern, followed by the action's parameter |
| +4 | [Action-mix index](#action-mix-and-skill-choices), copied to live enemy +`0x7E` |
| +5 | Zero in all 5,600 blocks read from this build |
| +6..7 | [Battle-message ID](#battle-messages), u16; zero skips the message |
| +8..15 | Eight skill IDs, copied to live enemy +`0x8C..0x93` |

The original readers separate each block into a condition, an action and
its parameters, an action mix, eight skills and an optional battle message.
The area pointer list covers **1,400 stored record instances in 200 AREA
files**, including repeated enemies.

#### Action effects

Block +1 selects the change below. The parameters are bytes at block +2
and +3. The action runs before the common code replaces the action mix
and eight skill IDs.

| Action | Effect | Parameter at +2 | Parameter at +3 |
| --- | --- | --- | --- |
| 0 | Keep the action-specific fields | Not read | Not read |
| 1 | Replace the targeting pattern at live enemy +`0x80` | New pattern | Not read |
| 2 | Apply status bits through the native status routine | Status mask | Not read |
| 3 | Scale selected HP, AP or base stats | Stat mask below | Multiplier in tenths |
| 4 | Replace selected resistance classes | Resistance mask below | New stored resistance class |
| 5 | Change steal/drop rate codes | Bit 1: steal; bit 0: drop | New rate code |
| 6 | Scale battle rewards | Bit 1: XP; bit 0: zenny | Multiplier in tenths |
| 7 | Set a battle flag used by condition 39 | New flag byte | Not read |

Action 5 writes the low byte of each selected u16 rate field: live +`0x9A`
for steal, +`0x9E` for drop. The upper byte stays intact. The original
definition's item IDs and categories are kept. This changes the rate code,
rather than replacing the item.

Action 6 uses `floor(old_reward * parameter / 10)`, capped at 65,535.
For example, parameter 30 triples the selected reward; parameter 0 clears
it. XP and zenny can be selected separately.

The stat mask for action 3 is:

| Mask | Changed field |
| --- | --- |
| `0x80` | Current HP |
| `0x40` | Current AP |
| `0x20` | Base power |
| `0x10` | Base defense |
| `0x08` | Base agility |
| `0x04` | Base intelligence |
| `0x02` | Level |
| `0x01` | No change in this helper |

HP and AP are multiplied by `parameter / 10`, rounded down and capped at
their base HP/AP values. Power, defense, agility and intelligence use the
same factor, with a cap of 999. These base stats then pass through the
game's derived-stat update.

The level branch is different: CPU `0x8009CF18` multiplies by the
parameter twice. Its result is `floor(old_level * parameter * parameter /
10)`, capped at 999, within the nonoverflowing range used here. For
example, level 20 with parameter 6 becomes 72. Reusing the other stat
formula for this bit would give 12.

Action 4 maps bits `0x80, 0x40, 0x20, 0x10, 0x08, 0x04, 0x02, 0x01`
to Fire, Frost, Thunder, Earth, Wind, Holy, Psionic and Death respectively.
The helper at CPU `0x8009CF80` writes the corresponding base resistance
byte. Its eight entries skip the separate Status resistance byte.

#### Resistance classes

The nine bytes at enemy-definition +120..128 are Fire, Frost, Thunder,
Earth, Wind, Holy, Psionic, Status and Death. Higher classes usually reduce
the effect, but Holy uses separate damage and recovery tables.

For one selected attribute, the original signed coefficients are:

| Class | Ordinary damage | Holy damage | Holy recovery |
| --- | --- | --- | --- |
| 0 | 300% | 300% | -300% |
| 1 | 200% | 200% | -200% |
| 2 | 100% | 200% | -100% |
| 3 | 75% | 150% | 0% |
| 4 | 50% | 125% | 50% |
| 5 | 25% | 100% | 100% |
| 6 | 0% | 50% | 200% |
| 7 | -100% | 0% | 400% |

Negative damage coefficients take the absorption route. Negative Holy
recovery turns recovery into damage. Ordinary elemental coefficients are
at CPU `0x800B493C`; Psionic/Status/Death damage uses an identical array at
`0x800B495C`. Holy damage uses `0x801EAFC0`, while Holy recovery uses
`0x800B497C`. Each array has eight signed 16-bit entries.

Infliction uses different tables:

| Class | Psionic / Status / Death | Holy's Kyrie path |
| --- | --- | --- |
| 0 | Special hit marker `0xFFFF` | Special hit marker `0xFFFF` |
| 1 | 150 | 200 |
| 2 | 100 | 100 |
| 3 | 75 | 50 |
| 4 | 50 | 25 |
| 5 | 25 | 0 |
| 6 | 0 | 0 |
| 7 | 0 | 0 |

Those are input coefficients, not final hit percentages. The callers apply
their other checks and stat adjustments. The original getters at CPU
`0x800A2D70` and `0x800A3060` read the arrays at `0x800B494C` and
`0x800B496C`. Keep damage, recovery and infliction separate when decoding
the same resistance byte.

#### Conditions checked before enemy actions

The scan at CPU `0x8009BFC4` visits eligible enemies and their four blocks.
It checks more than HP and AP. Several selectors compare the battle's
remaining actors or its round counter.

| Condition | Test |
| --- | --- |
| 11 | Current HP is at most one quarter of maximum HP |
| 12 | Current HP is at most one half of maximum HP |
| 13 | Current AP is at most one tenth of maximum AP |
| 14 | At least one eligible enemy has its critical-HP flag set |
| 15 | The remaining-enemy count is below the battle's enemy-total counter |
| 16 | The remaining-enemy count is exactly 1 |
| 17 | Current HP is above one half of maximum HP |
| 18 | Current AP is above one half of maximum AP |
| 19 | Round counter is 2 |
| 20 | Round counter is 10 |
| 21 | The first party actor's level is at least 6 above this enemy's level |
| 25 | Round counter is even |
| 26 | Round counter is odd |
| 27 | Round counter is divisible by 3 |
| 28 | Round counter is not divisible by 3 |
| 29 | The remaining-party count is exactly 1 |
| 30 | The remaining-party count is not 1 |
| 31 | The remaining-enemy count equals the enemy-total counter |
| 32 | The remaining-enemy count is not 1 |
| 38 | All three other blocks are defined and already latched |
| 39 | The shared flag byte set by action 7 is exactly 1 |

The maximum is divided first for the HP/AP tests, with fractions rounded
down. Equality enters conditions 11-13, while 17 and 18 require a value
above the halfway mark.

Condition 14 reads a maintained flag, rather than repeating condition 11.
The enemy refresh at `0x801E9744..0x801E9794` sets status bit `0x2000`
when current HP is strictly below `floor(maximum HP / 4)`, and clears it
otherwise. The scan counts that flag only on eligible enemies. At exactly
one quarter, condition 11 can match while the refreshed critical-HP flag
is clear.

The enemy-total and remaining-enemy counters are bytes at RAM
`0x801462F2` and `0x801462F3`. The battle loader initializes the remaining
counter from the total; enemy removal decreases the remaining counter.
The remaining-party byte is `0x801462F1`. These tests read the counters,
not a fresh count of the visible sprites.

The round counter is the u32 at `0x801463D0`. Battle setup writes 1 at
`0x801D12F0`; the round-transition path increments it at `0x801D4D08`.
Conditions 25-28 repeat as that counter advances. Their latch can clear
between matching rounds, allowing the block to run again.

Condition 21 reads byte `0x80145F0A`, the level in the first party actor,
and compares it with this enemy's u16 level at live +`0x88`. It does not
search the whole party for the highest level.

Each block has its own latch bit at live enemy +`0xE1`. A matching
evaluated condition applies the block and sets its bit. It does not apply
the block again while the condition stays true. A failed test clears that
bit, so a later false-to-true change can apply the block again. Eligibility
checks happen before these tests; a matching condition does not make a
defeated enemy act.

For condition 38, all three other blocks must have condition values other
than 99 and their latch bits must be set. A block marked 99 makes this
dependency test fail. The reader is at `0x8009C794`. Condition values
handled by the separate reaction reader skip this scan; they are not
ordinary failed HP/AP tests here.

#### Conditions checked after an action

The separate reader at CPU `0x8009BBE8` checks the affected enemy's blocks.
It handles the following reaction selectors:

| Condition | Reaction test | Uses the block latch |
| --- | --- | --- |
| 0 | Fire attribute and a nonzero HP-amount field | Yes |
| 1 | Frost attribute and a nonzero HP-amount field | Yes |
| 2 | Thunder attribute and a nonzero HP-amount field | Yes |
| 3 | Earth attribute and a nonzero HP-amount field | Yes |
| 4 | Wind attribute and a nonzero HP-amount field | Yes |
| 5 | Holy attribute and a nonzero HP-amount field | Yes |
| 6 | Psionic attribute and a nonzero HP-amount field | Yes |
| 7 | Death attribute and a nonzero HP-amount field | Yes |
| 8 | Status attribute and a nonzero HP-amount field | Yes |
| 9 | Ability action and a nonzero HP-amount field | Yes |
| 10 | Ordinary attack and a nonzero HP-amount field | Yes |
| 22 | Blind status is set | Yes |
| 23 | Poison status is set | Yes |
| 24 | The low byte of the steal-rate field is zero | Yes |
| 33 | Fire attribute and a nonzero HP-amount field | No |
| 34 | Frost attribute and a nonzero HP-amount field | No |
| 35 | Thunder attribute and a nonzero HP-amount field | No |
| 36 | Ordinary attack and a nonzero HP-amount field | No |
| 37 | The signed HP amount is at least the enemy's current HP | Yes |

The attribute helper at `0x8009C8AC` follows the current action. For an
ability action, native action type 4, it reads the ability's u16 attribute
word at `0x801CA71C + ability ID * 20`. For an ordinary attack, type 1,
it reads the acting party member's equipped weapon and that weapon's
attribute byte at `0x801C90EB + weapon ID * 24`. The latter branch accepts
party actor slots 0..2; it does not supply the Death attribute. Other
action types do not pass this helper.

The masks for conditions 0..8 are `0x001`, `0x002`, `0x004`, `0x008`,
`0x010`, `0x020`, `0x040`, `0x100` and `0x080`, in that order. The
HP-amount field is the signed halfword at live enemy +`0xF8`. The helper
tests it for nonzero, so a negative amount can pass too. These are
attribute-and-amount checks, rather than a promise that only positive
damage causes the reaction.

Condition 22 reads Blind bit `0x0008` at live +`0x82`; condition 23 reads
Poison bit `0x0080`. The original item table supplies a useful cross-check:
Eye Drops, item 11, calls the status remover with mask `0x0008` at
`0x8009DFFC`. Antidote, item 10, uses mask `0x0080` at `0x8009DFCC`.
Their names come from `BIN/ETC/GAME.EMI` item records at file
`0x33964 + item ID * 18`.

Condition 24 reads byte +`0x9A`, not the whole u16 steal-rate field. It
can match when that low byte was already zero; the test alone does not
prove that an item was successfully stolen. Condition 37 compares the
signed amount with u16 current HP at +`0x94`. Keep that exact comparison
when reading the block; it is not a separate maximum-HP threshold.

For the rows marked Yes, a match applies the block only if its latch is
clear, then sets it. A failed reaction test leaves the latch unchanged in
this reader. Selectors 33-36 bypass that latch check and write, allowing
the block to run on each matching reaction. This differs from the
before-action tests, which clear their latch when their test becomes
false. Condition 99 is skipped by both readers.

#### Action mix and skill choices

Block +4 replaces the action-mix index at live enemy +`0x7E`. The initial
value comes from enemy-definition +10. Its table is CPU **`0x800B51F8`**,
inside `BATTLE.EMI`; the native selector starts at `0x801E25E0`.

Each table byte packs four two-bit choices. The game uses the RNG's low
two bits to choose a pair:

```text
choice = (mix_table[mix_id] >> ((random_value & 3) * 2)) & 3
```

The pair codes select attack, defend, escape and skill use. IDs 0, 1, 2
and 3 select only those respective actions. Mix ID 4 stores `0x40`, giving
three attack choices and one defend choice. ID 32 stores `0xE4`, giving
one of each. These are the stored mix entries before eligibility checks.

Targeting-pattern bits `0x80`, `0x40` and `0x20` allow defend, escape and
skill use. A disallowed selection falls back to an ordinary attack. The
skill branch draws another RNG value, masks it with 7 and reads that slot
from the current eight-skill list. Repeated skill IDs therefore carry more
weight in that list. Individual skill checks can still change the result.
The [enemy database guide](https://gamefaqs.gamespot.com/ps/196817-breath-of-fire-iii/faqs/57525)
describes the same four action types and their eligibility rules.

#### Battle messages

The u16 at block +6 is a **battle-message ID**. If the enemy still has HP and the eight-entry queue has room, a nonzero
ID is queued with its index. The queue reader at CPU `0x801D29C0` passes it to
the original text lookup at `0x801502D0`, then queues the returned text
pointer for display. Another battle-state path uses the same sequence at
`0x801D438C`.

The text section in `BATTLE.EMI` loads at `0x8001A000`. The ID's high two
bits select one of four subtable offsets; its low 14 bits select a u16
text offset within that subtable. The 23 nonzero IDs used by the stored
behavior blocks are `0x80..0x96`. A zero ID skips this message route.

## [04] Breath of Fire IV

PS1 USA. `;1` is the ISO directory version suffix.

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps and geometry | `/BIN/WORLD/AREA{area}.EMI;1`, model section loaded at `0x80069800` | [Source](../../../Scripts/Export-Bof4-Geometry.py#L75); [EMI decoder](../../../Scripts/Extract-Bof4-Maps.py) |
| Enemy stats | `/BIN/BWORLD/AREAB*.EMI;1` and `BOSS*.EMI;1`, section loaded at `0x801F5800`, size `0x8E0` | Eight enemy slots start at section +`0xA0`, stride `0x108` (264 bytes). Mage Goo is at AREAB130 file +`0xB60A0`. [Section decoder](../../../Scripts/Extract-Bof4-Maps.py#L18) |
| Bosses | Dedicated `/BIN/BWORLD/BOSS{number}.EMI;1` archives | Examples: Maman BOSS001, Skulfish BOSS002, Tyrant BOSS025, Astral BOSS026, Infinity BOSS029, Dragonne BOSS030, Angler BOSS031. Some archives contain several enemy actors. [Source](../../../Scripts/Rebuild-Bof4-Maps.py#L162) |
| Drops and steals | Enemy rows from the battle-area scan | Steal entry at row +56; drop at +60. Each has u16 item ID and u16 rank. [Source](../../../Scripts/Extract-Bof4-Catalog.py#L44) |
| Treasure models | `/BIN/SYSTEM/INIT.EMI;1`; reference field `/BIN/WORLD/AREAD160.EMI;1` | [Source](../../../Scripts/Export-Bof4-Containers.py#L40) |
| Party graphics | Original `PL{group}.EMI` field banks and BPLAYER battle sprite banks | [Source](../../../Scripts/Extract-Bof4-Field-Party.py#L80); [Battle sprite decoder](../../../Scripts/Extract-Bof4-Party.py) |
| Item and ability names | `/BIN/SYSTEM/INIT.EMI;1`, section 6, file +`0x12800`, loaded at CPU `0x80021800` | Six relative-offset name banks: items, weapons, armor, accessories, skills and key items. [Source](../../../Scripts/Extract-Bof4-Catalog.py#L23) |
| Enemy record fields | Zenny u16 +16, XP u16 +18, HP u32 +40, AP u16 +44 | Power/defense/agility/intelligence are u16 +48/+50/+52/+54. Native HP load at CPU `0x801AE390` uses a 32-bit word and initializes current and maximum HP. [Catalog consumer](../../../Scripts/Extract-Bof4-Catalog.py) |

The battle loader computes `enemy ID * 33 * 8`, giving the full 264-byte
record size. The catalog's saved `row` is only the first 132 bytes of that
record. Use the full stride when selecting another slot. Its `source` field
names the original EMI archive. `BFV2` geometry and `BPLxx-bank.bin` are later
exports.

The six INIT name-bank offsets, relative to file +`0x12800`, are `0x18`,
`0x5A4`, `0x9FC`, `0xDB8`, `0x1200` and `0x1D24`. They contain 122, 88,
80, 87, 256 and 48 names. Each bank starts with u16 relative string offsets;
the first offset divided by two gives its entry count. Item 1 is Healing Herb;
weapon 30 is HiddenDagger. The catalog's RAM offset `0x21800` refers to this
same loaded section.

The
[BOF IV battle reference](https://github.com/plaught-armor/bof4-recomp/blob/main/docs/battle.md#battle-rewards)
also follows the enemy record into its runtime actor.

## [05] Breath of Fire Dragon Quarter

PS2 USA, `SLUS_204.99`, version 1.00. Paths are inside the ISO. CPU addresses
and offsets inside a file are listed separately.

[Definitions](#051-item-equipment-and-skill-definitions) |
[Item fields](#052-item-fields) | [Names and prices](#053-names-and-prices) |
[Boss battles](#054-boss-battles)

| Data | Original location | Notes and code |
| --- | --- | --- |
| Maps | `IMAGE/AREA/*.EMI` | Area sections include the map/collision resources. [Source](../../../Scripts/Extract-DragonQuarter-Maps.py#L90) |
| Enemy stats | `IMAGE/SYSTEM/INIT.EMI`, section 3, file `0x4F000`, 97 rows of `0xF8` bytes | Loaded at CPU `0x0116A000`; name +0..23, level u16 +24, HP u32 +28. [Source](../../../Scripts/Extract-DragonQuarter-BattleDex.py#L16) |
| Boss battle stats | `INIT.EMI` section 5, file `0x57000`, 40 rows of `0xF8` bytes | Loaded at CPU `0x01FE1000`. Includes support actors and placeholders. [Lookup chain](#054-boss-battles). |
| Items and equipment | Definition arrays in `SLUS_204.99` | Items at file `0x1A9D50`; weapons `0x1AA460`; armor `0x1AACB0`; accessories `0x1AB030`. [Sizes and native getter](#051-item-equipment-and-skill-definitions). |
| Skills | `SLUS_204.99`, `Magic_data` at file `0x1B6B20` | CPU `0x002B41A0`, 256 stored rows of 20 bytes. |
| Item and equipment names | `INIT.EMI` section 1 | Separate relative-offset banks for each category. [Bank locations](#053-names-and-prices). |
| Actors | `IMAGE/AREA/T/T008.EMI` is the office actor source | [Source](../../../Scripts/Extract-DragonQuarter-Actors.py#L125) |

EMI section descriptors start at file +16, stride 16. Payloads begin at +2048
and advance on 2048-byte boundaries. The load address is not the payload file
offset. The [disc reader](../../../Scripts/Inspect-DragonQuarter-Disc.py)
follows the original ISO paths.

### [05.1] Item, equipment and skill definitions

Item definitions live in the executable. The original ELF symbol table names
the arrays and the functions that read them.

Executable SHA-256:
`16c0cb625552065f8dc684010823837590c9f5189c94c1c73eb2a8015868d214`.

| Kind | Original symbol | Offset in SLUS_204.99 | CPU address | Row bytes | Stored rows |
| --- | --- | --- | --- | --- | --- |
| 0, items | `Item_data` | `0x1A9D50` | `0x002A73D0` | 20 | 90 |
| 1, weapons | `Buki_data` | `0x1AA460` | `0x002A7AE0` | 28 | 76 |
| 2, armor | `Bougu_data` | `0x1AACB0` | `0x002A8330` | 12 | 74 |
| 3, accessories | `Acce_data` | `0x1AB030` | `0x002A86B0` | 16 | 38 |
| Skills | `Magic_data` | `0x1B6B20` | `0x002B41A0` | 20 | 256 |

`Item_data_get`, at CPU `0x001BEBF0`, selects the first four arrays with
`kind & 0x0F` and indexes them with the low byte of the item ID. Its address
arithmetic gives the row sizes above. The original symbols give the stored
sizes and counts, including placeholders.

`Caption_set2`, at CPU `0x00168070`, also selects `Magic_data` for the skill
caption path. Battle consumers use the same array.

### [05.2] Item fields

These offsets describe a 20-byte `Item_data` row.

| Offset | Type | Use |
| --- | --- | --- |
| +0 | u16 | Caption/text ID |
| +2 | u16 | Effect magnitude; HP recovery uses this amount, with `0xFFFF` meaning full recovery |
| +4 | u16 | Usage and combat flags; bit 0 is checked for menu use, bit 1 for battle use |
| +6 | byte | Icon/model control; the icon path uses bits 4..6, with bit 7 selecting an alternate icon |
| +7 | byte | Element attribute, read by `Element_attr_get` |
| +8 | u16 | Target and attack attributes; bit 0 selects the whole party in HP/status item paths |
| +10 | u16 | Status effect mask |
| +12 | float | Effect radius in engine coordinates |
| +16 | u16 | Base price |
| +18 | s16 | Range override; zero uses the current actor range |

`Use_check`, at CPU `0x001BEB10`, also tests item kind and the current
state. The permission bits are part of that decision. The power field is an
effect parameter; HP recovery uses it as an HP amount. The radius is a
floating-point value in engine coordinates.

For attack type, `Attack_attr_get` at CPU `0x01063D00` uses bits 12..15 of +8
unless +4 bit `0x0100` selects the user's weapon attack type.
`Field_magic_range_ck`, at CPU `0x01056030`, reads the radius. These battle
functions are in `IMAGE/SYSTEM/GAME00.EMI`, whose first section loads at CPU
`0x01000000`.

### [05.3] Names and prices

Names use unsigned 16-bit offsets relative to their own bank. The following
banks are in `IMAGE/SYSTEM/INIT.EMI` section 1, loaded at CPU `0x01150000`.

| Category | Offset in INIT.EMI | Bank CPU address |
| --- | --- | --- |
| Items | `0x42000` | `0x01150800` |
| Weapons | `0x424D0` | `0x01150CD0` |
| Armor | `0x426F0` | `0x01150EF0` |
| Accessories | `0x42A80` | `0x01151280` |

`Get_name_str2`, at CPU `0x00167850`, reads these banks. Their extra blank
or aliased text slots do not extend the definition arrays.

`Price_get2`, at CPU `0x001BE970`, reads item +16 or equipment +10. The
purchase path multiplies the base value by four; the sale flag divides the
result by four. Equipment also has upgrade and unidentified-item rules, so the
raw field is not always the number displayed by the shop.

### [05.4] Boss battles

Boss battles use the separate 40-row stat bank in `INIT.EMI` section 5. Its
records have the same `0xF8` stride: name +0..23, level u16 +24 and HP u32
+28. Examples are Cyclops row 1, Bosch row 2 and Elyon row 39. The bank
includes support actors and placeholders as well as bosses.

The original `bem_init_boss_btl` function at CPU `0x01032480` follows this
lookup chain:

1. Select an 18-byte row from `Boss_btl_data`, in `GAME00.EMI` at file
   `0x79650` (CPU `0x01078E50`). There are 22 stored rows.
2. Read up to ten enemy-unit selectors at row +6..15. `0xFF` skips a slot;
   the low seven bits select a unit.
3. Read that unit's 24-byte `Enemy_unit_data` row at file `0x797E0`
   (CPU `0x01078FE0`). There are 43 stored unit rows.
4. Use unit byte 0 to select a 248-byte stat row at CPU `0x01FE1000`, the
   section 5 bank at `INIT.EMI` file `0x57000`.

The multiplication and final stat pointer are at CPU `0x01032554..0x0103256C`
. The battle row count, unit row count and stat row count describe different
parts of this chain.
