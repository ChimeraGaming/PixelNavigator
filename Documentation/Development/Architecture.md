# Architecture

For a game-by-game source map, use the [game code index](GameCodeIndex.md).
For downloads, menus, memory transport and other shared code, use the
[feature code index](FeatureCodeIndex.md).

## Contents

- [01] [Build model](#01-build-model)
- [02] [Source layout](#02-source-layout)
- [03] [Game selection and tracking](#03-game-selection-and-tracking)
- [04] [Assets and configuration](#04-assets-and-configuration)
- [05] [Compatibility boundaries](#05-compatibility-boundaries)
- [06] [Public files and local workspace](#06-public-files-and-local-workspace)

## [01] Build model

PixelNavigator is an Android application with package name
`com.chimeragaming.pixelnavigator`. Its build combines recovered smali code
with maintained Java helpers. It is not a conventional Gradle application.
`Scripts/Build-App.ps1` stages the decoded application, compiles helpers
through `Scripts/Compile-Helpers.ps1`, and packages the result with Apktool
and Android build tools. See [building](../GettingStarted/Building.md).

Smali is editable Dalvik assembly. A `.source "SomeFile.kt"` annotation
records the original source name; it does not mean that the original Kotlin
file is available. Decompiled Java in private recovery archives is reference
material, not a verified replacement build.

## [02] Source layout

| Directory | Purpose |
| --- | --- |
| `Android/source/com/chimeragaming/pixelnavigator/games/` | Maintained game readers, renderers, features and parsers |
| `Android/source/com/chimeragaming/pixelnavigator/ui/` | Navigation, library, settings, update handling and game UI helpers |
| `Android/source/com/chimeragaming/pixelnavigator/assets/` | Maintained asset helpers |
| `Android/smali*/com/chimeragaming/pixelnavigator/` | Recovered application code and integration points across dex groups |
| `Android/AndroidManifest.xml` | Android components, permissions and version metadata |
| `Assets/` | Android resources and application assets |
| `Maps/` | Downloadable game packages at stable public paths |
| `Scripts/` | Build, extraction, validation and test programs |
| `Scripts/compile-stubs/` | Signatures used to compile helpers against recovered classes |
| `Scripts/tests/` | Existing host and device tests |
| `Tools/` | Local build dependencies; signing material stays private |
| `build/` | Generated staging, logs, captures and temporary output |
| `Releases/` | Local APK deliverables |

The Android layout is retained because the build stages smali dex directories
and Java package paths directly. A new `Source/` directory would require
coordinated changes to build inputs, dex replacement and tooling. Game package
names reflect actual implementations; games in one family need not share a
binary format.

## [03] Game selection and tracking

[GameRegistry](../../Android/smali_classes3/com/chimeragaming/pixelnavigator/GameRegistry.smali)
constructs `GameProfile` entries with stable game ID, system, display name,
version label, ROM location, tracking status and family category.
`SystemFamilies.java` derives system folders from registered games.
`GameFamiliesHome.java` supplies family names and artwork.

Launch and tracker integration crosses Java and smali boundaries. Some helpers
call recovered classes through reflection. Search for both a class name and
its fully qualified smali descriptor before renaming a class or method. A
compile stub supplies a signature, not its runtime implementation.

Game readers decode memory into snapshots and game tracking views draw maps,
actors and overlays. Examples are `Bof1GbaState` / `Bof1GbaTrackingView` and
`GoldenSunState` / `GoldenSunTrackingView`. Other readers remain in smali.
Preserve game-specific behavior until a replacement can be checked against the
supported ROM and emulator.

## [04] Assets and configuration

`Assets/app-assets/game_asset_packs.json` records downloadable packages.
`Scripts/bundled-maps.json` records required archive entries.
`Scripts/on-demand-map-packs.json` selects games whose assets are moved out of
the APK during staging. These have different purposes and different counts.
See [map packages](../Technical/MapPacks.md).

Android preferences, ROM selections and installed assets are separate from the
developer's extraction inputs and signing configuration. See
[configuration](../Technical/Configuration.md).

## [05] Compatibility boundaries

Keep stable game IDs, archive paths, install revisions, package name,
preference keys and save formats. Map ZIP URLs are also consumed by older
APKs; moving an archive can break downloads for existing installations.

Read-only tracking and optional game-memory actions require separate checks.
Code inspection, host tests, captured replay and live emulator testing answer
different questions. Record exact ROM revision, emulator/core, scene, and
screen size. None of these checks alone establishes complete game
compatibility.

## [06] Public files and local workspace

The repository contains the current source and documented build inputs. A
local development folder can also contain large generated trees and private
inputs that do not belong in a source upload.

| Purpose | Keep in the public repository |
| --- | --- |
| Build and modify the app | `Android/`, `Assets/android-res/`, `Assets/app-assets/`, `Assets/build-inputs/base-resources.apk`, maintained build scripts and `Scripts/compile-stubs/` |
| Supply downloadable game content | Existing `Maps/` packages, download registries and legacy public package paths |
| Maintain game support | Extraction/processing tools, readers, package metadata and the existing tests under `Scripts/` |
| Explain the implementation | README, first steps, contributor/security/change documents and `Documentation/` |
| Preserve licensing and source evidence | GPL text, NOTICE and `ThirdParty/` license/provenance records; existing asset source records |

`Android/unknown/` contains required runtime metadata. It is not a disposable
cache. The small `base-resources.apk` is also a required build input, rather
than a release APK. Keep original asset inputs when they are used to maintain
or reproduce application artwork.

Developers install Java, Android SDK tools and Apktool locally under
`Tools/`, or use the documented environment settings. Signing keys/passwords,
ROMs, saves, captured device data, recovery archives, local configuration and
private notes stay out of Git. APK deliverables belong in GitHub Releases when
the maintainer publishes them, rather than in the source commit.

Current helper compilation and application staging recreate `build/about/` and
`build/app/`. Disposable outputs and verification copies can be cleared after
preserving needed deliverables. Other historical directories under `build/`
can contain original game inputs, save backups or research evidence, so the
entire build directory must not be treated as one disposable cache.

The local `.git/` directory is managed by Git and retains repository history.
Keep it locally; use a normal commit/push for the prepared public files rather
than uploading the whole development folder. See
[Building](../GettingStarted/Building.md) for the dependency layout and
[Testing](Testing.md) for regeneration and checks.
