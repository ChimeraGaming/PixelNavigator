$ErrorActionPreference = 'Stop'
$pnProbeRoot = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
$pnProbeBuild = Join-Path $pnProbeRoot 'build/gba-party-comparisons'
$pnProbeJava = Join-Path $pnProbeRoot 'Tools/java/jdk-17.0.20.1+1/bin'
New-Item -ItemType Directory -Force -Path (Join-Path $pnProbeBuild 'classes'),(Join-Path $pnProbeBuild 'dex') | Out-Null
& (Join-Path $pnProbeJava 'javac.exe') -encoding UTF-8 --release 8 -classpath 'Tools/android-platform/android-35/android.jar;build/about/about-page.jar;build/about/stubs' -d (Join-Path $pnProbeBuild 'classes') Android/source/com/chimeragaming/pixelnavigator/ui/GbaPokemonRecord.java Android/source/com/chimeragaming/pixelnavigator/ui/PokemonRamReader.java Scripts/tests/device/GbaPartyCapturedProbe.java
if ($LASTEXITCODE -ne 0) { throw 'Captured probe compilation failed' }
& (Join-Path $pnProbeJava 'jar.exe') cf (Join-Path $pnProbeBuild 'probe.jar') -C (Join-Path $pnProbeBuild 'classes') .
if ($LASTEXITCODE -ne 0) { throw 'Captured probe archive failed' }
& (Join-Path $pnProbeJava 'java.exe') -cp Tools/android-build-tools/android-15/lib/d8.jar com.android.tools.r8.D8 --min-api 26 --lib Tools/android-platform/android-35/android.jar --output (Join-Path $pnProbeBuild 'dex') (Join-Path $pnProbeBuild 'probe.jar')
if ($LASTEXITCODE -ne 0) { throw 'Captured probe DEX conversion failed' }
Write-Output 'Captured reader probe built in its private output directory.'
