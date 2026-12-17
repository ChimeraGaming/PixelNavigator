[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)][string]$CandidateApk,
    [string]$DeviceSerial = $env:ANDROID_SERIAL,
    [Parameter(Mandatory = $true)][string]$Cases,
    [switch]$Run,
    [switch]$LiveReader,
    [string]$KingroomCapture = 'build/dragon-warrior-iii/transition-fix/live/pn-dw3-kingroom/current'
)
$ErrorActionPreference = 'Stop'
if ($Run -and [string]::IsNullOrWhiteSpace($DeviceSerial)) { throw 'Pass -DeviceSerial or set ANDROID_SERIAL before running this device audit.' }
$projectRoot = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../..'))
$candidate = (Resolve-Path -LiteralPath $CandidateApk).Path
$probeSource = Join-Path $projectRoot 'Scripts/tests/device/DragonWarriorIIIProbe.java'
$dwiiiSourceRoot = Join-Path $projectRoot 'Android/source/com/chimeragaming/pixelnavigator/games/dragonwarrioriii'
$productionClasses = Join-Path $projectRoot 'build/about/classes'
$productionJar = Join-Path $projectRoot 'build/about/about-page.jar'
$platformJar = Join-Path $projectRoot 'Tools/android-platform/android-35/android.jar'
$stubs = Join-Path $projectRoot 'build/about/stubs'
$javaRoot = (Get-ChildItem -LiteralPath (Join-Path $projectRoot 'Tools/java') -Directory | Select-Object -First 1).FullName
$adb = Join-Path $projectRoot 'Tools/platform-tools/adb.exe'
$packZip = Join-Path $projectRoot 'Maps/GBC/dragon_quest/dragon_warrior_iii/usa/dragon_warrior_iii_maps_usa.zip'
$stateRoot = Join-Path $projectRoot 'build/dragon-warrior-iii/state-research'
$casesPath = (Resolve-Path -LiteralPath $Cases).Path
$caseData = Get-Content -LiteralPath $casesPath -Raw | ConvertFrom-Json
$remoteRoot = '/data/local/tmp/pn-dw3-audit'
foreach ($required in @($candidate,$probeSource,$productionJar,$platformJar,$packZip)) {
    if (-not (Test-Path -LiteralPath $required -PathType Leaf)) { throw "Required probe input missing: $required" }
}
$latestSource = Get-ChildItem -LiteralPath $dwiiiSourceRoot -Filter '*.java' | Sort-Object LastWriteTimeUtc -Descending | Select-Object -First 1
if ((Get-Item -LiteralPath $candidate).LastWriteTimeUtc -lt $latestSource.LastWriteTimeUtc) {
    throw "Candidate APK predates current Dragon Warrior III source $($latestSource.Name). Wait for the current main build before compiling this probe."
}
foreach ($source in Get-ChildItem -LiteralPath $dwiiiSourceRoot -Filter '*.java') {
    $class = Join-Path $productionClasses ('com/chimeragaming/pixelnavigator/games/dragonwarrioriii/' + $source.BaseName + '.class')
    if (-not (Test-Path -LiteralPath $class) -or (Get-Item -LiteralPath $class).LastWriteTimeUtc -lt $source.LastWriteTimeUtc) {
        throw "Production Java classes are stale for $($source.Name). Finish the main build first."
    }
}
Add-Type -AssemblyName System.IO.Compression.FileSystem
$archive = [IO.Compression.ZipFile]::OpenRead($candidate)
try {
    $entry = $archive.GetEntry('assets/game_asset_packs.json')
    if ($null -eq $entry) { throw 'Candidate APK has no asset download registry' }
    $reader = [IO.StreamReader]::new($entry.Open())
    try { $registry = $reader.ReadToEnd() | ConvertFrom-Json } finally { $reader.Dispose() }
} finally { $archive.Dispose() }
$pack = @($registry.packs | Where-Object gameId -eq 'dragon_warrior_iii')
if ($pack.Count -ne 1 -or @($pack[0].shards).Count -ne 1) { throw 'Candidate must contain one Dragon Warrior III download shard' }
$shard = $pack[0].shards[0]
if (-not $shard.url.StartsWith('https://') -or -not $shard.url.EndsWith('/dragon_warrior_iii_maps_usa.zip')) {
    throw 'Use the production HTTPS candidate for this isolated transport probe'
}
$packHash = (Get-FileHash -LiteralPath $packZip -Algorithm SHA256).Hash.ToLowerInvariant()
if ($packHash -ne $shard.sha256 -or (Get-Item -LiteralPath $packZip).Length -ne $shard.bytes) { throw 'Candidate registry does not match the frozen Dragon Warrior III ZIP' }
$candidateHash = (Get-FileHash -LiteralPath $candidate -Algorithm SHA256).Hash.ToLowerInvariant()
$probeHash = (Get-FileHash -LiteralPath $probeSource -Algorithm SHA256).Hash.ToLowerInvariant()
$casesHash = (Get-FileHash -LiteralPath $casesPath -Algorithm SHA256).Hash.ToLowerInvariant()
$probeRoot = Join-Path $projectRoot ('build/dragon-warrior-iii/production-probe/' + $candidateHash.Substring(0,12) + '-' + $probeHash.Substring(0,8) + '-' + $casesHash.Substring(0,8))
$classes = Join-Path $probeRoot 'classes'
$dex = Join-Path $probeRoot 'dex'
$output = Join-Path $probeRoot 'output'
New-Item -ItemType Directory -Path $classes,$dex,$output -Force | Out-Null
& "$javaRoot/bin/javac.exe" -encoding UTF-8 --release 8 -classpath "$platformJar;$productionClasses;$stubs" -d $classes $probeSource
if ($LASTEXITCODE -ne 0) { throw 'Production probe Java compilation failed' }
$unexpected = Get-ChildItem -LiteralPath $classes -Filter '*.class' -Recurse | Where-Object Name -NotLike 'DragonWarriorIIIProbe*.class'
if ($unexpected) { throw 'Probe DEX must not shadow production classes from the candidate APK' }
$jar = Join-Path $probeRoot 'probe.jar'
& "$javaRoot/bin/jar.exe" cf $jar -C $classes .
if ($LASTEXITCODE -ne 0) { throw 'Probe JAR creation failed' }
& "$javaRoot/bin/java.exe" -cp (Join-Path $projectRoot 'Tools/android-build-tools/android-15/lib/d8.jar') com.android.tools.r8.D8 --min-api 26 --lib $platformJar --classpath $productionJar --output $dex $jar
if ($LASTEXITCODE -ne 0) { throw 'Probe DEX compilation failed' }
$record = [ordered]@{ candidate=$candidate;candidateSha256=$candidateHash;probeSha256=$probeHash;casesSha256=$casesHash;pack=$packZip;packSha256=$packHash;device=$DeviceSerial;runRequested=[bool]$Run }
$record | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $probeRoot 'inputs.json') -Encoding utf8
Write-Output "Prepared probe against candidate SHA256 $candidateHash"
Write-Output "Probe directory: $probeRoot"
if (-not $Run) { Write-Output 'No device commands were run. Add -Run when you intend to run the device probe.'; return }
function Invoke-ProbeAdb {
    param([Parameter(ValueFromRemainingArguments = $true)][string[]]$Arguments)
    & $adb -s $DeviceSerial @Arguments
    if ($LASTEXITCODE -ne 0) { throw "ADB probe command failed: $($Arguments -join ' ')" }
}
Invoke-ProbeAdb -Arguments @('shell','mkdir','-p',"$remoteRoot/captures")
Invoke-ProbeAdb push $candidate "$remoteRoot/candidate.apk"
Invoke-ProbeAdb push (Join-Path $dex 'classes.dex') "$remoteRoot/probe.dex"
Invoke-ProbeAdb push $packZip "$remoteRoot/pack.zip"
Invoke-ProbeAdb push $casesPath "$remoteRoot/cases.json"
$effectStems = @()
if ($null -ne $caseData.effects) { $effectStems = @($caseData.effects | ForEach-Object { $_.stem }) }
$sceneStems = @()
if ($null -ne $caseData.scenes) { $sceneStems = @($caseData.scenes | ForEach-Object { $_.stem }) }
$npcStems = @()
if ($null -ne $caseData.offscreenActors) { $npcStems = @($caseData.offscreenActors | Where-Object { -not $_.externalCapture } | ForEach-Object { $_.stem }) }
$npcWarmups = @()
if ($null -ne $caseData.offscreenActors) { $npcWarmups = @($caseData.offscreenActors | Where-Object { $_.warmup } | ForEach-Object { $_.warmup }) }
$stems = @($caseData.frames) + $effectStems + $sceneStems + $npcStems + $npcWarmups
if ($null -ne $caseData.treasure) { $stems += @($caseData.treasure.before,$caseData.treasure.after) }
if ($null -ne $caseData.coldAnimation) { $stems += @($caseData.coldAnimation.cold,$caseData.coldAnimation.warmup,$caseData.coldAnimation.static) }
if ($null -ne $caseData.sceneTransition) { $stems += @($caseData.sceneTransition.forest,$caseData.sceneTransition.scene,$caseData.sceneTransition.field,$caseData.sceneTransition.fade,$caseData.sceneTransition.transition,$caseData.sceneTransition.unready) }
$stems = @($stems | Select-Object -Unique)
foreach ($stem in $stems) {
    if ($stem -notmatch '^[a-zA-Z0-9_/-]+$' -or $stem.Contains('..')) { throw "Invalid fixture stem $stem" }
    $remoteDirectory = [IO.Path]::GetDirectoryName("$remoteRoot/$stem").Replace('\','/')
    Invoke-ProbeAdb -Arguments @('shell','mkdir','-p',$remoteDirectory)
    foreach ($suffix in @('-wram0.bin','-wram1.bin','-wram2.bin','-wram3.bin','-wram4.bin','-wram5.bin','-wram6.bin','-wram7.bin','-high.bin','-oam.bin','-vram0.bin','-vram1.bin','.png')) {
        $localFile = Join-Path $stateRoot ($stem+$suffix)
        if (-not (Test-Path -LiteralPath $localFile -PathType Leaf)) { throw "Native capture missing: $localFile" }
        Invoke-ProbeAdb push $localFile "$remoteRoot/$stem$suffix"
    }
}
if ($null -ne $caseData.offscreenActors) {
    foreach ($fixture in @($caseData.offscreenActors | Where-Object { $_.externalCapture })) {
        if ($fixture.externalCapture -ne 'kingroom' -or $fixture.stem -ne 'user-kingroom/current') { throw 'Unknown external native capture mapping' }
        $capturePrefix = if ([IO.Path]::IsPathRooted($KingroomCapture)) { [IO.Path]::GetFullPath($KingroomCapture) } else { [IO.Path]::GetFullPath((Join-Path $projectRoot $KingroomCapture)) }
        Invoke-ProbeAdb -Arguments @('shell','mkdir','-p',"$remoteRoot/user-kingroom")
        $captureHeader = Join-Path ([IO.Path]::GetDirectoryName($capturePrefix)) 'header.bin'
        if (-not (Test-Path -LiteralPath $captureHeader -PathType Leaf) -or (Get-Item -LiteralPath $captureHeader).Length -ne 80) { throw 'Read-only user capture cartridge header missing' }
        Invoke-ProbeAdb push $captureHeader "$remoteRoot/user-kingroom/header.bin"
        foreach ($suffix in @('-wram0.bin','-wram1.bin','-wram2.bin','-wram3.bin','-wram4.bin','-wram5.bin','-wram6.bin','-wram7.bin','-high.bin','-oam.bin','-vram0.bin')) {
            $localFile = $capturePrefix+$suffix
            if (-not (Test-Path -LiteralPath $localFile -PathType Leaf)) { throw "Read-only user capture missing: $localFile" }
            Invoke-ProbeAdb push $localFile "$remoteRoot/$($fixture.stem)$suffix"
        }
    }
}
$remoteCommand = @('shell',("CLASSPATH={0}/probe.dex:{0}/candidate.apk" -f $remoteRoot),'app_process','-Xmx512m','/system/bin','com.chimeragaming.pixelnavigator.games.dragonwarrioriii.DragonWarriorIIIProbe',"$remoteRoot/candidate.apk")
if ($LiveReader) { $remoteCommand += 'live' }
& $adb -s $DeviceSerial @remoteCommand 2>&1 | Tee-Object -FilePath (Join-Path $probeRoot 'device.log')
$probeExitCode = $LASTEXITCODE
$images = @('waiting-1920.png','waiting-1240.png','dream-native-1920.png','dream-native-1240.png','dream-clip-synthetic-1920.png','dream-clip-synthetic-1240.png')
if ($null -ne $caseData.sceneTransition) { $images += @('waterfall-poll-1920.png','waterfall-poll-1240.png') }
foreach ($stem in @(@($caseData.frames) + @($caseData.coldAnimation.cold) + $effectStems + $sceneStems | Select-Object -Unique)) { foreach ($suffix in @('-native-viewport.png','-fallback-viewport.png','-1920.png','-1240.png')) { $images += $stem.Replace('/','-')+$suffix } }
if ($null -ne $caseData.offscreenActors) { foreach ($fixture in @($caseData.offscreenActors)) { $images += $fixture.stem.Replace('/','-')+'-source-derived-full-map.png'; foreach ($width in @(1920,1240)) { $images += $fixture.stem.Replace('/','-')+"-offscreen-overview-$width.png" } } }
$manifestPath = Join-Path $output 'artifact-manifest.json'
& $adb -s $DeviceSerial shell test -f "$remoteRoot/artifact-manifest.json"
if ($LASTEXITCODE -eq 0) {
    Invoke-ProbeAdb pull "$remoteRoot/artifact-manifest.json" $manifestPath
    $manifest = Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json
    foreach ($artifact in @($manifest.files)) {
        if ($artifact -notmatch '^[a-zA-Z0-9_.-]+$' -or $artifact.Contains('..')) { throw "Invalid probe artifact name $artifact" }
        Invoke-ProbeAdb pull "$remoteRoot/$artifact" (Join-Path $output $artifact)
    }
} else {
    # Preserve any available standard frames even if startup failed before the manifest.
    foreach ($image in $images) {
        & $adb -s $DeviceSerial shell test -f "$remoteRoot/$image"
        if ($LASTEXITCODE -eq 0) { Invoke-ProbeAdb pull "$remoteRoot/$image" (Join-Path $output $image) }
    }
}
if ($probeExitCode -ne 0) { throw "Android production probe failed after collecting diagnostics (exit $probeExitCode). Inspect $probeRoot/device.log and $output/audit-failures.json" }
foreach ($image in $images) { if (-not (Test-Path -LiteralPath (Join-Path $output $image) -PathType Leaf)) { throw "Probe passed but comparison image is missing: $image" } }
if (-not (Test-Path -LiteralPath $manifestPath) -or -not $manifest.complete) { throw 'Probe did not finish all audit phases' }
$failureReport = Get-Content -LiteralPath (Join-Path $output 'audit-failures.json') -Raw | ConvertFrom-Json
if (-not $failureReport.complete -or -not $failureReport.passed -or $failureReport.failureCount -ne 0) { throw 'Probe reported unresolved failures; diagnostics were retained' }
Write-Output "PASS production candidate probe. Images, failure report, and device log: $probeRoot"
