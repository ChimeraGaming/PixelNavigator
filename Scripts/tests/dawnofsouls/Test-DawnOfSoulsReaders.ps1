$ErrorActionPreference='Stop'
$projectRoot=[IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../../..'))
$javaRoot=(Get-ChildItem -LiteralPath "$projectRoot/Tools/java" -Directory | Select-Object -First 1).FullName
$classes=Join-Path $projectRoot 'build/ff-readers-tests'
New-Item -ItemType Directory -Path $classes -Force | Out-Null
$base=Join-Path $projectRoot 'Android/source/com/chimeragaming/pixelnavigator/games/dawnofsouls'
& "$javaRoot/bin/javac.exe" -encoding UTF-8 --release 8 -d $classes "$projectRoot/Scripts/tests/stubs/kotlin/Pair.java" "$base/DawnOfSoulsState.java" "$base/DawnOfSoulsTitleState.java" "$base/DawnOfSouls2State.java" "$base/DawnOfSoulsReader.java"
if($LASTEXITCODE -ne 0){throw 'Shared reader compilation failed'}
& "$javaRoot/bin/javac.exe" -encoding UTF-8 -cp $classes -d $classes "$PSScriptRoot/DawnOfSoulsReaderTest.java" "$PSScriptRoot/DawnOfSouls2StateTest.java"
if($LASTEXITCODE -ne 0){throw 'Shared reader test compilation failed'}
& "$javaRoot/bin/java.exe" -cp $classes com.chimeragaming.pixelnavigator.games.dawnofsouls.DawnOfSoulsReaderTest $projectRoot
if($LASTEXITCODE -ne 0){throw 'Shared reader routing checks failed'}
& "$javaRoot/bin/java.exe" -cp $classes com.chimeragaming.pixelnavigator.games.dawnofsouls.DawnOfSouls2StateTest $projectRoot
if($LASTEXITCODE -ne 0){throw 'FF2 native state checks failed'}
