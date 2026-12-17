# Dawn of Souls item and event research

These notes record earlier extraction and captured-state tests for the ROM
identified below. They cover the listed cases, rather than a complete
playthrough. Paths under `build/` refer to local captures and reports. Supply
matching private inputs to repeat those checks; later corrections take
precedence over earlier findings.

## Contents

- [01] [Regular FF1 chests](#01-regular-ff1-chests)
- [02] [Original chest sprites](#02-original-chest-sprites)
- [03] [Soul of Chaos](#03-soul-of-chaos)
- [04] [Native actor visibility and story state](#04-native-actor-visibility-and-story-state)
- [05] [Hidden pickups](#05-hidden-pickups)
- [06] [Extractor and runtime files](#06-extractor-and-runtime-files)

## [01] Regular FF1 chests

All findings below are from the verified Mod of Balance 2.2 Enhanced ROM
SHA-256 05137e12553f973460858ef7cb1bb490bbf808ff1cea1258032c781969205ec2. The
ROM is read only.

Native map feature type 3 has four 16-bit fields: type, chest ID, signed tile
X, signed tile Y. The display anchor is (X*16+8,Y*16+8). There are 253
placements and 243 distinct permanent chest IDs, including shared IDs across
map variants. Cornelia (map 58) has no permanent chest placement.

The loader at 0x05B110 copies these records into field+0x7C7C and increments
field+0x7C78. The renderer at 0x0596C4 uses each ID to test the persistent
chest flag and selects original frame 0 (closed) or 1 (opened). The chest
handler at 0x05C834 tests the same flag before awarding contents and sets it
through 0x0158C4.

Persistent collection bits are at VarMem+0x154, which is 0x02002074 in this
FF1 build. The bank has 32 bytes for 256 IDs. The exact formula from 0x0158E8
is flags[id >> 3] & (1 << (id & 7)). This is not an inventory check; consuming
or selling an item cannot reopen its chest marker.

The normal reward table is at 0x217FB4 with 256 32-bit entries. Bit 31 means
an item. In item entries, the low byte is the native item category (0 key
item, 1 consumable, 2 weapon, 3 armor) and the next byte is the item ID. Other
entries are unsigned Gil amounts. Ten unused entries contain 0x80000000 and
have empty native names; none is referenced by a permanent placement.

Original English names come from the first pointer of 12-byte entries in these
tables: key items 0x19E650, consumables 0x19E80C, weapons 0x19EA1C, armor
0x19ED28. The runtime getter 0x07EEB4 confirms the category/table/index
structure. Text uses Shift-JIS fullwidth Latin characters; the extractor
strips the original item icon and normalizes the name for labels.

## [02] Original chest sprites

Initialization at 0x057F6E installs shape 0x085B9EB4. Native uploads use
graphics 0x085B9F08 and palette 0x085BA110, with OBJ VRAM destination
0x06017D00 (tile 1000) and OBJ palette bank 15. The shape has four 16x16
frames, each anchored at (-8,-8). Their descriptor pointers are 0x085B9EC8,
0x085B9ED2, 0x085B9EDC and 0x085B9EE6. Closed/open are frames 0/1; alternate
ghost closed/open are frames 2/3. The sprite extractor includes all four under
sprites/catalog.json objects.chest.frames.

## [03] Soul of Chaos

The permanent placement list is not the entire FF1 item atlas. Maps 135
through 211 have additional 12-byte metadata records at 0x217E08 + mapId*12.
Only this ID range is valid for that formula. Byte 2 is the chest count; the
pointer at +8 addresses four-byte placements (tile X, tile Y, mode, reserved).
There are 262 placements across these 77 templates. Chest IDs here are ordinal
indices within a room, with 0x8000 set in the event context to distinguish
them from permanent chest IDs.

For an active Soul of Chaos map, *(field+0x768) points to the temporary room
state. Its +2 halfword is a presence mask and its +4 halfword is a collected
mask. Ordinal i uses bit 1<<i. These values must be read and validated live.
Outside Soul of Chaos this field is scratch space and is not a valid pointer.
The state reader validates it before following it and guards against map/floor
transitions.

VarMem+0x598 (0x020024B8) supplies dungeon index 0..3, and +0x599 supplies the
zero-based floor index. The contents selector at 0x05C8D6 uses the pointer at
0x2187F8 + dungeon*12 + 8, then a floor-indexed pointer, then the chest
ordinal times four. The complete floor banks have 5,10,20,40 entries
respectively. Boss floors have null contents pointers. Non-null floors contain
4,5,10,10 possible rewards per dungeon respectively. All 586 reward entries
exactly cover ROM 0x21C3BC..0x21CCE4; the test checks complete coverage
without omissions or duplicates.

Native visibility at 0x0597FC first applies the live presence mask. A
placement with mode 0 uses normal frames when actorModeMask bit 0x08 is set
and ghost frames otherwise. A nonzero mode requires actorModeMask bit 0x10 and
uses normal frames. Collection changes the selected frame and removes its
collection pulse immediately. The item loader handles permanent and Soul of
Chaos visibility separately; do not put a global chestsVisible gate around
items(state).

## [04] Native actor visibility and story state

The native NPC renderer at 0x059286 requires allocation bit 0 and visibility
bit 1 in actor+0x88, plus intersection with a map-mode mask. If scene+0x30 is
not 1, the mode mask is 0x18. Otherwise scene+0x10==0 selects 0x10 and a
nonzero value selects 0x08. This excludes scripted-hidden actors that remain
allocated. Permanent chests are drawn only when the mask includes 0x10.

Native NPC drawing at 0x0593A6 adds signed visual offsets from
actor+0x64/+0x66, and subtracts three pixels from Y relative to the map anchor
(screen constant 0x4D versus camera center 0x50). The NPC offsets remain
valid. Later player-layout research supersedes applying these fields to the
player: use its published +0x34/+0x36 anchor instead; see
DawnOfSouls-Visual-Audit.md.

Story flags use VarMem+0x174 (0x02002094), also LSB-first, as confirmed by
getter 0x065460 and setter 0x065434. World setup checks flag 0x0B and then
flag 3 to select the canal/bridge remap tables, as recorded in the
visual-layer findings.

## [05] Hidden pickups

No hidden markers were invented. A control-flow audit of all 270 static type-4
interaction records found five interactions reaching chest opcode 0x0D. All
five coincide with explicit type-3 chest placements. The same five
interactions reach the direct inventory award opcode 0x37 for their key-item
rewards. Their IDs and locations are: map3/script5047/(28,37),
map30/script5044/(40,11), map56/script5037/(27,13), map79/script5034/(27,29),
map91/script5016/(33,47), in tile coordinates. This corroborates those
scripted treasures as chests, rather than additional hidden pickups.

That audit is scoped to direct native item awards through known static
interaction flow; it does not establish that arbitrary native callbacks or
every NPC quest reward should be treated as a hidden item. The shipped marker
catalog therefore contains verified permanent and Soul of Chaos chest
placements and no inferred hidden-item positions. FF2 hidden items use a
different field engine and are not covered by this FF1 research.

## [06] Extractor and runtime files

Scripts/Extract-DawnOfSoulsItems.py writes items/catalog.json from the ROM.
Scripts/Test-DawnOfSoulsItems.py verifies 253 permanent placements, all 256
permanent contents entries, original labels, all independent persistent
collection bits, 262 Soul of Chaos placements, and complete coverage of all
586 Soul of Chaos rewards. The Java loader is
Android/source/com/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems.java.
It preserves old items(mapId)/chest(boolean) helpers and adds
items(snapshot)/chest(item,snapshot), with collected(item,snapshot) choosing
the correct persistent or temporary bank.
