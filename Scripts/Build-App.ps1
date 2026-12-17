param(
    [switch]$RebuildFrozenRelease,
    [switch]$Candidate,
    [switch]$PreserveMapPackages,
    [switch]$Unsigned,
    [string]$BuildRoot = 'build',
    [string]$KeystorePath,
    [string]$KeyAlias = 'recovery'
)
$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path $PSScriptRoot -Parent
$toolsRoot = Join-Path $projectRoot 'Tools'
if (-not [string]::IsNullOrWhiteSpace($env:PIXELNAVIGATOR_TOOLS_DIR)) {
    $toolsRoot = [IO.Path]::GetFullPath($env:PIXELNAVIGATOR_TOOLS_DIR, $projectRoot)
}
$generatedRoot = [IO.Path]::GetFullPath((Join-Path $projectRoot 'build'))
$buildRoot = [IO.Path]::GetFullPath($BuildRoot, $projectRoot)
if ($buildRoot -ne $generatedRoot -and
    -not $buildRoot.StartsWith($generatedRoot + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) {
    throw 'BuildRoot must be inside the project build directory.'
}
if ($Unsigned -and $Candidate) { throw 'Choose either Unsigned or a signed Candidate build.' }
if ($Unsigned) { $PreserveMapPackages = $true }
& (Join-Path $PSScriptRoot 'Verify-Ownership.ps1')
$localJava = Get-ChildItem -LiteralPath "$toolsRoot/java" -Directory -ErrorAction SilentlyContinue | Select-Object -First 1
if ($localJava) { $env:JAVA_HOME = $localJava.FullName }
if (-not $env:JAVA_HOME) { throw "Set JAVA_HOME or install a JDK under $toolsRoot/java." }
$javaExecutable = Join-Path $env:JAVA_HOME 'bin/java.exe'
$buildTools = Join-Path $toolsRoot 'android-build-tools/android-15'
$pythonRuntime = if ($env:PIXELNAVIGATOR_PYTHON) { $env:PIXELNAVIGATOR_PYTHON } else { 'python' }
foreach ($dependency in @($javaExecutable, "$buildTools/zipalign.exe", "$buildTools/aapt.exe", "$toolsRoot/apktool.jar")) {
    if (-not (Test-Path -LiteralPath $dependency -PathType Leaf)) { throw "Missing build dependency: $dependency. See Documentation/GettingStarted/Building.md." }
}
& $pythonRuntime --version
if ($LASTEXITCODE -ne 0) { throw 'Python is unavailable. Set PIXELNAVIGATOR_PYTHON or put Python on PATH.' }
& $pythonRuntime -c 'import sys; sys.exit(0 if sys.version_info >= (3, 12) else 1)'
if ($LASTEXITCODE -ne 0) { throw 'The APK build requires Python 3.12 or later.' }
[xml]$manifest = Get-Content -LiteralPath "$projectRoot/Android/AndroidManifest.xml" -Raw
$expectedVersionName = $manifest.manifest.GetAttribute('versionName', 'http://schemas.android.com/apk/res/android')
$expectedVersionCode = $manifest.manifest.GetAttribute('versionCode', 'http://schemas.android.com/apk/res/android')
if ($expectedVersionName -notmatch '^\d+(\.\d+){1,3}(-[a-z0-9]+([.-][a-z0-9]+)*)?$' -or $expectedVersionCode -notmatch '^\d+$') {
    throw 'The Android manifest has invalid version metadata.'
}
$unsignedApk = Join-Path $buildRoot "apk/PixelNavigator_${expectedVersionName}_unsigned.apk"
$alignedApk = Join-Path $buildRoot "apk/PixelNavigator_${expectedVersionName}_aligned.apk"
$releaseRoot = Join-Path $projectRoot 'Releases'
$signedApk = if ($Candidate) {
    Join-Path $buildRoot "apk/PixelNavigator_${expectedVersionName}_candidate_signed.apk"
} else {
    Join-Path $releaseRoot "PixelNavigator_${expectedVersionName}.apk"
}
$frozenMetadata = Join-Path $releaseRoot 'PixelNavigator_0.4.2_Frozen.json'
if (Test-Path -LiteralPath $frozenMetadata) {
    $frozen = Get-Content -LiteralPath $frozenMetadata -Raw | ConvertFrom-Json
    $frozenApk = Join-Path $projectRoot $frozen.apk
    if (-not (Test-Path -LiteralPath $frozenApk) -or
        (Get-FileHash -LiteralPath $frozenApk -Algorithm SHA256).Hash -ne $frozen.apkSha256) {
        throw 'The frozen 0.4.2 APK is missing or its checksum changed. Restore the chest-orientation build before continuing.'
    }
    if ($expectedVersionName -eq $frozen.version -and -not $RebuildFrozenRelease) {
        throw 'Version 0.4.2 is frozen at the chest-orientation fix. Use 0.4.2-retroarch-test for current work. RebuildFrozenRelease is only for an explicitly requested baseline rebuild.'
    }
}
New-Item -ItemType Directory -Path (Join-Path $buildRoot 'apk') -Force | Out-Null
$signingKey = if ($KeystorePath) { [IO.Path]::GetFullPath($KeystorePath) } else { Join-Path $toolsRoot 'signing/PixelNavigator.jks' }
if (-not $Unsigned) {
    $localSigning = Join-Path $toolsRoot 'signing/environment.json'
    if (Test-Path -LiteralPath $localSigning) {
        $signingEnvironment = Get-Content -LiteralPath $localSigning -Raw | ConvertFrom-Json
        foreach ($name in @('PIXELNAVIGATOR_KEYSTORE_PASSWORD', 'PIXELNAVIGATOR_KEY_PASSWORD')) {
            if (-not [Environment]::GetEnvironmentVariable($name, 'Process') -and $signingEnvironment.$name) {
                [Environment]::SetEnvironmentVariable($name, $signingEnvironment.$name, 'Process')
            }
        }
    }
    if (-not $env:PIXELNAVIGATOR_KEYSTORE_PASSWORD) { throw 'Set PIXELNAVIGATOR_KEYSTORE_PASSWORD before a signed build.' }
    if (-not $env:PIXELNAVIGATOR_KEY_PASSWORD) { $env:PIXELNAVIGATOR_KEY_PASSWORD = $env:PIXELNAVIGATOR_KEYSTORE_PASSWORD }
    if (-not (Test-Path -LiteralPath $signingKey)) { throw 'The signing key is missing. Supply your own key with -KeystorePath.' }
    if (-not $Candidate) { New-Item -ItemType Directory -Path $releaseRoot -Force | Out-Null }
}
function Assert-NativeSuccess([string]$step) {
    if ($LASTEXITCODE -ne 0) { throw "$step failed with exit code $LASTEXITCODE" }
}
$stagingRoot = [IO.Path]::GetFullPath((Join-Path $buildRoot 'app'))
$generatedRoot = [IO.Path]::GetFullPath((Join-Path $projectRoot 'build')) + [IO.Path]::DirectorySeparatorChar
if (-not $stagingRoot.StartsWith($generatedRoot, [StringComparison]::OrdinalIgnoreCase)) { throw 'App staging cleanup escapes build directory' }
if (Test-Path -LiteralPath $stagingRoot) { Remove-Item -LiteralPath $stagingRoot -Recurse -Force }
New-Item -ItemType Directory -Path $stagingRoot -Force | Out-Null
$stagedGameAssets = [IO.Path]::GetFullPath((Join-Path $stagingRoot 'assets/games'))
$stagedBuildRoot = [IO.Path]::GetFullPath($stagingRoot) + [IO.Path]::DirectorySeparatorChar
if (-not $stagedGameAssets.StartsWith($stagedBuildRoot, [StringComparison]::OrdinalIgnoreCase)) { throw 'Game asset cleanup escapes build staging' }
& robocopy "$projectRoot/Android" $stagingRoot /E /XD source build original /XF AndroidManifest.xml.orig /NFL /NDL /NJH /NJS /NP | Out-Null
if ($LASTEXITCODE -ge 8) { throw 'Android source staging failed' }
& (Join-Path $PSScriptRoot 'Compile-Helpers.ps1') -TargetRoot $stagingRoot -BuildRoot (Join-Path $buildRoot 'about')
& robocopy "$projectRoot/Assets/app-assets" "$stagingRoot/assets" /E /NFL /NDL /NJH /NJS /NP | Out-Null
if ($LASTEXITCODE -ge 8) { throw 'App asset staging failed' }
$licenseRoot = Join-Path $stagingRoot 'assets/licenses/third-party'
New-Item -ItemType Directory -Path $licenseRoot -Force | Out-Null
Get-ChildItem -LiteralPath "$projectRoot/ThirdParty/Licenses" -File | Copy-Item -Destination $licenseRoot -Force
Copy-Item -LiteralPath "$projectRoot/NOTICE.md" -Destination "$stagingRoot/assets/NOTICE.md" -Force
$nativeOdysseySource = Join-Path $projectRoot 'Assets/app-assets/games/pokemon_odyssey/hud/native'
$nativeOdysseyBundle = Join-Path $stagingRoot 'assets/odyssey_native'
if (-not (Test-Path -LiteralPath $nativeOdysseySource)) { throw 'Odyssey native menu assets are missing' }
New-Item -ItemType Directory -Path $nativeOdysseyBundle -Force | Out-Null
Copy-Item -Path (Join-Path $nativeOdysseySource '*') -Destination $nativeOdysseyBundle -Recurse -Force
$onDemand = @(Get-Content -LiteralPath (Join-Path $PSScriptRoot 'on-demand-map-packs.json') -Raw | ConvertFrom-Json)
$stagedAssetsRoot = [IO.Path]::GetFullPath((Join-Path $stagingRoot 'assets')) + [IO.Path]::DirectorySeparatorChar
foreach ($game in $onDemand) {
    if ($game -notmatch '^[a-z0-9_]+$') { throw "Invalid on-demand game ID: $game" }
    $mapRoot = [IO.Path]::GetFullPath((Join-Path $stagedAssetsRoot "games/$game/maps"))
    if (-not $mapRoot.StartsWith($stagedAssetsRoot, [StringComparison]::OrdinalIgnoreCase)) { throw 'Map staging path escapes build assets' }
    if (Test-Path -LiteralPath $mapRoot) { Remove-Item -LiteralPath $mapRoot -Recurse -Force }
}
& robocopy "$projectRoot/Assets/android-res" "$stagingRoot/res" /E /NFL /NDL /NJH /NJS /NP | Out-Null
if ($LASTEXITCODE -ge 8) { throw 'Android resource staging failed' }
foreach ($obsoleteFusionCover in @(
    (Join-Path $stagingRoot 'res/drawable/game_metroid_fusion.jpg'),
    (Join-Path $stagingRoot 'build/apk/res/drawable/game_metroid_fusion.jpg')
)) {
    if (Test-Path -LiteralPath $obsoleteFusionCover) { Remove-Item -LiteralPath $obsoleteFusionCover -Force }
}
& (Join-Path $PSScriptRoot 'Stage-Maps.ps1') -Destination "$stagingRoot/assets"
if (-not $PreserveMapPackages) {
    & $pythonRuntime -X utf8 (Join-Path $PSScriptRoot 'Prepare-OnDemandGamePacks.py') $stagedGameAssets
    Assert-NativeSuccess 'Game package preparation'
}
& (Join-Path $PSScriptRoot 'Update-MapPackRegistry.ps1') -Check
Copy-Item -LiteralPath "$projectRoot/Assets/app-assets/game_asset_packs.json" -Destination "$stagingRoot/assets/game_asset_packs.json" -Force
& $pythonRuntime -X utf8 (Join-Path $PSScriptRoot 'Patch-GameAssetOpens.py') $stagingRoot
Assert-NativeSuccess 'Game asset reader patch'
& $pythonRuntime -X utf8 (Join-Path $PSScriptRoot 'Stage-StartupAssets.py') $stagingRoot
Assert-NativeSuccess 'Startup asset staging'
& $javaExecutable -jar "$toolsRoot/apktool.jar" b $stagingRoot -p "$buildRoot/framework" -o $unsignedApk
Assert-NativeSuccess 'APK rebuild'
Add-Type -AssemblyName System.IO.Compression.FileSystem
$builtArchive = [IO.Compression.ZipFile]::OpenRead($unsignedApk)
try { if ($builtArchive.Entries.Count -gt 65535) { throw 'APK exceeds the Android ZIP entry limit. Bundle game assets in internal archives.' } }
finally { $builtArchive.Dispose() }
& $pythonRuntime -X utf8 (Join-Path $PSScriptRoot 'Verify-DragonQuarter-Apk.py') $unsignedApk
Assert-NativeSuccess 'Dragon Quarter APK asset verification'
& $pythonRuntime -X utf8 (Join-Path $PSScriptRoot 'Verify-OnDemand-Maps.py') $unsignedApk
Assert-NativeSuccess 'On-demand map pack verification'
& "$buildTools/zipalign.exe" -f -P 16 4 $unsignedApk $alignedApk
Assert-NativeSuccess 'APK alignment'
& "$buildTools/zipalign.exe" -c -P 16 4 $alignedApk
Assert-NativeSuccess 'Unsigned APK alignment verification'
$verifiedApk = $alignedApk
if (-not $Unsigned) {
    & "$buildTools/apksigner.bat" sign --v4-signing-enabled false --ks $signingKey --ks-key-alias $KeyAlias --ks-pass env:PIXELNAVIGATOR_KEYSTORE_PASSWORD --key-pass env:PIXELNAVIGATOR_KEY_PASSWORD --out $signedApk $alignedApk
    Assert-NativeSuccess 'APK signing'
    & "$buildTools/apksigner.bat" verify --verbose --print-certs $signedApk
    Assert-NativeSuccess 'APK signature verification'
    & "$buildTools/zipalign.exe" -c -P 16 4 $signedApk
    Assert-NativeSuccess 'Signed APK alignment verification'
    $verifiedApk = $signedApk
}
& (Join-Path $PSScriptRoot 'Verify-Ownership.ps1') -ApkPath $verifiedApk
[xml]$manifest = Get-Content -LiteralPath "$projectRoot/Android/AndroidManifest.xml" -Raw
$expectedVersionName = $manifest.manifest.GetAttribute('versionName', 'http://schemas.android.com/apk/res/android')
$expectedVersionCode = $manifest.manifest.GetAttribute('versionCode', 'http://schemas.android.com/apk/res/android')
$apkMetadata = & "$buildTools/aapt.exe" dump badging $verifiedApk
Assert-NativeSuccess 'APK version inspection'
$packageLine = $apkMetadata | Select-Object -First 1
if (-not $expectedVersionName -or -not $expectedVersionCode -or
    -not $packageLine.Contains("versionName='$expectedVersionName'") -or
    -not $packageLine.Contains("versionCode='$expectedVersionCode'")) {
    throw "APK version does not match Android/AndroidManifest.xml: $packageLine"
}
Write-Output "Verified APK version $expectedVersionName (code $expectedVersionCode)."
$apkHash=(Get-FileHash -LiteralPath $verifiedApk -Algorithm SHA256).Hash.ToLowerInvariant()
Set-Content -LiteralPath "$verifiedApk.sha256" -Value "$apkHash  $([IO.Path]::GetFileName($verifiedApk))" -Encoding ascii
Write-Output "Verified APK: $verifiedApk"
Write-Output 'This script builds only. It does not install or publish the APK.'
