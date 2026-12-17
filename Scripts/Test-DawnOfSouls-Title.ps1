param([string]$Serial=$env:ANDROID_SERIAL)
$ErrorActionPreference='Stop'
if ([string]::IsNullOrWhiteSpace($Serial)) { throw 'Set ANDROID_SERIAL or pass -Serial before running this device test.' }
$taskRoot=Split-Path $PSScriptRoot -Parent
Set-Location -LiteralPath $taskRoot
$taskJava=(Get-ChildItem -LiteralPath 'Tools/java' -Directory | Select-Object -First 1).FullName
$taskPlatform='Tools/android-platform/android-35/android.jar'
Add-Type -AssemblyName System.IO.Compression.FileSystem
$taskAssetFile=[IO.File]::Open((Join-Path $taskRoot 'build/dawn-title-select/menu-assets.apk'),[IO.FileMode]::Create)
$taskAssetZip=[IO.Compression.ZipArchive]::new($taskAssetFile,[IO.Compression.ZipArchiveMode]::Create)
try {
    foreach($taskImage in Get-ChildItem -LiteralPath 'build/dawn-title-select/art' -File){
        [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($taskAssetZip,$taskImage.FullName,'assets/games/final_fantasy_i_ii_dawn_of_souls_mob22/menu/'+$taskImage.Name) | Out-Null
    }
    foreach($taskImage in Get-ChildItem -LiteralPath 'Assets/app-assets/dawn-of-souls-title-hd' -Filter '*.png'){
        [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($taskAssetZip,$taskImage.FullName,'assets/dawn-of-souls-title-hd/'+$taskImage.Name) | Out-Null
    }
} finally {$taskAssetZip.Dispose();$taskAssetFile.Dispose()}

$taskClassesRoot='build/dawn-title-select/device-classes'
$taskDexRoot='build/dawn-title-select/device-dex'
New-Item -ItemType Directory -Force -Path $taskClassesRoot,$taskDexRoot | Out-Null
& "$taskJava/bin/javac.exe" -encoding UTF-8 --release 8 -cp "$taskPlatform;build/about/classes;build/about/stubs;build/tests/dawnofsouls/device-classes" -d $taskClassesRoot 'Scripts/tests/device/DawnOfSoulsTitleProbe.java' 'Scripts/tests/device/DawnOfSoulsTitleLiveProbe.java' 'Scripts/tests/device/RetroArchReadCommand.java' 'Scripts/tests/device/RetroArchAuditCommand.java'
if($LASTEXITCODE -ne 0){throw 'Title device compilation failed'}
$taskClasses=@(Get-ChildItem -LiteralPath $taskClassesRoot,'build/tests/dawnofsouls/device-classes' -Filter '*.class' -Recurse | ForEach-Object FullName)
& "$taskJava/bin/java.exe" -cp 'Tools/android-build-tools/android-15/lib/d8.jar' com.android.tools.r8.D8 --min-api 26 --lib $taskPlatform --output $taskDexRoot @taskClasses
if($LASTEXITCODE -ne 0){throw 'Title dex failed'}
& 'Tools/platform-tools/adb.exe' -s $Serial push "$taskDexRoot/classes.dex" /data/local/tmp/dawn-title-probe.dex
& 'Tools/platform-tools/adb.exe' -s $Serial push build/dawn-title-select/menu-assets.apk /data/local/tmp/dawn-atlas-assets.apk
& 'Tools/platform-tools/adb.exe' -s $Serial push build/about/about-code.apk /data/local/tmp/dawn-helper.apk
$taskInstalled=((& 'Tools/platform-tools/adb.exe' -s $Serial shell pm path com.chimeragaming.pixelnavigator) -replace '^package:','').Trim()
& 'Tools/platform-tools/adb.exe' -s $Serial shell "CLASSPATH=/data/local/tmp/dawn-title-probe.dex:/data/local/tmp/dawn-helper.apk:$taskInstalled app_process / com.chimeragaming.pixelnavigator.games.dawnofsouls.DawnOfSoulsTitleProbe"
if($LASTEXITCODE -ne 0){throw 'Title layout probes failed'}
foreach($taskWidth in 1240,1920){foreach($taskSelection in 0,1,2){
    & 'Tools/platform-tools/adb.exe' -s $Serial pull "/data/local/tmp/dawn-title-$taskWidth-$taskSelection.png" "build/dawn-title-select/current/preview-$taskWidth-$taskSelection.png"
    if($LASTEXITCODE -ne 0){throw 'Title rendering retrieval failed'}
}}
