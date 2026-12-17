[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)][string]$CandidateApk,
    [string]$DeviceSerial = $env:ANDROID_SERIAL,
    [Parameter(Mandatory = $true)][string]$Cases,
    [switch]$Run,
    [switch]$LiveReader
)
$ErrorActionPreference = 'Stop'
if ($Run -and [string]::IsNullOrWhiteSpace($DeviceSerial)) { throw 'Pass -DeviceSerial or set ANDROID_SERIAL before running this device audit.' }
$projectRoot = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../..'))
$candidate = (Resolve-Path -LiteralPath $CandidateApk).Path
$probeSource = Join-Path $projectRoot 'Scripts/tests/device/FinalFantasyVIProbe.java'
$ffviSourceRoot = Join-Path $projectRoot 'Android/source/com/chimeragaming/pixelnavigator/games/finalfantasyvi'
$productionClasses = Join-Path $projectRoot 'build/about/classes'
$productionJar = Join-Path $projectRoot 'build/about/about-page.jar'
$platformJar = Join-Path $projectRoot 'Tools/android-platform/android-35/android.jar'
$stubs = Join-Path $projectRoot 'build/about/stubs'
$javaRoot = (Get-ChildItem -LiteralPath (Join-Path $projectRoot 'Tools/java') -Directory | Select-Object -First 1).FullName
$adb = Join-Path $projectRoot 'Tools/platform-tools/adb.exe'
$packZip = Join-Path $projectRoot 'Maps/GBA/final_fantasy/final_fantasy_vi_advance/europe-ra/final_fantasy_vi_advance_maps_europe_ra.zip'
$rom = Join-Path $projectRoot "build/ff6-advance/roms/Final Fantasy VI Advance (Europe) - Sound Restoration v2.1.gba"
$stateRoot = Join-Path $projectRoot 'build/ff6-advance/state-research'
$casesPath = (Resolve-Path -LiteralPath $Cases).Path
$caseData = Get-Content -LiteralPath $casesPath -Raw | ConvertFrom-Json
$remoteRoot = '/data/local/tmp/pn-ff6-audit'
foreach ($required in @($candidate,$probeSource,$productionJar,$platformJar,$packZip,$rom)) {
    if (-not (Test-Path -LiteralPath $required -PathType Leaf)) { throw "Required probe input missing: $required" }
}
$latestSource = Get-ChildItem -LiteralPath $ffviSourceRoot -Filter '*.java' | Sort-Object LastWriteTimeUtc -Descending | Select-Object -First 1
if ((Get-Item -LiteralPath $candidate).LastWriteTimeUtc -lt $latestSource.LastWriteTimeUtc) {
    throw "Candidate APK predates current FFVI source $($latestSource.Name). Wait for the current main build before compiling this probe."
}
foreach ($source in Get-ChildItem -LiteralPath $ffviSourceRoot -Filter '*.java') {
    $class = Join-Path $productionClasses ('com/chimeragaming/pixelnavigator/games/finalfantasyvi/' + $source.BaseName + '.class')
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
$pack = @($registry.packs | Where-Object gameId -eq 'final_fantasy_vi_advance')
if ($pack.Count -ne 1 -or @($pack[0].shards).Count -ne 1) { throw 'Candidate must contain one FFVI download shard' }
$shard = $pack[0].shards[0]
if (-not $shard.url.StartsWith('https://') -or -not $shard.url.EndsWith('/final_fantasy_vi_advance_maps_europe_ra.zip')) {
    throw 'Use the production HTTPS candidate for this isolated transport probe'
}
$packHash = (Get-FileHash -LiteralPath $packZip -Algorithm SHA256).Hash.ToLowerInvariant()
if ($packHash -ne $shard.sha256 -or (Get-Item -LiteralPath $packZip).Length -ne $shard.bytes) { throw 'Candidate registry does not match the frozen FFVI ZIP' }
$candidateHash = (Get-FileHash -LiteralPath $candidate -Algorithm SHA256).Hash.ToLowerInvariant()
$probeHash = (Get-FileHash -LiteralPath $probeSource -Algorithm SHA256).Hash.ToLowerInvariant()
$probeRoot = Join-Path $projectRoot ('build/ff6-advance/production-probe/' + $candidateHash.Substring(0,12) + '-' + $probeHash.Substring(0,8))
$classes = Join-Path $probeRoot 'classes'
$dex = Join-Path $probeRoot 'dex'
$output = Join-Path $probeRoot 'output'
New-Item -ItemType Directory -Path $classes,$dex,$output -Force | Out-Null
& "$javaRoot/bin/javac.exe" -encoding UTF-8 --release 8 -classpath "$platformJar;$productionClasses;$stubs" -d $classes $probeSource
if ($LASTEXITCODE -ne 0) { throw 'Production probe Java compilation failed' }
$unexpected = Get-ChildItem -LiteralPath $classes -Filter '*.class' -Recurse | Where-Object Name -NotLike 'FinalFantasyVIProbe*.class'
if ($unexpected) { throw 'Probe DEX must not shadow production classes from the candidate APK' }
$jar = Join-Path $probeRoot 'probe.jar'
& "$javaRoot/bin/jar.exe" cf $jar -C $classes .
if ($LASTEXITCODE -ne 0) { throw 'Probe JAR creation failed' }
& "$javaRoot/bin/java.exe" -cp (Join-Path $projectRoot 'Tools/android-build-tools/android-15/lib/d8.jar') com.android.tools.r8.D8 --min-api 26 --lib $platformJar --classpath $productionJar --output $dex $jar
if ($LASTEXITCODE -ne 0) { throw 'Probe DEX compilation failed' }
$record = [ordered]@{ candidate=$candidate;candidateSha256=$candidateHash;probeSha256=$probeHash;pack=$packZip;packSha256=$packHash;device=$DeviceSerial;runRequested=[bool]$Run }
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
Invoke-ProbeAdb push $rom "$remoteRoot/rom.gba"
Invoke-ProbeAdb push $casesPath "$remoteRoot/cases.json"
$stems = @($caseData.frames)
if ($null -ne $caseData.chest) { $stems += @($caseData.chest.before,$caseData.chest.after) }
$stems = @($stems | Select-Object -Unique)
foreach ($stem in $stems) {
    if ($stem -notmatch '^[a-zA-Z0-9_/-]+$' -or $stem.Contains('..')) { throw "Invalid fixture stem $stem" }
    $remoteDirectory = [IO.Path]::GetDirectoryName("$remoteRoot/$stem").Replace('\','/')
    Invoke-ProbeAdb -Arguments @('shell','mkdir','-p',$remoteDirectory)
    foreach ($suffix in @('-ewram.bin','-iwram.bin','-vram.bin','-palette.bin','-oam.bin','-io.bin','.png')) {
        $localFile = Join-Path $stateRoot ($stem+$suffix)
        if (-not (Test-Path -LiteralPath $localFile -PathType Leaf)) { throw "Native capture missing: $localFile" }
        Invoke-ProbeAdb push $localFile "$remoteRoot/$stem$suffix"
    }
}
$remoteCommand = @('shell',("CLASSPATH={0}/probe.dex:{0}/candidate.apk" -f $remoteRoot),'app_process','-Xmx512m','/system/bin','com.chimeragaming.pixelnavigator.games.finalfantasyvi.FinalFantasyVIProbe',"$remoteRoot/candidate.apk")
if ($LiveReader) { $remoteCommand += 'live' }
& $adb -s $DeviceSerial @remoteCommand 2>&1 | Tee-Object -FilePath (Join-Path $probeRoot 'device.log')
$probeExitCode = $LASTEXITCODE
$images = @()
foreach ($stem in $caseData.frames) { foreach ($suffix in @('-viewport.png','-1920.png','-1240.png')) { $images += $stem.Replace('/','-')+$suffix } }
foreach ($image in $images) {
    & $adb -s $DeviceSerial shell test -f "$remoteRoot/$image"
    if ($LASTEXITCODE -eq 0) { Invoke-ProbeAdb pull "$remoteRoot/$image" (Join-Path $output $image) }
}
if ($probeExitCode -ne 0) { throw "Android production probe failed with exit code $probeExitCode. Inspect $probeRoot/device.log" }
if (@(Get-ChildItem -LiteralPath $output -Filter '*.png').Count -ne $images.Count) { throw 'Probe passed but expected comparison images are missing' }
Write-Output "PASS production candidate probe. Images and device log: $probeRoot"
