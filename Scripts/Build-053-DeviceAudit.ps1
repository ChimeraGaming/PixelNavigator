$ErrorActionPreference='Stop'
if ([string]::IsNullOrWhiteSpace($env:ANDROID_SERIAL)) {
    throw 'Set ANDROID_SERIAL to the device selected for this audit.'
}
if ([string]::IsNullOrWhiteSpace($env:PIXELNAVIGATOR_KEYSTORE_PASSWORD)) {
    throw 'Set PIXELNAVIGATOR_KEYSTORE_PASSWORD before building a signed audit APK.'
}
if ([string]::IsNullOrWhiteSpace($env:PIXELNAVIGATOR_KEY_PASSWORD)) {
    $env:PIXELNAVIGATOR_KEY_PASSWORD = $env:PIXELNAVIGATOR_KEYSTORE_PASSWORD
}
$projectRoot=Split-Path $PSScriptRoot -Parent
Set-Location -LiteralPath $projectRoot
$taskJava=(Get-ChildItem Tools/java -Directory | Select-Object -First 1).FullName
$env:JAVA_HOME=$taskJava
$taskAudit='build/ff3-nes-053/device-audit'
$taskPlatform='Tools/android-platform/android-35/android.jar'
New-Item -ItemType Directory -Path "$taskAudit/classes","$taskAudit/dex" -Force | Out-Null
function Check([string]$name){if($LASTEXITCODE -ne 0){throw "$name failed"}}
@'
<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="com.chimeragaming.pixelnavigator.themeaudit" android:versionCode="1" android:versionName="1">
    <uses-sdk android:minSdkVersion="28" android:targetSdkVersion="35" />
    <application android:label="PixelNavigator NES audit" android:hasCode="true" />
    <instrumentation android:name="com.chimeragaming.pixelnavigator.themeaudit.NesIntegrationAudit" android:targetPackage="com.chimeragaming.pixelnavigator" android:functionalTest="true" />
    <instrumentation android:name="com.chimeragaming.pixelnavigator.themeaudit.NesSetupAudit" android:targetPackage="com.chimeragaming.pixelnavigator" android:functionalTest="true" />
    <instrumentation android:name="com.chimeragaming.pixelnavigator.themeaudit.FF3NativeRenderAudit" android:targetPackage="com.chimeragaming.pixelnavigator" android:functionalTest="true" />
    <instrumentation android:name="com.chimeragaming.pixelnavigator.themeaudit.ThemeCatalogAudit" android:targetPackage="com.chimeragaming.pixelnavigator" android:functionalTest="true" />
</manifest>
'@ | Set-Content -LiteralPath "$taskAudit/AndroidManifest.xml" -Encoding utf8NoBOM
& "$taskJava/bin/javac.exe" -encoding UTF-8 --release 8 -classpath $taskPlatform -d "$taskAudit/classes" Scripts/tests/device/NesIntegrationAudit.java Scripts/tests/device/NesSetupAudit.java Scripts/tests/device/ThemeCatalogAudit.java Scripts/tests/device/FF3NativeRenderAudit.java
Check 'Audit compile'
& "$taskJava/bin/jar.exe" cf "$taskAudit/probe.jar" -C "$taskAudit/classes" .
Check 'Audit jar'
& "$taskJava/bin/java.exe" -cp Tools/android-build-tools/android-15/lib/d8.jar com.android.tools.r8.D8 --min-api 29 --lib $taskPlatform --output "$taskAudit/dex" "$taskAudit/probe.jar"
Check 'Audit dex'
& Tools/android-build-tools/android-15/aapt2.exe link -o "$taskAudit/unsigned.apk" --manifest "$taskAudit/AndroidManifest.xml" -I $taskPlatform
Check 'Audit package'
Add-Type -AssemblyName System.IO.Compression.FileSystem
$taskZip=[IO.Compression.ZipFile]::Open((Join-Path (Get-Location) "$taskAudit/unsigned.apk"),[IO.Compression.ZipArchiveMode]::Update)
try{[IO.Compression.ZipFileExtensions]::CreateEntryFromFile($taskZip,(Join-Path (Get-Location) "$taskAudit/dex/classes.dex"),'classes.dex') | Out-Null}finally{$taskZip.Dispose()}
& Tools/android-build-tools/android-15/zipalign.exe -f 4 "$taskAudit/unsigned.apk" "$taskAudit/aligned.apk"
Check 'Audit alignment'
& Tools/android-build-tools/android-15/apksigner.bat sign --v4-signing-enabled false --ks Tools/signing/PixelNavigator.jks --ks-key-alias recovery --ks-pass env:PIXELNAVIGATOR_KEYSTORE_PASSWORD --key-pass env:PIXELNAVIGATOR_KEY_PASSWORD --out "$taskAudit/audit.apk" "$taskAudit/aligned.apk"
Check 'Audit sign'
& Tools/platform-tools/adb.exe -s $env:ANDROID_SERIAL install -r "$taskAudit/audit.apk"
Check 'Audit install'
