# Dawn of Souls FF2 treasure research

These notes record earlier extraction and captured-state tests for the ROM
identified below. They cover the listed cases, rather than a complete
playthrough. Paths under `build/` refer to local captures and reports. Supply
matching private inputs to repeat those checks; later corrections take
precedence over earlier findings.

## Contents

- [01] [Game version and source records](#01-game-version-and-source-records)
- [02] [Map placements](#02-map-placements)
- [03] [Contents and labels](#03-contents-and-labels)
- [04] [Persistent collection state](#04-persistent-collection-state)
- [05] [Original chest graphics](#05-original-chest-graphics)
- [06] [Hidden item coverage](#06-hidden-item-coverage)
- [07] [Test invocation](#07-test-invocation)

## [01] Game version and source records

These findings apply only to FF2 in the verified Mod of Balance 2.2 Enhanced
ROM, SHA-256 05137e12553f973460858ef7cb1bb490bbf808ff1cea1258032c781969205ec2.
They do not reuse FF1's field engine, chest placement format or flag polarity.
The source ROM, Thor game and save files were not changed.

Maintained extraction is Scripts/Extract-DawnOfSoulsFF2Items.py. Its output is
build/ff2-items/catalog.json. Scripts/Test-DawnOfSoulsFF2Items.py checks the
original records and executes the native collection getter/setter in isolated
Unicorn memory. Its latest report is build/ff2-items/audit.json.

The published approaching_chaos randomizer independently identifies chest
contents table 0x25E1EC with 280 four-byte records and native kind values
1,2,4. That table description was used only as corroborating evidence;
placements and flag rules below were independently traced in the game code.
Source: https://github.com/abyssonym/approaching_chaos/tree/master/tables

## [02] Map placements

FF2 has 393 map descriptors at 0x24A2A8 with stride 84 bytes. The unsigned
halfword at descriptor+0x50 selects an entity-list record in table 0x25322C.
Each entity-list record has a four-byte ROM pointer and a halfword count at
+4, with stride eight bytes. The loader at 0x0DFE98 installs that pointer into
field+0xB984 and the count into the current descriptor object+0x1E.

Entity entries are twelve bytes. Byte +0 is the kind; byte +2/+3 are tile X/Y;
halfword +4 is a subtype; halfword +6 is its argument ID; halfword +8 is
another event argument. Other bytes include padding (often 0xCD) and must not
be interpreted as flags. Across all referenced lists, kinds are 1,2,4. All
kind-4 entries have subtype 1 and are treasure chests. Their +6 halfword is
the chest ID. There are 258 placements and 258 distinct IDs, each within the
280-entry contents table. Pixel anchors are tile*16+8. All treasure tile
coordinates lie within the native 48x48 field grid.

The native action handler at 0x0D8938 checks interaction bit0x40 and calls
lookup 0x0DF0DC with kind4. The test executes this original lookup for every
one of the 258 placements, installing only the corresponding entity
pointer/count in isolated captured RAM. All return their exact ROM record
pointers. A negative query at tile(47,47) returns0 in each of the 393 maps.

The fresh offline capture build/ff2-probe/field/03-none-ewram.bin is hospital
map 12, whose two native entity records are transitions and contain no
treasure. The adjacent hideout map 13 includes chest ID16, Potion, at
tile(5,13), pixel center(88,216). The test confirms the captured current map
ID, entity pointer and count against the ROM, rather than assuming a
screenshot's location.

## [03] Contents and labels

The contents table at 0x25E1EC has 280 entries of two halfwords: native kind
and value. Kind1 is Gil and value is the unsigned amount; kind2 is an item ID;
kind4 is an item ID with a monster encounter. English item names use the
196-entry pointer table at 0x1A3E84, with four-byte pointers. Names are
Shift-JIS fullwidth Latin text and are normalized for labels. The following
pointers after the 196 item names select icon glyph data and are not
additional item names.

There are 37 monster chests. The native handler at 0x16D1B2 derives encounter
index (chestId & 31) for IDs224..255 and (chestId-243) for IDs275..279.
Together these cover encounter indices0..36. The entity's halfword+8 is zero
for all 258 placements and must not be mislabeled as the monster encounter ID.
Runtime labels can distinguish monster chests without adding a BattleDex.

Twenty-two contents entries have no direct map placement. They include plot
rewards such as the Ring, Canoe, Wyvern Egg, Sunfire, Pendant, Excalibur,
Ultima Tome and Goddess's Bell, plus unused Potion and zero-Gil entries. No
item position is inferred from a reward-table row alone.

## [04] Persistent collection state

The FF2 global state accessor at 0x14EC2C returns *(0x0200099C). This pointer
is 0x02001F20 in the isolated fresh FF2 capture. The collection bank is
global+0x42C, captured at 0x0200234C, and contains 36 bytes. This is the
global state object, not the separate party-position object at0x020029A4. Read
the pointer dynamically and validate the FF2 field identity.

Collection polarity is the opposite of FF1. Each bit is an available flag: 1
means uncollected, 0 means collected. Bit ordering is LSB-first:
available=(flags[id>>3]>>(id&7))&1. The fresh capture has all 36 bytes 0xFF.
Native getter 0x14E894 implements this rule. Native setter 0x14D4F0 with
argument0 clears the chosen bit in both global+0x42C and global+0x450. The
latter is a separate encounter-related bank; the first bank is sufficient for
the collected marker state.

The normal collection handler at0x16D0F0 masks its event chest ID and fetches
the contents through0x14E820, then calls setter0x14D4F0 with0 before awarding.
The native map chest initializer at0x0D5EA8 (getter call at0x0D5F20) and
interaction handler at0x0D8974 use the same getter.

The test executes the original ROM's Thumb getter and setter through Unicorn
for all 280 valid chest IDs, not a rewritten approximation. It verifies fresh
available=1, cleared available=0, exact changes to both banks, unchanged
neighboring flags, and equivalence to the extractor's collected predicate. All
280 cases pass. These are isolated native-code checks, without emulator or
device memory writes.

## [05] Original chest graphics

FF2 chests are terrain changes, rather than FF1's separate OAM chest sprite.
The native chest initializer at0x0D5EA8 checks the native field tile at
field+0x4D70 using index y*48+x; when a chest is collected it changes terrain
ID2 to ID3 through0x0DF180. The tile setter computes (layer*48*48+index)*2 and
writes that halfword. The test executes this original initializer separately
for all 258 placements in isolated synthetic captured-memory fixtures. An
available flag leaves every logical chest tile2; clearing exactly one target
flag changes only that cell to3. All 258 cases pass.

The separately added DawnOfSouls2Items reads items/ff2_catalog.json and
original closed/open FF2 terrain resources from items/ff2_art.json, keyed by
mapId then chestId. Frames are16x16 at offset(-8,-8) relative to the verified
tile-center anchor, and collection uses the shared game-part-aware state
getter. The FF1 chest bitmap is not substituted. Constructor validation
enforces the native FF2 collection metadata and terrainIDs2/3. Patches must be
opaque final16x16 composites so transparent pixels from an opened chest cannot
expose closed artwork baked into the base map.

The native normal-map renderer uses two visual grids; the third decoded grid
is not another drawable layer. The corrected two-grid art passes the
independent audit for all 258 placements: every closed patch exactly matches
the corrected map crop, each opened patch differs from its closed pair, and
all 516 images are fully opaque. Palette bank 0 is explicitly present in every
chest-bearing map descriptor, so these patches use the original map palette
without a fallback guess.

## [06] Hidden item coverage

The verified catalog covers all 258 kind4/subtype1 native chest placements
across the 393 map descriptors, including treasure rooms and bonus areas.
Unplaced reward rows are preserved as metadata and are not turned into guessed
markers. All 505 kind2 entity records have subtype0 and zero item arguments;
their door/event meaning is distinct from kind4 treasure. No additional native
kind4 treasure subtype exists in the referenced map lists. Separate scripted
pickups or NPC quest rewards have not yet been mapped to
coordinates/conditions. This research does not claim that every arbitrary
callback or quest reward is an independent hidden item, nor that none exists.
Further hidden-item support requires tracing the corresponding FF2 event
scripts and collection conditions.

All 392 native-transformed normal-map layer0 grids contain exactly258 closed
chest terrainID2 cells, and every cell matches exactly one kind4/subtype1
action placement. The test compares actual coordinates without a test-side
reflection. This independently checks the full native action-treasure coverage
and catches wrong map transforms. The source selector highbit0x8000 requests a
horizontal grid reflection; native0x0E60A4 swaps halfword positions per48-cell
row without mirroring tile artwork. Forty-three maps use this transform. The
separate world map0 has no item placements and is not treated as a48x48 normal
field.

## [07] Test invocation

Use the bundled Python runtime with Scripts/Test-DawnOfSoulsFF2Items.py ROM
--ewram build/ff2-probe/field/03-none-ewram.bin --report
build/ff2-items/audit.json. Unicorn is available in the existing tools/pylibs
dependency directory; --pylibs can select an explicit dependency directory.
The optional --layers build/ff2-probe/normal-terrain audits every normal-map
chest tile. The optional --art build/ff2-item-art/ff2_art.json additionally
checks all opaque patch pairs and closed crops against corrected terrain.
Tests print their offline scope and do not use ADB, mutate a save, edit the
ROM or touch verified FF1 sources.

The separate Scripts/tests/device/DawnOfSouls2ItemsProbe.java compiles with
the existing shared device probe and uses clearly labeled synthetic FF2
snapshots. It checks all 258 loaded opaque patch pairs, all 280 inverse
collection flags, and 1240x1080/1920x1080 rendering, tap labels,
selected-label refresh and pulse removal for Potion ID16 and bonus Bracers
ID279. It is not a live collection or latency test; device staging requires a
configured test device.
