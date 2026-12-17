param([switch]$Replay)
$ErrorActionPreference = 'Stop'
$projectRoot = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../../..'))
$javaRoot = (Get-ChildItem -LiteralPath (Join-Path $projectRoot 'Tools/java') -Directory | Select-Object -First 1).FullName
$classes = Join-Path $projectRoot 'build/ff1-state-tests'
New-Item -ItemType Directory -Path $classes -Force | Out-Null
$reader = Join-Path $projectRoot 'Android/source/com/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState.java'
$pair = Join-Path $projectRoot 'Scripts/tests/stubs/kotlin/Pair.java'
& "$javaRoot/bin/javac.exe" -encoding UTF-8 --release 8 -d $classes $pair $reader (Join-Path (Split-Path $reader) 'DawnOfSoulsTitleState.java')
if ($LASTEXITCODE -ne 0) { throw 'FF1 reader Java 8 compilation failed' }
& "$javaRoot/bin/javac.exe" -encoding UTF-8 -classpath $classes -d $classes (Join-Path $PSScriptRoot 'DawnOfSoulsStateTest.java') (Join-Path $PSScriptRoot 'DawnOfSoulsReplayTest.java')
if ($LASTEXITCODE -ne 0) { throw 'FF1 fixture test compilation failed' }
& "$javaRoot/bin/java.exe" -cp $classes com.chimeragaming.pixelnavigator.games.dawnofsouls.DawnOfSoulsStateTest $projectRoot
if ($LASTEXITCODE -ne 0) { throw 'FF1 captured-state checks failed' }
$replayFixtures = Join-Path $projectRoot 'build/ff1-offline-verified-transitions/replay.json'
if ($Replay -or (Test-Path -LiteralPath $replayFixtures)) {
    & "$javaRoot/bin/java.exe" -cp $classes com.chimeragaming.pixelnavigator.games.dawnofsouls.DawnOfSoulsReplayTest $projectRoot
    if ($LASTEXITCODE -ne 0) { throw 'FF1 offline transition checks failed' }
}
