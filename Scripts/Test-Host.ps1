$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path $PSScriptRoot -Parent
$toolsRoot = Join-Path $projectRoot 'Tools'
if (-not [string]::IsNullOrWhiteSpace($env:PIXELNAVIGATOR_TOOLS_DIR)) {
    $toolsRoot = [IO.Path]::GetFullPath($env:PIXELNAVIGATOR_TOOLS_DIR, $projectRoot)
}
$javaRoot = if ($env:JAVA_HOME) {
    $env:JAVA_HOME
} else {
    (Get-ChildItem -LiteralPath "$toolsRoot/java" -Directory | Select-Object -First 1).FullName
}
$javac = Join-Path $javaRoot 'bin/javac.exe'
$java = Join-Path $javaRoot 'bin/java.exe'
$platform = Join-Path $toolsRoot 'android-platform/android-35/android.jar'
foreach ($required in @($javac, $java, $platform)) {
    if (-not (Test-Path -LiteralPath $required -PathType Leaf)) {
        throw "Missing host test dependency: $required. Follow Documentation/GettingStarted/Building.md."
    }
}

$output = Join-Path $projectRoot 'build/tests/host'
$classes = Join-Path $output 'classes'
$stubs = Join-Path $output 'stubs'
$generatedRoot = [IO.Path]::GetFullPath((Join-Path $projectRoot 'build')) + [IO.Path]::DirectorySeparatorChar
foreach ($directory in @($classes, $stubs)) {
    $resolved = [IO.Path]::GetFullPath($directory)
    if (-not $resolved.StartsWith($generatedRoot, [StringComparison]::OrdinalIgnoreCase)) {
        throw 'Host test output escapes build directory.'
    }
    if (Test-Path -LiteralPath $resolved) { Remove-Item -LiteralPath $resolved -Recurse -Force }
    New-Item -ItemType Directory -Path $resolved -Force | Out-Null
}

$stubSources = @(Get-ChildItem -LiteralPath "$PSScriptRoot/compile-stubs" -Filter '*.java' -Recurse | ForEach-Object FullName)
& $javac -encoding UTF-8 --release 8 -classpath $platform -d $stubs @stubSources
if ($LASTEXITCODE -ne 0) { throw 'Host compilation signatures failed to compile.' }

$helpers = @(
    'ReleaseBuildPolicy', 'ReleaseChannelCatalog', 'TreJohtoActorMemory',
    'TreJohtoNativeMotion', 'EclatNativeMotion', 'EclatFrameBatch',
    'TreJohtoNpcMotion', 'TreJohtoGameInput', 'GamePlaytime', 'LibraryOrder',
    'RetroArchStartupGuard', 'WizardryDisplayPolicy', 'Dq4RendererPolicy',
    'ReleaseApkBridge', 'ReleaseApkCatalog', 'RetroAchievementsPolicy',
    'RetroArchTestConfigPolicy', 'TreJohtoActorMemoryStore', 'GbaPokemonText'
)
$tests = @(
    'ReleaseBuildPolicyTest', 'ReleaseChannelCatalogTest', 'TreJohtoActorMemoryTest',
    'TreJohtoFrameGenerationTest', 'TreJohtoGameInputTest', 'GameLibraryTimingTest',
    'RetroArchStartupGuardTest', 'WizardryDisplayPolicyTest',
    'ReleaseApkSelectionTest', 'Dq4RendererPolicyTest', 'RetroAchievementsPolicyTest',
    'RetroArchTestConfigPolicyTest', 'TreJohtoActorMemoryStoreTest',
    'GoldenSunBlendTests', 'GoldenSunWorldTests'
)
$sources = @($helpers | ForEach-Object { Join-Path $projectRoot "Android/source/com/chimeragaming/pixelnavigator/ui/$_.java" })
$sources += @($tests | ForEach-Object { Join-Path $PSScriptRoot "tests/$_.java" })
$sources += @('GoldenSunBlend', 'GoldenSunWorldState', 'GoldenSunState', 'GoldenSunItems' | ForEach-Object {
    Join-Path $projectRoot "Android/source/com/chimeragaming/pixelnavigator/games/goldensun/$_.java"
})
$sources += Join-Path $PSScriptRoot 'tests/stubs/kotlin/Pair.java'
$sources += @(Get-ChildItem -LiteralPath "$PSScriptRoot/tests/fixtures/updater" -Filter '*.java' -Recurse | ForEach-Object FullName)
& $javac -encoding UTF-8 --release 8 -classpath "$platform;$stubs" -d $classes @sources
if ($LASTEXITCODE -ne 0) { throw 'Host test sources failed to compile.' }

$packagedTests = @('TreJohtoGameInputTest', 'GameLibraryTimingTest', 'WizardryDisplayPolicyTest',
    'Dq4RendererPolicyTest', 'RetroAchievementsPolicyTest')
foreach ($test in $tests) {
    $main = if ($test -in $packagedTests) { "com.chimeragaming.pixelnavigator.ui.$test" } else { $test }
    & $java -classpath "$classes;$stubs;$platform" $main
    if ($LASTEXITCODE -ne 0) { throw "Host test failed: $test" }
}
Write-Output "Passed $($tests.Count) host test programs. No ROM, device or network operations were run."
