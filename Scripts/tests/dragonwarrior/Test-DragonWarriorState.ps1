$ErrorActionPreference='Stop'
$projectRoot=[IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../../..'))
$javaRoot=(Get-ChildItem -LiteralPath "$projectRoot/Tools/java" -Directory | Select-Object -First 1).FullName
$classes=Join-Path $projectRoot 'build/dragon-warrior-i-ii/state-tests'
New-Item -ItemType Directory -Path $classes -Force | Out-Null
& "$javaRoot/bin/javac.exe" --release 8 -encoding UTF-8 -d $classes "$projectRoot/Android/source/com/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState.java" "$PSScriptRoot/DragonWarriorStateTest.java"
if($LASTEXITCODE -ne 0){throw 'Native reader compilation failed'}
& "$javaRoot/bin/java.exe" -cp $classes com.chimeragaming.pixelnavigator.games.dragonwarrior.DragonWarriorStateTest $projectRoot
if($LASTEXITCODE -ne 0){throw 'Native two-game fixtures failed'}
