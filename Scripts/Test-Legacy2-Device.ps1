param([string]$Serial = $env:ANDROID_SERIAL)
$ErrorActionPreference = 'Stop'
if (-not $Serial) { throw 'Set ANDROID_SERIAL or pass -Serial for device tests.' }
$projectRoot = Split-Path $PSScriptRoot -Parent
$adb = Join-Path $projectRoot 'Tools/platform-tools/adb.exe'
$javaRoot = (Get-ChildItem -LiteralPath "$projectRoot/Tools/java" -Directory | Select-Object -First 1).FullName
$platform = Join-Path $projectRoot 'Tools/android-platform/android-35/android.jar'
$classes = Join-Path $projectRoot 'build/tests/legacy2-device/classes'
$dex = Join-Path $projectRoot 'build/tests/legacy2-device/dex'
New-Item -ItemType Directory -Path $classes,$dex -Force | Out-Null
function Assert-Step([string]$name) { if ($LASTEXITCODE -ne 0) { throw "$name failed ($LASTEXITCODE)" } }
$sources = Get-ChildItem -LiteralPath "$PSScriptRoot/tests/device" -Filter '*.java' | ForEach-Object FullName
& "$javaRoot/bin/javac.exe" --release 8 -cp "$platform;$projectRoot/build/about/classes;$projectRoot/build/about/stubs" -d $classes @sources
Assert-Step 'Device probe compilation'
$classFiles = Get-ChildItem -LiteralPath $classes -Filter '*.class' | ForEach-Object FullName
& "$javaRoot/bin/java.exe" -cp "$projectRoot/Tools/android-build-tools/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib $platform --output $dex @classFiles
Assert-Step 'Device probe dex'
& $adb -s $Serial push "$dex/classes.dex" /data/local/tmp/legacy2-test.dex
Assert-Step 'Device probe staging'
$rom = [IO.File]::ReadAllBytes("$projectRoot/build/issues/log2/log2.gba")
[IO.File]::WriteAllBytes("$projectRoot/build/tests/legacy2-device/header.bin", $rom[0xa0..0xbd])
[IO.File]::WriteAllBytes("$projectRoot/build/tests/legacy2-device/door-records.bin", $rom[0x3ee000..0x3ee03f])
[IO.File]::WriteAllBytes("$projectRoot/build/tests/legacy2-device/sine.bin", $rom[0x7fd104..0x7fd503])
[IO.File]::WriteAllBytes("$projectRoot/build/tests/legacy2-device/enemy-definitions.bin", $rom[0x6d5000..0x6d7fff])
foreach ($name in 'door-records','sine','enemy-definitions') {
    & $adb -s $Serial push "$projectRoot/build/tests/legacy2-device/$name.bin" "/data/local/tmp/log2-$name.bin"
    Assert-Step 'Native door resource staging'
}
& $adb -s $Serial push "$projectRoot/build/tests/legacy2-device/header.bin" /data/local/tmp/log2-header.bin
Assert-Step 'Replay header staging'
foreach ($capture in 'latest','intact','broken','house','chest','openchest','book','collectedbook','leveldoor','openleveldoor','enemyhp','chestitem','world','pause') {
    foreach ($name in 'ram','iram') {
        & $adb -s $Serial push "$projectRoot/build/issues/log2/$capture-$name.bin" "/data/local/tmp/log2-$capture-$name.bin"
        Assert-Step 'Captured opening gameplay staging'
    }
}
foreach ($capture in 'leveldoor','openleveldoor') {
    & $adb -s $Serial push "$projectRoot/build/issues/log2/$capture-obj.bin" "/data/local/tmp/log2-$capture-obj.bin"
    Assert-Step 'Native door graphics staging'
}
$installed = ((& $adb -s $Serial shell pm path com.chimeragaming.pixelnavigator) -replace '^package:','').Trim()
Assert-Step 'Installed app lookup'
& $adb -s $Serial shell "CLASSPATH=/data/local/tmp/legacy2-test.dex:$installed app_process /system/bin Legacy2Probe"
Assert-Step 'Legacy II native state and both-screen rendering checks'
& $adb -s $Serial shell "CLASSPATH=/data/local/tmp/legacy2-test.dex:$installed app_process /system/bin HudBoundsProbe"
Assert-Step 'All four games HUD bounds and navigation checks'
