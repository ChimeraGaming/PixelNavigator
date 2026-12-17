param([string]$Serial = $env:ANDROID_SERIAL, [switch]$Live)
$ErrorActionPreference = 'Stop'
if (-not $Serial) { throw 'Set ANDROID_SERIAL or pass -Serial for device tests.' }
$projectRoot = Split-Path $PSScriptRoot -Parent
$javaRoot = (Get-ChildItem -LiteralPath "$projectRoot/Tools/java" -Directory | Select-Object -First 1).FullName
$platform = Join-Path $projectRoot 'Tools/android-platform/android-35/android.jar'
$testRoot = Join-Path $projectRoot 'build/tests/unbound-language'
$classes = Join-Path $testRoot 'classes'
$dex = Join-Path $testRoot 'dex'
$adb = Join-Path $projectRoot 'Tools/platform-tools/adb.exe'
New-Item -ItemType Directory -Path $classes,$dex -Force | Out-Null
function Assert-Step([string]$name) { if ($LASTEXITCODE -ne 0) { throw "$name failed ($LASTEXITCODE)" } }
& "$javaRoot/bin/javac.exe" -encoding UTF-8 --release 8 -cp $platform -d $classes "$PSScriptRoot/tests/device/RomVersionsProbe.java" "$PSScriptRoot/tests/device/UnboundObjectsProbe.java" "$PSScriptRoot/tests/device/UnboundLanguageProbe.java" "$PSScriptRoot/tests/device/UnboundLanguageLiveProbe.java"
Assert-Step 'Unbound language probe compilation'
$classFiles = Get-ChildItem -LiteralPath $classes -Filter '*.class' | ForEach-Object FullName
& "$javaRoot/bin/java.exe" -cp "$projectRoot/Tools/android-build-tools/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib $platform --output $dex @classFiles
Assert-Step 'Unbound language probe dex'
& $adb -s $Serial push "$dex/classes.dex" /data/local/tmp/unbound-language-test.dex
Assert-Step 'Unbound language probe staging'
& $adb -s $Serial push "$projectRoot/build/issues/unbound-bedroom/ram.bin" /data/local/tmp/unbound-language-ram.bin
Assert-Step 'Captured French party staging'
& $adb -s $Serial push "$projectRoot/build/issues/unbound-bedroom/maps/layout_2d52fc.png" /data/local/tmp/unbound-language-bedroom.png
Assert-Step 'Original downloaded map staging'
& $adb -s $Serial push "$projectRoot/Releases/PixelNavigator_0.4.1.apk" /data/local/tmp/unbound-language-app.apk
Assert-Step 'Local APK staging'
if ($Live) {
    & $adb -s $Serial shell 'CLASSPATH=/data/local/tmp/unbound-language-test.dex:/data/local/tmp/unbound-language-app.apk app_process /system/bin UnboundLanguageLiveProbe /data/local/tmp/unbound-language-app.apk'
    Assert-Step 'Read-only Unbound language timing'
    return
}
& $adb -s $Serial shell 'CLASSPATH=/data/local/tmp/unbound-language-test.dex:/data/local/tmp/unbound-language-app.apk app_process /system/bin UnboundLanguageProbe /data/local/tmp/unbound-language-app.apk /data/local/tmp/unbound-language-ram.bin /data/local/tmp/unbound-language-bedroom.png'
Assert-Step 'Unbound language and both-layout checks'
foreach ($width in 1240,1920) {
    foreach ($name in 'dex-fr','detail-fr','dex-en','bedroom') {
        & $adb -s $Serial pull "/data/local/tmp/unbound-language-$name-$width.png" "$testRoot/$name-$width.png"
        Assert-Step "Unbound $name $width render retrieval"
    }
}
