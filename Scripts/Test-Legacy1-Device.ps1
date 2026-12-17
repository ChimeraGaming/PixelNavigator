param([string]$Serial = $env:ANDROID_SERIAL)
$ErrorActionPreference = 'Stop'
if (-not $Serial) { throw 'Set ANDROID_SERIAL or pass -Serial for device tests.' }
$projectRoot = Split-Path $PSScriptRoot -Parent
$adb = Join-Path $projectRoot 'Tools/platform-tools/adb.exe'
$javaRoot = (Get-ChildItem -LiteralPath "$projectRoot/Tools/java" -Directory | Select-Object -First 1).FullName
$platform = Join-Path $projectRoot 'Tools/android-platform/android-35/android.jar'
$classes = Join-Path $projectRoot 'build/tests/legacy1-device/classes'
$dex = Join-Path $projectRoot 'build/tests/legacy1-device/dex'
New-Item -ItemType Directory -Path $classes,$dex -Force | Out-Null
function Assert-Step([string]$name) { if ($LASTEXITCODE -ne 0) { throw "$name failed ($LASTEXITCODE)" } }
$sources = Get-ChildItem -LiteralPath "$PSScriptRoot/tests/device" -Filter '*.java' | ForEach-Object FullName
& "$javaRoot/bin/javac.exe" --release 8 -cp "$platform;$projectRoot/build/about/classes;$projectRoot/build/about/stubs" -d $classes @sources
Assert-Step 'Device probe compilation'
$classFiles = Get-ChildItem -LiteralPath $classes -Filter '*.class' | ForEach-Object FullName
& "$javaRoot/bin/java.exe" -cp "$projectRoot/Tools/android-build-tools/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib $platform --output $dex @classFiles
Assert-Step 'Device probe dex'
& $adb -s $Serial push "$dex/classes.dex" /data/local/tmp/legacy1-test.dex
Assert-Step 'Device probe staging'
$rom = [IO.File]::ReadAllBytes("$projectRoot/build/issues/log1/log1.gba")
[IO.File]::WriteAllBytes("$projectRoot/build/tests/legacy1-device/header.bin", $rom[0xa0..0xbd])
[IO.File]::WriteAllBytes("$projectRoot/build/tests/legacy1-device/enemies.bin", $rom[0x6b6094..0x6b6953])
Add-Type -AssemblyName System.IO.Compression.FileSystem
$package = [IO.Compression.ZipFile]::OpenRead("$projectRoot/Maps/GBA/dragon_ball_z/dragon_ball_z_legacy_of_goku/usa-rev0/dragon_ball_z_legacy_of_goku_maps_vusa-rev0_part01.zip")
try {
    [IO.Compression.ZipFileExtensions]::ExtractToFile($package.GetEntry('maps/map_00.png'), "$projectRoot/build/tests/legacy1-device/map.png", $true)
    [IO.Compression.ZipFileExtensions]::ExtractToFile($package.GetEntry('maps/map_02.png'), "$projectRoot/build/tests/legacy1-device/orbs-map.png", $true)
} finally { $package.Dispose() }
foreach ($name in 'header','enemies') {
    & $adb -s $Serial push "$projectRoot/build/tests/legacy1-device/$name.bin" "/data/local/tmp/log1-$name.bin"
    Assert-Step 'Original resource staging'
}
& $adb -s $Serial push "$projectRoot/build/tests/legacy1-device/map.png" /data/local/tmp/log1-map.png
Assert-Step 'Original map staging'
& $adb -s $Serial push "$projectRoot/build/tests/legacy1-device/orbs-map.png" /data/local/tmp/log1-orbs-map.png
Assert-Step 'Original forest map staging'
foreach ($capture in 'current','now','orbs') {
    foreach ($name in 'ram','iram') {
        & $adb -s $Serial push "$projectRoot/build/issues/log1/$capture-$name.bin" "/data/local/tmp/log1-$capture-$name.bin"
        Assert-Step 'Captured gameplay staging'
    }
}
$installed = ((& $adb -s $Serial shell pm path com.chimeragaming.pixelnavigator) -replace '^package:','').Trim()
Assert-Step 'Installed app lookup'
& $adb -s $Serial shell "CLASSPATH=/data/local/tmp/legacy1-test.dex:$installed app_process /system/bin Legacy1Probe"
Assert-Step 'Legacy I native state and both-screen rendering checks'
& $adb -s $Serial shell "CLASSPATH=/data/local/tmp/legacy1-test.dex:$installed app_process /system/bin HudBoundsProbe"
Assert-Step 'All five games HUD bounds and navigation checks'
