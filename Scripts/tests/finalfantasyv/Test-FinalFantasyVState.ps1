param([string]$Rom = '')
$ErrorActionPreference = 'Stop'
$projectRoot = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../../..'))
if (!$Rom) { $Rom = Join-Path $projectRoot 'build/ff5-advance/roms/Final Fantasy V Advance (USA) - Ians Balance Hack v1.21 + Treasure Table Fix.gba' }
$javaRoot = (Get-ChildItem -LiteralPath (Join-Path $projectRoot 'Tools/java') -Directory | Select-Object -First 1).FullName
$classes = Join-Path $projectRoot 'build/ff5-advance/state-research/classes'
New-Item -ItemType Directory -Path $classes -Force | Out-Null
$reader = Join-Path $projectRoot 'Android/source/com/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState.java'
& "$javaRoot/bin/javac.exe" -encoding UTF-8 --release 8 -d $classes (Join-Path $projectRoot 'Scripts/tests/stubs/kotlin/Pair.java') $reader (Join-Path $PSScriptRoot 'FinalFantasyVStateTest.java')
if ($LASTEXITCODE -ne 0) { throw 'FFV reader compilation failed' }
& "$javaRoot/bin/java.exe" -cp $classes com.chimeragaming.pixelnavigator.games.finalfantasyv.FinalFantasyVStateTest $projectRoot $Rom
if ($LASTEXITCODE -ne 0) { throw 'FFV native fixture checks failed' }