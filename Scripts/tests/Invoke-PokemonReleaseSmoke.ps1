param([string[]]$Games, [switch]$Bottom)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'Invoke-PokemonLiveAudit.ps1')
$pnAuditRoot = Join-Path (Get-Location) 'build/release-smoke-20261007'
$pnProfiles = (Get-Content build/audit-inventory/pokemon-device-inventory.json -Raw | ConvertFrom-Json).profiles
$pnDedicated = @{
    pokemon_clover = '0x02024029 0x02024284 100 CLOVER_ENCRYPTED'
    pokemon_crown = '0x02024029 0x02024284 100 STANDARD_ENCRYPTED'
    pokemon_odyssey = '0x02024029 0x02024284 100 EXPANSION_COMPRESSED'
    pokemon_soulgold = '0x02038dd5 0x0203901c 96 EXPANSION_COMPRESSED'
}
foreach ($pnId in $Games) {
    $pnProfile = $pnProfiles | Where-Object id -eq $pnId | Select-Object -First 1
    if (!$pnProfile.availableForBootAudit -or $pnId -eq 'pokemon_crystal_awakening') { throw "Unsupported smoke launch $pnId" }
    Start-AuditGame $pnId
    if ($pnProfile.saveFiles.Count -gt 0) {
        for ($pnButtonIndex = 0; $pnButtonIndex -lt 7; $pnButtonIndex++) { Send-AuditButton A 900 }
    }
    Save-AuditScreen $pnId native-ready
    Open-AuditCompanion $pnId
    Resume-AuditGame
    $pnApk = ((Invoke-AuditAdb shell pm path com.chimeragaming.pixelnavigator) | Select-Object -First 1).Trim().Substring(8)
    $pnRemote = "/data/local/tmp/pn-release-memory-$pnId"
    Invoke-AuditAdb shell "CLASSPATH=/data/local/tmp/crystal-render.dex:$pnApk app_process /system/bin NativeGbaCapture $pnRemote 1"
    $pnLayout = if ($pnDedicated.ContainsKey($pnId)) { $pnDedicated[$pnId] } else { 'auto' }
    $pnRom = $pnProfile.availableRoms[0]
    if ($pnRom.Contains("'")) { throw 'Unsupported ROM path quote' }
    $pnLines = Invoke-AuditAdb shell "CLASSPATH=$($pnApk):/data/local/tmp/gba-party-captured.dex app_process /system/bin GbaPartyCapturedProbe $pnRemote/0-ram.bin $pnId $pnLayout '$pnRom'"
    $pnLines | Set-Content -LiteralPath (Join-Path $pnAuditRoot "$pnId/reader.json") -Encoding utf8
    Invoke-AuditAdb pull $pnRemote (Join-Path $pnAuditRoot "$pnId/memory") | Out-Null
    Save-AuditCompanionPages $pnId top 0
    Invoke-AuditAdb shell input -d 0 tap 100 470
    Start-Sleep -Milliseconds 900
    Save-AuditScreen $pnId companion-map-top -Top
    if ($Bottom) {
        Move-AuditLayout 4
        Save-AuditCompanionPages $pnId bottom 4
        Invoke-AuditAdb shell input -d 4 tap 620 40
        Start-Sleep -Milliseconds 900
        Save-AuditScreen $pnId companion-map-bottom
        Move-AuditLayout 0
    }
    Write-Output "SMOKE_CAPTURED $pnId"
}
