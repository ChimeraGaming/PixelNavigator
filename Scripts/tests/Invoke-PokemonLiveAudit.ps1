param([string]$Device = $env:ANDROID_SERIAL)
if ([string]::IsNullOrWhiteSpace($Device)) { throw 'Pass -Device or set ANDROID_SERIAL before running this device audit.' }
$pnAuditRoot = Join-Path (Get-Location) 'build/live-audit-20261006'
$pnAuditAdb = Join-Path (Get-Location) 'Tools/platform-tools/adb.exe'
function Invoke-AuditAdb { & $pnAuditAdb -s $Device @args }
function Send-AuditButton([string]$Button, [int]$Wait = 450) {
    $pnPoints = @{ A = @(1190,578); B = @(1118,650); Up = @(115,510); Down = @(115,655); Left = @(38,578); Right = @(195,578); Start = @(1190,761) }
    $pnPoint = $pnPoints[$Button]
    if (!$pnPoint) { throw "Unknown input $Button" }
    Invoke-AuditAdb shell input -d 4 swipe $pnPoint[0] $pnPoint[1] $pnPoint[0] $pnPoint[1] 140
    Start-Sleep -Milliseconds $Wait
}
function Save-AuditScreen([string]$Game, [string]$Page, [switch]$Top) {
    $pnDestination = Join-Path $pnAuditRoot $Game
    New-Item -ItemType Directory -Path $pnDestination -Force | Out-Null
    $pnDisplay = if ($Top) { '4630946441858561667' } else { '4630946482288158084' }
    $pnRemote = "/data/local/tmp/pn-live-$Game-$Page.png"
    Invoke-AuditAdb shell screencap -d $pnDisplay -p $pnRemote
    Invoke-AuditAdb pull $pnRemote (Join-Path $pnDestination "$Page.png")
}
function Start-AuditGame([string]$Id) {
    $pnProfile = (Get-Content -LiteralPath 'build/audit-inventory/pokemon-device-inventory.json' -Raw | ConvertFrom-Json).profiles | Where-Object id -eq $Id
    if (!$pnProfile -or !$pnProfile.availableForBootAudit) { throw "Unavailable ROM $Id" }
    $pnRom = $pnProfile.availableRoms[0]
    if ($pnRom.Contains("'")) { throw 'Unsupported quote in cartridge path' }
    Invoke-AuditAdb shell am force-stop com.chimeragaming.pixelnavigator
    Invoke-AuditAdb shell am force-stop com.retroarch
    $pnLaunch = "am start --display 4 -a android.intent.action.MAIN -n com.retroarch/.browser.retroactivity.RetroActivityFuture -f 0x34000000 --es ROM '$pnRom' --es LIBRETRO '$($pnProfile.corePath)' --es CONFIGFILE /storage/emulated/0/Android/data/com.retroarch/files/retroarch.cfg"
    Invoke-AuditAdb shell $pnLaunch
    Start-Sleep -Milliseconds 4200
    Save-AuditScreen $Id 'boot'
    Invoke-AuditAdb shell 'CLASSPATH=/data/local/tmp/crystal-render.dex app_process /system/bin RetroArchAuditCommand GET_STATUS'
}
function Save-AuditGbaMemory([string]$Game, [string]$Page) {
    $pnApk = ((Invoke-AuditAdb shell pm path com.chimeragaming.pixelnavigator) | Select-Object -First 1).Trim().Substring(8)
    $pnRemote = "/data/local/tmp/pn-memory-$Game-$Page"
    Invoke-AuditAdb shell "CLASSPATH=/data/local/tmp/crystal-render.dex:$pnApk app_process /system/bin NativeGbaCapture $pnRemote 1"
    $pnDestination = Join-Path $pnAuditRoot "$Game/$Page-memory"
    New-Item -ItemType Directory -Path $pnDestination -Force | Out-Null
    Invoke-AuditAdb pull $pnRemote $pnDestination
}
function Resume-AuditGame {
    $pnActivities = (Invoke-AuditAdb shell dumpsys activity activities) -join "`n"
    $pnTask = [regex]::Match($pnActivities, 'Task\{[^\r\n]* #(\d+) type=standard A=\d+:com\.retroarch\b')
    if (!$pnTask.Success) { throw 'No existing RetroArch task to resume' }
    Invoke-AuditAdb shell "CLASSPATH=/data/local/tmp/crystal-render.dex app_process /system/bin ResumeExistingTask $($pnTask.Groups[1].Value)"
    Start-Sleep -Milliseconds 900
}
function Open-AuditCompanion([string]$Game) {
    Invoke-AuditAdb shell am force-stop com.chimeragaming.pixelnavigator
    Invoke-AuditAdb shell am start --display 0 -n com.chimeragaming.pixelnavigator/.MainActivity --es companion_game $Game --ez companion_only true
    Start-Sleep -Milliseconds 5000
    Save-AuditScreen $Game 'companion-open' -Top
}
function Move-AuditLayout([int]$CompanionDisplay = 0) {
    if ($CompanionDisplay -notin @(0,4)) { throw 'Audit supports the two Thor displays only' }
    $pnStacks = (Invoke-AuditAdb shell cmd activity stack list) -join "`n"
    $pnEmulatorDisplay = if ($CompanionDisplay -eq 0) { 4 } else { 0 }
    foreach ($pnPair in @(@('com.retroarch',$pnEmulatorDisplay), @('com.chimeragaming.pixelnavigator',$CompanionDisplay))) {
        $pnPattern = 'RootTask id=(\d+)[^\r\n]*\r?\n(?:(?!RootTask id=)[\s\S])*?taskId=\d+: ' + [regex]::Escape($pnPair[0]) + '/'
        $pnMatch = [regex]::Match($pnStacks, $pnPattern)
        if (!$pnMatch.Success) { throw "No existing audit task for $($pnPair[0])" }
        Invoke-AuditAdb shell cmd activity display move-stack $pnMatch.Groups[1].Value $pnPair[1]
    }
    Resume-AuditGame
}
function Save-AuditCompanionPages([string]$Game, [string]$Suffix='top', [int]$Display = 0) {
    foreach ($pnPage in @(@('bag',100), @('party',285), @('dex',660))) {
        if ($Display -eq 4) {
            $pnPageX = @{ bag = 125; party = 375; dex = 865 }[$pnPage[0]]
            Invoke-AuditAdb shell input -d $Display tap $pnPageX 40
        } else {
            Invoke-AuditAdb shell input -d $Display tap 100 $pnPage[1]
        }
        Start-Sleep -Milliseconds 2800
        Save-AuditScreen $Game "companion-$($pnPage[0])-$Suffix" -Top:($Display -eq 0)
    }
}
