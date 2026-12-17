param([string]$Serial = $env:ANDROID_SERIAL, [switch]$Live, [switch]$Batch)
$ErrorActionPreference = 'Stop'
if (-not $Serial) { throw 'Set ANDROID_SERIAL or pass -Serial for device tests.' }
$projectRoot = Split-Path $PSScriptRoot -Parent
$javaRoot = (Get-ChildItem -LiteralPath "$projectRoot/Tools/java" -Directory | Select-Object -First 1).FullName
$platform = Join-Path $projectRoot 'Tools/android-platform/android-35/android.jar'
$testRoot = Join-Path $projectRoot 'build/tests/unbound-objects'
$classes = Join-Path $testRoot 'classes'
$dex = Join-Path $testRoot 'dex'
$adb = Join-Path $projectRoot 'Tools/platform-tools/adb.exe'
New-Item -ItemType Directory -Path $classes,$dex -Force | Out-Null
function Assert-Step([string]$name) { if ($LASTEXITCODE -ne 0) { throw "$name failed ($LASTEXITCODE)" } }
& "$javaRoot/bin/javac.exe" -encoding UTF-8 --release 8 -cp $platform -d $classes "$PSScriptRoot/tests/device/RomVersionsProbe.java" "$PSScriptRoot/tests/device/UnboundObjectsProbe.java" "$PSScriptRoot/tests/device/UnboundLiveObjectsProbe.java"
Assert-Step 'Unbound object probe compilation'
$classFiles = Get-ChildItem -LiteralPath $classes -Filter '*.class' | ForEach-Object FullName
& "$javaRoot/bin/java.exe" -cp "$projectRoot/Tools/android-build-tools/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib $platform --output $dex @classFiles
Assert-Step 'Unbound object probe dex'
Add-Type -AssemblyName System.IO.Compression.FileSystem
$maps = [IO.Compression.ZipFile]::OpenRead("$projectRoot/Maps/GBA/pokemon/pokemon_unbound/v2.1.1.1/pokemon_unbound_maps_v2.1.1.1.zip")
try { [IO.Compression.ZipFileExtensions]::ExtractToFile($maps.GetEntry('maps/layout_775014.png'), "$testRoot/field.png", $true) } finally { $maps.Dispose() }
& $adb -s $Serial push "$dex/classes.dex" /data/local/tmp/unbound-objects-test.dex
Assert-Step 'Unbound object probe staging'
& $adb -s $Serial push "$testRoot/field.png" /data/local/tmp/unbound-objects-field.png
Assert-Step 'Original map staging'
& $adb -s $Serial push "$projectRoot/Releases/PixelNavigator_0.4.1.apk" /data/local/tmp/unbound-objects-app.apk
Assert-Step 'Local APK staging'
if ($Live) {
    $probeCommand = 'CLASSPATH=/data/local/tmp/unbound-objects-test.dex:/data/local/tmp/unbound-objects-app.apk app_process /system/bin UnboundLiveObjectsProbe /data/local/tmp/unbound-objects-app.apk'
    if ($Batch) { $probeCommand += ' batch' }
    & $adb -s $Serial shell $probeCommand
    Assert-Step 'Read-only Unbound object timing'
} else {
    & $adb -s $Serial shell 'CLASSPATH=/data/local/tmp/unbound-objects-test.dex:/data/local/tmp/unbound-objects-app.apk app_process /system/bin UnboundObjectsProbe /data/local/tmp/unbound-objects-app.apk /data/local/tmp/unbound-objects-field.png'
    Assert-Step 'Unbound object replay and both-layout rendering'
    foreach ($width in 1240,1920) {
        & $adb -s $Serial pull "/data/local/tmp/unbound-npc-$width.png" "$testRoot/npc-$width.png"
        Assert-Step "Unbound $width render retrieval"
        & $adb -s $Serial pull "/data/local/tmp/unbound-badges-$width.png" "$testRoot/badges-$width.png"
        Assert-Step "Unbound $width badge render retrieval"
    }
}
