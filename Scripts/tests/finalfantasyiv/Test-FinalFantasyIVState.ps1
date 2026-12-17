param([Parameter(Mandatory=$true)][string]$Rom)
$ErrorActionPreference = 'Stop'
$projectRoot = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../../..'))
$javaRoot = (Get-ChildItem -LiteralPath (Join-Path $projectRoot 'Tools/java') -Directory | Select-Object -First 1).FullName
$classes = Join-Path $projectRoot 'build/ff4-advance/state-research/classes'
New-Item -ItemType Directory -Path $classes -Force | Out-Null
$reader = Join-Path $projectRoot 'Android/source/com/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState.java'
& "$javaRoot/bin/javac.exe" -encoding UTF-8 --release 8 -d $classes (Join-Path $projectRoot 'Scripts/tests/stubs/kotlin/Pair.java') $reader (Join-Path $PSScriptRoot 'FinalFantasyIVStateTest.java')
if ($LASTEXITCODE -ne 0) { throw 'FFIV reader compilation failed' }
& "$javaRoot/bin/java.exe" -cp $classes com.chimeragaming.pixelnavigator.games.finalfantasyiv.FinalFantasyIVStateTest $projectRoot $Rom
if ($LASTEXITCODE -ne 0) { throw 'FFIV native fixture checks failed' }
