# NES dungeon games - Enemy records

[Game locations](DungeonGames.md) | [All games](../GameDataIndex.md)

PRG offsets below exclude the 16-byte iNES header. Add 16 for an offset
inside the complete ROM file. Bank sizes and CPU windows are given with each
format. An enemy definition supplies starting values; battle routines can
roll HP, apply effects and change them later.

## Contents

- [01] [The Bard's Tale](#01-the-bards-tale)
- [02] [Might and Magic](#02-might-and-magic)
- [03] [Wizardry: Proving Grounds](#03-wizardry-proving-grounds)
- [04] [Knight of Diamonds and Legacy of Llylgamyn](#04-knight-of-diamonds-and-legacy-of-llylgamyn)
- [05] [Boss and guardian records](#05-boss-and-guardian-records)
- [06] [Dragon Wars](#06-dragon-wars)
- [07] [Swords and Serpents](#07-swords-and-serpents)

## [01] The Bard's Tale

USA. SHA256:
`546fd0d39630ff5f34963c64e733f74de295e4de393172a5bbfd68f34d635e08`.
Banks are 16 KiB. Bank 4 is mapped at CPU `0x8000`.

The pointer table is **PRG `0x12B19`**, or bank 4 CPU `0xAB19`.
It has 87 little-endian pointers. There are 75 nonzero slots and 74 distinct
16-byte definitions; IDs 0 and 1 share the Kobold definition. IDs
6, 35, 59, 65, 66, 70, 75, 76, 77, 78, 81 and 82 have zero pointers.
A name in the separate name table does not turn one of those zero pointers
into a stat record.

```text
pointer = u16le(PRG + 0x12B19 + enemy_id * 2)
record = PRG + 0x10000 + pointer - 0x8000
```

CPU `0xDF5B` selects bank 4 and enters the getter at `0xAAF7`.
The enemy ID is in RAM `0x037B`; Y selects a byte offset. The getter returns
that byte and the next one in `0x02EA/0x02EB`. Multi-byte stat values in these
records use **big-endian** order.

| Row offset | Value | Native reader in bank 6 |
| --- | --- | --- |
| +0..1 | Initial HP, big-endian u16 | `0xB650..0xB676` |
| +2 | Defense input for the ordinary attack path | `0x904B..0x9053` |
| +3 | Speed used for the enemy group | `0xB67A..0xB682` |
| +4..5 | Base XP, big-endian u16 | `0x809A..0x80AC` |
| +6 | Attack-strength parameter | `0x98D2..0x98DD` |
| +7 | Attack-message selector | `0x9B72..0x9B92`; selects a text pointer at `0xBF39` |
| +8 | Special-action byte | `0x9E9F..0x9EBD`; low nibble selects its jump-table entry |
| +9 | Special-attack control byte | `0x9C2D..0x9C4E` |
| +10..12 | Three spell selectors | `0x9DD4..0x9DF1` |
| +13 | Defense input for the paths at `0xAEA4` and `0xB018` | Both pass it to the calculation at fixed-bank `0xE024` |
| +14..15 | Gold input, big-endian u16 | `0x80AD..0x80C2`; halves it before the later reward calculation |

For example, Kobold ID 1 points to CPU `0xABC7` and stores HP 8,
speed 6 and base XP 3. Mangar ID 86 points to CPU `0xB057`, PRG
`0x13057`, and stores HP 3154. Attack strength, defense inputs and special
selectors feed their own routines; they are not all final damage amounts.

The [battle-data tool](../../../Scripts/Extract-Bards-Tale-Battle-Art.py)
follows the native name and definition lookups. Fixed fights come from the
[maze event handlers](../../../Scripts/Verify-Bards-Tale-Events.py#L45).

## [02] Might and Magic

USA. SHA256:
`69975256290749f2d867f090d68cec3cc06c336ad102c8c738afa45ce7a69b44`.
Banks are 8 KiB. The 196 definitions occupy
**PRG `0x18A66..0x1976A`**, bank 12 CPU `0x8A66`, at 17 bytes each.

The native index routine at bank 12 CPU `0x803C` calculates
`(group - 1) * 16 + species - 1`. CPU `0x809C` copies the selected record
to RAM `0x03C4..0x03D4`. Names use a separate pointer table at bank 12
CPU `0x80D5`, read by `0x8066`.

All offsets in this field table are hexadecimal. The
[format reference](https://datacrystal.tcrf.net/wiki/Might_and_Magic:_Secret_of_the_Inner_Sanctum/Enemy_Data)
names these fields; the original getter establishes the root, stride and
exact bytes in this USA image.

| Offset | Field |
| --- | --- |
| +`0x00` | Number that can appear |
| +`0x01` | Friendliness |
| +`0x02` | HP input |
| +`0x03` | Armor class |
| +`0x04` | Damage parameter |
| +`0x05` | Attack count |
| +`0x06` | Speed |
| +`0x07..0x08` | XP, little-endian u16 |
| +`0x09` | Treasure selector |
| +`0x0A` | Magic-resistance byte |
| +`0x0B` | Resistance flags |
| +`0x0C` | Contact-effect selector |
| +`0x0D` | Special ability or ranged-attack control |
| +`0x0E` | Special-ability chance parameter |
| +`0x0F` | Bravery/control byte |
| +`0x10` | Portrait/model selector |

The [original battle initializer](../../../Scripts/Verify-Might-Magic-Nes-Battle.py#L57)
at bank 29 CPU `0xAB7A` adds a native roll of 1..8 to the stored HP byte,
then keeps the low byte. The record's HP input and live battle HP therefore
have different meanings.

Okrim is ID 194, definition PRG `0x19748`; Demon King is ID 180 at
`0x1965A`. The named Sheltem row, ID 195 at `0x19759`, has zero combat
parameters and portrait selector 91. Use the event code when studying that
encounter. Its name alone does not supply a normal boss stat block.

Fixed fights are selected by original map scripts. The bank/entry directory
is PRG `0x3A1B7`, two bytes per map. The
[script reader](../../../Scripts/Research-Might-Magic-Nes-Rewards.py)
shows how those entries set group/species values before the battle loader
uses the definitions above.

## [03] Wizardry: Proving Grounds

USA. SHA256:
`193a68e9d5629cf454a040a38bbe106580f8cf3363060973a55d75de987339e4`.
Banks are 16 KiB. Definitions start at **PRG `0x14000`**, bank 5 CPU
`0x8000`. There are 101 rows with a stored stride of 128 bytes.

The native copier at fixed-bank CPU `0xCF2A..0xCF4B` copies the first
111 bytes of a row into RAM `0x7E03..0x7E71`. Keep that copied length
separate from the 128-byte stored stride.

All offsets below are hexadecimal. A three-byte dice expression contains
count, sides and bonus. XP uses packed decimal: bytes `00 02 35` represent
235. The [USA data-structure reference](https://taotao54321.github.io/appsouko/work/Game/Wiz1_NES/prog_struct.txt)
and [ROM map](https://taotao54321.github.io/appsouko/work/Game/Wiz1_NES/prog_rom.txt)
describe the same native layout.

| Row offset | Contents |
| --- | --- |
| +`0x00`, +`0x10` | Unidentified singular/plural names; length byte then 15 character slots each |
| +`0x20`, +`0x30` | Identified singular/plural names, same layout |
| +`0x40` | Monster type |
| +`0x41` | Zero byte in this image |
| +`0x42..0x44` | Group-size dice |
| +`0x45..0x47` | HP dice; count also supplies monster level |
| +`0x48` | Signed armor class |
| +`0x49` | Attack count |
| +`0x4A..0x5B` | Six three-byte damage expressions |
| +`0x5C` | Energy-drain level |
| +`0x5D` | Healing parameter |
| +`0x5E`, +`0x5F` | Wandering/room treasure-table selectors |
| +`0x60`, +`0x61` | Following monster ID and appearance threshold |
| +`0x62`, +`0x63` | Mage/priest spell levels |
| +`0x64` | `0xFF` except ID 100, which stores zero |
| +`0x65` | Breath attribute |
| +`0x66` | Spell-nullification threshold |
| +`0x67`, +`0x68` | Resistance and special-action flags |
| +`0x69..0x6B` | Three zero bytes in this image |
| +`0x6C..0x6E` | Three-byte packed-decimal XP |
| +`0x6F..0x7F` | Stored tail outside the native 111-byte copy |

CPU `0xE0D0` passes the HP expression to the dice routine at `0xCD1A`.
The generated result becomes current and maximum HP. The group initializer
at `0xE02D` also copies armor class, spell levels and other starting fields.
The [native battle check](../../../Scripts/Verify-Wizardry-Nes-Battle.py)
shows that route.

Werdna is ID 96, row PRG `0x17000`. Floor 10's event at (17,3) has raw
type 36 (`0x24`) and selects ID 96 before the victory state changes the
encounter. Murphy's ghost is ID 77; its floor-1 event at (13,5) has raw
type 12 (`0x0C`). These raw event bytes are distinct from a handler-table
index. See the [event checks](../../../Scripts/Verify-Wizardry-Nes-Events.py)
and [fixed-encounter path](../../../Scripts/Research-Wizardry-Nes-Rewards.py#L108).

## [04] Knight of Diamonds and Legacy of Llylgamyn

These games share the following combat-field arrangement after their name
headers. Their stored records are variable-length pointer targets.

| Build | Enemy pointer table, PRG | IDs | Name header | Stored row bytes |
| --- | --- | --- | --- | --- |
| Knight of Diamonds, USA | `0xC000` | 0..89 | Four bytes: identified/unidentified name pointers | `30 + 3 * attack_count` |
| Legacy of Llylgamyn, Japan with MrRichard999 English v1.1 | `0x14000` | 0..77 | 50 bytes: inline names and unidentified-name pointer | `76 + 3 * attack_count` |

Image SHA256 values:

- Knight: `eea70b98f7431d2bdcca5a48b76e91e7ef513accfec5d537387418cbdca7f071`.
- Legacy: `9eb2a9e711b779352fc763ab4582c332712267c58fea891da8e304356b12c912`.

Resolve a pointer as `table_prg + cpu_pointer - 0x8000`. Knight's 90
records occupy PRG `0xC0B4..0xCD71`; Legacy's 78 occupy
`0x1409C..0x159F5`. These ranges exclude the final byte. Pointer-table order
and physical record order differ in Knight.

Let `S` be the record's combat-field start: row +4 for Knight, row +50 for
Legacy. Offsets in this table are decimal bytes from `S`.

| Offset from S | Field |
| --- | --- |
| +0 | Monster type/class byte |
| +1 | Flags; Knight's banishment path tests bit 2 |
| +2..4 | Group-generation bytes: count, sides, bonus |
| +5..7 | HP-generation bytes: count, sides, bonus |
| +8 | Signed armor class |
| +9 | Energy-drain parameter |
| +10 | Healing parameter |
| +11 / +12 | Two treasure-table selectors; the loot reader selects between them using battle state |
| +13 / +14 | Following monster ID and appearance threshold |
| +15 / +16 | Mage/priest spell levels |
| +17 | Breath attribute |
| +18 | Spell-nullification parameter |
| +19 / +20 | Resistance and special-action flags |
| +21 | Zero byte in both images |
| +22..24 | Three-byte packed-decimal XP |
| +25 | Attack count |
| +26 onward | One three-byte damage expression per attack |

Knight's loader is fixed-bank CPU `0xDE59`; Legacy's is `0xFF8F`.
They copy 48 bytes beginning at `S` into RAM `0x0240..0x026F`. For a
short stored record, part of that cache extends into the following record.
Use the attack count to find the logical end of a definition.

### HP rules differ

Knight's initializer, bank 12 CPU `0x8154`, stores a 16-bit result. Its
dice helper at `0x818F` adds the bonus; bonus bytes 150..255 subtract 256
from that result after the addition.

Legacy's initializer is bank 12 CPU `0x8150`. Its helper at `0x818C`
returns 40 immediately when the count byte is 100. Other expressions add
the bonus normally, and the initializer stores only the low byte as HP.
L'kbreth's stored `100,1,196` therefore initializes to 40 through this
route. Applying Knight's formula to it would give the wrong result.
Guardian behavior and battle eligibility are separate from that HP value.

The [enemy/name reader](../../../Scripts/Extract-Wizardry-Scenario-Enemies.py)
and [event gates](../../../Scripts/Verify-Wizardry-Scenario-Gates.py)
connect these definitions to portraits and fixed encounters.

## [05] Boss and guardian records

| Game | Named enemy ID | Original definition |
| --- | --- | --- |
| Bard's Tale | Mangar, 86 | Bank 4 CPU `0xB057`, PRG `0x13057` |
| Might and Magic | Okrim, 194 | Bank 12 CPU `0x9748`, PRG `0x19748` |
| Wizardry I | Werdna, 96 | PRG `0x17000` |
| Wizardry II | Magic Sword, 85 | PRG `0xCCC0`; initialized HP 100 |
| Wizardry II | Magic Helmet, 86 | PRG `0xCCE4`; initialized HP 200 |
| Wizardry II | Magic Shield, 87 | PRG `0xCD05`; initialized HP 150 |
| Wizardry II | Magic Gauntlet, 88 | PRG `0xCD2C`; initialized HP 128 |
| Wizardry II | Magic Armor, 89 | PRG `0xCD50`; initialized HP 300 |
| Wizardry III | L'kbreth, 77 | PRG `0x159A0`; HP initialization has the special rule above |

The original encounter/event code chooses these IDs. Each selected record
uses its game's ordinary definition format; the event also controls whether
and when a fight starts.

## [06] Dragon Wars

USA prototype. SHA256:
`37079e812285e857d1d7ac0b23e69d56713f9f3cfc1fef8785278f8e4be4321f`.
PRG offsets exclude the 16-byte iNES header. Banks here are 16 KiB.

Enemy definitions start at **PRG `0x18EE0`**, bank 6 CPU `0x8EE0`.
The table has 256 slots of 16 bytes, including 224 nonzero records.
The original loader at fixed CPU `0xC616..0xC66A` reads the encounter ID,
multiplies it by 16 and copies the definition into RAM `0x6090` for the
first enemy group. Other groups use the next 16-byte slots.

| Definition offset | Native use |
| --- | --- |
| +0 | Portrait model, copied to RAM `0x0520` before the OAM builder |
| +1 | Palette selector, copied to RAM `0x0540`; this is not a name ID |
| +2..3 | Stored HP, little-endian |
| +4..15 | Other combat parameters in the same copied definition |

Names use a separate table: **bank 5 CPU `0x9800 + enemy_id * 16`**.
The native address routine is fixed CPU `0xE251..0xE296`.
For example, encounter ID 107 names Namtar even though its palette byte is
209. The art extractor calls that byte `nameId`; its actual consumer uses
it as the palette. [Art and definition extractor](../../../Scripts/Extract-Dragon-Wars-Art.py#L39);
[name-table reader](../../../Scripts/Extract-Dragon-Wars-Treasures.py#L10).

### Named story encounters

The area event tables are in banks 10 and 11. Each tile entry supplies its
coordinates, trigger and script pointer. The following script paths lead
to named encounters. Coordinates and area IDs below are zero-based.

| Enemy | Area and tile | Bank / script start | Encounter instruction |
| --- | --- | --- | --- |
| Mystalvision, ID 102 | 3, Phoebus: (8,3) | 10 / `0x92B2` | `0x92CC` |
| Mystalvision, ID 102 | 4, Phoebus Dungeons: (8,2) | 10 / `0x982B` | `0x9863` |
| Enkidu, ID 110 | 5, Mystic Wood: (15,13) | 10 / `0x9EE6` | `0x9F09` |
| Slave boss, ID 20 | 12, Slave Mines: (5,3) | 10 / `0xB2DA` | `0xB304` |
| Old Jack, ID 97 | 17, Preserve: (9,3), (11,3) | 11 / `0x8950`, `0x89C7` | `0x898B`, `0x89EB` |
| Namtar, ID 107 | 27, Underworld: (21,12), (9,19) | 11 / `0xA69C`, `0xA6E4` | `0xA6C0`, `0xA72F` |
| Namtar, ID 107 | 29, Nisir Depths: (22,29), (23,30) | 11 / `0xB4D5` | `0xB548`, `0xB577`, `0xB59D` |
| Mystalvision, ID 102 | 29, Nisir Depths: (17,30) | 11 / `0xAE2E` | `0xAE45` |
| Buck Ironhead, ID 42 | 29, Nisir Depths: (27,13) | 11 / `0xADEA` | `0xAE09` |

These are script connections, with the original conditions and branches
still in place. Three Namtar instructions share the Nisir script; they
are not three extra map placements.
[Event tables and branch reader](../../../Scripts/Extract-Dragon-Wars-Events.py#L9).

Namtar's calls use opcode 79 (`0x4F`). The native handler at fixed CPU
`0xD44A` joins `0xD457`, reads the group count and then three bytes per
group: enemy ID, count and a formation parameter. Each Namtar call stores
one group containing one enemy. Six following bytes hold three script
branch targets. The other named calls use the same encounter structure.

The selector at `0xD4AE` can add 128 to the enemy ID after testing flag
`0xAC`. Namtar therefore has two separate definitions: ID 107 at PRG
`0x19590`, stored HP 512, and ID 235 at PRG `0x19D90`, stored HP 640.
The event's state decides which record reaches the loader. Keep both
records when following the fight.

## [07] Swords and Serpents

USA. SHA256:
`99f939e6f62a4b89cff8449dc68e8b2861bdc3e7edfab2dd47fc23b2e8547fbb`.
Bank numbers here are 16 KiB; PRG offsets exclude the iNES header.

### The final Serpent

The final event is on displayed floor 16, internal floor index 15, at
tile (8,8). Its bank-5 event entry is CPU **`0xAAC7`**, pointing to
script **`0xBE0B`**. The script's type is 22 (`0x16`).

At fixed CPU `0xF92D..0xF943`, that type selects local enemy ID 0 and
one enemy, then calls the ordinary battle initializer at `0xE512`.
The floor-15 pointer is `0xBA2D` in bank 3. Its first byte is the count
of available definitions, so the Serpent's record begins at **bank 3
CPU `0xBA2E`**, **PRG `0xFA2E`**. This ID is local to the floor's list.
It is not enemy 0 on every floor.
[Event source](../../../Scripts/Extract-Swords-Serpents-Events.py#L24);
[floor definition reader](../../../Scripts/Extract-Swords-Serpents-Data.py#L16).

### The 16-byte enemy record

The loader at fixed CPU `0xE538..0xE586` calculates
`floor_pointer + 1 + enemy_id * 16`, then copies the record into
RAM `0x0680`. Additional enemies get separate 16-byte copies.

| Offset | Meaning and native consumer | Serpent |
| --- | --- | --- |
| +0 | Low nibble times two selects the model; high nibble selects the palette. `0xE58E..0xE59E` | Model 12, palette 0 |
| +1 | Attack-roll base. `0xECA6..0xECDE` adds the native attack roll | 30 |
| +2 | Defense-roll base. `0xED0A..0xED5E` adds a roll from 0..9 and applies attack-mask adjustments | 27 |
| +3 | Initiative base, plus a roll from 0..9. `0xEC05..0xEC28` | 44 |
| +4 | Starting HP; copied to each enemy's live HP byte | 250 |
| +5 | Normal XP input, multiplied by enemy count at `0xF227..0xF234` | 250 before the boss override |
| +6 | Matching attack mask reduces the defense roll by four. `0xED4D..0xED5C` | 0 |
| +7 | Matching attack mask increases the defense roll by four. `0xED3C..0xED4B` | 69 |
| +8..15 | Action-control bytes; follow the selector and the damage decoder below | Stored per definition |

The action selector at `0xE9B8..0xE9C8` chooses an offset from 8..11,
then reads that byte and the next byte. Its physical-attack path tests
high nibble `0x10`; the low nibble controls repetitions. The next byte
goes to damage decoder `0xED66`, which splits its upper three bits and
lower five bits. This is an overlapping two-byte read, so treating the
tail as four independent two-byte attacks would describe the wrong
native access pattern.

### The boss reward

The final Serpent has a specific reward override. Fixed CPU
`0xF1AB..0xF1D1` and `0xF212..0xF236` test for floor index 15 and
local enemy ID 0. A win adds **5,000 gold and 5,000 XP**. The normal
XP formula using record +5 is bypassed for this battle.

The type-22 event calls the normal battle code and branches to the ending
after a win. Its following bytes are not additional boss parameters;
the handler supplies the enemy ID and count itself.
