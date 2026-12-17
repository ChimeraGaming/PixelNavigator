# Project tools

Scripts keep their established locations because extraction tools import sibling
modules and the build invokes these paths directly. This directory contains
maintained build tools and game-specific research tools, with tests under `tests/`.

| Task | Starting point |
| --- | --- |
| Build the Android application | `Build-App.ps1`; [build instructions](../Documentation/GettingStarted/Building.md) |
| Compile maintained Java into staged smali | `Compile-Helpers.ps1`, normally called by the build |
| Validate map packages and registry | `Test-MapPacks.py`, `Update-MapPackRegistry.ps1 -Check` |
| Run ROM-free host checks | `Test-Host.ps1` |
| Extract game data | `Extract-*`; select the exact game/version implementation |
| Prepare map packages | `Package-*`, `Pack-*`, `Prepare-*`; read each tool's inputs and outputs |
| Replay or verify game state | `Test-*`, `Verify-*`, and `tests/` |
| Inspect binary structures | `Inspect-*`, `Research-*` and game-specific decoders |

The unsigned main build uses Python's standard library. Optional extraction and
test tools have separate dependencies listed in
[ThirdParty](../ThirdParty/README.md); their local ROMs, captures, emulator cores
and tool installations are excluded from Git.

For affected ROM extraction tools, set `PIXELNAVIGATOR_ROM_DIR` or place the exact
required local filenames under `build/inputs/`. Tools with explicit ROM
arguments continue to accept those arguments. Keep their version/hash checks.

Device audit scripts may install APKs, launch games or interact with a running
emulator. Read them before use and supply `ANDROID_SERIAL` or the supported serial
argument. Do not run them as a general test suite or against valuable saves.
Legacy signed audit builds require `PIXELNAVIGATOR_KEYSTORE_PASSWORD`; the key
password can be supplied separately with `PIXELNAVIGATOR_KEY_PASSWORD`.

See [Testing](../Documentation/Development/Testing.md) for check scope and how to
report results. Technical findings belong in
[reverse-engineering documentation](../Documentation/ReverseEngineering/Overview.md).
