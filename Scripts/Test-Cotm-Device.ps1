param([string]$Serial = $env:ANDROID_SERIAL, [string]$FixtureRoot)
$ErrorActionPreference = 'Stop'
if (-not $Serial) { throw 'Set ANDROID_SERIAL or pass -Serial for device tests.' }
$projectRoot = Split-Path $PSScriptRoot -Parent
if (-not $FixtureRoot) { $FixtureRoot = Join-Path $projectRoot 'build/issues/research' }
$adb = Join-Path $projectRoot 'Tools/platform-tools/adb.exe'
$javaRoot = (Get-ChildItem -LiteralPath "$projectRoot/Tools/java" -Directory | Select-Object -First 1).FullName
$platform = Join-Path $projectRoot 'Tools/android-platform/android-35/android.jar'
$classes = Join-Path $projectRoot 'build/tests/cotm-device/classes'
$dex = Join-Path $projectRoot 'build/tests/cotm-device/dex'
New-Item -ItemType Directory -Path $classes,$dex -Force | Out-Null
function Assert-Step([string]$name) {
    if ($LASTEXITCODE -ne 0) { throw "$name failed ($LASTEXITCODE)" }
}
$sources = Get-ChildItem -LiteralPath "$PSScriptRoot/tests/device" -Filter '*.java' | ForEach-Object FullName
& "$javaRoot/bin/javac.exe" --release 8 -cp "$platform;$projectRoot/build/about/classes;$projectRoot/build/about/stubs" -d $classes @sources
Assert-Step 'Device probe compilation'
$classFiles = Get-ChildItem -LiteralPath $classes -Filter '*.class' | ForEach-Object FullName
& "$javaRoot/bin/java.exe" -cp "$projectRoot/Tools/android-build-tools/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib $platform --output $dex @classFiles
Assert-Step 'Device probe dex'
$rom = [IO.File]::ReadAllBytes((Join-Path $FixtureRoot 'cotm.gba'))
$header = Join-Path $projectRoot 'build/tests/cotm-device/header.bin'
[IO.File]::WriteAllBytes($header, $rom[0xa0..0xbd])
$types = Get-Content -LiteralPath "$PSScriptRoot/data/cotm-enemies.json" -Raw | ConvertFrom-Json
$typeFile = Join-Path $projectRoot 'build/tests/cotm-device/types.txt'
$types.types.PSObject.Properties | ForEach-Object { "$($_.Name) $($_.Value)" } | Set-Content -LiteralPath $typeFile -Encoding ascii
foreach ($entry in @(@("$dex/classes.dex",'/data/local/tmp/cotm-overlay.dex'),
        @((Join-Path $FixtureRoot 'paused.bin'),'/data/local/tmp/cotm-paused.bin'),
        @($header,'/data/local/tmp/cotm-header.bin'), @($typeFile,'/data/local/tmp/cotm-types.txt'))) {
    & $adb -s $Serial push $entry[0] $entry[1]
    Assert-Step 'Device fixture staging'
}
$installed = ((& $adb -s $Serial shell pm path com.chimeragaming.pixelnavigator) -replace '^package:','').Trim()
Assert-Step 'Installed app lookup'
if (-not $installed) { throw 'Install the matching local APK before running this check.' }
& $adb -s $Serial shell "CLASSPATH=/data/local/tmp/cotm-overlay.dex:$installed app_process /system/bin HudBoundsProbe"
Assert-Step 'All Castlevania HUD bounds checks'
& $adb -s $Serial shell "CLASSPATH=/data/local/tmp/cotm-overlay.dex:$installed app_process /system/bin CotmRenderProbe"
Assert-Step 'Installed app render checks'
& $adb -s $Serial shell "CLASSPATH=/data/local/tmp/cotm-overlay.dex:$installed app_process /system/bin CastlevaniaPanProbe"
Assert-Step 'All Castlevania camera gesture checks'
& $adb -s $Serial shell "CLASSPATH=/data/local/tmp/cotm-overlay.dex:$installed app_process /system/bin CotmTimingProbe /data/local/tmp/cotm-types.txt"
Assert-Step 'Read-only live transport timing'
