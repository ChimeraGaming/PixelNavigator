# Memory reading and tracking

## Contents

- [01] [Transport](#01-transport)
- [02] [Consistent snapshots](#02-consistent-snapshots)
- [03] [Coordinates and latency](#03-coordinates-and-latency)
- [04] [Actions and verification](#04-actions-and-verification)

## [01] Transport

`Android/smali_classes11/com/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient.smali`
implements the UDP memory client. The default endpoint is `127.0.0.1:55355`
(`0xd83b`); the maximum individual read is `0x4000` bytes.
`readBatch(List, long)` accepts address/length pairs and a timeout. Maintained
readers commonly access it through reflection using `kotlin.Pair`.

`RetroArchMemoryAddressSpace.smali` distinguishes `READ_CORE_MEMORY`
(`SYSTEM_MEMORY`) and `READ_CORE_RAM` (`ACHIEVEMENT_RAM`). Preserve the game's
existing address-space choice and translation. PS1 offsets and GBA absolute
bus addresses cannot be substituted for each other.

The client also has `write(address, bytes)` using `WRITE_CORE_MEMORY`.
Optional game actions use writes deliberately; ordinary tracking should not.

## [02] Consistent snapshots

Batch independent reads and check their lengths. After following pointers,
recheck identity before publishing a frame: a transition can replace a memory
allocation between requests.

`GoldenSunState.java` checks AGSE revision 0, reads field/graphics/actor
pointers, follows resources and rechecks map/allocation identity.
`Bof1GbaState.java` checks ABFE revision 0 and display state before
interpreting field/battle data. `Bof3FieldState.java` separates field objects
from stale enemy records retained after battle. Keep those scene and
transition guards.

## [03] Coordinates and latency

Document native units at conversion points. Golden Sun uses `65536f` for actor
fixed-point values; terrain bounds matter because rooms can share a map ID.
Atlases and views must agree on map ID, origin, dimensions, coordinates, actor
frames and layers. Numbers returned by a reader do not prove correct
alignment.

Keep polling off the UI thread, avoid overlapping requests and reuse valid
terrain/decoded assets when unchanged. Do not add sleeps to hide inconsistent
frames. Measure bridge round trips separately from rendering and polling.

## [04] Actions and verification

Bag actions, starter options and modifiers can write memory. Verify callbacks,
quantities, inventory capacity, checksums and transition guards against the
game-specific fixtures and isolated saves. Similar menu artwork does not imply
the same memory layout or safe actions across versions.

Existing `Scripts/tests/` includes host fixtures, device probes and runners.
Some rely on private ROM captures. Report which inputs were available and
distinguish code inspection, host checks, captured replay, device rendering
and live tracking. A manual pass includes wrong-ROM rejection, reconnects,
movement, map transitions, battle entry/exit and both display sizes.
