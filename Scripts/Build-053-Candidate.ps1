$ErrorActionPreference='Stop'
if ([string]::IsNullOrWhiteSpace($env:PIXELNAVIGATOR_KEYSTORE_PASSWORD)) {
    throw 'Set PIXELNAVIGATOR_KEYSTORE_PASSWORD before building a signed audit APK.'
}
if ([string]::IsNullOrWhiteSpace($env:PIXELNAVIGATOR_KEY_PASSWORD)) {
    $env:PIXELNAVIGATOR_KEY_PASSWORD = $env:PIXELNAVIGATOR_KEYSTORE_PASSWORD
}
$projectRoot=Split-Path $PSScriptRoot -Parent
Set-Location -LiteralPath $projectRoot
$env:JAVA_HOME=(Get-ChildItem -LiteralPath Tools/java -Directory | Select-Object -First 1).FullName
$taskPython=(Get-Command python -ErrorAction Stop).Source
function Assert-Step([string]$Name){if($LASTEXITCODE -ne 0){throw "$Name failed"}}
New-Item -ItemType Directory -Path build/ff3-nes-053,build/apk -Force | Out-Null
& Scripts/Compile-Helpers.ps1
Assert-Step 'Helper compilation'
$ui='com/chimeragaming/pixelnavigator/ui'
foreach($prefix in @('GameActionDialog','GameCoverView','GameListHome','TopPlaytimePage','RootRomDirectory','RomLibrarySetup','FinalFantasyIIIMods','SystemCardArtwork','NesBundledMaps')){
    Get-ChildItem -LiteralPath "Android/smali_classes3/$ui" -Filter "$prefix*.smali" | Copy-Item -Destination "build/app/smali_classes3/$ui" -Force
}
foreach($relative in @(
    'smali_classes2/com/chimeragaming/pixelnavigator/R$drawable.smali',
    'smali_classes3/com/chimeragaming/pixelnavigator/MainActivity.smali',
    'smali_classes3/com/chimeragaming/pixelnavigator/MainActivity$showFinalFantasyIIITracker$1.smali',
    'smali_classes3/com/chimeragaming/pixelnavigator/GameRegistry.smali',
    'smali_classes3/com/chimeragaming/pixelnavigator/GameRomDownloadCatalog.smali',
    'smali_classes3/com/chimeragaming/pixelnavigator/SystemRegistry.smali',
    'smali_classes3/com/chimeragaming/pixelnavigator/PixelNavigatorSettings.smali',
    'smali_classes11/com/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller.smali',
    'smali_classes11/com/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core.smali',
    'smali_classes11/com/chimeragaming/pixelnavigator/emulation/RetroArchLauncher.smali',
    'smali_classes13/com/chimeragaming/pixelnavigator/library/SystemRomFolderStore.smali',
    'smali_classes13/com/chimeragaming/pixelnavigator/library/GameRomDownloader.smali',
    'smali_classes13/com/chimeragaming/pixelnavigator/library/GameRomStore.smali',
    'smali_classes12/com/chimeragaming/pixelnavigator/assets/GameAssetPackStore.smali'
)){
    Copy-Item -LiteralPath "Android/$relative" -Destination "build/app/$relative" -Force
}
$game='smali_classes18/com/chimeragaming/pixelnavigator/games/finalfantasyiii'
New-Item -ItemType Directory -Path "build/app/$game" -Force | Out-Null
Get-ChildItem -LiteralPath "Android/$game" -Filter '*.smali' | Copy-Item -Destination "build/app/$game" -Force
foreach($relative in @('shared/nes_box_art/final_fantasy_iii_nes.png','shared/final_fantasy_iii_nes/waiting.png','shared/final_fantasy_iii_nes/native.zip','game_asset_packs.json')){
    $target=Join-Path 'build/app/assets' $relative
    New-Item -ItemType Directory -Path (Split-Path $target -Parent) -Force | Out-Null
    Copy-Item -LiteralPath "Assets/app-assets/$relative" -Destination $target -Force
}
Copy-Item -LiteralPath Assets/android-res/drawable-nodpi/system_nes.png -Destination build/app/res/drawable-nodpi/system_nes.png -Force
Copy-Item -LiteralPath Assets/android-res/values/public.xml -Destination build/app/res/values/public.xml -Force
Copy-Item -LiteralPath Android/AndroidManifest.xml -Destination build/app/AndroidManifest.xml -Force
& $taskPython -X utf8 Scripts/Stage-StartupAssets.py build/app
Assert-Step 'Startup staging'
& "$env:JAVA_HOME/bin/java.exe" -jar Tools/apktool.jar b build/app -p Tools/framework -o build/apk/PixelNavigator_0.5.3_unsigned.apk
Assert-Step 'APK assembly'
& $taskPython -X utf8 Scripts/Verify-DragonQuarter-Apk.py build/apk/PixelNavigator_0.5.3_unsigned.apk
Assert-Step 'Dragon Quarter gate'
& $taskPython -X utf8 Scripts/Verify-OnDemand-Maps.py build/apk/PixelNavigator_0.5.3_unsigned.apk
Assert-Step 'Download gate'
& Tools/android-build-tools/android-15/zipalign.exe -f -P 16 4 build/apk/PixelNavigator_0.5.3_unsigned.apk build/apk/PixelNavigator_0.5.3_aligned.apk
Assert-Step 'Alignment'
& Tools/android-build-tools/android-15/apksigner.bat sign --v4-signing-enabled false --ks Tools/signing/PixelNavigator.jks --ks-key-alias recovery --ks-pass env:PIXELNAVIGATOR_KEYSTORE_PASSWORD --key-pass env:PIXELNAVIGATOR_KEY_PASSWORD --out build/apk/PixelNavigator_0.5.3_candidate_signed.apk build/apk/PixelNavigator_0.5.3_aligned.apk
Assert-Step 'Signature'
& Tools/android-build-tools/android-15/apksigner.bat verify --verbose build/apk/PixelNavigator_0.5.3_candidate_signed.apk
Assert-Step 'Signature verification'
& Tools/android-build-tools/android-15/zipalign.exe -c -P 16 4 build/apk/PixelNavigator_0.5.3_candidate_signed.apk
Assert-Step 'Signed alignment'
& Scripts/Verify-Ownership.ps1 -ApkPath build/apk/PixelNavigator_0.5.3_candidate_signed.apk
Assert-Step 'Ownership gate'
