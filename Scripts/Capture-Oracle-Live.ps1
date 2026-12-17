param([string]$Serial = $env:ANDROID_SERIAL)
$ErrorActionPreference = 'Stop'
if (-not $Serial) { throw 'Set ANDROID_SERIAL or pass -Serial for device tests.' }
$root = Split-Path $PSScriptRoot -Parent
$adb = Join-Path $root 'Tools/platform-tools/adb.exe'
$java = (Get-ChildItem -LiteralPath "$root/Tools/java" -Directory | Select-Object -First 1).FullName
$platform = Join-Path $root 'Tools/android-platform/android-35/android.jar'
$classes = Join-Path $root 'build/oracle-live/classes'
$dex = Join-Path $root 'build/oracle-live/dex'
$output = Join-Path $root 'build/oracle-live/capture'
New-Item -ItemType Directory -Path $classes,$dex,$output -Force | Out-Null
function Assert-Step([string]$name) { if ($LASTEXITCODE -ne 0) { throw "$name failed ($LASTEXITCODE)" } }
& "$java/bin/javac.exe" --release 8 -d $classes "$PSScriptRoot/tests/device/OracleLiveCapture.java"
Assert-Step 'Oracle capture compilation'
& "$java/bin/java.exe" -cp "$root/Tools/android-build-tools/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib $platform --output $dex "$classes/OracleLiveCapture.class"
Assert-Step 'Oracle capture dex'
& $adb -s $Serial push "$dex/classes.dex" /data/local/tmp/oracle-capture.dex
Assert-Step 'Oracle probe transfer'
& $adb -s $Serial shell 'CLASSPATH=/data/local/tmp/oracle-capture.dex app_process /system/bin OracleLiveCapture /data/local/tmp/oracle-capture'
Assert-Step 'Read-only Oracle capture'
foreach ($name in @('header.bin','vram.bin','wram.bin','oam.bin','high.bin')) {
    & $adb -s $Serial pull "/data/local/tmp/oracle-capture/$name" "$output/$name"
    Assert-Step "Oracle $name retrieval"
}
foreach ($name in @('extended_10000.bin','extended_10f00.bin','extended_10f40.bin','extended_11000.bin')) {
    & $adb -s $Serial pull "/data/local/tmp/oracle-capture/$name" "$output/$name" 2>$null
}
