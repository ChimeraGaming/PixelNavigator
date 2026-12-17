param([string]$Serial = $env:ANDROID_SERIAL)
$ErrorActionPreference = 'Stop'
if (-not $Serial) { throw 'Set ANDROID_SERIAL or pass -Serial for device tests.' }
$projectRoot = Split-Path $PSScriptRoot -Parent
$adb = Join-Path $projectRoot 'Tools/platform-tools/adb.exe'
$javaRoot = (Get-ChildItem -LiteralPath "$projectRoot/Tools/java" -Directory | Select-Object -First 1).FullName
$platform = Join-Path $projectRoot 'Tools/android-platform/android-35/android.jar'
$classes = Join-Path $projectRoot 'build/tests/classic-metroid/classes'
$dex = Join-Path $projectRoot 'build/tests/classic-metroid/dex'
New-Item -ItemType Directory -Path $classes,$dex -Force | Out-Null
function Assert-Step([string]$name) { if ($LASTEXITCODE -ne 0) { throw "$name failed ($LASTEXITCODE)" } }
& "$javaRoot/bin/javac.exe" --release 8 -cp "$platform;$projectRoot/build/about/classes;$projectRoot/build/about/stubs" -d $classes "$PSScriptRoot/tests/device/ClassicMetroidProbe.java"
Assert-Step 'Classic probe compilation'
$classFiles = @(Get-ChildItem -LiteralPath $classes -Filter '*.class' | ForEach-Object FullName)
& "$javaRoot/bin/java.exe" -cp "$projectRoot/Tools/android-build-tools/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib $platform --output $dex @classFiles
Assert-Step 'Classic probe dex'
& $adb -s $Serial push "$dex/classes.dex" /data/local/tmp/classic-probe.dex
Assert-Step 'Classic probe staging'
& $adb -s $Serial push "$projectRoot/build/tests/classic-metroid/capture/." /data/local/tmp/classic-metroid/
Assert-Step 'Read-only capture staging'
& $adb -s $Serial push "$projectRoot/build/issues/metroid-classic/boundary/." /data/local/tmp/classic-boundary/
Assert-Step 'Boundary capture staging'
$installed = ((& $adb -s $Serial shell pm path com.chimeragaming.pixelnavigator) -replace '^package:','').Trim()
Assert-Step 'Installed app lookup'
& $adb -s $Serial shell "CLASSPATH=/data/local/tmp/classic-probe.dex:$installed app_process /system/bin ClassicMetroidProbe"
Assert-Step 'Native animation, offscreen state and both-screen rendering checks'
foreach ($width in 1240,1920) {
    & $adb -s $Serial pull "/data/local/tmp/classic-metroid-$width.png" "$projectRoot/build/issues/metroid-classic/hud-$width.png"
    Assert-Step 'HUD render retrieval'
    & $adb -s $Serial pull "/data/local/tmp/classic-boundary-$width.png" "$projectRoot/build/issues/metroid-classic/boundary-$width.png"
    Assert-Step 'Boundary render retrieval'
}
