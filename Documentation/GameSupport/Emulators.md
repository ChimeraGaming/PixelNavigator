# Emulator integration

## Contents

- [01] [Current transport](#01-current-transport)
- [02] [What to report](#02-what-to-report)
- [03] [Scope and testing](#03-scope-and-testing)

## [01] Current transport

PixelNavigator's recovered memory bridge is the RetroArch UDP command client
at
`Android/smali_classes11/com/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient.smali`.
It defaults to `127.0.0.1:55355`. The emulator/core must expose the memory
address space expected by the selected game reader. Launching a ROM
successfully does not prove that memory tracking is available.

`RetroArchMemoryAddressSpace.smali` distinguishes core/system memory from
achievement RAM. Preserve the reader's address-space choice. The PS2 Dragon
Quarter tracker also constructs this client; do not infer a separate PS2
emulator bridge from the system label.

The setup policy in `Android/source/.../ui/RetroArchSetupPolicy.java`
currently checks a minimum parsed version of 1.22.2 and contains build-date
checks. Those are application rules, not a statement that every game works on
every build meeting them. Existing setup, launch/display chooser and
waiting-screen actions must remain available when a connection is missing.

## [02] What to report

For a compatibility issue, include the game ID, exact region/revision/patch,
RetroArch version and build date, core name/version, selected memory address
space, Android version and screen layout. Describe whether launch, connection,
map identity, coordinates, rendering or memory actions fail.

See the [preserved compatibility chart](CompatibilityChart.md) for per-game
feature statements and [registered profiles](SupportedGames.md) for declared
tracking status. A registry label or package download alone is not a live
emulator validation.

## [03] Scope and testing

Host decoder tests and captured-memory replays can run without a live
emulator, but device probes need their documented runtime and privately
supplied fixtures. See [memory tracking](../Technical/MemoryTracking.md) and
the build guide.

Pokemon fan-map work remains active in its separate project. Kirin and JoiPlay
support must be documented against that implementation; no such bridge was
identified in this Android source tree. See
[Pokemon fan maps](PokemonFanMaps.md).
