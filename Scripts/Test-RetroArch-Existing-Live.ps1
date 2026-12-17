param([string]$Serial=$env:ANDROID_SERIAL,[switch]$SeedMissing)
$ErrorActionPreference='Stop'
if ([string]::IsNullOrWhiteSpace($Serial)) { throw 'Pass -Serial or set ANDROID_SERIAL before running the live audit.' }
if ([string]::IsNullOrWhiteSpace($env:PIXELNAVIGATOR_KEYSTORE_PASSWORD)) {
    throw 'Set PIXELNAVIGATOR_KEYSTORE_PASSWORD before building a signed audit APK.'
}
if ([string]::IsNullOrWhiteSpace($env:PIXELNAVIGATOR_KEY_PASSWORD)) {
    $env:PIXELNAVIGATOR_KEY_PASSWORD = $env:PIXELNAVIGATOR_KEYSTORE_PASSWORD
}
$root=Split-Path $PSScriptRoot -Parent
$adb=Join-Path $root 'Tools/platform-tools/adb.exe'
$java=(Get-ChildItem "$root/Tools/java" -Directory | Select-Object -First 1).FullName
$platform=Join-Path $root 'Tools/android-platform/android-35/android.jar'
$buildTools=Join-Path $root 'Tools/android-build-tools/android-15'
$stage=Join-Path $root 'build/tests/retroarch-existing-live'
New-Item -ItemType Directory -Force "$stage/classes","$stage/dex" | Out-Null
function Assert-Step([string]$name){if($LASTEXITCODE -ne 0){throw "$name failed ($LASTEXITCODE)"}}
& "$java/bin/javac.exe" -encoding UTF-8 --release 8 -cp $platform -d "$stage/classes" "$PSScriptRoot/tests/device/RetroArchExistingConfigLiveTest.java"
Assert-Step 'Live test compilation'
$classes=@(Get-ChildItem "$stage/classes" -Filter '*.class' -Recurse | ForEach-Object FullName)
& "$java/bin/java.exe" -cp "$buildTools/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib $platform --output "$stage/dex" @classes
Assert-Step 'Live test DEX'
@'
<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="com.chimeragaming.pixelnavigator.existingconfigtest" android:versionCode="1" android:versionName="1">
<uses-sdk android:minSdkVersion="26" android:targetSdkVersion="35" />
<application android:label="PixelNavigator config verification" android:hasCode="true" />
<instrumentation android:name="com.chimeragaming.pixelnavigator.livetest.RetroArchExistingConfigLiveTest" android:targetPackage="com.chimeragaming.pixelnavigator" android:functionalTest="true" />
</manifest>
'@ | Set-Content "$stage/AndroidManifest.xml" -Encoding utf8
& "$buildTools/aapt.exe" package -f -M "$stage/AndroidManifest.xml" -I $platform -F "$stage/unsigned.apk"
Assert-Step 'Live test packaging'
Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip=[IO.Compression.ZipFile]::Open("$stage/unsigned.apk",[IO.Compression.ZipArchiveMode]::Update)
try{[IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip,"$stage/dex/classes.dex",'classes.dex') | Out-Null}finally{$zip.Dispose()}
& "$buildTools/zipalign.exe" -f -P 16 4 "$stage/unsigned.apk" "$stage/aligned.apk"
Assert-Step 'Live test alignment'
$env:JAVA_HOME=$java
& "$buildTools/apksigner.bat" sign --v4-signing-enabled false --ks "$root/Tools/signing/PixelNavigator.jks" --ks-key-alias recovery --ks-pass env:PIXELNAVIGATOR_KEYSTORE_PASSWORD --key-pass env:PIXELNAVIGATOR_KEY_PASSWORD --out "$stage/test.apk" "$stage/aligned.apk"
Assert-Step 'Live test signing'
& $adb -s $Serial install -r "$stage/test.apk"
Assert-Step 'Live test installation'
try {
    $extra=@();if($SeedMissing){$extra=@('-e','seed_missing','true')}
    $output=& $adb -s $Serial shell am instrument -w @extra com.chimeragaming.pixelnavigator.existingconfigtest/com.chimeragaming.pixelnavigator.livetest.RetroArchExistingConfigLiveTest
    $output | Tee-Object "$stage/result.txt" | Write-Output
    Assert-Step 'Live instrumentation'
    if(-not ($output -match 'INSTRUMENTATION_RESULT: result=PASS:')){throw 'Existing configuration live test did not pass'}
}finally{& $adb -s $Serial uninstall com.chimeragaming.pixelnavigator.existingconfigtest}
