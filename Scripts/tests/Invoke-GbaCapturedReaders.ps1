param([string]$Device = $env:ANDROID_SERIAL,[string[]]$Games = @(),[ValidateSet('party','bag')][string]$Capture = 'party')
$ErrorActionPreference = 'Stop'
if ([string]::IsNullOrWhiteSpace($Device)) { throw 'Pass -Device or set ANDROID_SERIAL before running this device audit.' }
$pnReplayRoot = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
$pnReplayAdb = Join-Path $pnReplayRoot 'Tools/platform-tools/adb.exe'
$pnReplayAudit = Join-Path $pnReplayRoot 'build/live-audit-20261006'
$pnReplayDex = Join-Path $pnReplayRoot 'build/gba-party-comparisons/dex/classes.dex'
$pnReplayRemoteDex = '/data/local/tmp/gba-party-captured.dex'
$pnReplayApk = (& $pnReplayAdb -s $Device shell pm path com.chimeragaming.pixelnavigator | Select-Object -First 1).Trim().Substring(8)
& $pnReplayAdb -s $Device push $pnReplayDex $pnReplayRemoteDex 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { throw 'Captured reader probe push failed' }
$pnReplayProfiles = (Get-Content -LiteralPath (Join-Path $pnReplayRoot 'build/audit-inventory/pokemon-device-inventory.json') -Raw | ConvertFrom-Json).profiles
# Dedicated constructor values, verified from the maintained tracking classes.
# Generic games and Unbound resolve their configuration through the packaged classes.
$pnReplayDedicated = @{
    pokemon_clover = @('0x02024029','0x02024284','100','CLOVER_ENCRYPTED')
    pokemon_crown = @('0x02024029','0x02024284','100','STANDARD_ENCRYPTED')
    pokemon_odyssey = @('0x02024029','0x02024284','100','EXPANSION_COMPRESSED')
    pokemon_soulgold = @('0x02038dd5','0x0203901c','96','EXPANSION_COMPRESSED')
}
foreach ($pnReplayGame in Get-ChildItem -LiteralPath $pnReplayAudit -Directory) {
    $pnReplayId = if ($pnReplayGame.Name -eq 'unbound') { 'pokemon_unbound' } else { $pnReplayGame.Name }
    if ($pnReplayId -notmatch '^pokemon_[a-z0-9_]+$' -and $pnReplayId -ne 'mariomon') { continue }
    if ($Games.Count -gt 0 -and $pnReplayId -notin $Games) { continue }
    $pnReplayCaptureRoot = Join-Path $pnReplayGame.FullName "native-$Capture-memory"
    $pnReplayConfirmedRoot = Join-Path $pnReplayGame.FullName "native-$Capture-confirmed-memory"
    if (Test-Path -LiteralPath $pnReplayConfirmedRoot) { $pnReplayCaptureRoot = $pnReplayConfirmedRoot }
    if ($pnReplayId -eq 'pokemon_unbound') { $pnReplayCaptureRoot = Join-Path $pnReplayGame.FullName "native-$Capture/audit-unbound-$Capture" }
    if (!(Test-Path -LiteralPath $pnReplayCaptureRoot)) { continue }
    $pnReplayRam = Get-ChildItem -LiteralPath $pnReplayCaptureRoot -Filter '0-ram.bin' -File -Recurse | Select-Object -First 1
    if (!$pnReplayRam) { continue }
    $pnReplayRemote = "/data/local/tmp/gba-party-replay-$pnReplayId"
    & $pnReplayAdb -s $Device shell mkdir -p $pnReplayRemote
    & $pnReplayAdb -s $Device push $pnReplayRam.FullName "$pnReplayRemote/0-ram.bin" 2>&1 | Out-Null
    if ($LASTEXITCODE -ne 0) { throw 'Captured RAM replay push failed' }
    $pnReplayIram = Join-Path $pnReplayRam.DirectoryName '0-iram.bin'
    if (Test-Path -LiteralPath $pnReplayIram) { & $pnReplayAdb -s $Device push $pnReplayIram "$pnReplayRemote/0-iram.bin" 2>&1 | Out-Null }
    $pnReplayLayout = if ($pnReplayDedicated.ContainsKey($pnReplayId)) { $pnReplayDedicated[$pnReplayId] -join ' ' } else { 'auto' }
    $pnReplayProfile = $pnReplayProfiles | Where-Object id -eq $pnReplayId | Select-Object -First 1
    $pnReplayRom = if ($pnReplayProfile -and $pnReplayProfile.availableRoms.Count -gt 0) { $pnReplayProfile.availableRoms[0] } else { $null }
    if ($pnReplayRom -and $pnReplayRom.Contains("'")) { throw 'Unsupported quote in captured replay ROM path' }
    $pnReplayRomArgument = if ($pnReplayRom) { " '$pnReplayRom'" } else { '' }
    $pnReplayCommand = "CLASSPATH=$($pnReplayApk):${pnReplayRemoteDex} app_process /system/bin GbaPartyCapturedProbe $pnReplayRemote/0-ram.bin $pnReplayId $pnReplayLayout$pnReplayRomArgument"
    $pnReplayLines = & $pnReplayAdb -s $Device shell $pnReplayCommand 2>&1
    $pnReplayJson = $pnReplayLines | Where-Object { $_.ToString().StartsWith('{') } | Select-Object -Last 1
    if (!$pnReplayJson) {
        [IO.File]::WriteAllText((Join-Path $pnReplayGame.FullName "reader-$Capture-error.txt"),($pnReplayLines -join "`n"),[Text.UTF8Encoding]::new($false))
        Write-Output "$pnReplayId probe failed"
        continue
    }
    $pnReplayResult = $pnReplayJson.ToString() | ConvertFrom-Json
    $pnReplayResult | Add-Member -NotePropertyName captureSource -NotePropertyValue ([IO.Path]::GetRelativePath($pnReplayAudit,$pnReplayRam.FullName).Replace('\','/'))
    [IO.File]::WriteAllText((Join-Path $pnReplayGame.FullName "reader-$Capture.json"),($pnReplayResult | ConvertTo-Json -Depth 30 -Compress)+"`n",[Text.UTF8Encoding]::new($false))
    Write-Output "$pnReplayId party=$($pnReplayResult.partyStatus) bag=$($pnReplayResult.bagStatus) count=$($pnReplayResult.party.Count)"
}
