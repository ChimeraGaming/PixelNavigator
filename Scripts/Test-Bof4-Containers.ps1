param([string]$Serial=$env:ANDROID_SERIAL,[switch]$Helpers)
$ErrorActionPreference='Stop'
if ([string]::IsNullOrWhiteSpace($Serial)) { throw 'Set ANDROID_SERIAL or pass -Serial before running this device test.' }
$root=Split-Path $PSScriptRoot -Parent
$adb=Join-Path $root 'Tools/platform-tools/adb.exe'
$java=(Get-ChildItem "$root/Tools/java" -Directory | Select-Object -First 1).FullName
$platform=Join-Path $root 'Tools/android-platform/android-35/android.jar'
$classes=Join-Path $root 'build/tests/bof4-containers/classes'
$dex=Join-Path $root 'build/tests/bof4-containers/dex'
New-Item -ItemType Directory -Path $classes,$dex -Force | Out-Null
function Assert-Step([string]$step){if($LASTEXITCODE -ne 0){throw "$step failed ($LASTEXITCODE)"}}
& "$java/bin/javac.exe" -encoding UTF-8 --release 8 -cp "$platform;$root/build/about/classes;$root/build/about/stubs" -d $classes "$PSScriptRoot/tests/device/Bof4Probe.java" "$PSScriptRoot/tests/device/Bof4CameraProbe.java" "$PSScriptRoot/tests/device/Bof4ContainersProbe.java"
Assert-Step 'Container probe compilation'
$files=@(Get-ChildItem $classes -Filter '*.class' | ForEach-Object FullName)
& "$java/bin/java.exe" -cp "$root/Tools/android-build-tools/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib $platform --output $dex @files
Assert-Step 'Container probe DEX'
& $adb -s $Serial push "$dex/classes.dex" /data/local/tmp/bof4-containers.dex
if($Helpers){& $adb -s $Serial push "$root/build/about/dex/classes.dex" /data/local/tmp/bof4-helpers.dex; Assert-Step 'Container helper staging'}
$registry=Get-Content "$root/Assets/app-assets/game_asset_packs.json" -Raw | ConvertFrom-Json
$version=($registry.packs | Where-Object gameId -eq 'breath_of_fire_iv').installVersion
$fixture="/data/local/tmp/bof4-containers/game_asset_packs/breath_of_fire_iv/$version"
& $adb -s $Serial shell mkdir -p "$fixture/maps/geometry" "$fixture/maps/actors"
foreach($kind in 'geometry','actors'){& $adb -s $Serial push "$root/build/issues/bof4/rebuilt/maps/$kind/D169.bin" "$fixture/maps/$kind/"; Assert-Step 'Room fixture staging'}
foreach($name in 'containers.bin','container_models.json'){& $adb -s $Serial push "$root/build/issues/bof4/rebuilt/maps/$name" "$fixture/maps/"; Assert-Step 'Container bank staging'}
& $adb -s $Serial shell "echo -n $version > $fixture/.complete"
& $adb -s $Serial push "$root/build/issues/bof4/rebuilt/maps/catalog.json" /data/local/tmp/bof4-containers/catalog.json
& $adb -s $Serial push "$root/build/issues/bof4/items-d160/d169-open-ram.bin" /data/local/tmp/bof4-containers/d169-open-ram.bin
$apk=((& $adb -s $Serial shell pm path com.chimeragaming.pixelnavigator) -replace '^package:','').Trim()
$classpath="/data/local/tmp/bof4-containers.dex:$apk"
if($Helpers){$classpath="/data/local/tmp/bof4-containers.dex:/data/local/tmp/bof4-helpers.dex:$apk"}
$output=& $adb -s $Serial shell "CLASSPATH=$classpath app_process /system/bin Bof4ContainersProbe /data/local/tmp/bof4-containers"
$output | Write-Output
Assert-Step 'Container replay'
if(-not ($output -match '^PASS:')){throw 'Container probe did not pass'}
foreach($width in 1920,1240){& $adb -s $Serial pull "/data/local/tmp/bof4-containers/containers-$width.png" "$root/build/issues/bof4/items-d160/containers-$width.png"; Assert-Step 'Container preview retrieval'}
