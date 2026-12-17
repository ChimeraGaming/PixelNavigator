param([string]$Serial=$env:ANDROID_SERIAL,[switch]$InstalledOnly,[switch]$Live)
$ErrorActionPreference='Stop'
if ([string]::IsNullOrWhiteSpace($Serial)) { throw 'Set ANDROID_SERIAL or pass -Serial before running this device test.' }
$projectRoot=Split-Path $PSScriptRoot -Parent
$adb=Join-Path $projectRoot 'Tools/platform-tools/adb.exe'
$taskJava=(Get-ChildItem -LiteralPath "$projectRoot/Tools/java" -Directory | Select-Object -First 1).FullName
$platform=Join-Path $projectRoot 'Tools/android-platform/android-35/android.jar'
$classes=Join-Path $projectRoot 'build/tests/zero-device/classes'
$dex=Join-Path $projectRoot 'build/tests/zero-device/dex'
New-Item -ItemType Directory -Path $classes,$dex -Force | Out-Null
function Assert-Step([string]$name){if($LASTEXITCODE -ne 0){throw "$name failed ($LASTEXITCODE)"}}
$sources=Get-ChildItem -LiteralPath "$PSScriptRoot/tests/device" -Filter '*.java' | ForEach-Object FullName
& "$taskJava/bin/javac.exe" --release 8 -cp "$platform;$projectRoot/build/about/classes;$projectRoot/build/about/stubs" -d $classes @sources
Assert-Step 'Zero Mission probe compilation'
$classFiles=Get-ChildItem -LiteralPath $classes -Filter '*.class' | ForEach-Object FullName
& "$taskJava/bin/java.exe" -cp "$projectRoot/Tools/android-build-tools/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib $platform --output $dex @classFiles
Assert-Step 'Zero Mission probe DEX'
& $adb -s $Serial push "$dex/classes.dex" /data/local/tmp/zero-test.dex
Assert-Step 'Probe staging'
$installed=((& $adb -s $Serial shell pm path com.chimeragaming.pixelnavigator) -replace '^package:','').Trim()
Assert-Step 'Installed app lookup'
$helperClasspath=''
if(-not $InstalledOnly){
    & $adb -s $Serial push "$projectRoot/build/about/dex/classes.dex" /data/local/tmp/zero-helpers.dex
    Assert-Step 'Helper staging'
    $helperClasspath=':/data/local/tmp/zero-helpers.dex'
}
if(-not $Live){
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $package=[IO.Compression.ZipFile]::OpenRead("$projectRoot/Maps/GBA/metroid/metroid_zero_mission/usa-rev0/metroid_zero_mission_maps_usa_rev0_part01.zip")
    $out=[IO.File]::Open("$projectRoot/build/tests/zero-device/assets.zip",[IO.FileMode]::Create)
    $archive=[IO.Compression.ZipArchive]::new($out,[IO.Compression.ZipArchiveMode]::Create)
    try{foreach($entry in $package.Entries){
        $src=$entry.Open();$dst=$archive.CreateEntry('assets/games/metroid_zero_mission/'+$entry.FullName).Open()
        try{$src.CopyTo($dst)}finally{$src.Dispose();$dst.Dispose()}
    }}finally{$archive.Dispose();$out.Dispose();$package.Dispose()}
    & $adb -s $Serial push "$projectRoot/build/tests/zero-device/assets.zip" /data/local/tmp/zero-assets.zip
    Assert-Step 'Original artwork staging'
    foreach($capture in 'capture','enemy','dead','liquid'){
        & $adb -s $Serial shell mkdir -p "/data/local/tmp/zero-fixtures/$capture"
        Assert-Step 'Fixture directory'
        & $adb -s $Serial push "$projectRoot/build/issues/metroid-zero/$capture/." "/data/local/tmp/zero-fixtures/$capture/"
        Assert-Step 'Captured state staging'
    }
}
$probeArgs=if($Live){'live'}else{''}
& $adb -s $Serial shell "CLASSPATH=/data/local/tmp/zero-test.dex${helperClasspath}:$installed app_process /system/bin ZeroMissionProbe $probeArgs"
Assert-Step 'Zero Mission device checks'
