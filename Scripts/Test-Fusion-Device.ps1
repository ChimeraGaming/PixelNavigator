param([string]$Serial=$env:ANDROID_SERIAL, [switch]$LiveRoom, [switch]$InstalledOnly)
$ErrorActionPreference='Stop'
if ([string]::IsNullOrWhiteSpace($Serial)) { throw 'Set ANDROID_SERIAL or pass -Serial before running this device test.' }
$projectRoot=Split-Path $PSScriptRoot -Parent
$adb=Join-Path $projectRoot 'Tools/platform-tools/adb.exe'
$javaRoot=(Get-ChildItem -LiteralPath "$projectRoot/Tools/java" -Directory | Select-Object -First 1).FullName
$platform=Join-Path $projectRoot 'Tools/android-platform/android-35/android.jar'
$classes=Join-Path $projectRoot 'build/tests/fusion-device/classes'
$dex=Join-Path $projectRoot 'build/tests/fusion-device/dex'
New-Item -ItemType Directory -Path $classes,$dex -Force | Out-Null
function Assert-Step([string]$name){if($LASTEXITCODE -ne 0){throw "$name failed ($LASTEXITCODE)"}}
$sources=Get-ChildItem -LiteralPath "$PSScriptRoot/tests/device" -Filter '*.java' | ForEach-Object FullName
& "$javaRoot/bin/javac.exe" --release 8 -cp "$platform;$projectRoot/build/about/classes;$projectRoot/build/about/stubs" -d $classes @sources
Assert-Step 'Device probe compilation'
$classFiles=Get-ChildItem -LiteralPath $classes -Filter '*.class' | ForEach-Object FullName
& "$javaRoot/bin/java.exe" -cp "$projectRoot/Tools/android-build-tools/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib $platform --output $dex @classFiles
Assert-Step 'Device probe dex'
& $adb -s $Serial push "$dex/classes.dex" /data/local/tmp/fusion-test.dex
Assert-Step 'Probe staging'
& $adb -s $Serial push "$projectRoot/build/about/dex/classes.dex" /data/local/tmp/fusion-helpers.dex
Assert-Step 'Helper staging'
$rom=[IO.File]::ReadAllBytes("$projectRoot/build/issues/metroid/fusion.gba")
[IO.File]::WriteAllBytes("$projectRoot/build/tests/fusion-device/header.bin",$rom[0xa0..0xbd])
& $adb -s $Serial push "$projectRoot/build/tests/fusion-device/header.bin" /data/local/tmp/fusion-header.bin
Assert-Step 'Original ROM header staging'
& $adb -s $Serial push "$projectRoot/Assets/app-assets/games/metroid_fusion/sprites/catalog.json" /data/local/tmp/fusion-catalog.json
Assert-Step 'Native catalog staging'
foreach($capture in 'current','enemy'){foreach($name in 'ram','iram','vram','pal'){
    & $adb -s $Serial push "$projectRoot/build/issues/metroid/$capture-$name.bin" "/data/local/tmp/fusion-$capture-$name.bin"
    Assert-Step 'Captured state staging'
}}
if(Test-Path -LiteralPath "$projectRoot/build/issues/metroid/shot-iram.bin") {
    foreach($name in 'ram','iram','vram','pal') {
        & $adb -s $Serial push "$projectRoot/build/issues/metroid/shot-$name.bin" "/data/local/tmp/fusion-shot-$name.bin"
        Assert-Step 'Captured projectile staging'
    }
}
Add-Type -AssemblyName System.IO.Compression.FileSystem
$package=[IO.Compression.ZipFile]::OpenRead("$projectRoot/Maps/GBA/metroid/metroid_fusion/usa/metroid_fusion_maps_usa_part01.zip")
try{[IO.Compression.ZipFileExtensions]::ExtractToFile($package.GetEntry('rooms/0_71.png'),"$projectRoot/build/tests/fusion-device/map.png",$true)}finally{$package.Dispose()}
& $adb -s $Serial push "$projectRoot/build/tests/fusion-device/map.png" /data/local/tmp/fusion-map.png
Assert-Step 'Original room staging'
$installed=((& $adb -s $Serial shell pm path com.chimeragaming.pixelnavigator) -replace '^package:','').Trim()
Assert-Step 'Installed app lookup'
$probeArgs=if($LiveRoom){'live-room'}else{''}
$helperClasspath=if($InstalledOnly){''}else{':/data/local/tmp/fusion-helpers.dex'}
& $adb -s $Serial shell "CLASSPATH=/data/local/tmp/fusion-test.dex${helperClasspath}:$installed app_process /system/bin FusionProbe $probeArgs"
Assert-Step 'Fusion captured-state and both-screen checks'
& $adb -s $Serial shell "CLASSPATH=/data/local/tmp/fusion-test.dex:$installed app_process /system/bin HudBoundsProbe"
Assert-Step 'Six native games HUD bounds and navigation checks'
