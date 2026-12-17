# Testing

## Contents

- [01] [Public-file checks](#01-public-file-checks)
- [02] [Build checks](#02-build-checks)
- [03] [Game-specific checks](#03-game-specific-checks)
- [04] [Device checks](#04-device-checks)
- [05] [Reporting results](#05-reporting-results)

## [01] Public-file checks

From the repository root, with Python 3.11 or later:

```powershell
python Scripts/Test-MapPacks.py
./Scripts/Update-MapPackRegistry.ps1 -Check
```

The map check reads every map ZIP, verifies its CRCs and paths, compares
download sizes and SHA-256 digests, and checks bundled entries against
available archives. It does not download or rewrite maps. The registry check
fails when metadata is stale rather than updating it.

Run `git diff --check` before submitting text changes. Keep generated files
and private test captures out of the patch.

## [02] Build checks

Follow [Building](../GettingStarted/Building.md) for the unsigned build
command. Helper compilation checks all maintained Java files against the
Android API and the recovered application signatures. The build checks
packaged ownership markers, map download metadata, selected game assets and
APK alignment.

A successful APK build does not verify every game, map, rendering mode or live
memory connection. It also does not establish third-party redistribution
rights.

## [03] Game-specific checks

Existing harnesses are in `Scripts/tests/`, with entry scripts named `Test-*`
and `Verify-*` in `Scripts/`. Read the selected script before running it.
There is no single command that safely runs every file: some scripts need ROMs
or captured memory, and some device audit scripts install or launch software.

After installing the documented Java and Android build dependencies, run the
selected host suite from the repository root:

```powershell
./Scripts/Test-Host.ps1
```

This compiles current helper sources with the maintained compilation
signatures, existing JVM adapters and in-memory JSON fixtures, then runs 15
existing test programs. It checks release ordering, channels and APK
selection; TRE Johto actor memory, serialization, queued frames and input
rollback; library ordering and playtime; RetroArch startup/configuration;
account-setting preservation; Wizardry/DQ4 display profiles and rollback; and
Golden Sun world-coordinate transitions and native light blending. It uses no
ROM, device, saved game, network connection or APK installation. Outputs go
under local `build/tests/host/`. These checks do not verify Android
rendering or a live emulator connection.

For example, `Test-DawnOfSoulsAtlasPackage.py` checks the Final Fantasy I map
atlas, and `Test-Bof4-Maps.py` checks Breath of Fire IV map data. Their inputs
and expected package revisions are game-specific. A missing fixture is an
unavailable test, not a passing result. Some old audit harnesses target
historical revisions.

Place locally supplied ROM inputs under `build/inputs/`, or set
`PIXELNAVIGATOR_ROM_DIR` for extraction tools that use that variable. Keep ROM
hash checks and original offsets intact. Emulator libraries belong under
local `Tools/`; optional harnesses may also need Pillow, Unicorn or an mGBA
libretro core. Use an isolated Python environment and the versions required by
that harness.

## [04] Device checks

Do not run device audit scripts against an active game or valuable save
without reading their actions and preparing a separate test installation and
save. Existing production games and save data must be preserved. Device
scripts use `ANDROID_SERIAL` or an explicit serial parameter where provided.

For a tracker change, check ROM detection, wrong-ROM rejection, reconnects,
map transitions, coordinates, item collection and save/reload behavior for
that game. Check collision, height, FOV and widescreen only where implemented.
Measure memory read timing separately from total render latency.

For UI changes, check landscape 1920 x 1080 and 1240 x 1080 on the AYN Thor.
Check text, scrolling, touch targets, clipping, map scaling and per-screen
settings. Preserve configuration keys and launch/display chooser behavior.

## [05] Reporting results

Record the command and outcome, exact game/region/patch, emulator/core,
fixture source and whether the check used synthetic data, copied captures or
live play. Distinguish passed, failed, unavailable and manual checks.
Historical test notes describe earlier work and must not be reported as a new
test run.
