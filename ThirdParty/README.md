# Third-party inventory

The Android application is maintained from recovered smali plus Java helpers.
Some dependencies are already present in the assembly tree, rather than
resolved by a package manager. Keep those upstream licenses when modifying or
redistributing the application.

[NOTICE.md](../NOTICE.md) describes the license boundaries and the
maintainer's confirmation that existing third-party approvals and attributions
are handled. [dependencies.json](dependencies.json) records observed version
metadata, namespace counts, and the download source and SHA-256 of each
license copy. The copies in `Licenses/` are unmodified upstream texts.
[Provenance](Provenance.md) records qualified matches to official upstream
artifacts. [Asset sources](AssetSources.md) groups existing source and
attribution records by game and asset type.

## Contents

- [01] [Library evidence](#01-library-evidence)
- [02] [Updating a dependency](#02-updating-a-dependency)
- [03] [Optional extraction and test tools](#03-optional-extraction-and-test-tools)

<a id="library-evidence"></a>

## [01] Library evidence

| Family | Evidence | Upstream license source |
| --- | --- | --- |
| AndroidX and Android Support | `Android/smali/androidx/`, `Android/smali_classes2/androidx/`, `Android/smali/android/support/`, `Android/unknown/META-INF/androidx.*.version` | [AndroidX license](https://github.com/androidx/androidx/blob/androidx-main/LICENSE.txt) |
| Kotlin runtime | `Android/smali/kotlin/KotlinVersionCurrentValue.smali` reports 2.0.21 | [Kotlin 2.0.21 license](https://github.com/JetBrains/kotlin/blob/v2.0.21/license/LICENSE.txt) |
| Coroutines | `Android/unknown/META-INF/kotlinx_coroutines_core.version` and `kotlinx_coroutines_android.version` report 1.6.4 | [Coroutines 1.6.4 license](https://github.com/Kotlin/kotlinx.coroutines/blob/1.6.4/LICENSE.txt) |
| JetBrains annotations | `Android/smali/org/jetbrains/annotations/` and `org/intellij/lang/annotations/` | [Annotations license](https://github.com/JetBrains/java-annotations/blob/24.1.0/LICENSE.txt) |
| Guava interface | `Android/smali/com/google/common/util/concurrent/ListenableFuture.smali` | [Guava license](https://github.com/google/guava/blob/v33.3.1/LICENSE) |

The annotations and Guava license reference tags identify the downloaded
license texts. They do not assert those versions are packaged in the app. The
precise packaged versions are unknown. AndroidX license text was obtained from
the upstream main branch; its downloaded content hash is recorded.

<a id="updating-a-dependency"></a>

## [02] Updating a dependency

Identify its current implementation, version, license, and any upstream NOTICE
file before replacing it. Update `dependencies.json`, keep the relevant
license and attribution, and test all callers. Do not delete an assembly
namespace simply because maintained Java helpers do not import it; recovered
application code may still use it.

The current inventory has unresolved versions and does not replace a full
dependency lockfile or per-file provenance review. Game asset permissions are
separate from these software licenses.

<a id="optional-extraction-and-test-tools"></a>

## [03] Optional extraction and test tools

These Python packages are imported by selected scripts. They are separate
development dependencies, outside the Android APK. Their code and installed
tool environments remain under their upstream licenses. Install only the
packages required by the selected harness; the unsigned build and host Java
suite do not need this entire set.

| Import | Upstream project and license reference | Use |
| --- | --- | --- |
| `PIL` | [Pillow, MIT-CMU](https://github.com/python-pillow/Pillow/blob/main/LICENSE) | Image extraction, processing and asset checks |
| `numpy` | [NumPy, BSD-3-Clause](https://github.com/numpy/numpy/blob/main/LICENSE.txt) | Tile, texture and image arrays |
| `py65` | [py65, BSD-3-Clause](https://github.com/mnaberez/py65/blob/master/LICENSE.txt) | 6502 code probes and game data extraction |
| `cryptography` | [cryptography, Apache-2.0 or BSD-3-Clause](https://github.com/pyca/cryptography/blob/main/LICENSE) | Locally supplied archive inspection and preparation |
| `capstone` | [Capstone, BSD-3-Clause](https://github.com/capstone-engine/capstone/blob/5.0.1/LICENSE.TXT) | Disassembly in the Monomyth ROM inspection tool |
| `pyboy` | [PyBoy, LGPL-3.0-only in current upstream metadata](https://github.com/Baekalfen/PyBoy/blob/master/pyproject.toml) | Super Mario Bros. Deluxe map extraction |
| `unicorn` | [Unicorn native engine, GPLv2](https://github.com/unicorn-engine/unicorn/blob/2.1.4/COPYING); [Python bindings report BSD](https://github.com/unicorn-engine/unicorn/blob/2.1.4/bindings/python/pyproject.toml) | Isolated CPU emulation and graphics probes |

These links identify upstream licensing, not a pinned or verified local tool
environment. Packages can include additional licensed components. Preserve
their complete supplied license sets if redistributing a tool environment; the
PixelNavigator GPL designation does not relicense them. In particular, review
the native-engine and binding terms separately before packaging Unicorn with
another program.

`Extract-Zero-Mission.py` also imports a `compress` reference module, and
`Prepare-PrecursorWorldSurface.py` imports `render_jak_atlas`. These are
supplied reference tools from local research inputs, not standard-library
modules or automatically installed project dependencies. Their provenance and
availability need review before those extraction paths can be reproduced
independently.
