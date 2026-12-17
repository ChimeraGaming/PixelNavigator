$ErrorActionPreference='Stop'
if ([string]::IsNullOrWhiteSpace($env:PIXELNAVIGATOR_KEYSTORE_PASSWORD)) {
    throw 'Set PIXELNAVIGATOR_KEYSTORE_PASSWORD before building a signed audit APK.'
}
if ([string]::IsNullOrWhiteSpace($env:PIXELNAVIGATOR_KEY_PASSWORD)) {
    $env:PIXELNAVIGATOR_KEY_PASSWORD = $env:PIXELNAVIGATOR_KEYSTORE_PASSWORD
}
$projectRoot=Split-Path $PSScriptRoot -Parent
Set-Location -LiteralPath $projectRoot
$taskJava=(Get-ChildItem -LiteralPath 'Tools/java' -Directory | Select-Object -First 1).FullName
$env:JAVA_HOME=$taskJava
$taskAudit=[IO.Path]::GetFullPath((Join-Path $projectRoot 'build/hotfix-0521/device-audit'))
$taskPlatform=Join-Path $projectRoot 'Tools/android-platform/android-35/android.jar'
New-Item -ItemType Directory -Path $taskAudit -Force | Out-Null
$taskConfined=$taskAudit+[IO.Path]::DirectorySeparatorChar
foreach($taskChild in @('classes','dex')){
    $taskPath=[IO.Path]::GetFullPath((Join-Path $taskAudit $taskChild))
    if(-not $taskPath.StartsWith($taskConfined,[StringComparison]::OrdinalIgnoreCase)){throw 'Private audit cleanup escapes owned directory'}
    if(Test-Path -LiteralPath $taskPath){Remove-Item -LiteralPath $taskPath -Recurse -Force}
    New-Item -ItemType Directory -Path $taskPath -Force | Out-Null
}
function Check([string]$name){if($LASTEXITCODE -ne 0){throw "$name failed"}}
$taskManifest=@(
'<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="com.chimeragaming.pixelnavigator.hotfixaudit" android:versionCode="1" android:versionName="1">',
'<uses-sdk android:minSdkVersion="28" android:targetSdkVersion="35" />',
'<application android:label="PixelNavigator offline hotfix audit" android:hasCode="true" />',
'<instrumentation android:name="com.chimeragaming.pixelnavigator.hotfixaudit.HotfixUpdateAudit" android:targetPackage="com.chimeragaming.pixelnavigator" android:functionalTest="true" />',
'</manifest>')
[IO.File]::WriteAllLines((Join-Path $taskAudit 'AndroidManifest.xml'),$taskManifest,[Text.UTF8Encoding]::new($false))
& "$taskJava/bin/javac.exe" -encoding UTF-8 --release 8 -classpath $taskPlatform -d "$taskAudit/classes" 'Scripts/tests/device/HotfixUpdateAudit.java'
Check 'Hotfix audit compile'
& "$taskJava/bin/jar.exe" cf "$taskAudit/probe.jar" -C "$taskAudit/classes" .
Check 'Hotfix audit jar'
& "$taskJava/bin/java.exe" -cp 'Tools/android-build-tools/android-15/lib/d8.jar' com.android.tools.r8.D8 --min-api 28 --lib $taskPlatform --output "$taskAudit/dex" "$taskAudit/probe.jar"
Check 'Hotfix audit dex'
& 'Tools/android-build-tools/android-15/aapt2.exe' link -o "$taskAudit/unsigned.apk" --manifest "$taskAudit/AndroidManifest.xml" -I $taskPlatform
Check 'Hotfix audit package'
Add-Type -AssemblyName System.IO.Compression.FileSystem
$taskZip=[IO.Compression.ZipFile]::Open((Join-Path $taskAudit 'unsigned.apk'),[IO.Compression.ZipArchiveMode]::Update)
try{[IO.Compression.ZipFileExtensions]::CreateEntryFromFile($taskZip,(Join-Path $taskAudit 'dex/classes.dex'),'classes.dex')|Out-Null}finally{$taskZip.Dispose()}
& 'Tools/android-build-tools/android-15/zipalign.exe' -f 4 "$taskAudit/unsigned.apk" "$taskAudit/aligned.apk"
Check 'Hotfix audit alignment'
& 'Tools/android-build-tools/android-15/apksigner.bat' sign --v4-signing-enabled false --ks 'Tools/signing/PixelNavigator.jks' --ks-key-alias recovery --ks-pass env:PIXELNAVIGATOR_KEYSTORE_PASSWORD --key-pass env:PIXELNAVIGATOR_KEY_PASSWORD --out "$taskAudit/audit.apk" "$taskAudit/aligned.apk"
Check 'Hotfix audit sign'
& 'Tools/android-build-tools/android-15/apksigner.bat' verify --verbose "$taskAudit/audit.apk"
Check 'Hotfix audit signature verification'
Get-FileHash -LiteralPath "$taskAudit/audit.apk" -Algorithm SHA256