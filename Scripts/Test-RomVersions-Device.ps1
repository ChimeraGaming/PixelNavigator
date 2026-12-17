param([string]$Serial = $env:ANDROID_SERIAL)
$ErrorActionPreference = 'Stop'
if (-not $Serial) { throw 'Set ANDROID_SERIAL or pass -Serial for device tests.' }
$projectRoot = Split-Path $PSScriptRoot -Parent
$javaRoot = (Get-ChildItem -LiteralPath "$projectRoot/Tools/java" -Directory | Select-Object -First 1).FullName
$platform = Join-Path $projectRoot 'Tools/android-platform/android-35/android.jar'
$testRoot = Join-Path $projectRoot 'build/tests/rom-versions'
$classes = Join-Path $testRoot 'classes'
$dex = Join-Path $testRoot 'dex'
$adb = Join-Path $projectRoot 'Tools/platform-tools/adb.exe'
New-Item -ItemType Directory -Path $classes,$dex -Force | Out-Null
function Assert-Step([string]$name) { if ($LASTEXITCODE -ne 0) { throw "$name failed ($LASTEXITCODE)" } }
& "$javaRoot/bin/javac.exe" -encoding UTF-8 --release 8 -cp $platform -d $classes "$PSScriptRoot/tests/device/RomVersionsProbe.java"
Assert-Step 'ROM version probe compilation'
$classFiles = Get-ChildItem -LiteralPath $classes -Filter '*.class' | ForEach-Object FullName
& "$javaRoot/bin/java.exe" -cp "$projectRoot/Tools/android-build-tools/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib $platform --output $dex @classFiles
Assert-Step 'ROM version probe dex'
& $adb -s $Serial push "$dex/classes.dex" /data/local/tmp/rom-versions-test.dex
Assert-Step 'ROM version probe staging'
& $adb -s $Serial push "$projectRoot/Releases/PixelNavigator_0.4.1.apk" /data/local/tmp/rom-versions-app.apk
Assert-Step 'Local APK probe staging'
& $adb -s $Serial shell 'CLASSPATH=/data/local/tmp/rom-versions-test.dex:/data/local/tmp/rom-versions-app.apk app_process /system/bin RomVersionsProbe /data/local/tmp/rom-versions-app.apk'
Assert-Step 'ROM version behavior and both-screen UI checks'
foreach ($width in 1240,1920) {
    foreach ($dialog in 'download','launch') {
        & $adb -s $Serial pull "/data/local/tmp/rom-versions-$dialog-$width.png" "$testRoot/rom-versions-$dialog-$width.png"
        Assert-Step 'Dialog render capture'
    }
}
