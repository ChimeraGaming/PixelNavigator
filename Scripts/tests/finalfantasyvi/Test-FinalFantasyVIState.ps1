param([Parameter(Mandatory=$true)][string]$Rom)
$ErrorActionPreference='Stop'
$projectRoot=[IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../../..'))
$javaRoot=(Get-ChildItem -LiteralPath (Join-Path $projectRoot 'Tools/java') -Directory | Select-Object -First 1).FullName
$classes=Join-Path $projectRoot 'build/ff6-advance/state-research/classes'
New-Item -ItemType Directory -Path $classes -Force | Out-Null
$reader=Join-Path $projectRoot 'Android/source/com/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState.java'
& "$javaRoot/bin/javac.exe" -encoding UTF-8 --release 8 -d $classes (Join-Path $projectRoot 'Scripts/tests/stubs/kotlin/Pair.java') $reader (Join-Path $PSScriptRoot 'FinalFantasyVIStateTest.java') (Join-Path $PSScriptRoot 'FinalFantasyVIEuropeStateTest.java')
if($LASTEXITCODE -ne 0){throw 'FFVI reader compilation failed'}
& "$javaRoot/bin/java.exe" -cp $classes com.chimeragaming.pixelnavigator.games.finalfantasyvi.FinalFantasyVIStateTest $projectRoot $Rom
if($LASTEXITCODE -ne 0){throw 'FFVI native state fixture checks failed'}

$europeRom=Join-Path $projectRoot 'build/ff6-advance/roms/Final Fantasy VI Advance (Europe) - Sound Restoration v2.1.gba'
if(Test-Path -LiteralPath $europeRom){
 & "$javaRoot/bin/java.exe" -cp $classes com.chimeragaming.pixelnavigator.games.finalfantasyvi.FinalFantasyVIEuropeStateTest $projectRoot $europeRom
 if($LASTEXITCODE -ne 0){throw 'FFVI Europe native state fixture checks failed'}
}
