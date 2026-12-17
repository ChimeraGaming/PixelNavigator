param([string]$Serial=$env:ANDROID_SERIAL,[switch]$Helpers)
$ErrorActionPreference='Stop'
if ([string]::IsNullOrWhiteSpace($Serial)) { throw 'Set ANDROID_SERIAL or pass -Serial before running this device test.' }
$root=Split-Path $PSScriptRoot -Parent
$adb=Join-Path $root 'Tools/platform-tools/adb.exe'
$java=(Get-ChildItem "$root/Tools/java" -Directory | Select-Object -First 1).FullName
$platform=Join-Path $root 'Tools/android-platform/android-35/android.jar'
$classes=Join-Path $root 'build/tests/bof4-arenas/classes'
$dex=Join-Path $root 'build/tests/bof4-arenas/dex'
New-Item -ItemType Directory -Path $classes,$dex -Force | Out-Null
function Assert-Step([string]$step){if($LASTEXITCODE -ne 0){throw "$step failed ($LASTEXITCODE)"}}
& "$java/bin/javac.exe" -encoding UTF-8 --release 8 -cp "$platform;$root/build/about/classes;$root/build/about/stubs" -d $classes "$PSScriptRoot/tests/device/Bof4ArenaProbe.java"
Assert-Step 'Arena probe compilation'
$files=@(Get-ChildItem $classes -Filter '*.class' | ForEach-Object FullName)
& "$java/bin/java.exe" -cp "$root/Tools/android-build-tools/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib $platform --output $dex @files
Assert-Step 'Arena probe DEX'
& $adb -s $Serial push "$dex/classes.dex" /data/local/tmp/bof4-arenas.dex
Assert-Step 'Arena probe staging'
& $adb -s $Serial shell mkdir -p /data/local/tmp/bof4-arenas
$apk=((& $adb -s $Serial shell pm path com.chimeragaming.pixelnavigator) -replace '^package:','').Trim()
$classpath="/data/local/tmp/bof4-arenas.dex:$apk"
if($Helpers){
 & $adb -s $Serial push "$root/build/about/dex/classes.dex" /data/local/tmp/bof4-helpers.dex
 Assert-Step 'Arena helper staging'
 $classpath="/data/local/tmp/bof4-arenas.dex:/data/local/tmp/bof4-helpers.dex:$apk"
}
& $adb -s $Serial shell "CLASSPATH=$classpath app_process /system/bin Bof4ArenaProbe /data/local/tmp/bof4-arenas"
$probeExit=$LASTEXITCODE
& $adb -s $Serial pull /data/local/tmp/bof4-arenas/arena-report.json "$root/build/issues/bof4/arena-crop-report.json"
foreach($width in 1920,1240,1675,1232){& $adb -s $Serial pull "/data/local/tmp/bof4-arenas/arena-cave-$width.png" "$root/build/issues/bof4/arena-cave-$width.png"}
if($probeExit -ne 0){throw "Arena coverage failed ($probeExit)"}
