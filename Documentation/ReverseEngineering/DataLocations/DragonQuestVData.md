# Dragon Quest V PS2 - Battle data and recruitment

[Dragon Quest index](DragonQuest.md#04-dragon-quest-v-ps2) |
[All games](../GameDataIndex.md) |
[Address key](../GameDataIndex.md#01-how-to-read-the-locations)

Build: English v1.2, DQ Naming, based on `SLPM_655.55`. File offsets below
are inside `DATA/BTL/btldata.dat` unless another file is named. Native code
references are PS2 CPU addresses.

- `btldata.dat` SHA-256: `fed0e20a6b5c3be443c93781a241f28d8256f64f72118fe0cae3a0deedb60c2c`
- `SLPM_655.55` SHA-256: `55ababf1d065dd2b52a90a8e107f8a24ef66c71b18091c1b70fe1f75fae56ea7`

## Contents

- [01] [Archive and table roots](#01-archive-and-table-roots)
- [02] [Enemy records](#02-enemy-records)
- [03] [Starting HP and MP](#03-starting-hp-and-mp)
- [04] [Enemy actions](#04-enemy-actions)
- [05] [Drop rates](#05-drop-rates)
- [06] [Recruitment rates](#06-recruitment-rates)
- [07] [Party templates and item names](#07-party-templates-and-item-names)
- [08] [Dragon and undead flags](#08-dragon-and-undead-flags)
- [09] [Packed resistance classes](#09-packed-resistance-classes)
- [10] [Enemy action order and battle traits](#10-enemy-action-order-and-battle-traits)
- [11] [Spell and item effect categories](#11-spell-and-item-effect-categories)

## [01] Archive and table roots

`DATA.DAT` contains the archive entry `DATA/BTL/btldata.dat`. Its 15-entry
section directory starts at file +16, with eight bytes per entry: section
offset and section size. The
[archive extractor](../../../Scripts/Extract-Dq5-Native.py#L54) follows the
original entry names and offsets.

| Table | Section | Section-relative root | Root in btldata.dat | Row bytes | Stored rows |
| --- | --- | --- | --- | --- | --- |
| Party templates | 0, `CPRA` | `0x20` | `0x120` | 160 | 87 |
| Enemies | 0, `CPRA` | `0x4DF0` | `0x4EF0` | 72 | 244 |
| Items | 1, `IMPR` | `0x20` | `0x9420` | 160 | 260 |

`CPRA` starts at file `0x100` and occupies `0x9290` bytes. Its enemy pointer
field is at section +`0x10`. The native loader at CPU `0x00523EE4..0x00523EF0`
adds that relative offset to the loaded section and stores the enemy root. The
last enemy row ends before file `0x9390`.

The actor constructor at CPU `0x004F06D4` computes `enemy ID * 72`, adds the
loaded root and stores the definition pointer at actor +`0x70`. File offsets,
section-relative pointers and CPU addresses serve different purposes here.

## [02] Enemy records

All offsets in this table are hexadecimal. `u16` means unsigned 16-bit; `s16`
means signed 16-bit. Names use this build's game font encoding.

| Row offset | Type | Value |
| --- | --- | --- |
| +`0x00` | u16 | Enemy ID |
| +`0x02..0x17` | 22 bytes | Name |
| +`0x18` | s16 | Agility |
| +`0x1A` | s16 | Attack |
| +`0x1C` | s16 | Defense |
| +`0x1E` | u16 | Base HP |
| +`0x20` | u16 | Base MP; `255` has special handling |
| +`0x22` | u16 | XP reward |
| +`0x24` | s16 | Gold reward |
| +`0x26` | s16 | Drop item ID |
| +`0x28` | s16 | Drop-rate selector |
| +`0x2A..0x34` | Six s16 values | Action IDs, two bytes each |
| +`0x36` | u16 bitfield | Undead bit `0x0001`, dragon bit `0x0100`; [weapon handling](#08-dragon-and-undead-flags) |
| +`0x38` | u32 | Packed action-slot restrictions, action order, Wisdom, starting status, evasion, HP recovery, action count and remembered-target fields; [bit layout](#10-enemy-action-order-and-battle-traits) |
| +`0x3C` | u32 | Packed two-bit resistance categories Frizz through Kamikaze |
| +`0x40` | u32 | Packed two-bit categories Embrace, Poison and Goodnight |
| +`0x44` | s16 | Recruitment class |
| +`0x46` | s16 | Associated party-template ID |

The original parameter editor at CPU `0x0062A244..0x0062A4D4` uses these
field widths. The battle
initializer at `0x004F0600` reads HP and MP from the same definition, while
the drop and recruitment handlers read their fields directly from it.

Bosses use the same array. Gema appears at IDs 44, 87 and 235; Ibuul at 230;
Mildrath at 231..234. Use the battle's enemy ID when choosing a row. Names
alone do not distinguish versions of an enemy.

## [03] Starting HP and MP

The game usually varies starting HP from the stored base. With RAM byte
`0x0079BE65` clear, the initializer at CPU `0x004F0600` passes the stored HP
and factor `0.85` to the variation helper at `0x004F0500`. The helper adds a
random part of the remaining 15 percent before its integer conversion. With
that RAM byte set, the initializer copies the stored HP directly.

MP is copied from row +`0x20` to the actor's current-MP word at +`0xA0`. The
stored field is unsigned 16-bit, but `255` has a special meaning. It appears
in 21 of the 244 stored enemy rows.

The MP setters at CPU `0x004EF050` and `0x004EF120` check the stored
definition value. When it is 255, they restore current MP to 255 rather than
applying the requested value or change. The action-cost path at `0x004FA23C`
also makes the MP cost zero before the normal subtraction call. This rule
keeps enemy MP from depleting.

## [04] Enemy actions

The six values at +`0x2A`, +`0x2C`, +`0x2E`, +`0x30`, +`0x32` and +`0x34` are
action IDs. At CPU `0x004F2040`, the selection code multiplies the action
slot by two and reads the selected ID from +`0x2A`. The path at
`0x004F20A4..0x004F20BC` passes that ID to the handler at `0x0056C630`.

The enemy's behavior flags also affect action selection. The six stored IDs
are inputs to that process; their positions alone do not give six equally
likely moves.

## [05] Drop rates

The 72-byte enemy row stores its item ID at +`0x26` and its drop selector at
+`0x28`. These are signed 16-bit fields in the native drop code. The selector
chooses the following denominator:

| Selector | Normal drop chance | Alternate definition path |
| --- | --- | --- |
| 0 | 1/1 | 1/8 |
| 1 | 1/8 | 1/8 |
| 2 | 1/16 | 1/16 |
| 3 | 1/32 | 1/32 |
| 4 | 1/64 | 1/64 |
| 5 | 1/128 | 1/128 |
| 6 | 1/256 | 1/256 |
| 7 | 1/4096 | 1/4096 |

The normal branch at CPU `0x005118E0` reads the selected enemy's current
definition pointer at actor +`0x70`. If actor +`0xAC` has bit `0x00010000`
set, it reads the alternate pointer at +`0x74` instead. That path changes
selector 0 to 1/8; the other seven selectors keep their rates.

The native routine draws from `0x005300A0`, keeps the low 24 bits and checks
whether division by the denominator leaves remainder 0. Item ID 0 or a
negative ID does not drop an item. These rates apply after candidate and
battle-state checks; this routine does not give every defeated enemy an
independent roll. The two jump tables are in `SLPM_655.55` at CPU `0x006DB250`
and `0x006DB230`.

## [06] Recruitment rates

Enemy +`0x44` is the recruitment class. Enemy +`0x46` identifies the
associated party template. Both are signed 16-bit reads in the recruitment
handler. The class selects a denominator from the table at CPU `0x006DB270` in
`SLPM_655.55`:

| Class | No matching monster owned | One owned | Two owned |
| --- | --- | --- | --- |
| 0 | No random attempt | No random attempt | No random attempt |
| 1 | 1/256 | 1/1024 | 1/1024 |
| 2 | 1/64 | 1/128 | 1/256 |
| 3 | 1/32 | 1/64 | 1/128 |
| 4 | 1/16 | 1/64 | 1/64 |
| 5 | 1/4 | 1/64 | 1/64 |
| 6 | 1/2 | 1/64 | 1/64 |
| 7 | 1/2 | 1/32 | 1/16 |

These are the values in this build, including class 7's different second and
third rates. The roster helper at CPU `0x00528900` counts matching active
records across slots 10..209, not just the current battle party. A count of
three or more blocks the attempt. When comparing roster records, the helper
treats stored template ID 10 as ID 2.

For a nonzero denominator N, the normal chance branch at `0x00511C6C` draws
modulo `2 * N` and accepts remainder 0 or 1. Its resulting chance is 1/N.
Other state, capacity and event checks happen before this draw.

The same handler also has a state branch at `0x00511CF8` that checks the
roster limit and class table, then returns the party-template ID without
making this random draw. Keep that branch separate when reproducing the
routine; it is not a second chance roll.

## [07] Party templates and item names

The 87 party-template rows start at `CPRA` +`0x20`, or file `0x120`. Each row
is 160 bytes, with its encoded name beginning at +4. Enemy +`0x46` selects a
template from this table; it is a party-template index. The reverse lookup at
CPU `0x005283E0` follows the relationship from a party template back to an
enemy definition.

Item definitions are in section 1, `IMPR`, which starts at file `0x9400`.
Its row array starts at section +`0x20`, file `0x9420`. There are 260 rows of
160 bytes, with names at row +24..47. The enemy's drop item ID uses this item
table.

[Build-Dq5-Item-Names.py](../../../Scripts/Build-Dq5-Item-Names.py#L7) reads
the original section directory, follows the `IMPR` array and decodes the
names. Its byte-for-byte comparison uses the loaded item array at RAM
`0x007526E0`.

## [08] Dragon and undead flags

Enemy +`0x36` contains two family flags used by weapon damage:

| Mask | Family | Weapon in this build |
| --- | --- | --- |
| `0x0001` | Undead | Item 20, zombie slayer |
| `0x0100` | Dragon | Item 22, dragon slayer |

The weapon path at CPU `0x004F6BA0..0x004F6CD0` reads the item's u16
at `IMPR` row +`0x52`. Item bit `0x2000` tests the target's dragon flag;
item bit `0x4000` tests its undead flag. A matching branch doubles the
working damage operand. Other damage calculations surround this step.

There are 14 dragon-flagged definitions and 10 undead-flagged definitions.
Dragon Zombie, ID 160, has both flags. The two slayer weapons above are the
only items in this build carrying their respective family masks.

## [09] Packed resistance classes

The two packed words at enemy +`0x3C` and +`0x40` store 18 resistance
classes, two bits each. The original resistance editor at CPU `0x00623630`
names those fields in the same order used by the battle getter at
`0x004F16E0`.

| Category | Name in this build | Enemy word | Bits |
| --- | --- | --- | --- |
| 1 | Frizz | +`0x3C` | 28..29 |
| 2 | Sizz | +`0x3C` | 26..27 |
| 3 | Bang | +`0x3C` | 24..25 |
| 4 | Crack | +`0x3C` | 22..23 |
| 5 | Whoosh | +`0x3C` | 20..21 |
| 6 | Zap | +`0x3C` | 18..19 |
| 7 | Dazzle | +`0x3C` | 16..17 |
| 8 | Snooze | +`0x3C` | 14..15 |
| 9 | Whack | +`0x3C` | 12..13 |
| 10 | Expel | +`0x3C` | 10..11 |
| 11 | DrainMagic | +`0x3C` | 8..9 |
| 12 | Fizzle | +`0x3C` | 6..7 |
| 13 | Fuddle | +`0x3C` | 4..5 |
| 14 | Sap | +`0x3C` | 2..3 |
| 15 | Kamikaze | +`0x3C` | 0..1 |
| 16 | Embrace | +`0x40` | 28..29 |
| 17 | Poison | +`0x40` | 26..27 |
| 18 | Goodnight | +`0x40` | 24..25 |

The effect argument's high byte selects the category. Category 1 uses
bits 28..29 of +`0x3C`, descending to category 15 in bits 0..1. Categories
16..18 use bits 28..29, 26..27 and 24..25 of +`0x40`. The other bits are
zero across the 244 stored enemy definitions. An effect argument of zero
returns zero before the lookup.

The editor receives copies of the enemy's actual words. CPU `0x0062A2F4`
copies +`0x3C` into its working record at +`0x24`; `0x0062A314` copies
+`0x40` to +`0x28`. The call at `0x0062AA60` passes those two working-word
addresses to the resistance editor.

### What classes 0..3 do

The ordinary enemy branch of CPU `0x005102C0` converts the class into a
percentage-scale value used by the effect calculation:

| Stored class | Ordinary branch | Alternate state branch |
| --- | --- | --- |
| 0 | 100 | 100 |
| 1 | 80 | 100 |
| 2 | 33 | 66 |
| 3 | 0 | 0 |

The ordinary branch applies when target +`0x84` is zero, target byte
+`0x1C` is clear, and the incoming action word has bit `0x2000` clear.
For the same enemy-definition path, a nonzero byte +`0x1C` or a set action
flag `0x2000` selects the alternate column. These values are returned after
the earlier eligibility check. Party-template targets take another path
with their own starting values and equipment handling.

The returned value is an input to the caller. The status-effect helper at
`0x00511470` multiplies it by ten for a comparison against a random value
modulo 1000. Damage callers use it differently. For example, the path at
`0x0050CC34` asks for category 4, divides the result by 100 and then by two,
and adds that fraction of the working damage. Other modifiers follow.

Keep the category and class together when copying these records. A class
of 3 gives zero in the ordinary effect calculation above, but it is not
a universal instruction to erase every damage result. The separate paths
at `0x0050D294` and `0x0050D64C`, for example, test category 9 class 3 and
keep only bit zero of their working damage.

### Party templates and equipment

Actor flag `0x00010000` selects the template branch at CPU `0x004F1788`.
It starts from the pointer at actor +`0x88`, using words +`0x5C` and
+`0x60`. The ordinary party path starts from actor +`0x84` instead.

Those paths also examine equipped item properties. Item row +`0x52`
stores a resistance class in bits 6..7 and the following category masks:

| Item mask | Categories checked |
| --- | --- |
| `0x0100` | Frizz and Sizz |
| `0x0200` | Crack |
| `0x0400` | Whoosh |
| `0x0800` | Bang |
| `0x1000` | Whack |
| `0x8000` | Snooze, Fizzle and Fuddle |

For a matching category, the getter keeps the largest class found among
the template and qualifying equipped items. It does not add the classes.
The same item word also holds the dragon/undead weapon masks described
in section 08; those masks belong to their separate damage branches.

## [10] Enemy action order and battle traits

Enemy +`0x38` is a packed word. Its fields control several different
parts of battle setup and action selection. All bit numbers below are
zero-based within that word.

| Bits | Field | Native reader |
| --- | --- | --- |
| 2..7 | Restrict repeated use of individual action slots | `0x004F1BC0` |
| 8..11 | Order used to choose among the six action slots | `0x004F1C70` |
| 16..17 | Wisdom setting for decision checks | `0x00564790`, `0x00563978` |
| 18..19 | Chance of applying the starting status | `0x004F0770` |
| 20..21 | Starting status: 0 sleeping, nonzero magic-counter status | `0x004F07D0` |
| 22..23 | Physical evasion selector | `0x004F6964` |
| 24..25 | Automatic HP recovery selector | `0x00505B94` |
| 26..27 | Actions per turn | `0x004F8240` |
| 28..29 | Keep a remembered party target | `0x004EFEE0` |

### Restricted action slots

The low byte of enemy +`0x38` marks individual action slots. Read it from
the high bit down:

| Bit | Mask | Slot | Command field |
| --- | --- | --- | --- |
| 7 | `0x80` | 0 | Enemy +`0x2A` |
| 6 | `0x40` | 1 | Enemy +`0x2C` |
| 5 | `0x20` | 2 | Enemy +`0x2E` |
| 4 | `0x10` | 3 | Enemy +`0x30` |
| 3 | `0x08` | 4 | Enemy +`0x32` |
| 2 | `0x04` | 5 | Enemy +`0x34` |

When a marked slot has already been used by the enemy's group, the slot
gate rejects it and the selector tries another choice. The marker belongs
to the slot, not the command ID. Two slots holding the same command still
have separate markers.

The gate at CPU `0x004F1BC0` reads the six used markers at group
+`0x1D8..0x1DD`. Accepted actions set their marker. The order-setup paths
at `0x005308A8` and `0x00530AD8` clear all six markers for each group.
The gate also has an enable byte at RAM `0x0079BE69`, set during battle
initialization. One retained-action path bypasses this rejection when
actor flag `0x10000000` is set, the action counter is positive, and the
proposed slot matches actor +`0x114`.

The original action editor displays and changes these same six masks.
Bits 0 and 1 are clear in all 244 stored enemy definitions; they sit below
the lowest mask selected by this six-slot gate and editor.

### Choosing an action slot

Slots are numbered 0..5 and select the six action IDs at enemy
+`0x2A..0x34`. The selector at bits 8..11 uses these rules:

| Value | Selection rule |
| --- | --- |
| 0 | Random 24-bit value modulo 6 |
| 1 | Weighted byte lookup: slot counts 68,58,48,38,27,17 out of 256 |
| 2 | Weighted byte lookup: 200,40,8,4,3,1 out of 256 |
| 3 | Weighted byte lookup: 70,70,70,16,15,15 out of 256 |
| 4 | Cycle through slots 0..5 using actor +`0x94` |
| 5 | Advance through pairs 0/1, 2/3, 4/5; the next pair member uses a random bit |
| 6 | Alternate slot 0 with a random slot 1..5 |
| 7 | Cycle through slots 0..5 using the counter at pointer actor +`0x90`, then +`0x0C` |

The weighted cutoff arrays are at CPU `0x006B4B60`, ten bytes per array.
They contain five cumulative u16 cutoffs; the remainder goes to slot 5.
For selector 5, the current actor counter supplies this choice and the
next counter is `((counter & 14) + 2 + (random & 1)) % 6`.

The selector proposes a slot. Later checks can reject that action and
try another, so its weights alone do not give the final frequency of
each move.

### Wisdom

The original editor calls bits 16..17 Wisdom. The stored values are
0, 1 and 2. They select decision checks, rather than a party member's
0..255 Wisdom stat.

The native target routines show the difference. At `0x00563978`, setting
2 compares a candidate's current HP and status; setting 1 checks the
saved values from before that decision sequence. At `0x00564800`, setting
2 also rejects a target with category 14 class 3. Setting 1 does not make
that resistance test. These checks sit inside the selected move's own
target routine.

### Starting status

Bits 18..19 choose when the constructor applies the status:

| Value | Test |
| --- | --- |
| 0 | Do not apply it |
| 1 | `(random & 3) == 2` |
| 2 | `(random & 1) == 1` |
| 3 | Always apply it |

Bits 20..21 choose the status. Zero sets the sleeping flag `0x0001` and
the counter at actor +`0xB8` to 10. Nonzero sets the magic-counter flag
`0x2000` and actor +`0xC2` to 10. This build stores only values 0 and 1
in that selector. The editor uses the labels Sleeping and MagicCounter.

### Physical evasion

After the earlier attack and state checks, bits 22..23 select these tests:

| Value | Attack is evaded when |
| --- | --- |
| 0 | This selector does not cause evasion |
| 1 | `(random & 63) == 22` |
| 2 | `(random & 15) == 4` |
| 3 | `(random & 0xFFFFFF) % 6 == 3` |

The first two tests select one outcome out of 64 and 16 respectively.
Value 3 uses modulo six in the original code. The editor's 1/4 caption
does not describe that branch.

### Automatic HP recovery

The recovery routine at CPU `0x00505B94` reads bits 24..25. It runs
only while current HP is above zero and clamps the result to the enemy's
stored base HP.

| Value | HP added before the clamp |
| --- | --- |
| 0 | None |
| 1 | `16 + (random & 7)`, or 16..23 |
| 2 | `44 + ((random & 0xFFFFFF) % 12)`, or 44..55 |
| 3 | `90 + ((random & 0xFFFFFF) % 20)`, or 90..109 |

The editor calls these recovery levels 20, 50 and 100. The battle code
uses the ranges above.

### Actions per turn and remembered targets

Bits 26..27 give one action for value 0, one or two for value 1, two for
value 2, and three for value 3. Value 1 schedules the second action when
`random & 1` is nonzero. The routine at `0x004F8240` uses the action
counter at actor +`0xEE` to stop after the appropriate number.

A nonzero value in bits 28..29 enables the remembered-target helper.
The setter at `0x004EFE80` stores the selected party member's identifier
at actor +`0x1E`. The reader at `0x004EFEE0` looks for a living active
member with that identifier before the target routine chooses anew.
It normalizes the active party member's identifier 10 to 2 before
storing or comparing that identifier.
This is an identifier comparison,
not a guarantee that the same active party slot stays selected.

## [11] Spell and item effect categories

`IMPR` contains a second array after its 260 item definitions. Its relative
root is section +`0xA2A0`, or file `0x136A0`. The remaining section span
holds 120 records of 124 bytes. Each begins with a 24-byte name.

The loader at CPU `0x0052B750` follows `IMPR` header +8 to this array. The
effect-category reader at `0x00511370` uses `spell/effect ID * 124`, then
reads the halfword at +`0x30`. Mask `0x1F00` selects the resistance
category from section 09. For an item effect, `0x005113A0` reads the
halfword at item row +`0x54` and applies the same mask.

[Spell/effect category index](Tables/DQ5SpellEffectCategories.csv)

For example, Sizz is spell/effect ID 15 with category 2, Kaboom is ID 20
with category 3, and Snooze is ID 35 with category 8. The low bits select
the target shape and side, as described below.

These IDs belong to the 120-record spell/effect array. The six command
IDs in an enemy definition use a separate command dispatcher at
`0x0056C630`; they cannot be used directly as indices into this array.

### Target shape and side

The same halfword carries targeting information below its resistance
category. Spell/effect records use +`0x30`; item definitions use +`0x54`.

| Mask | Field |
| --- | --- |
| `0x000F` | Target shape |
| `0x0030` | Side selection |
| `0x00C0` | Clear in all 120 spell/effect words and all 260 item effect words in this image |
| `0x1F00` | Resistance category, numbered 0..18 here |
| `0x2000` | Select the alternate ordinary-enemy resistance-class policy described in section 09 |

The ordinary battle-cast dispatcher at CPU `0x004FB198` uses these target
shapes:

| Value | Target shape |
| --- | --- |
| 0 | The user |
| 1 | One selected actor |
| 2 | The selected group |
| 3 | Whole sides, chosen by mask `0x0030` |

The group path walks the selected group's member pointers, applying the
effect to active members with positive HP. Whole-side selection uses the
following relation to the user:

| `word & 0x0030` | Whole-side selection |
| --- | --- |
| `0x0010` | The user's side |
| `0x0020` | The opposing side |
| `0x0030` | Both sides |
| `0x0000` | Group 0 in this branch; it has no same-side or opposing-side label |

The selector at `0x004FBBE0` treats group 0 as the player party and groups
1..7 as enemy groups. It reverses the same-side and opposing-side ranges
when the user has an enemy definition. These are the ordinary dispatch
rules. Individual effects and abnormal-state routes can redirect a target
or take a separate path.

For example, Frizz stores `0x0121`: category 1, opposing side, one target.
Sizz stores `0x0222`: category 2, opposing side, one group. Kaboom stores
`0x0323`: category 3, opposing side, whole-side targeting. Multiheal stores
`0x0013`: no resistance category, the user's side, whole-side targeting.

Outside battle, the field menu reader at `0x00527D20` first requires bit
0 of spell +`0x16`. It then uses the low two target bits: value 1 requests
a single target; the other values take the direct field-use route.
Field spells still have their own handlers. Their `0x0030` side value
does not make them ordinary battle effects.

[Spell/effect targeting index](Tables/DQ5SpellEffectTargets.csv) lists the
stored word, target shape, side selector and resistance category for each
of the 120 records.
