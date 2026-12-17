# Jak and Daxter: Original Game Files

Use the level archive to find the placed object, then follow its class
code for behavior, enemy settings and pickup rules. The first three games
use GOAL objects. The Lost Frontier keeps class code in separate level
modules.

## Contents

1. [The Precursor Legacy](#01-the-precursor-legacy)
2. [Jak II](#02-jak-ii)
3. [Jak 3](#03-jak-3)
4. [The Lost Frontier](#04-the-lost-frontier): [crates](#crate-contents), [bosses](#boss-objects), [enemy and flight settings](#enemy-and-flight-settings), [health drops](#health-drops), [buildings and damage zones](#buildings-and-damage-zones)
5. [Actor names and properties](#05-actor-names-and-properties)

## [01] The Precursor Legacy

Original disc: USA v1.00, `SCUS_971.24`, 1,460,535,296 bytes.
SHA256: `139086ffd50b5713ea71d3faa3d4cb1793291e3c575c0fb5418131d116481e7b`.
The app profile uses a separate RA Debug Patch image. The original disc and
the patched image have separate verification records.

| Looking for | Original archive and object | Read next |
| --- | --- | --- |
| Beach enemies | `DGO/BEA.DGO`: `lurkercrab`, `lurkerworm`, `lurkerpuppy` | [BEA.DGO](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak1/dgos/bea.gd); [lurkercrab](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak1/levels/beach/lurkercrab.gc) |
| Enemy movement and awareness | Class-specific static `nav-enemy-info`, followed by `init-defaults!` | Crab settings begin at `*lurkercrab-nav-enemy-info*`; its initializer uses that object. [Settings and initializer](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak1/levels/beach/lurkercrab.gc) |
| Forbidden Jungle plant boss | `DGO/JUB.DGO`: `plant-boss` | [JUB.DGO](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak1/dgos/jub.gd); [plant-boss](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak1/levels/jungleb/plant-boss.gc) |
| Klaww | `DGO/OGR.DGO`: `ogreboss` | [OGR.DGO](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak1/dgos/ogr.gd); [ogreboss](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak1/levels/ogre/ogreboss.gc) |
| Gol and Maia's robot | `DGO/FIN.DGO`: `robotboss`, `robotboss-weapon`, `robotboss-misc`, `green-eco-lurker` | [FIN.DGO](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak1/dgos/fin.gd); [robotboss](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak1/levels/finalboss/robotboss.gc) |
| Orbs, power cells and eco | `CGO/GAME.CGO`: `collectables`, `collectables-part`, `powerups`; placements live in level objects | [collectables](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak1/engine/common-obs/collectables.gc); [powerups](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak1/engine/game/powerups.gc) |
| Crates and orb caches | `CGO/GAME.CGO`: `crates`, `orb-cache`; the level supplies each placement | [crates](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak1/engine/common-obs/crates.gc); [Shared archive objects](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak1/dgos/game.gd) |
| Terrain and collision | `DGO/BEA.DGO`, `JUN.DGO`, `TRA.DGO`, `CIT.DGO` and the other scene archives | `maps/atlas.json` records the original archive for every scene. [Atlas and actor exports](../../../Maps/PS2/jak_and_daxter/jak_precursor_legacy_ps2/usa-r1/jak_precursor_legacy_ps2_maps_usa_part01.zip) |

The native exports preserve a `plant-boss` actor in `jungleb` and a
`robotboss` actor in `finalboss`. Their definitions are in different
archives. `JUN.DGO` is the main jungle; the plant fight uses `JUB.DGO`.
The current source reference gives the plant its own `health` field and
changes it in the fight states. Treat that as class code, rather than an
entry in a shared enemy-stat table. [Plant boss code](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak1/levels/jungleb/plant-boss.gc)

The pickup class names are also useful search terms: `money` is an orb,
`fuel-cell` is a power cell, and `eco` reads the placement's `eco-info`
property. The exports contain 1,233 placed `money` actors, 26 `fuel-cell`
actors and 906 crates. These counts cover saved placements; rewards and
objects created during play can add more. [Native placements](../../../Maps/PS2/jak_and_daxter/jak_precursor_legacy_ps2/usa-r1/jak_precursor_legacy_ps2_maps_usa_part01.zip)

## [02] Jak II

Original disc: USA v1.00, `SCUS_972.65`, 4,410,671,104 bytes.
SHA256: `2884b2fcea2ce4e24691e7d40c7b02e2fab885d451348309f2e1db4ad6c25a15`.

| Looking for | Original archive and object | Read next |
| --- | --- | --- |
| Shared enemy handling | `CGO/GAME.CGO`: `enemy`, `nav-enemy`, `grunt`, `flitter` | [GAME.CGO](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak2/dgos/game.gd); [enemy](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak2/engine/%61%69/enemy.gc) |
| Grunt settings | `grunt`, including its static `enemy-info` and `nav-enemy-info` | [grunt](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak2/levels/common/enemy/grunt.gc); class settings include default HP, awareness, collision response and animation choices |
| Krew fight | `DGO/CAB.DGO`: `castle-baron`, `casboss-part`, `castle-scenes` | The original filename `castle-baron` defines `krew-boss` and its clones. [CAB.DGO](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak2/dgos/cab.gd); [castle-baron](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak2/levels/castle/boss/castle-baron.gc) |
| Metal Kor | `DGO/NEB.DGO`: `metalkor-setup`, `metalkor-states`, `metalkor-part`, `metalkor-extras` | [NEB.DGO](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak2/dgos/neb.gd); [metalkor-setup](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak2/levels/nest/boss/metalkor-setup.gc); [metalkor-states](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak2/levels/nest/boss/metalkor-states.gc) |
| Tomb boss resources | `DGO/TBO.DGO` | [TBO.DGO](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak2/dgos/tbo.gd); the archive lists the tomb-boss code and art objects |
| Pickups, gems, ammo and health | `CGO/GAME.CGO`: `collectables`, `collectables-part`, `powerups`, `crates` | [collectables](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak2/engine/common_objs/collectables.gc); [crates](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak2/engine/common_objs/crates.gc) |
| Map placement | The level's scene object and actor resource properties | `maps/scenes/<scene>.actors.json`; `discArchives` is in `maps/atlas.json`. [Atlas and first actor package](../../../Maps/PS2/jak_and_daxter/jak_ii_ps2/usa-r1/jak_ii_ps2_maps_usa_part01.zip) |

For example, `casboss.actors.json` contains actor 29835, `krew-boss-1`.
`nestb.actors.json` contains actor 29556, `metalkor-1`, in
[the second package](../../../Maps/PS2/jak_and_daxter/jak_ii_ps2/usa-r1/jak_ii_ps2_maps_usa_part02.zip). This distinguishes Krew's
`CAB.DGO` from Metal Kor's `NEB.DGO`. `NES.DGO` is the other nest scene.

These original archive positions were recorded during extraction. They
are offsets in the original ISO, measured in bytes:

| Archive | ISO offset | Stored length |
| --- | --- | --- |
| `CGO/GAME.CGO` | `0x012A6800` | `0x500000` |
| `DGO/CAB.DGO` | `0x3CF50800` | `0x300000` |
| `DGO/NEB.DGO` | `0x4A710800` | `0x5C0000` |
| `DGO/TBO.DGO` | `0x509D0800` | `0x380000` |

## [03] Jak 3

Original disc: USA v1.00, `SCUS_973.30`, 4,516,773,888 bytes.
SHA256: `e8b7486af6338790954700f8f2589c72ce6b01ba9fc644547a941fda2ca30b14`.

| Looking for | Original archive and object | Read next |
| --- | --- | --- |
| Shared enemy handling | `CGO/GAME.CGO`: `enemy`, `enemy-part`, `enemy-states`, `nav-enemy` | [GAME.CGO](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak3/dgos/game.gd); [enemy](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak3/engine/%61%69/enemy.gc) |
| Metal Head grunts | `DGO/MIC.DGO`: `grunt` | [MIC.DGO](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak3/dgos/mic.gd); source path `levels/common/enemy/grunt.gc` |
| KG grunts | `DGO/SEA.DGO` and `DGO/FACTORYA.DGO`: `kg-grunt` | [FACTORYA.DGO](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak3/dgos/factorya.gd); [kg-grunt](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak3/levels/common/enemy/kg-grunt.gc) |
| Factory boss | `DGO/FACD.DGO`: `factory-boss-setup`, `factory-boss-states`, `factory-boss-part`, `factory-boss-scenes` | [FACD.DGO](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak3/dgos/facd.gd); [factory-boss-setup](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak3/levels/factory/factory-boss-setup.gc); [factory-boss-states](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak3/levels/factory/factory-boss-states.gc) |
| Terraformer body fight | `DGO/DESBOSS1.DGO`: `terraformer-setup`, `terraformer-part`, `terraformer-drone` | [DESBOSS1.DGO](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak3/dgos/desboss1.gd); [terraformer-setup](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak3/levels/desert/boss/terraformer-setup.gc) |
| Terraformer head fight | `DGO/DESBOSS2.DGO`: `terraformer-head`, `terraformer-drone` | [DESBOSS2.DGO](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak3/dgos/desboss2.gd); [terraformer-head](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak3/levels/desert/boss/terraformer-head.gc) |
| Eco, health, skull gems, orbs and ammo | `CGO/GAME.CGO`: `collectables`, `collectables-part`, `powerups`, `crates` | [collectables](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak3/engine/common-obs/collectables.gc); pickup functions include `pickup-dark-set!`, `pickup-light-set!` and `pickup-ammo-set!` |
| Catacombs and vehicles | `DGO/COMBA.DGO`, `COMBB.DGO` and neighboring `COMB*.DGO` files | [COMBA.DGO](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak3/dgos/comba.gd); [COMBB.DGO](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak3/dgos/combb.gd) |

The Jak 3 atlas has empty `discArchives` fields, but the original extraction
log preserved the names and ISO positions. `comba` belongs to `COMBA.DGO`;
`combb` belongs to `COMBB.DGO`. The GOAL manifests also list the corresponding
`comba.go` and `combb.go` scene objects. The native `comba` actor export is
in [the first package](../../../Maps/PS2/jak_and_daxter/jak_3_ps2/usa-r1/jak_3_ps2_maps_usa_part01.zip).

| Archive | ISO offset | Stored length |
| --- | --- | --- |
| `CGO/GAME.CGO` | `0x0133C000` | `0x540000` |
| `DGO/COMBA.DGO` | `0x47E50000` | `0x3C0000` |
| `DGO/COMBB.DGO` | `0x48210000` | `0x240000` |
| `DGO/FACD.DGO` | `0x4DB50000` | `0x3C0000` |
| `DGO/FACTORYA.DGO` | `0x4DF10000` | `0x240000` |
| `DGO/DESBOSS1.DGO` | `0x4AA10000` | `0x240000` |
| `DGO/DESBOSS2.DGO` | `0x4AC50000` | `0x240000` |

The saved factory scene contains `factory-boss-1`, actor 56994. KG grunt
placements also keep their `art-level` property, so a scene can use art or
code loaded from another archive. The scene containing an actor need not
contain that actor's class definition. [Factory actor exports](../../../Maps/PS2/jak_and_daxter/jak_3_ps2/usa-r1/jak_3_ps2_maps_usa_part01.zip)

The linked OpenGOAL source is pinned to revision `54b848a2eb11`. It includes PC
port changes. Its class names and archive lists are useful file references;
numeric HP and balance values have not been byte-compared against these
original disc objects. Relocated GOAL code also does not have one permanent
PS2 RAM address.

## [04] The Lost Frontier

Original disc: USA, `SCUS_975.58`, 2,918,318,080 bytes.
SHA256: `e46621e39bc3e8c6cc8870b50f984a7ea64c41ea6fb7b536ea6b9eccc686d5d6`.

This game uses High Impact's `GAME/*.WAD` files. These are `HIG!` version 7
containers. The retained extraction records contain 96 WADs. Of these, 53
have a level name, including `00.WAD` / `levelstartup`; 52 are the other
numbered level containers. The atlas retains those original names.
[WAD-to-level atlas](../../../Maps/PS2/jak_and_daxter/jak_lost_frontier_ps2/usa-r1/jak_lost_frontier_ps2_maps_usa_part01.zip)

| Level or fight | Original disc path | Collision offset | Object-section offset |
| --- | --- | --- | --- |
| `101BrinkTraining` | `GAME/01.WAD` | `0x147300` | `0x1D5500` (239,104 bytes) |
| `108BrinkBoss` | `GAME/08.WAD` | `0xB5100` | `0x11BBC0` (178,048 bytes) |
| `305SkyheedBoss` | `GAME/27.WAD` | `0xF7A00` | `0x13AA80` (96,064 bytes) |
| `307EcoCoreBoss` | `GAME/29.WAD` | `0x1C8A80` | `0x2A7F80` (215,936 bytes) |

These are byte offsets in each **decompressed WAD payload**. They are not
ISO offsets or PS2 RAM addresses. `COL ` identifies the collision section;
`BOG ` identifies the object section. The level WAD supplies the placed objects. The matching `BIN/*.REL`
module supplies their class declarations and callbacks, described below.
These are separate files on the disc.

For graphics, `GAME/01.WAD` has a GIM section at decompressed offset
`0x558940`; navigation begins at `0x70BC40`. Other WADs have their own section
directories. Shared resource filenames include `GAME/GLOBAL.WAD`, the
`JAK_ARM*.WAD` files and plane-specific WADs. For authored enemy options and pickup contents, follow the object class
in the matching level module.

Embedded paths beginning `V:\PROJECTS\JAK1\DATA\PS2\LEVELS\` identify
the developer's authoring files. Use `GAME/<name>.WAD` when looking on the
disc. The OpenGOAL definitions for Jak 1, II and 3 do not describe this
game's WAD format.

### Crate contents

The level's `BIN/*.REL` module contains the object classes and their
original field declarations. For the training level, open `BIN/101.REL`.
The `PowerupCrate` descriptor at file `0x1F3998` points to its declaration
at `0x1F39F8` and records a 32-byte authored-variable block.

| Variable offset | Type | Original name | What it supplies |
| --- | --- | --- | --- |
| +0x00 | u32 | `shotgunAmmo` | Total shotgun ammunition |
| +0x04 | u32 | `machineGunAmmo` | Total machine-gun ammunition |
| +0x08 | u32 | `rifleAmmo` | Total rifle ammunition |
| +0x0C | u32 | `grenadeAmmo` | Total grenade ammunition |
| +0x10 | u32 | `numHealthPacks` | Number of health packs |
| +0x14..0x1F | Three u32 | `pad` | Declared padding |

These offsets are relative to the crate's authored variables. In the
loaded object, +0x54 points to that block; +0x58 points to separate runtime
state. Neither is a fixed address in the WAD.

The destruction callback at `101.REL` file `0x153430` reads the five counts.
Its explicit-content path at `0x1534BC..0x153538` skips zero entries, sends
the ammunition totals to `0x152DF8`, and calls `0x153E90` once per health
pack. The ammunition helper splits a positive total into `3 + (draw % 3)`
packs, capped at the total. It divides the units between those packs and
gives the remainder out one unit at a time. An ammo value of 20 therefore
means 20 units shared between the spawned packs, rather than 20 packs.
A later conditional branch can add ammunition for fields left at zero;
the explicit counts are not a promise of the complete drop.

`PowerupAmmo`, `PowerupHealth` and `PrecursorOrb` are separate classes in
this module. Their name strings begin at file `0x1F3870`, `0x1F3AE0` and
`0x1F3BE0`. The orb's own declaration is at `0x1F3C50`; its `levelToFake`
and `dontSnapToGroup` fields are placement settings, not an orb-count table.

### Boss objects

Follow the level WAD for placements and the matching REL for the class.
The offsets below are inside the named REL file, before relocation.

| Fight | Level module | Class descriptor | Field declaration |
| --- | --- | --- | --- |
| Brink boss | `BIN/108.REL` | `RoboBoss`, `0x202FA8` | `0x203880`, 144 authored bytes |
| Skyheed | `BIN/305.REL` | `lvl305_SkyheedBoss`, `0x1EBF60` | `0x1EC818`, 96 authored bytes |
| Skyheed arena | `BIN/305.REL` | `lvl305_MissionController`, `0x1EB7D0` | `0x1EB830`, 80 authored bytes |
| Eco Core fight | `BIN/307.REL` | `lvl307_MissionController`, `0x1DBB98` | `0x1DBDC0`, 64 authored bytes |

The Brink boss declaration names its activation trigger, escape landing,
death camera, enemy wave, health box and two five-entry jump-position
lists. `RoboBossCore` and `RoboBossMiniBlade` are separate classes, with
descriptors at `108.REL` file `0x203EF0` and `0x203FF8`.

Skyheed's declaration names the inner and outer jump targets, four impact
energy targets and the fountain statue. The arena controller links to
`skyheedBoss`, four destructible floors, four eco sprays, four planes and
the elevator. The boss and its arena controller have different jobs.

The Eco Core controller names the battleship, galleon, hangar, shield,
falling-debris controller, tunnel endpoint and checkpoint. Start there for
the fight's linked objects. These declarations do not contain a shared
boss HP or damage column; class callbacks hold additional runtime rules.

### Enemy and flight settings

Several enemy declarations also preserve their original option names.
Use the class name to find its descriptor; the location shown here is the
start of the declaration string in the original level module.

| Module | Class | Declaration | Fields worth following |
| --- | --- | --- | --- |
| `BIN/105.REL` | `GhoulSpider` | `0x18AB90` | `overrideApproachDistance`, `giveHealth`, collision controller, respawner and introduction path |
| `BIN/105.REL` | `VoltaicEel` | `0x18D9F8` | `giveHealth`, capacitor, door, collision controller and respawner |
| `BIN/303.REL` | `DDCommando` | `0x180EB0` | `giveHealth`, respawner, special avoidance trigger and orange/green shield triggers |
| `BIN/303.REL` | `DDGladiator` | `0x181E08` | `startInDefensiveMode`, `noMoveInDefensiveMode`, `giveHealth` and shield triggers |
| `BIN/307.REL` | `FlightFighterPlane` | `0x1D7C38` | `speed`, `turn`, `roll`, `pitch`, `healthKit`, `hasMissile` |
| `BIN/102.REL` | `FlightScriptsA` | `0x1BE520` | Wing source/target links, aggression values, `activateAfterTime`, `activateAtDamage`, `continueFlag` |

These are authored field names, not a claim that every option has been
exercised in play. The navigation component and linked-object fields must
be read with their class. Healing amounts come from the class callbacks.

#### Health drops

The two enemy classes below have a confirmed `giveHealth` path in
`BIN/303.REL`:

| Class | Authored variable | Original initializer |
| --- | --- | --- |
| `DDCommando` | +0x40, `giveHealth` | File `0xF9BA0..0xF9BBC` |
| `DDGladiator` | +0x42, `giveHealth` | File `0xFDAC0..0xFDADC` |

Both initializers turn a nonzero byte into a true/false flag. Helper
`0x135C80` passes it to `0x135BF8`, which stores it at +0x18 of the
working drop component. The drop callback at `0x135C08` checks that flag
before calling `0x117270` with amount 5.

That request creates **one pickup carrying five health units**. The
allocator keeps the unit amount in the pickup's word +0x10. On collection,
`0x1195B8..0x119620` adds it to the active player's current health at
state +0x26C, capped at maximum health +0x270. The same state's initializer
writes 100 to both fields at `0xEEBD0..0xEEBE8`; its damage path subtracts
from +0x26C and clamps negative results to zero at `0xEE294..0xEE2B4`.
Five is the healing amount, not the number of separate pickups.

The separate respawn-aware path at `0x135D60` clears the drop component's
flag after making the request. The base callback at `0x135C08` leaves it
unchanged. Keep those paths separate when following repeated drops. Pool
availability and the pickup's collection tests still apply, and these two
class paths do not establish the amount used by every other `giveHealth`
option in the game.

#### GhoulSpider and VoltaicEel

The `giveHealth` options on these two classes feed the health-drop component
in `BIN/105.REL`. All locations below are offsets in that original REL,
before relocation.

| Class | Authored byte | Initializer | Component setup |
| --- | --- | --- | --- |
| `GhoulSpider` | +`0x4C` | `0x109B14..0x109B50` | Two calls through `0x10D148` to shared helper `0x1424A8` |
| `VoltaicEel` | +`0x4C` | `0x119908..0x11991C` | Shared helper `0x1424A8` |

The declaration strings at `0x18AB90` and `0x18D9F8` name the toggle.
Each initializer converts a nonzero byte to true. Setup stores that flag
at working component +`0x18`.

The shared callback at `0x142430` tests the flag and requests amount 5
from the pickup allocator at `0x124140`. The respawn-aware helper at
`0x142588` makes the same request, then clears the component's flag.
The spider's class-specific callers reach it at `0x10D118` and
`0x10D4B4`; the eel's caller is at `0x11B1C8`.

Each positive request creates one pickup carrying five health units.
The allocator stores the amount at pickup +`0x10`; collection at
`0x126488..0x1264F0` adds it to current health at state +`0x26C`, capped
at maximum health +`0x270`. This module's player initializer writes 100
to both fields at `0xF0958..0xF0960`, and its damage path subtracts from
current health at `0xF0018..0xF002C`.

The initializer also passes 30 for the spider and 25 for the eel into
component +`0x14`. That is a separate reward argument, not the healing
amount. The health branch supplies its own fixed value of 5.

The spider initializes two components from the same authored toggle.
Follow the active callback before adding their requests together; the
initializers alone do not promise two pickups for every spider. The base
callback retains its flag, while the respawn-aware path clears it.
Allocation and collection eligibility still apply.

### Buildings and damage zones

These classes expose direct health or damage values in their authored
variables. All offsets in the reader column are relative to the named
REL file.

| Module and class | Variable | Type | Original reader |
| --- | --- | --- | --- |
| `BIN/201.REL`, `LVL201_DestructibleBuilding` | +0x48, `hitPoints` | f32 | `0x160A4C..0x160A58` copies it to runtime current/reference HP at +0x08/+0x04 |
| `BIN/213.REL`, `DestructibleBuildingEX` | +0x38, `hitPoints` | f32 | `0xFC050..0xFC05C` copies it to runtime current/reference HP at +0x20/+0x1C |
| `BIN/110.REL`, `DamageZone` | +0x14, `DamageAmount` | s32 | `0x104D68..0x104D6C` reads it and converts it to a float for the damage call |

The two building declarations begin at `201.REL` file `0x224048` and
`213.REL` file `0x1E8140`. Their damage paths subtract from current HP
and clamp negative results to zero. The `DestructibleBuildingEX` helper
at `0xFCF30` requires object state 2 before applying its incoming amount.
These values belong to destructible buildings, rather than a shared
enemy-stat table.

The damage-zone declaration is at `110.REL` file `0x2015C0`. Its first
fields link three damage triggers, a trigger collection and a required
event. After the trigger checks, its callback passes the converted
`DamageAmount` to file `0x1CE40`. The stored amount does not bypass those
activation checks.

## [05] Actor names and properties

Inside the map packages, open `maps/atlas.json`, find the scene, then read
the file named by `actors`. That path is relative to `maps/` and may be in
a later numbered ZIP. Jak 1 has 23 saved actor files containing 5,359
records; Jak II has 88 / 14,415; Jak 3 has 118 / 14,929. Other atlas entries
can have geometry or archive associations without a saved actor file.

| Field | What to follow |
| --- | --- |
| `etype` | GOAL actor class, such as `lurkercrab`, `krew-boss` or `factory-boss` |
| `aid` | Authored actor ID used by links and alternate actors |
| `lump.name` | Editor instance name, useful when matching a scene to its source |
| `lump.path`, `intro`, `nav-mesh-actor` | Authored movement paths, introduction paths and navigation links |
| `lump.eco-info`, `enemy-options`, `task` | Class-specific pickup, enemy or progress properties; read the class that consumes them |
| `lump.art-level`, `art-name` | Resource level and art reference; these can point beyond the current scene archive |
| `trans`, `quat`, `lump.scale` | Exported placement and orientation; actor positions are converted for the map export, while lump vectors retain their authored units |

For a complete object-to-archive lookup, use the source inventories for
[Jak 1](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak1/build/all_objs.json),
[Jak II](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak2/build/all_objs.json) and
[Jak 3](https://github.com/open-goal/jak-project/blob/54b848a2eb1165c4553c818c5204e4c97fb05d5c/goal_src/jak3/build/all_objs.json).
The original object name and containing archive are recorded alongside
the source directory. An `.o` entry in a DGO manifest is a member of that
archive, rather than a loose file at the ISO root.
