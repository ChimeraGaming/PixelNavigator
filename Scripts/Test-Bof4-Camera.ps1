param([string]$Serial=$env:ANDROID_SERIAL,[switch]$Helpers)
$ErrorActionPreference='Stop'
if ([string]::IsNullOrWhiteSpace($Serial)) { throw 'Set ANDROID_SERIAL or pass -Serial before running this device test.' }
$root=Split-Path $PSScriptRoot -Parent
$adb=Join-Path $root 'Tools/platform-tools/adb.exe'
$java=(Get-ChildItem "$root/Tools/java" -Directory | Select-Object -First 1).FullName
$platform=Join-Path $root 'Tools/android-platform/android-35/android.jar'
$classes=Join-Path $root 'build/tests/bof4-camera/classes'
$dex=Join-Path $root 'build/tests/bof4-camera/dex'
New-Item -ItemType Directory -Path $classes,$dex -Force | Out-Null
function Assert-Step([string]$step){if($LASTEXITCODE -ne 0){throw "$step failed ($LASTEXITCODE)"}}
& "$java/bin/javac.exe" -encoding UTF-8 --release 8 -cp "$platform;$root/build/about/classes;$root/build/about/stubs" -d $classes "$PSScriptRoot/tests/device/Bof4Probe.java" "$PSScriptRoot/tests/device/Bof4CameraProbe.java"
Assert-Step 'Camera probe compilation'
$files=@(Get-ChildItem $classes -Filter '*.class' | ForEach-Object FullName)
& "$java/bin/java.exe" -cp "$root/Tools/android-build-tools/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib $platform --output $dex @files
Assert-Step 'Camera probe DEX'
& $adb -s $Serial push "$dex/classes.dex" /data/local/tmp/bof4-camera.dex
Assert-Step 'Camera probe staging'
$registry=Get-Content "$root/Assets/app-assets/game_asset_packs.json" -Raw | ConvertFrom-Json
$version=($registry.packs | Where-Object gameId -eq 'breath_of_fire_iv').installVersion
$fixture="/data/local/tmp/bof4-camera/game_asset_packs/breath_of_fire_iv/$version"
& $adb -s $Serial shell mkdir -p "$fixture/maps/geometry" "$fixture/maps/actors"
foreach($area in 'D090','D107','M033','E015'){
    foreach($kind in 'geometry','actors'){
        & $adb -s $Serial push "$root/build/issues/bof4/rebuilt/maps/$kind/$area.bin" "$fixture/maps/$kind/"
        Assert-Step 'Native fixture staging'
    }
}
& $adb -s $Serial shell "echo -n $version > $fixture/.complete"
& $adb -s $Serial push "$root/build/issues/bof4/rebuilt/maps/catalog.json" /data/local/tmp/bof4-camera/catalog.json
foreach($name in 'field','sprite-live','e015','cutaway'){
    & $adb -s $Serial push "$root/build/issues/bof4/$name-ram.bin" "/data/local/tmp/bof4-camera/$name-ram.bin"
    Assert-Step 'Field snapshot staging'
}
foreach($name in 'orientation','orientation-r1'){
    & $adb -s $Serial push "$root/build/issues/bof4/$name/0-ram.bin" "/data/local/tmp/bof4-camera/$name-ram.bin"
    Assert-Step 'Camera snapshot staging'
}
$apk=((& $adb -s $Serial shell pm path com.chimeragaming.pixelnavigator) -replace '^package:','').Trim()
$classpath="/data/local/tmp/bof4-camera.dex:$apk"
if($Helpers){
    & $adb -s $Serial push "$root/build/about/dex/classes.dex" /data/local/tmp/bof4-helpers.dex
    Assert-Step 'Camera helper staging'
    $classpath="/data/local/tmp/bof4-camera.dex:/data/local/tmp/bof4-helpers.dex:$apk"
}
$output=& $adb -s $Serial shell "CLASSPATH=$classpath app_process /system/bin Bof4CameraProbe /data/local/tmp/bof4-camera"
$output | Write-Output
Assert-Step 'Camera replay'
if(-not ($output -match '^PASS:')){throw 'Camera probe did not pass'}
foreach($name in 'orientation','orientation-r1','field','sprite-live','e015','cutaway'){
    foreach($width in 1920,1240){
        & $adb -s $Serial pull "/data/local/tmp/bof4-camera/$name-$width.png" "$root/build/issues/bof4/camera-$name-$width.png"
        Assert-Step 'Camera preview retrieval'
    }
}
