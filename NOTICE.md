# Notices and third-party material

## Contents

- [01] [Original project material](#01-original-project-material)
- [02] [Bundled software](#02-bundled-software)
- [03] [Game assets and patches](#03-game-assets-and-patches)
- [04] [Build tools](#04-build-tools)
- [05] [Source provenance notes](#05-source-provenance-notes)

## [01] Original project material

Copyright 2026 ChimeraGaming.

Original PixelNavigator code and project documentation are licensed under
GPL-3.0-only. See [LICENSE](LICENSE). Existing contributor notices remain in
effect. This license designation does not replace the licenses of third-party
software or grant rights to game artwork, maps, data, trademarks, or patches
owned by others.

## [02] Bundled software

The recovered Android application contains third-party libraries as smali
assembly. Their upstream licenses remain Apache-2.0. Retain the license copies
and applicable upstream attribution when distributing these components.

| Component | Observed location | Authors and license | Version evidence |
| --- | --- | --- | --- |
| AndroidX and Android Support | `Android/smali/androidx/`, `Android/smali_classes2/androidx/`, `Android/smali/android/support/`; related XML resources | The Android Open Source Project and contributors; [Apache-2.0](ThirdParty/Licenses/AndroidX-Apache-2.0.txt) | Individual `Android/unknown/META-INF/androidx.*.version` files; some versions are unknown |
| Kotlin standard library | `Android/smali/kotlin/`, `Android/unknown/kotlin/` | JetBrains and contributors; [Apache-2.0](ThirdParty/Licenses/Kotlin-Apache-2.0.txt) | `KotlinVersionCurrentValue.get()` reports 2.0.21 |
| kotlinx.coroutines | `Android/smali/kotlinx/coroutines/`, related service metadata | JetBrains and contributors; [Apache-2.0](ThirdParty/Licenses/Kotlinx-Coroutines-Apache-2.0.txt) | Core and Android version files report 1.6.4 |
| JetBrains annotations | `Android/smali/org/jetbrains/annotations/`, `Android/smali/org/intellij/lang/annotations/` | JetBrains and contributors; [Apache-2.0](ThirdParty/Licenses/JetBrains-Annotations-Apache-2.0.txt) | All 32 normalized classes match annotations 13.0; original dependency coordinate unrecorded |
| Guava `ListenableFuture` interface | `Android/smali/com/google/common/util/concurrent/ListenableFuture.smali` | The Guava Authors; [Apache-2.0](ThirdParty/Licenses/Guava-Apache-2.0.txt) | Normalized class matches standalone listenablefuture 1.0; this does not establish that all of Guava is bundled |

The inventory and license download sources are in
[ThirdParty/dependencies.json](ThirdParty/dependencies.json). Version metadata
records the recovered files; it is not a reconstructed dependency lockfile.

[ThirdParty/Provenance.md](ThirdParty/Provenance.md) records complete
normalized class matches for annotations 13.0, standalone ListenableFuture 1.0
and three lifecycle 2.6.2 components. It also records partial matches and
their limits. Matching classes supplies concrete upstream correspondence, not
an original dependency lockfile or proof that no other release has identical
classes.

Upstream projects:

- [AndroidX](https://github.com/androidx/androidx)
- [Kotlin](https://github.com/JetBrains/kotlin)
- [kotlinx.coroutines](https://github.com/Kotlin/kotlinx.coroutines)
- [JetBrains Java annotations](https://github.com/JetBrains/java-annotations)
- [Guava](https://github.com/google/guava)

## [03] Game assets and patches

`Maps/`, game data and images under `Assets/`, and game-derived content in
`Romhacking/` contain material from games and other third-party sources. Their
rights remain with their respective rights holders. The PixelNavigator GPL
license does not grant permission to redistribute that material.

The maintainer confirms that approvals and attributions for the existing
third-party material have already been handled. This confirmation covers the
existing material; it does not replace its separate licenses or copyright
notices. Map packages remain in their existing locations.

[Assets/artwork/boxart-sources.json](Assets/artwork/boxart-sources.json)
records some artwork sources, including owner-supplied images, LaunchBox,
GameFAQs, and libretro thumbnails. Source URLs and owner-supplied labels
identify where an image came from; they do not establish a redistribution
grant.

[ThirdParty/AssetSources.md](ThirdParty/AssetSources.md) groups the evidence
by game and asset type. It separates game resources, covers/logos, interface
art and library resources for ongoing source and attribution maintenance.

Pokémon fan map support remains under active development. Existing fan game
artwork and data keep their respective attribution and separate rights.

The Breath of Fire patches and their documentation remain in `Romhacking/`.
Keep any existing patch-author notices with the patch. The project license
covers original project patcher code to the extent owned by ChimeraGaming; it
does not relicense original game instructions or third-party patches.

## [04] Build tools

Local Android SDK tools, Apktool, Java, Ruby, editors, and Python packages
under `Tools/` are build dependencies with their own licenses. They are not
covered by the PixelNavigator GPL license. Follow the documented setup and
obtain these tools from their upstream distributors. Keep their supplied
notices if redistributing a tool bundle.

Signing keys, device backups, and local development archives are not project
source and must not be included in source distributions.

[ThirdParty/README.md](ThirdParty/README.md#optional-extraction-and-test-tools)
lists the Python image-processing, disassembly and emulator packages used by
optional extraction and test scripts. The native Unicorn engine and its Python
bindings have different upstream license descriptions. Review those components
separately if preparing a tool bundle; no such bundle is included in this
source preparation.

## [05] Source provenance notes

For source maintenance and future distributions:

- Retain the existing third-party licenses, attribution and the maintainer's
  confirmation that existing approvals and attributions are handled.
- Retain the qualified upstream artifact matches and their limits. Original
  lifecycle/arch-core version metadata still contains Gradle task
  descriptions; complete matched components now have recorded upstream
  correspondence, while partial matches and the original dependency graph
  remain unresolved.
- Preserve recorded upstream correspondence and any applicable notices when
  updating recovered third-party smali and resources. The license copies here
  identify the observed library families; the complete original dependency
  graph has not been reconstructed.
- Include GPL and third-party notices with any APK or source package that
  contains the corresponding material.

No third-party material is relicensed by this preparation work. Unmatched
library metadata remains a documented technical provenance limit, separate
from the maintainer's confirmation of existing approvals and attributions.
