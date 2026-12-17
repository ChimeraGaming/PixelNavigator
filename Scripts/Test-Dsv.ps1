param([string]$FixtureRoot)
$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path $PSScriptRoot -Parent
if (-not $FixtureRoot) { $FixtureRoot = Join-Path $projectRoot 'build/imports' }
$javaRoot = (Get-ChildItem -LiteralPath "$projectRoot/Tools/java" -Directory | Select-Object -First 1).FullName
$classes = Join-Path $projectRoot 'build/tests/dsv'
New-Item -ItemType Directory -Path $classes -Force | Out-Null
$sources = @("$PSScriptRoot/tests/cotm/kotlin/Pair.java", "$PSScriptRoot/tests/dsv/DsvReplay.java",
    "$projectRoot/Android/source/com/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates.java",
    "$projectRoot/Android/source/com/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities.java",
    "$projectRoot/Android/source/com/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvObjects.java")
& "$javaRoot/bin/javac.exe" -encoding UTF-8 --release 8 -d $classes @sources
if ($LASTEXITCODE -ne 0) { throw 'Castlevania replay test compilation failed' }
& "$javaRoot/bin/java.exe" -cp $classes DsvReplay $FixtureRoot
if ($LASTEXITCODE -ne 0) { throw 'Castlevania replay tests failed' }
