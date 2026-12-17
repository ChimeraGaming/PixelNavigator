param(
    [string]$TargetRoot,
    [string]$BuildRoot
)
$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path $PSScriptRoot -Parent
$toolsRoot = Join-Path $projectRoot 'Tools'
if (-not [string]::IsNullOrWhiteSpace($env:PIXELNAVIGATOR_TOOLS_DIR)) {
    $toolsRoot = [IO.Path]::GetFullPath($env:PIXELNAVIGATOR_TOOLS_DIR, $projectRoot)
}
$localJava = Get-ChildItem -LiteralPath "$toolsRoot/java" -Directory -ErrorAction SilentlyContinue | Select-Object -First 1
$javaRoot = if ($localJava) { $localJava.FullName } else { $env:JAVA_HOME }
if (-not $javaRoot -or -not (Test-Path -LiteralPath (Join-Path $javaRoot 'bin/javac.exe'))) {
    throw "Install JDK 17 under $toolsRoot/java or set JAVA_HOME to its installation directory."
}
$platformJar = Join-Path $toolsRoot 'android-platform/android-35/android.jar'
$generatedRoot = [IO.Path]::GetFullPath((Join-Path $projectRoot 'build')) + [IO.Path]::DirectorySeparatorChar
$maintainedRoot = [IO.Path]::GetFullPath((Join-Path $projectRoot 'Android'))
if (-not $TargetRoot) { $TargetRoot = $maintainedRoot }
if (-not $BuildRoot) { $BuildRoot = Join-Path $projectRoot 'build/about' }
$TargetRoot = [IO.Path]::GetFullPath($TargetRoot, $projectRoot)
$aboutRoot = [IO.Path]::GetFullPath($BuildRoot, $projectRoot)
if (-not $aboutRoot.StartsWith($generatedRoot, [StringComparison]::OrdinalIgnoreCase)) {
    throw 'Helper build output must be inside the project build directory.'
}
if ($TargetRoot -ne $maintainedRoot -and
    -not $TargetRoot.StartsWith($generatedRoot, [StringComparison]::OrdinalIgnoreCase)) {
    throw 'Helper target must be Android or a staged Android project inside build.'
}
if (-not (Test-Path -LiteralPath (Join-Path $TargetRoot 'AndroidManifest.xml'))) {
    throw 'The helper target must contain AndroidManifest.xml. Stage Android before compiling helpers.'
}
$helperRoots = @($TargetRoot)
if ($TargetRoot -eq $maintainedRoot) { $helperRoots += Join-Path $projectRoot 'build/app' }
$classes = Join-Path $aboutRoot 'classes'
$dex = Join-Path $aboutRoot 'dex'
$stubs = Join-Path $aboutRoot 'stubs'
foreach ($directory in @($classes,$dex,$stubs)) {
    $resolved = [IO.Path]::GetFullPath($directory)
    if (-not $resolved.StartsWith($generatedRoot, [StringComparison]::OrdinalIgnoreCase)) { throw 'Helper cleanup escapes build directory' }
    if (Test-Path -LiteralPath $resolved) { Remove-Item -LiteralPath $resolved -Recurse -Force }
}
New-Item -ItemType Directory -Path $classes,$dex,$stubs -Force | Out-Null
$stubSources = Get-ChildItem -LiteralPath "$projectRoot/Scripts/compile-stubs" -Filter '*.java' -Recurse | Select-Object -ExpandProperty FullName
& "$javaRoot/bin/javac.exe" -encoding UTF-8 --release 8 -classpath $platformJar -d $stubs @stubSources
if ($LASTEXITCODE -ne 0) { throw 'Helper signature compilation failed' }
$helperSources = Get-ChildItem -LiteralPath "$projectRoot/Android/source" -Filter '*.java' -Recurse | Select-Object -ExpandProperty FullName
$helperArguments = Join-Path $aboutRoot 'helper-sources.args'
$helperLines = @($helperSources | ForEach-Object { '"' + $_.Replace('\', '/') + '"' })
[IO.File]::WriteAllLines($helperArguments, $helperLines, [Text.UTF8Encoding]::new($false))
& "$javaRoot/bin/javac.exe" -encoding UTF-8 --release 8 -classpath "$platformJar;$stubs" -d $classes "@$helperArguments"
if ($LASTEXITCODE -ne 0) { throw 'About page Java compilation failed' }
& "$javaRoot/bin/jar.exe" cf "$aboutRoot/about-page.jar" -C $classes .
if ($LASTEXITCODE -ne 0) { throw 'About page JAR creation failed' }
& "$javaRoot/bin/java.exe" -cp "$toolsRoot/android-build-tools/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib $platformJar --output $dex "$aboutRoot/about-page.jar"
if ($LASTEXITCODE -ne 0) { throw 'About page DEX compilation failed' }
Add-Type -AssemblyName System.IO.Compression.FileSystem
$codeApk = Join-Path $aboutRoot 'about-code.apk'
$original = [IO.Compression.ZipFile]::OpenRead("$projectRoot/Assets/build-inputs/base-resources.apk")
$file = [IO.File]::Open($codeApk, [IO.FileMode]::Create)
$archive = [IO.Compression.ZipArchive]::new($file, [IO.Compression.ZipArchiveMode]::Create)
try {
    foreach ($entryName in @('AndroidManifest.xml','resources.arsc')) {
        $inputStream = $original.GetEntry($entryName).Open()
        $outputStream = $archive.CreateEntry($entryName).Open()
        try { $inputStream.CopyTo($outputStream) } finally { $inputStream.Dispose(); $outputStream.Dispose() }
    }
    [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive, "$dex/classes.dex", 'classes.dex') | Out-Null
} finally { $archive.Dispose(); $file.Dispose(); $original.Dispose() }
$hash = (Get-FileHash -LiteralPath "$dex/classes.dex" -Algorithm SHA256).Hash.Substring(0,12)
$decoded = Join-Path $aboutRoot "decode-$hash"
if (-not (Test-Path -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/ui/AboutPage.smali")) {
    & "$javaRoot/bin/java.exe" -jar "$toolsRoot/apktool.jar" d -r -o $decoded -p "$aboutRoot/framework" $codeApk
    if ($LASTEXITCODE -ne 0) { throw 'About page code disassembly failed' }
}
$target = Join-Path $TargetRoot 'smali_classes3/com/chimeragaming/pixelnavigator/ui'
New-Item -ItemType Directory -Path $target -Force | Out-Null
Get-ChildItem -LiteralPath $target -Filter 'OracleSeasonsMapShell*.smali' | ForEach-Object { Remove-Item -LiteralPath $_.FullName }
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/ui" -Filter '*.smali' | Copy-Item -Destination $target -Force
foreach ($codeRoot in $helperRoots) {
    $oldPanel = Join-Path $codeRoot "smali_classes10/com/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel.smali"
    if (Test-Path -LiteralPath $oldPanel) { Remove-Item -LiteralPath $oldPanel }
}
$cotmTarget = Join-Path $TargetRoot 'smali_classes4/com/chimeragaming/pixelnavigator/games/castlevaniacotm'
Get-ChildItem -LiteralPath $cotmTarget -Filter 'CotmCoordinates*.smali' | ForEach-Object { Remove-Item -LiteralPath $_.FullName }
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/castlevaniacotm" -Filter '*.smali' | Copy-Item -Destination $cotmTarget -Force
$dsvTarget = Join-Path $TargetRoot 'smali_classes4/com/chimeragaming/pixelnavigator/games/castlevaniadsv'
New-Item -ItemType Directory -Path $dsvTarget -Force | Out-Null
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/castlevaniadsv" -Filter '*.smali' | Copy-Item -Destination $dsvTarget -Force
$legacy2Target = Join-Path $TargetRoot 'smali_classes4/com/chimeragaming/pixelnavigator/games/legacy2'
New-Item -ItemType Directory -Path $legacy2Target -Force | Out-Null
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/legacy2" -Filter '*.smali' | Copy-Item -Destination $legacy2Target -Force






$legacy1Target = Join-Path $TargetRoot 'smali_classes11/com/chimeragaming/pixelnavigator/games/legacyofgoku'
New-Item -ItemType Directory -Path $legacy1Target -Force | Out-Null
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/legacyofgoku" -Filter '*.smali' | Copy-Item -Destination $legacy1Target -Force

$fusionTarget = Join-Path $TargetRoot 'smali_classes9/com/chimeragaming/pixelnavigator/games/metroidfusion'
New-Item -ItemType Directory -Path $fusionTarget -Force | Out-Null
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/metroidfusion" -Filter '*.smali' | Copy-Item -Destination $fusionTarget -Force

$classicTarget = Join-Path $TargetRoot 'smali_classes9/com/chimeragaming/pixelnavigator/games/metroidclassic'
New-Item -ItemType Directory -Path $classicTarget -Force | Out-Null
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/metroidclassic" -Filter '*.smali' | Copy-Item -Destination $classicTarget -Force

$marioTarget = Join-Path $TargetRoot 'smali_classes9/com/chimeragaming/pixelnavigator/games/supermariodeluxe'
New-Item -ItemType Directory -Path $marioTarget -Force | Out-Null
Get-ChildItem -LiteralPath $marioTarget -Filter 'MarioDeluxeTrackingView*.smali' | ForEach-Object { Remove-Item -LiteralPath $_.FullName }
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/supermariodeluxe" -Filter '*.smali' | Copy-Item -Destination $marioTarget -Force

$oracleTarget = Join-Path $TargetRoot 'smali_classes9/com/chimeragaming/pixelnavigator/games/zeldaoracleages'
New-Item -ItemType Directory -Path $oracleTarget -Force | Out-Null
Get-ChildItem -LiteralPath $oracleTarget -Filter 'OracleAgesTrackingView*.smali' | ForEach-Object { Remove-Item -LiteralPath $_.FullName }
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/zeldaoracleages" -Filter '*.smali' | Copy-Item -Destination $oracleTarget -Force

$seasonsTarget = Join-Path $TargetRoot 'smali_classes9/com/chimeragaming/pixelnavigator/games/zeldaoracleseasons'
New-Item -ItemType Directory -Path $seasonsTarget -Force | Out-Null
Get-ChildItem -LiteralPath $seasonsTarget -Filter 'OracleSeasonsTrackingView*.smali' | ForEach-Object { Remove-Item -LiteralPath $_.FullName }
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/zeldaoracleseasons" -Filter '*.smali' | Copy-Item -Destination $seasonsTarget -Force

$zeroTarget = Join-Path $TargetRoot 'smali_classes9/com/chimeragaming/pixelnavigator/games/metroidzero'
New-Item -ItemType Directory -Path $zeroTarget -Force | Out-Null
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/metroidzero" -Filter '*.smali' | Copy-Item -Destination $zeroTarget -Force

$megaManTarget = Join-Path $TargetRoot 'smali_classes15/com/chimeragaming/pixelnavigator/games/megamanbn1'
$megaManCompiled = Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/megamanbn1" -Filter '*.smali'
foreach ($codeRoot in $helperRoots) {
    $generated = Join-Path $codeRoot "smali_classes15/com/chimeragaming/pixelnavigator/games/megamanbn1"
    if (Test-Path -LiteralPath $generated) {
        Get-ChildItem -LiteralPath $generated -Filter 'MegaManBn1TrackingView*.smali' |
            Where-Object { $_.Name -notin $megaManCompiled.Name } |
            ForEach-Object { Remove-Item -LiteralPath $_.FullName }
    }
}
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/megamanbn1" -Filter '*.smali' | Copy-Item -Destination $megaManTarget -Force

$megaManBn2Target = Join-Path $TargetRoot 'smali_classes15/com/chimeragaming/pixelnavigator/games/megamanbn2'
New-Item -ItemType Directory -Path $megaManBn2Target -Force | Out-Null
$megaManBn2Compiled = Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/megamanbn2" -Filter '*.smali'
foreach ($codeRoot in $helperRoots) {
    $generated = Join-Path $codeRoot "smali_classes15/com/chimeragaming/pixelnavigator/games/megamanbn2"
    if (Test-Path -LiteralPath $generated) {
        Get-ChildItem -LiteralPath $generated -Filter 'MegaManBn2TrackingView*.smali' |
            Where-Object { $_.Name -notin $megaManBn2Compiled.Name } |
            ForEach-Object { Remove-Item -LiteralPath $_.FullName }
    }
}
$megaManBn2Compiled | Copy-Item -Destination $megaManBn2Target -Force

$megaManBn3Target = Join-Path $TargetRoot 'smali_classes15/com/chimeragaming/pixelnavigator/games/megamanbn3'
New-Item -ItemType Directory -Path $megaManBn3Target -Force | Out-Null
$megaManBn3Compiled = Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/megamanbn3" -Filter '*.smali'
foreach ($codeRoot in $helperRoots) {
    $generated = Join-Path $codeRoot "smali_classes15/com/chimeragaming/pixelnavigator/games/megamanbn3"
    if (Test-Path -LiteralPath $generated) {
        Get-ChildItem -LiteralPath $generated -Filter 'MegaManBn3BlueTrackingView*.smali' |
            Where-Object { $_.Name -notin $megaManBn3Compiled.Name } |
            ForEach-Object { Remove-Item -LiteralPath $_.FullName }
    }
}
$megaManBn3Compiled | Copy-Item -Destination $megaManBn3Target -Force

$megaManBn4Target = Join-Path $TargetRoot 'smali_classes15/com/chimeragaming/pixelnavigator/games/megamanbn4'
New-Item -ItemType Directory -Path $megaManBn4Target -Force | Out-Null
$megaManBn4Compiled = Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/megamanbn4" -Filter '*.smali'
foreach ($codeRoot in $helperRoots) {
    $generated = Join-Path $codeRoot "smali_classes15/com/chimeragaming/pixelnavigator/games/megamanbn4"
    if (Test-Path -LiteralPath $generated) {
        Get-ChildItem -LiteralPath $generated -Filter 'MegaManBn4RedSunTrackingView*.smali' |
            Where-Object { $_.Name -notin $megaManBn4Compiled.Name } |
            ForEach-Object { Remove-Item -LiteralPath $_.FullName }
    }
}
$megaManBn4Compiled | Copy-Item -Destination $megaManBn4Target -Force

$megaManBn5Target = Join-Path $TargetRoot 'smali_classes15/com/chimeragaming/pixelnavigator/games/megamanbn5'
New-Item -ItemType Directory -Path $megaManBn5Target -Force | Out-Null
$megaManBn5Compiled = Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/megamanbn5" -Filter '*.smali'
foreach ($codeRoot in $helperRoots) {
    $generated = Join-Path $codeRoot "smali_classes15/com/chimeragaming/pixelnavigator/games/megamanbn5"
    if (Test-Path -LiteralPath $generated) {
        Get-ChildItem -LiteralPath $generated -Filter 'MegaManBn5TeamColonelTrackingView*.smali' |
            Where-Object { $_.Name -notin $megaManBn5Compiled.Name } |
            ForEach-Object { Remove-Item -LiteralPath $_.FullName }
    }
}
$megaManBn5Compiled | Copy-Item -Destination $megaManBn5Target -Force

$megaManBn6Target = Join-Path $TargetRoot 'smali_classes15/com/chimeragaming/pixelnavigator/games/megamanbn6'
New-Item -ItemType Directory -Path $megaManBn6Target -Force | Out-Null
$megaManBn6Compiled = Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/megamanbn6" -Filter '*.smali'
foreach ($codeRoot in $helperRoots) {
    $generated = Join-Path $codeRoot "smali_classes15/com/chimeragaming/pixelnavigator/games/megamanbn6"
    if (Test-Path -LiteralPath $generated) {
        Get-ChildItem -LiteralPath $generated -Filter 'MegaManBn6CybeastGregarTrackingView*.smali' |
            Where-Object { $_.Name -notin $megaManBn6Compiled.Name } |
            ForEach-Object { Remove-Item -LiteralPath $_.FullName }
    }
}
$megaManBn6Compiled | Copy-Item -Destination $megaManBn6Target -Force


$bof4Target = Join-Path $TargetRoot 'smali_classes9/com/chimeragaming/pixelnavigator/games/breathoffireiv'
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/breathoffireiv" -Filter '*.smali' | Copy-Item -Destination $bof4Target -Force

$dragonQuarterTarget = Join-Path $TargetRoot 'smali_classes9/com/chimeragaming/pixelnavigator/games/dragonquarter'
New-Item -ItemType Directory -Path $dragonQuarterTarget -Force | Out-Null
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/dragonquarter" -Filter '*.smali' | Copy-Item -Destination $dragonQuarterTarget -Force

$bof3Target = Join-Path $TargetRoot 'smali_classes12/com/chimeragaming/pixelnavigator/games/breathoffireiii'
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/breathoffireiii" -Filter '*.smali' | Copy-Item -Destination $bof3Target -Force

$bof1Target = Join-Path $TargetRoot 'smali_classes15/com/chimeragaming/pixelnavigator/games/breathoffiregba'
New-Item -ItemType Directory -Path $bof1Target -Force | Out-Null
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/breathoffiregba" -Filter '*.smali' | Copy-Item -Destination $bof1Target -Force

$bof2Target = Join-Path $TargetRoot 'smali_classes15/com/chimeragaming/pixelnavigator/games/breathoffireiigba'
New-Item -ItemType Directory -Path $bof2Target -Force | Out-Null
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/breathoffireiigba" -Filter '*.smali' | Copy-Item -Destination $bof2Target -Force

$crystalTarget = Join-Path $TargetRoot 'smali_classes8/com/chimeragaming/pixelnavigator/games/pokemoncrystalawakening'
Get-ChildItem -LiteralPath $crystalTarget -Filter 'CrystalAwakeningTrackingView*.smali' | ForEach-Object { Remove-Item -LiteralPath $_.FullName }
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/pokemoncrystalawakening" -Filter '*.smali' | Copy-Item -Destination $crystalTarget -Force

$goldenSunTarget = Join-Path $TargetRoot 'smali_classes15/com/chimeragaming/pixelnavigator/games/goldensun'
New-Item -ItemType Directory -Path $goldenSunTarget -Force | Out-Null
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/goldensun" -Filter '*.smali' | Copy-Item -Destination $goldenSunTarget -Force

$alttpTarget = Join-Path $TargetRoot 'smali_classes16/com/chimeragaming/pixelnavigator/games/zeldaalttp'
New-Item -ItemType Directory -Path $alttpTarget -Force | Out-Null
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/zeldaalttp" -Filter '*.smali' | Copy-Item -Destination $alttpTarget -Force

$dawnOfSoulsTarget = Join-Path $TargetRoot 'smali_classes16/com/chimeragaming/pixelnavigator/games/dawnofsouls'
New-Item -ItemType Directory -Path $dawnOfSoulsTarget -Force | Out-Null
$dawnOfSoulsCompiled = Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/dawnofsouls" -Filter '*.smali'
foreach ($codeRoot in $helperRoots) {
    $generated = Join-Path $codeRoot "smali_classes16/com/chimeragaming/pixelnavigator/games/dawnofsouls"
    if (Test-Path -LiteralPath $generated) {
        Get-ChildItem -LiteralPath $generated -Filter '*.smali' |
            Where-Object { $_.Name -notin $dawnOfSoulsCompiled.Name } |
            ForEach-Object { Remove-Item -LiteralPath $_.FullName }
    }
}
$dawnOfSoulsCompiled | Copy-Item -Destination $dawnOfSoulsTarget -Force

$dragonWarriorTarget = Join-Path $TargetRoot 'smali_classes17/com/chimeragaming/pixelnavigator/games/dragonwarrior'
New-Item -ItemType Directory -Path $dragonWarriorTarget -Force | Out-Null
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/dragonwarrior" -Filter '*.smali' | Copy-Item -Destination $dragonWarriorTarget -Force

$finalFantasyIVTarget = Join-Path $TargetRoot 'smali_classes17/com/chimeragaming/pixelnavigator/games/finalfantasyiv'
New-Item -ItemType Directory -Path $finalFantasyIVTarget -Force | Out-Null
$finalFantasyIVCompiled = Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/finalfantasyiv" -Filter '*.smali'
foreach ($codeRoot in $helperRoots) {
    $generated = Join-Path $codeRoot "smali_classes17/com/chimeragaming/pixelnavigator/games/finalfantasyiv"
    if (Test-Path -LiteralPath $generated) {
        Get-ChildItem -LiteralPath $generated -Filter '*.smali' |
            Where-Object { $_.Name -notin $finalFantasyIVCompiled.Name } |
            ForEach-Object { Remove-Item -LiteralPath $_.FullName }
    }
}
$finalFantasyIVCompiled | Copy-Item -Destination $finalFantasyIVTarget -Force

$finalFantasyVTarget = Join-Path $TargetRoot 'smali_classes17/com/chimeragaming/pixelnavigator/games/finalfantasyv'
New-Item -ItemType Directory -Path $finalFantasyVTarget -Force | Out-Null
$finalFantasyVCompiled = Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/finalfantasyv" -Filter '*.smali'
foreach ($codeRoot in $helperRoots) {
    $generated = Join-Path $codeRoot "smali_classes17/com/chimeragaming/pixelnavigator/games/finalfantasyv"
    if (Test-Path -LiteralPath $generated) {
        Get-ChildItem -LiteralPath $generated -Filter '*.smali' |
            Where-Object { $_.Name -notin $finalFantasyVCompiled.Name } |
            ForEach-Object { Remove-Item -LiteralPath $_.FullName }
    }
}
$finalFantasyVCompiled | Copy-Item -Destination $finalFantasyVTarget -Force

$finalFantasyVITarget = Join-Path $TargetRoot 'smali_classes17/com/chimeragaming/pixelnavigator/games/finalfantasyvi'
New-Item -ItemType Directory -Path $finalFantasyVITarget -Force | Out-Null
$finalFantasyVICompiled = Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/finalfantasyvi" -Filter '*.smali'
foreach ($codeRoot in $helperRoots) {
    $generated = Join-Path $codeRoot "smali_classes17/com/chimeragaming/pixelnavigator/games/finalfantasyvi"
    if (Test-Path -LiteralPath $generated) {
        Get-ChildItem -LiteralPath $generated -Filter '*.smali' |
            Where-Object { $_.Name -notin $finalFantasyVICompiled.Name } |
            ForEach-Object { Remove-Item -LiteralPath $_.FullName }
    }
}
$finalFantasyVICompiled | Copy-Item -Destination $finalFantasyVITarget -Force

$dragonWarriorIIITarget = Join-Path $TargetRoot 'smali_classes17/com/chimeragaming/pixelnavigator/games/dragonwarrioriii'
New-Item -ItemType Directory -Path $dragonWarriorIIITarget -Force | Out-Null
$dragonWarriorIIICompiled = Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/dragonwarrioriii" -Filter '*.smali'
foreach ($codeRoot in $helperRoots) {
    $generated = Join-Path $codeRoot "smali_classes17/com/chimeragaming/pixelnavigator/games/dragonwarrioriii"
    if (Test-Path -LiteralPath $generated) {
        Get-ChildItem -LiteralPath $generated -Filter '*.smali' |
            Where-Object { $_.Name -notin $dragonWarriorIIICompiled.Name } |
            ForEach-Object { Remove-Item -LiteralPath $_.FullName }
    }
}
$dragonWarriorIIICompiled | Copy-Item -Destination $dragonWarriorIIITarget -Force

$finalFantasyIIITarget = Join-Path $TargetRoot 'smali_classes18/com/chimeragaming/pixelnavigator/games/finalfantasyiii'
New-Item -ItemType Directory -Path $finalFantasyIIITarget -Force | Out-Null
$finalFantasyIIICompiled = Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/finalfantasyiii" -Filter '*.smali'
foreach ($codeRoot in $helperRoots) {
    $generated = Join-Path $codeRoot "smali_classes18/com/chimeragaming/pixelnavigator/games/finalfantasyiii"
    if (Test-Path -LiteralPath $generated) {
        Get-ChildItem -LiteralPath $generated -Filter '*.smali' |
            Where-Object { $_.Name -notin $finalFantasyIIICompiled.Name } |
            ForEach-Object { Remove-Item -LiteralPath $_.FullName }
    }
}
$finalFantasyIIICompiled | Copy-Item -Destination $finalFantasyIIITarget -Force

$dragonQuestIVTarget = Join-Path $TargetRoot 'smali_classes18/com/chimeragaming/pixelnavigator/games/dragonquestiv'
New-Item -ItemType Directory -Path $dragonQuestIVTarget -Force | Out-Null
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/dragonquestiv" -Filter '*.smali' | Copy-Item -Destination $dragonQuestIVTarget -Force

$dragonQuestVTarget = Join-Path $TargetRoot 'smali_classes18/com/chimeragaming/pixelnavigator/games/dragonquestv'
New-Item -ItemType Directory -Path $dragonQuestVTarget -Force | Out-Null
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/dragonquestv" -Filter '*.smali' | Copy-Item -Destination $dragonQuestVTarget -Force

$jakTarget = Join-Path $TargetRoot 'smali_classes18/com/chimeragaming/pixelnavigator/games/jak'
New-Item -ItemType Directory -Path $jakTarget -Force | Out-Null
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/jak" -Filter '*.smali' | Copy-Item -Destination $jakTarget -Force

$bardsTaleTarget = Join-Path $TargetRoot 'smali_classes18/com/chimeragaming/pixelnavigator/games/bardstale'
New-Item -ItemType Directory -Path $bardsTaleTarget -Force | Out-Null
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/bardstale" -Filter '*.smali' | Copy-Item -Destination $bardsTaleTarget -Force

$mightMagicTarget = Join-Path $TargetRoot 'smali_classes18/com/chimeragaming/pixelnavigator/games/mightmagic'
New-Item -ItemType Directory -Path $mightMagicTarget -Force | Out-Null
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/mightmagic" -Filter '*.smali' | Copy-Item -Destination $mightMagicTarget -Force

$swordsserpentsTarget = Join-Path $TargetRoot 'smali_classes18/com/chimeragaming/pixelnavigator/games/swordsserpents'
New-Item -ItemType Directory -Path $swordsserpentsTarget -Force | Out-Null
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/swordsserpents" -Filter '*.smali' | Copy-Item -Destination $swordsserpentsTarget -Force

$poolradianceTarget = Join-Path $TargetRoot 'smali_classes18/com/chimeragaming/pixelnavigator/games/poolradiance'
New-Item -ItemType Directory -Path $poolradianceTarget -Force | Out-Null
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/poolradiance" -Filter '*.smali' | Copy-Item -Destination $poolradianceTarget -Force

$dragonWarsTarget = Join-Path $TargetRoot 'smali_classes18/com/chimeragaming/pixelnavigator/games/dragonwars'
New-Item -ItemType Directory -Path $dragonWarsTarget -Force | Out-Null
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/dragonwars" -Filter '*.smali' | Copy-Item -Destination $dragonWarsTarget -Force

$wizardryTarget = Join-Path $TargetRoot 'smali_classes18/com/chimeragaming/pixelnavigator/games/wizardry'
New-Item -ItemType Directory -Path $wizardryTarget -Force | Out-Null
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/wizardry" -Filter '*.smali' | Copy-Item -Destination $wizardryTarget -Force

$khComTarget = Join-Path $TargetRoot 'smali_classes11/com/chimeragaming/pixelnavigator/games/kingdomheartscom'
New-Item -ItemType Directory -Path $khComTarget -Force | Out-Null
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/kingdomheartscom" -Filter '*.smali' | Copy-Item -Destination $khComTarget -Force
$helperDestinations = @{}
foreach ($smaliRoot in Get-ChildItem -LiteralPath $TargetRoot -Directory -Filter 'smali*') {
    foreach ($smaliFile in Get-ChildItem -LiteralPath $smaliRoot.FullName -Recurse -Filter '*.smali') {
        $relativeClass = [IO.Path]::GetRelativePath($smaliRoot.FullName,$smaliFile.FullName)
        $helperDestinations[$relativeClass] = $smaliFile.FullName
    }
}
$verifiedHelpers = 0
foreach ($helperClass in Get-ChildItem -LiteralPath "$decoded/smali" -Recurse -Filter '*.smali') {
    $relativeClass = [IO.Path]::GetRelativePath("$decoded/smali",$helperClass.FullName)
    $destinationClass = $helperDestinations[$relativeClass]
    if (-not $destinationClass) { throw "Compiled helper is not packaged: $relativeClass" }
    $compiledHash = (Get-FileHash -LiteralPath $helperClass.FullName -Algorithm SHA256).Hash
    $packagedHash = (Get-FileHash -LiteralPath $destinationClass -Algorithm SHA256).Hash
    if ($compiledHash -ne $packagedHash) { throw "Packaged helper is stale: $relativeClass" }
    $verifiedHelpers++
}
Write-Output "Verified all $verifiedHelpers compiled helper classes are packaged unchanged."
