# Back up Thor progress, then capture Crown's own Bag screens for reference.
# Memory capture is read-only. The player flips through the pockets in the game.
param([string]$Device = $env:ANDROID_SERIAL, [int]$Frames = 16, [int]$IntervalSeconds = 4)
$ErrorActionPreference = 'Stop'
if ([string]::IsNullOrWhiteSpace($Device)) { throw 'Pass -Device or set ANDROID_SERIAL before running this device audit.' }
$root = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
Set-Location $root
$adb = Join-Path $root 'Tools/platform-tools/adb.exe'
$java = (Get-ChildItem -LiteralPath (Join-Path $root 'Tools/java') -Directory | Select-Object -First 1).FullName
$python = (Get-Command python -ErrorAction Stop).Source
$work = Join-Path $root 'build/crown-bag'
$out = Join-Path $work ('capture-' + (Get-Date -Format 'yyyyMMdd-HHmmss'))
New-Item -ItemType Directory -Force -Path (Join-Path $work 'classes'),(Join-Path $work 'dex'),$out | Out-Null
function Adb { & $adb -s $Device @args; if ($LASTEXITCODE -ne 0) { throw "adb $args failed" } }

Write-Output 'Backing up saves, states and emulator configuration.'
& $python -X utf8 (Join-Path $root 'Scripts/tests/Backup-PokemonChecklistSession.py') --serial $Device
if ($LASTEXITCODE -ne 0) { throw 'Backup failed. Nothing was captured.' }

Write-Output 'Building the read-only capture probe.'
& "$java/bin/javac.exe" -encoding UTF-8 --release 8 -d (Join-Path $work 'classes') Scripts/tests/device/NativeGbaCapture.java
if ($LASTEXITCODE -ne 0) { throw 'Probe compilation failed' }
& "$java/bin/jar.exe" cf (Join-Path $work 'probe.jar') -C (Join-Path $work 'classes') .
& "$java/bin/java.exe" -cp Tools/android-build-tools/android-15/lib/d8.jar com.android.tools.r8.D8 --min-api 26 --lib Tools/android-platform/android-35/android.jar --output (Join-Path $work 'dex') (Join-Path $work 'probe.jar')
if ($LASTEXITCODE -ne 0) { throw 'Probe DEX conversion failed' }
Adb push (Join-Path $work 'dex/classes.dex') /data/local/tmp/pn-crown-capture.dex | Out-Null
$apk = ((& $adb -s $Device shell pm path com.chimeragaming.pixelnavigator) | Select-Object -First 1).Trim().Substring(8)

Write-Output 'Capturing. Open the Bag in Crown and switch to the next pocket every few seconds.'
for ($frame = 1; $frame -le $Frames; $frame++) {
    $remote = "/data/local/tmp/pn-crown-bag-$frame"
    Adb shell "rm -rf $remote; CLASSPATH=/data/local/tmp/pn-crown-capture.dex:$apk app_process /system/bin NativeGbaCapture $remote 1" | Out-Null
    $local = Join-Path $out ("frame-{0:D2}" -f $frame)
    New-Item -ItemType Directory -Force -Path $local | Out-Null
    Adb pull "$remote/." $local | Out-Null
    Adb shell screencap -d 4630946482288158084 -p "/data/local/tmp/pn-crown-bag-screen.png"
    Adb pull "/data/local/tmp/pn-crown-bag-screen.png" (Join-Path $local 'screen-bottom.png') | Out-Null
    Write-Output "Captured frame $frame of $Frames"
    Start-Sleep -Seconds $IntervalSeconds
}
Write-Output "Done. Captures are in $out"
