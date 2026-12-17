param([string]$Serial = $env:ANDROID_SERIAL, [switch]$Helpers)
$ErrorActionPreference = 'Stop'
if (-not $Serial) { throw 'Set ANDROID_SERIAL or pass -Serial for device tests.' }
$root = Split-Path $PSScriptRoot -Parent
$adb = Join-Path $root 'Tools/platform-tools/adb.exe'
$java = (Get-ChildItem "$root/Tools/java" -Directory | Select-Object -First 1).FullName
$platform = Join-Path $root 'Tools/android-platform/android-35/android.jar'
$classes = Join-Path $root 'build/tests/retroarch-config/classes'
$dex = Join-Path $root 'build/tests/retroarch-config/dex'
New-Item -ItemType Directory -Force $classes,$dex | Out-Null
function Assert-Step([string]$step) { if ($LASTEXITCODE -ne 0) { throw "$step failed ($LASTEXITCODE)" } }
& "$java/bin/javac.exe" -encoding UTF-8 --release 8 -cp "$platform;$root/build/about/classes" -d $classes "$PSScriptRoot/tests/device/RetroArchConfigProbe.java"
Assert-Step 'Configuration probe compilation'
$files = Get-ChildItem $classes -Filter '*.class' | ForEach-Object FullName
& "$java/bin/java.exe" -cp "$root/Tools/android-build-tools/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib $platform --output $dex @files
Assert-Step 'Configuration probe DEX'
& $adb -s $Serial push "$dex/classes.dex" /data/local/tmp/retroarch-config-probe.dex
Assert-Step 'Configuration probe staging'
$apk = ((& $adb -s $Serial shell pm path com.chimeragaming.pixelnavigator) -replace '^package:', '').Trim()
$classpath = "/data/local/tmp/retroarch-config-probe.dex:$apk"
if ($Helpers) {
    & $adb -s $Serial push "$root/build/about/dex/classes.dex" /data/local/tmp/retroarch-config-helpers.dex
    Assert-Step 'Configuration helper staging'
    $classpath = "/data/local/tmp/retroarch-config-probe.dex:/data/local/tmp/retroarch-config-helpers.dex:$apk"
}
$fixture = '/data/local/tmp/retroarch-config-fixture-' + [Guid]::NewGuid().ToString('N')
$output = & $adb -s $Serial shell "CLASSPATH=$classpath app_process /system/bin RetroArchConfigProbe $fixture"
$output | Write-Output
Assert-Step 'Configuration provider checks'
if (-not ($output -match '^PASS:')) { throw 'Configuration probe did not pass' }
