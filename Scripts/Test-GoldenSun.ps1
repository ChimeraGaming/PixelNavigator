$ErrorActionPreference = 'Stop'
$pnGoldenRoot = Split-Path $PSScriptRoot -Parent
$pnGoldenJava = Join-Path $pnGoldenRoot 'Tools/java/jdk-17.0.20.1+1/bin'
$pnGoldenClasses = Join-Path $pnGoldenRoot 'build/golden-sun/tests/classes'
Push-Location $pnGoldenRoot
try {
    New-Item -ItemType Directory -Path $pnGoldenClasses -Force | Out-Null
    $pnGoldenSource = 'Android/source/com/chimeragaming/pixelnavigator/games/goldensun'
    & "$pnGoldenJava/javac.exe" -d $pnGoldenClasses "$pnGoldenSource/GoldenSunBlend.java" "$pnGoldenSource/GoldenSunState.java" "$pnGoldenSource/GoldenSunWorldState.java" "$pnGoldenSource/GoldenSunBattleState.java" "$pnGoldenSource/GoldenSunArena.java" "$pnGoldenSource/GoldenSunItems.java" Scripts/tests/GoldenSunStateTests.java Scripts/tests/GoldenSunWorldTests.java Scripts/tests/GoldenSunBlendTests.java Scripts/tests/stubs/kotlin/Pair.java
    if ($LASTEXITCODE -ne 0) { throw 'Golden Sun fixture compilation failed' }
    & "$pnGoldenJava/java.exe" -cp $pnGoldenClasses GoldenSunStateTests
    if ($LASTEXITCODE -ne 0) { throw 'Golden Sun state tests failed' }
    & "$pnGoldenJava/java.exe" -cp $pnGoldenClasses GoldenSunBlendTests
    if ($LASTEXITCODE -ne 0) { throw 'Golden Sun lighting tests failed' }
    & "$pnGoldenJava/java.exe" -cp $pnGoldenClasses GoldenSunWorldTests
    if ($LASTEXITCODE -ne 0) { throw 'Golden Sun world map tests failed' }
}
finally { Pop-Location }
