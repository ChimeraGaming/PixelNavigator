$ErrorActionPreference = 'Stop'
$pnTrainerRoot = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
$pnTrainerJava = Join-Path $pnTrainerRoot 'Tools/java/jdk-17.0.20.1+1/bin'
$pnTrainerClasses = Join-Path $pnTrainerRoot 'build/crystal-trainer-gender/classes'
New-Item -ItemType Directory -Force -Path $pnTrainerClasses | Out-Null
$pnTrainerClasspath = 'Tools/android-platform/android-35/android.jar;build/about/about-page.jar;build/about/stubs'
& (Join-Path $pnTrainerJava 'javac.exe') -encoding UTF-8 --release 8 -classpath $pnTrainerClasspath -d $pnTrainerClasses Android/source/com/chimeragaming/pixelnavigator/ui/CrystalNativeMenus.java Scripts/tests/CrystalTrainerGenderFixtureTests.java
if ($LASTEXITCODE -ne 0) { throw 'Crystal trainer-gender fixture compilation failed' }
& (Join-Path $pnTrainerJava 'java.exe') -cp "$pnTrainerClasses;$pnTrainerClasspath" com.chimeragaming.pixelnavigator.ui.CrystalTrainerGenderFixtureTests build/issues/crystal-game.gbc build/live-audit-20261006/pokemon_crystal_awakening/crystal-native-summary-audit/d000.bin
if ($LASTEXITCODE -ne 0) { throw 'Crystal trainer-gender original-ROM fixture failed' }
