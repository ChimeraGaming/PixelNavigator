param([string]$Serial=$env:ANDROID_SERIAL,[switch]$SecondOnly)
$ErrorActionPreference='Stop'
if ([string]::IsNullOrWhiteSpace($Serial)) { throw 'Set ANDROID_SERIAL or pass -Serial before running this device test.' }
$projectRoot=Split-Path $PSScriptRoot -Parent
$adb=Join-Path $projectRoot 'Tools/platform-tools/adb.exe'
$javaRoot=(Get-ChildItem -LiteralPath "$projectRoot/Tools/java" -Directory | Select-Object -First 1).FullName
$platform=Join-Path $projectRoot 'Tools/android-platform/android-35/android.jar'
$testRoot=Join-Path $projectRoot 'build/tests/dawnofsouls'
$classes=Join-Path $testRoot 'device-classes'
$dex=Join-Path $testRoot 'device-dex'
$helper=Join-Path $projectRoot 'build/about/about-code.apk'
$assets=Join-Path $testRoot 'atlas-assets.apk'
$fixtures=@(
    @{Source='build/ff1-base-atlas/ff1-cornelia-ewram64.bin';Name='dawn-cornelia-ewram.bin'},
    @{Source='build/ff2-probe/field/03-none-ewram.bin';Name='dawn-ff2-ewram.bin'},
    @{Source='build/ff2-probe/field/03-none-palette.bin';Name='dawn-ff2-palette.bin'},
    @{Source='build/ff2-probe/field/03-none.png';Name='dawn-ff2-native.png'},
    @{Source='build/ff2-probe/world-entry/01-none-ewram.bin';Name='dawn-ff2-foreground-ewram.bin'},
    @{Source='build/ff2-probe/world-entry/01-none-palette.bin';Name='dawn-ff2-foreground-palette.bin'},
    @{Source='build/ff2-probe/world-entry/01-none.png';Name='dawn-ff2-foreground-native.png'},
    @{Source='build/ff2-pixel-audit/altair-occlusion-mask.json';Name='dawn-ff2-foreground-mask.json'}
)
foreach($required in @($helper,$assets)+( $fixtures | ForEach-Object {Join-Path $projectRoot $_.Source} )){
    if(-not(Test-Path -LiteralPath $required -PathType Leaf)){throw "Missing test input: $required"}
}
$latestHelperSource=Get-ChildItem -LiteralPath "$projectRoot/Android/source/com/chimeragaming/pixelnavigator/games/dawnofsouls" -Filter '*.java' | Sort-Object LastWriteTimeUtc -Descending | Select-Object -First 1
if((Get-Item -LiteralPath $helper).LastWriteTimeUtc -lt $latestHelperSource.LastWriteTimeUtc){throw 'Dawn of Souls helpers are stale. Run Scripts/Compile-Helpers.ps1 before the device probes.'}
New-Item -ItemType Directory -Path $classes,$dex -Force | Out-Null
function Assert-Step([string]$Name){if($LASTEXITCODE -ne 0){throw "$Name failed ($LASTEXITCODE)"}}
$probeSources=@('DawnOfSoulsProbe','DawnOfSoulsItemsProbe','DawnOfSouls2Probe','DawnOfSouls2ItemsProbe','DawnOfSoulsLiveProbe') | ForEach-Object {Join-Path $PSScriptRoot "tests/device/$_.java"}
& "$javaRoot/bin/javac.exe" -encoding UTF-8 --release 8 -cp "$platform;$projectRoot/build/about/classes;$projectRoot/build/about/stubs" -d $classes @probeSources
Assert-Step 'FF1/FF2 captured probes and separately invoked live probe compilation'
$classFiles=@(Get-ChildItem -LiteralPath $classes -Filter '*.class' -Recurse | ForEach-Object FullName)
& "$javaRoot/bin/java.exe" -cp "$projectRoot/Tools/android-build-tools/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib $platform --output $dex @classFiles
Assert-Step 'FF1/FF2 probe dex'
& $adb -s $Serial push "$dex/classes.dex" /data/local/tmp/dawn-probe.dex
Assert-Step 'FF1/FF2 probe staging'
& $adb -s $Serial push $helper /data/local/tmp/dawn-helper.apk
Assert-Step 'Current shared helper staging'
& $adb -s $Serial push $assets /data/local/tmp/dawn-atlas-assets.apk
Assert-Step 'Combined original FF1/FF2 asset staging'
foreach($fixture in $fixtures){
    & $adb -s $Serial push (Join-Path $projectRoot $fixture.Source) "/data/local/tmp/$($fixture.Name)"
    Assert-Step "Captured fixture staging: $($fixture.Name)"
}
$installed=((& $adb -s $Serial shell pm path com.chimeragaming.pixelnavigator) -replace '^package:','').Trim()
Assert-Step 'Installed app lookup'
$probes=@(
    @{Class='DawnOfSoulsProbe';Name='FF1 native sprites, both-screen rendering and read-only latency'},
    @{Class='DawnOfSoulsItemsProbe';Name='FF1 chest selection, collection state and pulse removal'},
    @{Class='DawnOfSouls2Probe';Name='FF2 native pixels, palettes, mirrors, foreground occlusion, framing and part isolation'},
    @{Class='DawnOfSouls2ItemsProbe';Name='FF2 inverse collection flags, terrain chest overlays, labels and pulse removal'}
)
if($SecondOnly){$probes=@($probes | Where-Object {$_.Class -in @('DawnOfSouls2Probe','DawnOfSouls2ItemsProbe')})}
foreach($probe in $probes){
    & $adb -s $Serial shell "CLASSPATH=/data/local/tmp/dawn-probe.dex:/data/local/tmp/dawn-helper.apk:$installed app_process /system/bin com.chimeragaming.pixelnavigator.games.dawnofsouls.$($probe.Class)"
    Assert-Step $probe.Name
}
# DawnOfSoulsLiveProbe is compiled above for manually invoked live-state validation.
# It is deliberately not invoked here; captured FF2 tests do not require live FF2 gameplay.
foreach($width in 1240,1920){
    if(-not $SecondOnly){
    & $adb -s $Serial pull "/data/local/tmp/dawn-cornelia-$width.png" "$testRoot/cornelia-$width.png"
    Assert-Step 'FF1 rendering retrieval'
    foreach($kind in 'permanent','soc'){
        foreach($pose in 'closed','opened'){
            & $adb -s $Serial pull "/data/local/tmp/dawn-items-$kind-$pose-$width.png" "$testRoot/items-$kind-$pose-$width.png"
            Assert-Step 'FF1 chest render retrieval'
        }
    }
    }
    & $adb -s $Serial pull "/data/local/tmp/dawn-ff2-hospital-$width.png" "$testRoot/ff2-hospital-$width.png"
    Assert-Step 'FF2 hospital framing retrieval'
    foreach($priority in 'behind','front'){
        & $adb -s $Serial pull "/data/local/tmp/dawn-ff2-foreground-$priority-$width.png" "$testRoot/ff2-foreground-$priority-$width.png"
        Assert-Step 'FF2 native foreground occlusion retrieval'
    }
    foreach($id in 16,279){
        foreach($pose in 'closed','opened'){
            & $adb -s $Serial pull "/data/local/tmp/dawn-ff2-items-$id-$pose-$width.png" "$testRoot/ff2-items-$id-$pose-$width.png"
            Assert-Step 'FF2 chest render retrieval'
        }
    }
    & $adb -s $Serial pull "/data/local/tmp/dawn-ff2-items-layering-$width.png" "$testRoot/ff2-items-layering-$width.png"
    Assert-Step 'FF2 terrain chest and actor layering retrieval'
}
& $adb -s $Serial pull /data/local/tmp/dawn-ff2-native-composite.png "$testRoot/ff2-native-composite.png"
Assert-Step 'FF2 original native video composite retrieval'
