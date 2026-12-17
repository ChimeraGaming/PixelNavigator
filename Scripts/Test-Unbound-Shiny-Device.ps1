param([string]$Serial = $env:ANDROID_SERIAL, [string]$Fixture)
$ErrorActionPreference = 'Stop'
if (-not $Serial) { throw 'Set ANDROID_SERIAL or pass -Serial for device tests.' }
$projectRoot = Split-Path $PSScriptRoot -Parent
if (-not $Fixture) { $Fixture = Join-Path $projectRoot 'build/tests/unbound-shiny/french-starter-ram.bin' }
$javaRoot = (Get-ChildItem -LiteralPath "$projectRoot/Tools/java" -Directory | Select-Object -First 1).FullName
$platform = Join-Path $projectRoot 'Tools/android-platform/android-35/android.jar'
$testRoot = Join-Path $projectRoot 'build/tests/unbound-shiny'
$classes = Join-Path $testRoot 'classes'
$dex = Join-Path $testRoot 'dex'
$adb = Join-Path $projectRoot 'Tools/platform-tools/adb.exe'
New-Item -ItemType Directory -Path $classes,$dex -Force | Out-Null
function Assert-Step([string]$name) { if ($LASTEXITCODE -ne 0) { throw "$name failed ($LASTEXITCODE)" } }
& "$javaRoot/bin/javac.exe" -encoding UTF-8 --release 8 -cp $platform -d $classes "$PSScriptRoot/tests/device/RomVersionsProbe.java" "$PSScriptRoot/tests/device/ShinyDefaultsProbe.java" "$PSScriptRoot/tests/device/UnboundShinyProbe.java"
Assert-Step 'Shiny starter probe compilation'
$classFiles = Get-ChildItem -LiteralPath $classes -Filter '*.class' | ForEach-Object FullName
& "$javaRoot/bin/java.exe" -cp "$projectRoot/Tools/android-build-tools/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib $platform --output $dex @classFiles
Assert-Step 'Shiny starter probe dex'
& $adb -s $Serial push "$dex/classes.dex" /data/local/tmp/unbound-shiny-test.dex
Assert-Step 'Shiny starter probe staging'
& $adb -s $Serial push $Fixture /data/local/tmp/unbound-shiny-fixture.bin
Assert-Step 'Captured French starter staging'
& $adb -s $Serial push "$projectRoot/Releases/PixelNavigator_0.4.1.apk" /data/local/tmp/unbound-shiny-app.apk
Assert-Step 'Local APK staging'
& $adb -s $Serial shell 'CLASSPATH=/data/local/tmp/unbound-shiny-test.dex:/data/local/tmp/unbound-shiny-app.apk app_process /system/bin ShinyDefaultsProbe'
Assert-Step 'Default setting and preference compatibility checks'
& $adb -s $Serial shell 'CLASSPATH=/data/local/tmp/unbound-shiny-test.dex:/data/local/tmp/unbound-shiny-app.apk app_process /system/bin UnboundShinyProbe /data/local/tmp/unbound-shiny-fixture.bin'
Assert-Step 'French starter replay and write guards'
