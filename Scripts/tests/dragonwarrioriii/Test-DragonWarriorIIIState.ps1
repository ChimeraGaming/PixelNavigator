$ErrorActionPreference='Stop'
$projectRoot=[IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../../..'))
$javaRoot=(Get-ChildItem -LiteralPath (Join-Path $projectRoot 'Tools/java') -Directory | Select-Object -First 1).FullName
$classes=Join-Path $projectRoot 'build/dragon-warrior-iii/state-research/classes'
New-Item -ItemType Directory -Path $classes -Force | Out-Null
$reader=Join-Path $projectRoot 'Android/source/com/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState.java'
& "$javaRoot/bin/javac.exe" -encoding UTF-8 --release 8 -d $classes (Join-Path $projectRoot 'Scripts/tests/stubs/kotlin/Pair.java') $reader (Join-Path $PSScriptRoot 'DragonWarriorIIIStateTest.java')
if($LASTEXITCODE -ne 0){throw 'Dragon Warrior III reader compilation failed'}
& "$javaRoot/bin/java.exe" -cp $classes com.chimeragaming.pixelnavigator.games.dragonwarrioriii.DragonWarriorIIIStateTest $projectRoot
if($LASTEXITCODE -ne 0){throw 'Dragon Warrior III native reader checks failed'}
