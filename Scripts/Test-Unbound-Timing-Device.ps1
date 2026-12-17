param([string]$Serial = $env:ANDROID_SERIAL, [switch]$Live)
$ErrorActionPreference = 'Stop'
if (-not $Serial) { throw 'Set ANDROID_SERIAL or pass -Serial for device tests.' }
$projectRoot = Split-Path $PSScriptRoot -Parent
$javaRoot = (Get-ChildItem -LiteralPath "$projectRoot/Tools/java" -Directory | Select-Object -First 1).FullName
$platform = Join-Path $projectRoot 'Tools/android-platform/android-35/android.jar'
$testRoot = Join-Path $projectRoot 'build/tests/unbound-timing'
$classes = Join-Path $testRoot 'classes'
$dex = Join-Path $testRoot 'dex'
$adb = Join-Path $projectRoot 'Tools/platform-tools/adb.exe'
New-Item -ItemType Directory -Path $classes,$dex -Force | Out-Null
function Assert-Step([string]$name) { if ($LASTEXITCODE -ne 0) { throw "$name failed ($LASTEXITCODE)" } }
& "$javaRoot/bin/javac.exe" -encoding UTF-8 --release 8 -cp $platform -d $classes "$PSScriptRoot/tests/device/RomVersionsProbe.java" "$PSScriptRoot/tests/device/UnboundObjectsProbe.java" "$PSScriptRoot/tests/device/UnboundTimingProbe.java"
Assert-Step 'Unbound timing probe compilation'
$classFiles = Get-ChildItem -LiteralPath $classes -Filter '*.class' | ForEach-Object FullName
& "$javaRoot/bin/java.exe" -cp "$projectRoot/Tools/android-build-tools/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib $platform --output $dex @classFiles
Assert-Step 'Unbound timing probe dex'
$python = 'python'
& $python -X utf8 -c "import zipfile; source=zipfile.ZipFile('Maps/GBA/pokemon/pokemon_unbound/v2.1.1.1/pokemon_unbound_maps_v2.1.1.1.zip'); target=zipfile.ZipFile('build/tests/unbound-timing/maps.apk','w',zipfile.ZIP_DEFLATED); [target.writestr('assets/games/pokemon_unbound/'+name,source.read(name)) for name in source.namelist() if name.endswith('.png')]; target.close()"
Assert-Step 'Original test map assets'
& $adb -s $Serial push "$dex/classes.dex" /data/local/tmp/unbound-timing-test.dex
Assert-Step 'Unbound timing probe staging'
& $adb -s $Serial push "$testRoot/maps.apk" /data/local/tmp/unbound-timing-maps.apk
Assert-Step 'Original map staging'
& $adb -s $Serial push "$projectRoot/Releases/PixelNavigator_0.4.1.apk" /data/local/tmp/unbound-timing-app.apk
Assert-Step 'Local APK staging'
$argument = 'live'
if (-not $Live) {
    & $adb -s $Serial push "$projectRoot/build/issues/unbound-lag" /data/local/tmp/
    Assert-Step 'Copied memory staging'
    & $adb -s $Serial push "$projectRoot/build/issues/unbound-fr.gba" /data/local/tmp/unbound-lag/rom.gba
    Assert-Step 'Native French ROM staging'
    $argument = '/data/local/tmp/unbound-lag'
}
& $adb -s $Serial shell "CLASSPATH=/data/local/tmp/unbound-timing-test.dex:/data/local/tmp/unbound-timing-app.apk app_process /system/bin UnboundTimingProbe /data/local/tmp/unbound-timing-app.apk /data/local/tmp/unbound-timing-maps.apk $argument"
Assert-Step 'Complete Unbound tracker timing and freshness'
$suffix = ''
if ($Live) { $suffix = 'live-' }
foreach ($width in 1240,1920) {
    & $adb -s $Serial pull "/data/local/tmp/unbound-timing-$suffix$width.png" "$testRoot/tracker-$suffix$width.png"
    Assert-Step "Unbound $width render retrieval"
}
