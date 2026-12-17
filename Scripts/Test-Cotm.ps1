param([string]$FixtureRoot, [string]$CastleImage)
$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path $PSScriptRoot -Parent
if (-not $FixtureRoot) { $FixtureRoot = Join-Path $projectRoot 'build/issues/research' }
if (-not $CastleImage) { $CastleImage = Join-Path $projectRoot 'build/app/assets/games/castlevania_circle_of_the_moon/maps/camillas_castle.png' }
$javaRoot = (Get-ChildItem -LiteralPath "$projectRoot/Tools/java" -Directory | Select-Object -First 1).FullName
$classes = Join-Path $projectRoot 'build/tests/cotm'
New-Item -ItemType Directory -Path $classes -Force | Out-Null
$sources = @(Get-ChildItem -LiteralPath "$PSScriptRoot/tests/cotm" -Recurse -Filter '*.java' | ForEach-Object FullName)
$sources += "$projectRoot/Android/source/com/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates.java"
$sources += "$projectRoot/Android/source/com/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities.java"
& "$javaRoot/bin/javac.exe" -encoding UTF-8 --release 8 -d $classes @sources
if ($LASTEXITCODE -ne 0) { throw 'CotM replay test compilation failed' }
& "$javaRoot/bin/java.exe" -cp $classes CotmReplay $FixtureRoot $CastleImage
if ($LASTEXITCODE -ne 0) { throw 'CotM replay tests failed' }
& "$javaRoot/bin/java.exe" -cp $classes CotmEntitiesReplay $FixtureRoot
if ($LASTEXITCODE -ne 0) { throw 'CotM entity replay tests failed' }
