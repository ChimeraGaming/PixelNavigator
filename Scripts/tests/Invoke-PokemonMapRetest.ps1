param([string[]]$Games, [string]$BuildLabel='final')
$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot 'Invoke-PokemonLiveAudit.ps1')
$pnAuditRoot=Join-Path (Get-Location) 'build/release-smoke-20261007'
$pnStates=@{pokemon_hearth=94322;pokemon_palimpsest=94323;pokemon_dreamstone_mysteries=94334;pokemon_elite_redux=94335;pokemon_emerald_seaglass=94336}
foreach($pnId in $Games){
    Start-AuditGame $pnId
    if($pnStates.ContainsKey($pnId)){
        Invoke-AuditAdb shell "CLASSPATH=/data/local/tmp/crystal-render.dex app_process /system/bin RetroArchAuditCommand 'LOAD_STATE_SLOT $($pnStates[$pnId])'"
        Start-Sleep -Milliseconds 1200
    }else{
        for($pnButtonIndex=0;$pnButtonIndex -lt 7;$pnButtonIndex++){Send-AuditButton A 700}
    }
    Open-AuditCompanion $pnId
    Invoke-AuditAdb shell input -d 0 tap 100 470
    Resume-AuditGame
    Start-Sleep -Milliseconds 2600
    Save-AuditScreen $pnId "$BuildLabel-map-top" -Top
    Save-AuditScreen $pnId "$BuildLabel-native-map"
    Move-AuditLayout 4
    Start-Sleep -Milliseconds 2600
    Save-AuditScreen $pnId "$BuildLabel-map-bottom"
    Move-AuditLayout 0
    Write-Output "MAP_RETEST_CAPTURED $pnId"
}
