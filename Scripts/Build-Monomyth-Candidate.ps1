param([ValidatePattern('^[A-Za-z0-9_]+$')][string]$OutputTag='Monomyth',[ValidatePattern('^[0-9]+(\.[0-9]+){2,3}$')][string]$Version='0.5.2.1')
$ErrorActionPreference='Stop'
if ([string]::IsNullOrWhiteSpace($env:PIXELNAVIGATOR_KEYSTORE_PASSWORD)) {
    throw 'Set PIXELNAVIGATOR_KEYSTORE_PASSWORD before building a signed audit APK.'
}
if ([string]::IsNullOrWhiteSpace($env:PIXELNAVIGATOR_KEY_PASSWORD)) {
    $env:PIXELNAVIGATOR_KEY_PASSWORD = $env:PIXELNAVIGATOR_KEYSTORE_PASSWORD
}
$projectRoot=Split-Path $PSScriptRoot -Parent
Set-Location -LiteralPath $projectRoot
[xml]$taskManifest=Get-Content -LiteralPath Android/AndroidManifest.xml -Raw
$taskExpectedName=$taskManifest.manifest.GetAttribute('versionName','http://schemas.android.com/apk/res/android')
$taskExpectedCode=$taskManifest.manifest.GetAttribute('versionCode','http://schemas.android.com/apk/res/android')
if($taskExpectedName -ne $Version -or $taskExpectedCode -notmatch '^[1-9][0-9]*$'){throw 'Requested build version does not match the Android manifest'}
$env:JAVA_HOME=(Get-ChildItem -LiteralPath Tools/java -Directory | Select-Object -First 1).FullName
$taskPython=(Get-Command python -ErrorAction Stop).Source
function Check([string]$name){if($LASTEXITCODE -ne 0){throw "$name failed"}}
New-Item -ItemType Directory -Path build/monomyth-053,build/apk -Force | Out-Null
& Scripts/Compile-Helpers.ps1
Check 'Helper compilation'
$taskFiles=Get-Content -LiteralPath Scripts/monomyth-build-files.json -Raw | ConvertFrom-Json
foreach($taskPattern in $taskFiles){
    if($taskPattern.Contains('..') -or -not $taskPattern.EndsWith('.smali')){throw 'Invalid Monomyth staging pattern'}
    $taskFolder=Split-Path $taskPattern -Parent
    $taskFilter=Split-Path $taskPattern -Leaf
    $taskMatches=@(Get-ChildItem -LiteralPath (Join-Path Android $taskFolder) -Filter $taskFilter -File)
    if($taskMatches.Count -eq 0){throw "No compiled files for $taskPattern"}
    $taskTarget=Join-Path build/app $taskFolder
    New-Item -ItemType Directory -Path $taskTarget -Force | Out-Null
    $taskMatches | Copy-Item -Destination $taskTarget -Force
}
foreach($taskRelative in @('shared/gba_box_art/pokemon_monomyth.jpg','shared/pokemon_monomyth/waiting.png','game_asset_packs.json')){
    $taskTarget=Join-Path build/app/assets $taskRelative
    New-Item -ItemType Directory -Path (Split-Path $taskTarget -Parent) -Force | Out-Null
    Copy-Item -LiteralPath (Join-Path Assets/app-assets $taskRelative) -Destination $taskTarget -Force
}
$taskOldCover=Join-Path $projectRoot 'build/app/assets/shared/gba_box_art/pokemon_monomyth.png'
if(Test-Path -LiteralPath $taskOldCover){Remove-Item -LiteralPath $taskOldCover -Force}
Copy-Item -LiteralPath Assets/android-res/drawable-nodpi/game_pokemon_monomyth.png -Destination build/app/res/drawable-nodpi/game_pokemon_monomyth.png -Force
Copy-Item -LiteralPath Assets/android-res/values/public.xml -Destination build/app/res/values/public.xml -Force
Copy-Item -LiteralPath Android/AndroidManifest.xml -Destination build/app/AndroidManifest.xml -Force
Copy-Item -LiteralPath Android/apktool.yml -Destination build/app/apktool.yml -Force
& $taskPython -X utf8 Scripts/Stage-StartupAssets.py build/app
Check 'Startup staging'
$taskApk='build/apk/PixelNavigator_'+$Version+'_'+$OutputTag
& "$env:JAVA_HOME/bin/java.exe" -jar Tools/apktool.jar b build/app -p Tools/framework -o "${taskApk}_unsigned.apk"
Check 'APK assembly'
& $taskPython -X utf8 Scripts/Verify-DragonQuarter-Apk.py "${taskApk}_unsigned.apk"
Check 'Dragon Quarter gate'
& $taskPython -X utf8 Scripts/Verify-OnDemand-Maps.py "${taskApk}_unsigned.apk"
Check 'Download gate'
& Tools/android-build-tools/android-15/zipalign.exe -f -P 16 4 "${taskApk}_unsigned.apk" "${taskApk}_aligned.apk"
Check 'Alignment'
& Tools/android-build-tools/android-15/apksigner.bat sign --v4-signing-enabled false --ks Tools/signing/PixelNavigator.jks --ks-key-alias recovery --ks-pass env:PIXELNAVIGATOR_KEYSTORE_PASSWORD --key-pass env:PIXELNAVIGATOR_KEY_PASSWORD --out "${taskApk}_candidate_signed.apk" "${taskApk}_aligned.apk"
Check 'Signature'
& Tools/android-build-tools/android-15/apksigner.bat verify --verbose "${taskApk}_candidate_signed.apk"
Check 'Signature verification'
& Tools/android-build-tools/android-15/zipalign.exe -c -P 16 4 "${taskApk}_candidate_signed.apk"
Check 'Signed alignment'
& Scripts/Verify-Ownership.ps1 -ApkPath "${taskApk}_candidate_signed.apk"
Check 'Ownership gate'
$taskMetadata=& Tools/android-build-tools/android-15/aapt2.exe dump badging "${taskApk}_candidate_signed.apk"
Check 'Packaged version inspection'
$taskPackage=$taskMetadata | Select-Object -First 1
if(-not $taskPackage.Contains("versionName='$taskExpectedName'") -or -not $taskPackage.Contains("versionCode='$taskExpectedCode'")){throw "Packaged version does not match the manifest: $taskPackage"}
Write-Output "Verified APK version $taskExpectedName (code $taskExpectedCode)."
