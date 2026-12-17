param([string]$Serial=$env:ANDROID_SERIAL,[switch]$Render,[switch]$Helpers,[switch]$Live,[switch]$Actors,[switch]$E015)
$ErrorActionPreference='Stop'
if ([string]::IsNullOrWhiteSpace($Serial)) { throw 'Set ANDROID_SERIAL or pass -Serial before running this device test.' }
$root=Split-Path $PSScriptRoot -Parent
$adb=Join-Path $root 'Tools/platform-tools/adb.exe'
$java=(Get-ChildItem "$root/Tools/java" -Directory | Select-Object -First 1).FullName
$platform=Join-Path $root 'Tools/android-platform/android-35/android.jar'
$classes=Join-Path $root 'build/tests/bof4-probe/classes'
$dex=Join-Path $root 'build/tests/bof4-probe/dex'
New-Item -ItemType Directory -Path $classes,$dex -Force | Out-Null
function Assert-Step([string]$step){if($LASTEXITCODE -ne 0){throw "$step failed ($LASTEXITCODE)"}}
& "$java/bin/javac.exe" -encoding UTF-8 --release 8 -cp "$platform;$root/build/about/classes;$root/build/about/stubs" -d $classes "$PSScriptRoot/tests/device/Bof4Probe.java" "$PSScriptRoot/tests/device/Bof4ActorsProbe.java"
Assert-Step 'Probe compilation'
$files=@(Get-ChildItem $classes -Filter '*.class' | ForEach-Object FullName)
& "$java/bin/java.exe" -cp "$root/Tools/android-build-tools/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib $platform --output $dex @files
Assert-Step 'Probe DEX'
& $adb -s $Serial push "$dex/classes.dex" /data/local/tmp/bof4-probe.dex
Assert-Step 'Probe staging'
& $adb -s $Serial shell mkdir -p /data/local/tmp/bof4-check
foreach($scene in 'battle','world','field','current-battle'){
    & $adb -s $Serial push "$root/build/issues/bof4/$scene-ram.bin" "/data/local/tmp/bof4-check/$scene-ram.bin"
    Assert-Step "$scene capture staging"
}
& $adb -s $Serial push "$root/build/issues/bof4/flee-battle/0-ram.bin" /data/local/tmp/bof4-check/flee-battle-ram.bin
Assert-Step 'Active encounter capture staging'
foreach($frame in 0,1,2){
    & $adb -s $Serial push "$root/build/issues/bof4/flee/$frame-ram.bin" "/data/local/tmp/bof4-check/flee-$frame-ram.bin"
    Assert-Step 'Real escape capture staging'
}
$apk=((& $adb -s $Serial shell pm path com.chimeragaming.pixelnavigator) -replace '^package:','').Trim()
Assert-Step 'Installed APK lookup'
$option=if($Live){'--live'}elseif($Render){'--render'}else{''}
$classpath="/data/local/tmp/bof4-probe.dex:$apk"
if($Actors){
    $registry=Get-Content "$root/Assets/app-assets/game_asset_packs.json" -Raw | ConvertFrom-Json
    $version=($registry.packs | Where-Object gameId -eq 'breath_of_fire_iv').installVersion
    if($version -notmatch '^usa-r\d+$'){throw 'Invalid actor fixture version'}
    $fixture="/data/local/tmp/bof4-check/game_asset_packs/breath_of_fire_iv/$version"
    & $adb -s $Serial shell mkdir -p "$fixture/maps/actors"
    & $adb -s $Serial push "$root/build/issues/bof4/rebuilt/maps/actors/M033.bin" "$fixture/maps/actors/"
    Assert-Step 'Native actor bank staging'
    & $adb -s $Serial push "$root/build/issues/bof4/sprite-live-ram.bin" /data/local/tmp/bof4-check/
    Assert-Step 'Native actor capture staging'
    & $adb -s $Serial shell "echo -n $version > $fixture/.complete"
    if($E015){
        & $adb -s $Serial push "$root/build/issues/bof4/rebuilt/maps/actors/E015.bin" "$fixture/maps/actors/"
        Assert-Step 'E015 actor bank staging'
        & $adb -s $Serial push "$root/build/issues/bof4/e015-ram.bin" /data/local/tmp/bof4-check/
        Assert-Step 'E015 capture staging'
        $option='E015'
    }
}
if($Helpers){
    & $adb -s $Serial push "$root/build/about/dex/classes.dex" /data/local/tmp/bof4-helpers.dex
    Assert-Step 'Helper staging'
    $classpath="/data/local/tmp/bof4-probe.dex:/data/local/tmp/bof4-helpers.dex:$apk"
}
$probe=if($Actors){'Bof4ActorsProbe'}else{'Bof4Probe'}
$output=& $adb -s $Serial shell "CLASSPATH=$classpath app_process /system/bin $probe /data/local/tmp/bof4-check $option"
$output | Write-Output
Assert-Step 'Installed replay'
if(-not ($output -match '^PASS:')){throw 'Probe did not confirm successful completion'}
if($Actors){
    & $adb -s $Serial pull /data/local/tmp/bof4-check/actors.png "$root/build/issues/bof4/actors-device.png"
    Assert-Step 'Actor sprite preview retrieval'
}
if($Render){foreach($scene in 'battle','world'){foreach($width in 1920,1240){
    & $adb -s $Serial pull "/data/local/tmp/bof4-check/$scene-$width.png" "$root/build/issues/bof4/$scene-$width.png"
    Assert-Step 'Thor render retrieval'
}}}
