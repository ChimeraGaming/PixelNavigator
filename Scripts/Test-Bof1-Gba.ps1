$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path $PSScriptRoot -Parent
$javaRoot = (Get-ChildItem -LiteralPath "$projectRoot/Tools/java" -Directory | Select-Object -First 1).FullName
$classes = Join-Path $projectRoot 'build/tests/bof1'
New-Item -ItemType Directory -Path $classes -Force | Out-Null
$sources = @(
    "$projectRoot/Scripts/tests/bof1/stubs/kotlin/Pair.java",
    "$projectRoot/Scripts/tests/bof1/Bof1GbaCapturedTests.java",
    "$projectRoot/Android/source/com/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState.java",
    "$projectRoot/Android/source/com/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap.java",
    "$projectRoot/Android/source/com/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaBattle.java"
)
& "$javaRoot/bin/javac.exe" -encoding UTF-8 --release 8 -d $classes @sources
if ($LASTEXITCODE -ne 0) { throw 'BOF1 GBA test compilation failed' }
& "$javaRoot/bin/java.exe" -Xmx512m -cp $classes com.chimeragaming.pixelnavigator.games.breathoffiregba.Bof1GbaCapturedTests $projectRoot
if ($LASTEXITCODE -ne 0) { throw 'BOF1 GBA captured-state checks failed' }
