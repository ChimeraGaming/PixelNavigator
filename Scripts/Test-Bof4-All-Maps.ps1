param([string]$Serial=$env:ANDROID_SERIAL,[switch]$Helpers,[switch]$Export)
$ErrorActionPreference='Stop'
if ([string]::IsNullOrWhiteSpace($Serial)) { throw 'Set ANDROID_SERIAL or pass -Serial before running this device test.' }
$root=Split-Path $PSScriptRoot -Parent
$adb=Join-Path $root 'Tools/platform-tools/adb.exe'
$java=(Get-ChildItem "$root/Tools/java" -Directory | Select-Object -First 1).FullName
$platform=Join-Path $root 'Tools/android-platform/android-35/android.jar'
$classes=Join-Path $root 'build/tests/bof4-all-maps/classes'
$dex=Join-Path $root 'build/tests/bof4-all-maps/dex'
New-Item -ItemType Directory -Path $classes,$dex -Force | Out-Null
function Assert-Step([string]$step){if($LASTEXITCODE -ne 0){throw "$step failed ($LASTEXITCODE)"}}
& "$java/bin/javac.exe" -encoding UTF-8 --release 8 -cp "$platform;$root/build/about/classes;$root/build/about/stubs" -d $classes "$PSScriptRoot/tests/device/Bof4Probe.java" "$PSScriptRoot/tests/device/Bof4CameraProbe.java" "$PSScriptRoot/tests/device/Bof4AllMapsProbe.java"
Assert-Step 'All-map probe compilation'
$files=@(Get-ChildItem $classes -Filter '*.class' | ForEach-Object FullName)
& "$java/bin/java.exe" -cp "$root/Tools/android-build-tools/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib $platform --output $dex @files
Assert-Step 'All-map probe DEX'
& $adb -s $Serial push "$dex/classes.dex" /data/local/tmp/bof4-all-maps.dex
Assert-Step 'All-map probe staging'
$registry=Get-Content "$root/Assets/app-assets/game_asset_packs.json" -Raw | ConvertFrom-Json
$version=($registry.packs | Where-Object gameId -eq 'breath_of_fire_iv').installVersion
$fixture="/data/local/tmp/bof4-all-maps/game_asset_packs/breath_of_fire_iv/$version"
& $adb -s $Serial shell mkdir -p "$fixture/maps/geometry"
& $adb -s $Serial push "$root/build/issues/bof4/rebuilt/maps/geometry/." "$fixture/maps/geometry/"
Assert-Step 'All geometry banks staging'
& $adb -s $Serial shell "echo -n $version > $fixture/.complete"
& $adb -s $Serial push "$root/build/issues/bof4/rebuilt/maps/catalog.json" /data/local/tmp/bof4-all-maps/catalog.json
& $adb -s $Serial push "$root/build/issues/bof4/rebuilt/maps/catalog.json" "$fixture/maps/catalog.json"
& $adb -s $Serial push "$root/build/issues/bof4/all-map-audit/expectations.json" /data/local/tmp/bof4-all-maps/expectations.json
Assert-Step 'Independent native expectations staging'
$apk=((& $adb -s $Serial shell pm path com.chimeragaming.pixelnavigator) -replace '^package:','').Trim()
$classpath="/data/local/tmp/bof4-all-maps.dex:$apk"
if($Helpers){
 & $adb -s $Serial push "$root/build/about/dex/classes.dex" /data/local/tmp/bof4-helpers.dex
 Assert-Step 'Candidate helper staging'
 $classpath="/data/local/tmp/bof4-all-maps.dex:/data/local/tmp/bof4-helpers.dex:$apk"
}
$option=if($Export){"--export"}else{""}
& $adb -s $Serial shell "CLASSPATH=$classpath app_process /system/bin Bof4AllMapsProbe /data/local/tmp/bof4-all-maps $option" | Tee-Object "$root/build/issues/bof4/all-map-audit/device.log"
$probeExit=$LASTEXITCODE
& $adb -s $Serial pull /data/local/tmp/bof4-all-maps/report.json "$root/build/issues/bof4/all-map-audit/report.json"
Assert-Step 'Audit report retrieval'
& $adb -s $Serial pull /data/local/tmp/bof4-all-maps/previews "$root/build/issues/bof4/all-map-audit/"
Assert-Step 'All-map preview retrieval'
if($Export){
 & $adb -s $Serial pull /data/local/tmp/bof4-all-maps/maps "$root/build/issues/bof4/all-map-audit/"
 Assert-Step 'All regenerated PNGs retrieval'
 & $adb -s $Serial pull /data/local/tmp/bof4-all-maps/rendered-catalog.json "$root/build/issues/bof4/all-map-audit/rendered-catalog.json"
 Assert-Step 'Rendered metadata retrieval'
}
if($probeExit -ne 0){throw "All-map replay failed ($probeExit)"}
