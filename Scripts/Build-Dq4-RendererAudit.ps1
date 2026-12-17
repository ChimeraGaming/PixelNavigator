$ErrorActionPreference='Stop'
if ([string]::IsNullOrWhiteSpace($env:PIXELNAVIGATOR_KEYSTORE_PASSWORD)) {
    throw 'Set PIXELNAVIGATOR_KEYSTORE_PASSWORD before building a signed audit APK.'
}
if ([string]::IsNullOrWhiteSpace($env:PIXELNAVIGATOR_KEY_PASSWORD)) {
    $env:PIXELNAVIGATOR_KEY_PASSWORD = $env:PIXELNAVIGATOR_KEYSTORE_PASSWORD
}
$projectRoot=Split-Path $PSScriptRoot -Parent
Set-Location -LiteralPath $projectRoot
$taskRoot='build/dq4-ps1-053/renderer-setup-audit'
$taskJava='Tools/java/jdk-17.0.20.1+1/bin'
$env:JAVA_HOME=Join-Path $projectRoot 'Tools/java/jdk-17.0.20.1+1'
$taskPlatform='Tools/android-platform/android-35/android.jar'
New-Item -ItemType Directory -Path "$taskRoot/classes","$taskRoot/dex" -Force | Out-Null
function Check([string]$step){if($LASTEXITCODE -ne 0){throw "$step failed"}}
@'
<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="com.chimeragaming.pixelnavigator.dq4rendererfixture" android:versionCode="1" android:versionName="1">
 <uses-sdk android:minSdkVersion="26" android:targetSdkVersion="35"/>
 <application android:label="PixelNavigator renderer audit" android:hasCode="true">
  <provider android:name="com.chimeragaming.pixelnavigator.ui.Dq4RendererSetupAudit$Provider" android:authorities="com.chimeragaming.pixelnavigator.dq4rendererfixture.documents" android:exported="true" android:permission="android.permission.MANAGE_DOCUMENTS" android:grantUriPermissions="true"/>
 </application>
 <instrumentation android:name="com.chimeragaming.pixelnavigator.ui.Dq4RendererSetupAudit" android:targetPackage="com.chimeragaming.pixelnavigator.dq4rendererfixture" android:functionalTest="true"/>
</manifest>
'@ | Set-Content -LiteralPath "$taskRoot/AndroidManifest.xml" -Encoding utf8NoBOM
& "$taskJava/javac.exe" -encoding UTF-8 --release 8 -classpath "$taskPlatform;build/about/classes" -d "$taskRoot/classes" Android/source/com/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy.java Android/source/com/chimeragaming/pixelnavigator/ui/Dq4RendererSetup.java Android/source/com/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess.java Scripts/tests/device/Dq4RendererSetupAudit.java
Check 'SAF audit compilation'
& "$taskJava/jar.exe" cf "$taskRoot/audit.jar" -C "$taskRoot/classes" .
Check 'SAF audit archive'
& "$taskJava/java.exe" -cp Tools/android-build-tools/android-15/lib/d8.jar com.android.tools.r8.D8 --min-api 26 --lib $taskPlatform --output "$taskRoot/dex" "$taskRoot/audit.jar"
Check 'SAF audit DEX'
& Tools/android-build-tools/android-15/aapt2.exe link -o "$taskRoot/unsigned.apk" --manifest "$taskRoot/AndroidManifest.xml" -I $taskPlatform
Check 'SAF audit package'
Add-Type -AssemblyName System.IO.Compression.FileSystem
$taskZip=[IO.Compression.ZipFile]::Open((Join-Path $projectRoot "$taskRoot/unsigned.apk"),[IO.Compression.ZipArchiveMode]::Update)
try{[IO.Compression.ZipFileExtensions]::CreateEntryFromFile($taskZip,(Join-Path $projectRoot "$taskRoot/dex/classes.dex"),'classes.dex') | Out-Null}finally{$taskZip.Dispose()}
& Tools/android-build-tools/android-15/zipalign.exe -f 4 "$taskRoot/unsigned.apk" "$taskRoot/aligned.apk"
Check 'SAF audit alignment'
& Tools/android-build-tools/android-15/apksigner.bat sign --v4-signing-enabled false --ks Tools/signing/PixelNavigator.jks --ks-key-alias recovery --ks-pass env:PIXELNAVIGATOR_KEYSTORE_PASSWORD --key-pass env:PIXELNAVIGATOR_KEY_PASSWORD --out "$taskRoot/audit.apk" "$taskRoot/aligned.apk"
Check 'SAF audit signature'
Write-Output "Private fixture audit APK: $taskRoot/audit.apk"
