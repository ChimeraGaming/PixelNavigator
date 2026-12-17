# Building PixelNavigator

## Contents

- [01] [Build model](#01-build-model)
- [02] [Dependencies](#02-dependencies)
- [03] [Unsigned development build](#03-unsigned-development-build)
- [04] [Signing your own build](#04-signing-your-own-build)
- [05] [Signed release output](#05-signed-release-output)
- [06] [Build verification](#06-build-verification)

## [01] Build model

The supported build workflow uses Windows and PowerShell 7. The application is
maintained as an apktool project in `Android/`, resources in `Assets/`, and
Java helpers in `Android/source/`. There is no verified original Kotlin/Gradle
source build. Historical recovered references and device backups are not build
inputs.

Clone the repository:

```powershell
git clone https://github.com/ChimeraGaming/PixelNavigator.git
Set-Location PixelNavigator
```

The checkout should contain `Android/`, `Assets/` and `Scripts/`. If it only
contains maps and older documentation, the source update has not reached the
branch you cloned.

Build in a separate local working copy. `Tools/`, `build/`, `Releases/`,
signing keys and captured inputs are local files and are not included in
this source publication. No ignore file is supplied, so keep those local
files out of any source upload.

## [02] Dependencies

Install Python 3.12 or later and put `python` on PATH, or set
`PIXELNAVIGATOR_PYTHON` to the full executable path. The main build uses
Python's standard library. Optional extraction/test dependencies are separate.

Obtain tools from their upstream distributors and retain their supplied
license files locally:

| Dependency | Verified version | Expected location |
| --- | --- | --- |
| [Eclipse Temurin JDK](https://adoptium.net/installation/) | 17.0.20.1+1, Windows x64 | `Tools/java/<jdk-folder>/bin/{java,javac,jar}.exe` |
| [Android SDK platform](https://developer.android.com/tools/sdkmanager) | API 35, revision 2 | `Tools/android-platform/android-35/android.jar` |
| Android SDK Build Tools | 35.0.0, Windows | `Tools/android-build-tools/android-15/` |
| [Apktool](https://apktool.org/docs/install/) | 3.0.3 | `Tools/apktool.jar` |

Use Android Studio's SDK Manager or the SDK command-line tools to install
`platforms;android-35` and `build-tools;35.0.0`. Copy the installed
`platforms/android-35` directory to `Tools/android-platform/android-35`, and
the entire `build-tools/35.0.0` directory to
`Tools/android-build-tools/android-15`. Keep `lib/d8.jar`, `aapt.exe`,
`zipalign.exe` and, for signed builds, `apksigner.bat` with the rest of their
distribution. `android-15` is the historical local folder name for these API
35 build tools, not SDK API level 15.

Extract a JDK 17 distribution under `Tools/java/`, or set `JAVA_HOME` to JDK
17. A JDK under `Tools/java/` takes precedence in the app build. Download
Apktool 3.0.3 from its upstream releases and save the JAR as
`Tools/apktool.jar`; this workflow invokes the JAR directly and does not need
a wrapper in Windows' system directory. Do not put signing material in a
downloaded tool bundle.

These dependencies are installed separately under `Tools/` and
are not copied from private project notes or device backups. Apktool creates
its framework cache under the selected build directory. See the
[toolchain fingerprints](../../Scripts/build-toolchain.json) for the exact
local binary evidence used during verification; a different patch release
requires retesting and may produce a different APK.

The main build, helper compiler and host tests also support an external tool
folder. Give it the same contents as `Tools/` in the table above, then set:

```powershell
$env:PIXELNAVIGATOR_TOOLS_DIR = Join-Path $env:USERPROFILE 'PixelNavigator-BuildTools'
```

This keeps installed compilers and SDK files outside the source checkout.
Without this setting, those three scripts use the local `Tools/` layout.
Older extraction and device-test scripts still use local `Tools/` paths; run
them in a separate working copy with the expected dependencies and inputs.

## [03] Unsigned development build

```powershell
./Scripts/Build-App.ps1 -Unsigned -BuildRoot build/development
```

The build stages Android code and resources before compiling helpers.
Generated smali is written only into that staging tree. It reads existing map
packages and checks their registry without rewriting the map ZIPs. It includes
the GPL and third-party license texts and verifies ownership markers and APK
metadata.

Outputs are under `build/development/apk/`, including an `_aligned.apk` and
its SHA-256 file. The version comes from `Android/AndroidManifest.xml`; this
command does not choose a new release version. The unsigned APK cannot be
installed until signed. No maintainer signing key, private `Agents/` file,
historical release APK, ROM or saved game is required for this build.

`-BuildRoot` must resolve within this checkout's `build/` directory. Keep
separate roots for separate builds. The selected root's generated `app/` and
helper output directories can be recreated by the build, so do not store
source or personal files there.

## [04] Signing your own build

Use your own development key. Set `JAVA_HOME` to your installed JDK 17 folder
for these commands. The key below is created outside the checkout, under
your Windows user folder:

```powershell
$keyDirectory = Join-Path $env:USERPROFILE 'PixelNavigatorKeys'
New-Item -ItemType Directory -Force -Path $keyDirectory | Out-Null
$developmentKey = Join-Path $keyDirectory 'PixelNavigator-development.jks'
& (Join-Path $env:JAVA_HOME 'bin/keytool.exe') -genkeypair -storetype JKS `
    -keystore $developmentKey -alias development `
    -keyalg RSA -keysize 2048 -validity 10000
```

`keytool` prompts for a keystore password and certificate details. At the key
password prompt, press Enter to use the same password as the keystore. Keep
the key and its backup outside the published source. See the official
[JDK keytool reference](https://docs.oracle.com/en/java/javase/17/docs/specs/man/keytool.html#generating-the-key-pair)
and [Android signing guide](https://developer.android.com/studio/publish/app-signing).

In the same PowerShell session, enter that password through a masked prompt
and build with the matching key path and alias:

```powershell
$securePassword = Read-Host 'Keystore password' -AsSecureString
$env:PIXELNAVIGATOR_KEYSTORE_PASSWORD = [System.Net.NetworkCredential]::new('', $securePassword).Password
$env:PIXELNAVIGATOR_KEY_PASSWORD = $env:PIXELNAVIGATOR_KEYSTORE_PASSWORD
try {
    ./Scripts/Build-App.ps1 -Candidate -PreserveMapPackages `
        -BuildRoot build/development -KeystorePath $developmentKey `
        -KeyAlias development
} finally {
    Remove-Item Env:PIXELNAVIGATOR_KEYSTORE_PASSWORD, Env:PIXELNAVIGATOR_KEY_PASSWORD -ErrorAction SilentlyContinue
    Remove-Variable securePassword
}
```

The build reads the passwords from its environment. The example clears them
when it finishes. A candidate build writes the signed APK under the selected
build directory. Signature and alignment checks run after signing.

A differently signed build cannot update the current PixelNavigator install.
Use a separate test device or profile, or back up existing data before
replacing an installation. Keep the same key for updates to your own build;
Android checks the signing certificate when installing an update. Building
does not install, launch or publish anything.

## [05] Signed release output

Create your own key as described in [section 04](#04-signing-your-own-build).
With the same key path and alias, this command writes
`Releases/PixelNavigator_<version>.apk` using the current manifest version:

```powershell
$securePassword = Read-Host 'Keystore password' -AsSecureString
$env:PIXELNAVIGATOR_KEYSTORE_PASSWORD = [System.Net.NetworkCredential]::new('', $securePassword).Password
$env:PIXELNAVIGATOR_KEY_PASSWORD = $env:PIXELNAVIGATOR_KEYSTORE_PASSWORD
try {
    ./Scripts/Build-App.ps1 -PreserveMapPackages `
        -KeystorePath $developmentKey -KeyAlias development
} finally {
    Remove-Item Env:PIXELNAVIGATOR_KEYSTORE_PASSWORD, Env:PIXELNAVIGATOR_KEY_PASSWORD -ErrorAction SilentlyContinue
    Remove-Variable securePassword
}
```

The default `signing/PixelNavigator.jks` path under the selected tools folder
is a legacy setting; no key is included. Always pass your own `-KeystorePath`
and `-KeyAlias`. Keep the signed output outside the source publication.

`-PreserveMapPackages` keeps the existing map ZIPs unchanged. The legacy
frozen-0.4.2 guard applies only when a local release record is present.

## [06] Build verification

```powershell
./Scripts/Verify-Ownership.ps1
python Scripts/Test-MapPacks.py
./Scripts/Update-MapPackRegistry.ps1 -Check
./Scripts/Test-Host.ps1
```

The public ownership baseline contains the original protected file hashes and
already packaged provenance fields. It does not require the private
development record. Do not change a baseline to hide a failed integrity check.

See [Testing](../Development/Testing.md) for scope. Compilation, ZIP
validation and APK verification do not establish full gameplay, live tracking
or display correctness. Existing deprecation and unchecked Java compiler notes
may appear. Linux/macOS builds and a fresh Kotlin/Gradle rebuild are not
verified by this Windows workflow. Third-party source correspondence and the
maintainer's confirmation of existing approvals and attributions are recorded
in [NOTICE.md](../../NOTICE.md). Retain the separate licenses and attribution.
