param([string]$Serial=$env:ANDROID_SERIAL, [switch]$Live, [switch]$Movement, [switch]$Helpers, [switch]$Full, [switch]$Reported)
$ErrorActionPreference='Stop'
if ([string]::IsNullOrWhiteSpace($Serial)) { throw 'Set ANDROID_SERIAL or pass -Serial before running this device test.' }
$projectRoot=Split-Path $PSScriptRoot -Parent
$adb=Join-Path $projectRoot 'Tools/platform-tools/adb.exe'
$javaRoot=(Get-ChildItem "$projectRoot/Tools/java" -Directory | Select-Object -First 1).FullName
$platform=Join-Path $projectRoot 'Tools/android-platform/android-35/android.jar'
$classes=Join-Path $projectRoot 'build/tests/megaman/classes'
$dex=Join-Path $projectRoot 'build/tests/megaman/dex'
New-Item -ItemType Directory -Path $classes,$dex -Force | Out-Null
function Assert-Step([string]$step){if($LASTEXITCODE -ne 0){throw "$step failed ($LASTEXITCODE)"}}
& "$javaRoot/bin/javac.exe" -encoding UTF-8 --release 8 -cp "$platform;$projectRoot/build/about/classes;$projectRoot/build/about/stubs" -d $classes "$PSScriptRoot/tests/device/MegaManBn1Probe.java"
Assert-Step 'Probe compilation'
$files=@(Get-ChildItem $classes -Filter '*.class' | ForEach-Object FullName)
& "$javaRoot/bin/java.exe" -cp "$projectRoot/Tools/android-build-tools/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib $platform --output $dex @files
Assert-Step 'Probe DEX'
& $adb -s $Serial push "$dex/classes.dex" /data/local/tmp/megaman-probe.dex
Assert-Step 'Probe staging'
$apk=((& $adb -s $Serial shell pm path com.chimeragaming.pixelnavigator) -replace '^package:','').Trim()
Assert-Step 'Installed APK lookup'
$option=if($Live){'--live'}elseif($Movement){'--movement'}elseif($Full){'--full'}elseif($Reported){'--reported'}else{''}
if($Full){
    & $adb -s $Serial push "$projectRoot/build/issues/megaman-audit/inventory.json" /data/local/tmp/megaman-inventory.json
    Assert-Step 'Native inventory staging'
    & $adb -s $Serial push "$projectRoot/build/issues/megaman-audit/sprite-cases.json" /data/local/tmp/megaman-sprite-cases.json
    Assert-Step 'Full sprite audit staging'
    & $adb -s $Serial push "$projectRoot/build/issues/megaman-audit/story-states.json" /data/local/tmp/megaman-story-states.json
    Assert-Step 'Story-state audit staging'
}
$probeClasspath="/data/local/tmp/megaman-probe.dex:$apk"
if($Helpers){
    & $adb -s $Serial push "$projectRoot/build/about/dex/classes.dex" /data/local/tmp/megaman-helpers.dex
    Assert-Step 'Helper staging'
    $probeClasspath="/data/local/tmp/megaman-probe.dex:/data/local/tmp/megaman-helpers.dex:$apk"
}
$output=& $adb -s $Serial shell "CLASSPATH=$probeClasspath app_process /system/bin MegaManBn1Probe $option"
$output | Write-Output
Assert-Step 'Installed replay'
if(-not ($output -match '^PASS:')){throw 'Probe did not confirm successful completion'}
if(-not $Live -and -not $Movement -and -not $Full -and -not $Reported){
    foreach($width in 1240,1920){
        & $adb -s $Serial pull "/data/local/tmp/megaman-render-$width.png" "$projectRoot/build/issues/megaman-native/render-$width.png"
        Assert-Step 'Thor render retrieval'
        & $adb -s $Serial pull "/data/local/tmp/megaman-yai-$width.png" "$projectRoot/build/issues/megaman-missing/yai-$width.png"
        Assert-Step 'Yai PC render retrieval'
    }
}
if($Reported){
    foreach($width in 1240,1920){
        & $adb -s $Serial pull "/data/local/tmp/megaman-lan-render-$width.png" "$projectRoot/build/issues/megaman-lan/render-$width.png"
        Assert-Step 'Lan room render retrieval'
    }
}
