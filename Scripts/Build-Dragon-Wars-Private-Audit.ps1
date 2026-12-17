$ErrorActionPreference = 'Stop'
if ([string]::IsNullOrWhiteSpace($env:PIXELNAVIGATOR_KEYSTORE_PASSWORD)) {
    throw 'Set PIXELNAVIGATOR_KEYSTORE_PASSWORD before building a signed audit APK.'
}
if ([string]::IsNullOrWhiteSpace($env:PIXELNAVIGATOR_KEY_PASSWORD)) {
    $env:PIXELNAVIGATOR_KEY_PASSWORD = $env:PIXELNAVIGATOR_KEYSTORE_PASSWORD
}
$projectRoot = Split-Path $PSScriptRoot -Parent
$auditRoot = Join-Path $projectRoot 'build/dragon-wars-nes-053/private-display-audit'
$javaRoot = Join-Path $projectRoot 'Tools/java/jdk-17.0.20.1+1'
$env:JAVA_HOME = $javaRoot
$platform = Join-Path $projectRoot 'Tools/android-platform/android-35/android.jar'
$buildTools = Join-Path $projectRoot 'Tools/android-build-tools/android-15'
New-Item -ItemType Directory -Path "$auditRoot/classes","$auditRoot/dex" -Force | Out-Null
$source = @((Join-Path $projectRoot 'Scripts/tests/device/DragonWarsCandidateAudit.java')) + @(Get-ChildItem -LiteralPath "$projectRoot/Android/source/com/chimeragaming/pixelnavigator/games/dragonwars" -Filter '*.java' | ForEach-Object FullName)
& "$javaRoot/bin/javac.exe" --release 8 -encoding UTF-8 -classpath "$platform;$projectRoot/build/about/classes;$projectRoot/build/about/stubs" -d "$auditRoot/classes" @source
if ($LASTEXITCODE -ne 0) { throw 'Private crawler audit compilation failed' }
& "$javaRoot/bin/jar.exe" cf "$auditRoot/audit.jar" -C "$auditRoot/classes" .
& "$javaRoot/bin/java.exe" -cp "$buildTools/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib $platform --classpath "$projectRoot/build/about/about-page.jar" --output "$auditRoot/dex" "$auditRoot/audit.jar"
if ($LASTEXITCODE -ne 0) { throw 'Private crawler audit DEX failed' }
$manifest = '<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="com.chimeragaming.pixelnavigator.dragonwarsaudit"><uses-sdk android:minSdkVersion="26" android:targetSdkVersion="35"/><application android:label="Native Audit" android:debuggable="true"/><instrumentation android:name="com.chimeragaming.pixelnavigator.dragonwarsaudit.DragonWarsCandidateAudit" android:targetPackage="com.chimeragaming.pixelnavigator" android:functionalTest="true"/></manifest>'
[IO.File]::WriteAllText("$auditRoot/AndroidManifest.xml",$manifest,[Text.UTF8Encoding]::new($false))
& "$buildTools/aapt2.exe" link -o "$auditRoot/unsigned.apk" --manifest "$auditRoot/AndroidManifest.xml" -I $platform
if ($LASTEXITCODE -ne 0) { throw 'Private crawler resource link failed' }
Add-Type -AssemblyName System.IO.Compression.FileSystem
$archive = [IO.Compression.ZipFile]::Open("$auditRoot/unsigned.apk",[IO.Compression.ZipArchiveMode]::Update)
try {
 [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive,"$auditRoot/dex/classes.dex",'classes.dex') | Out-Null
 $candidate = "$projectRoot/build/dragon-wars-nes-053/asset-candidate"
 Get-ChildItem -LiteralPath "$candidate/maps","$candidate/battle" -File -Recurse | ForEach-Object { $relative = [IO.Path]::GetRelativePath($candidate,$_.FullName).Replace('\','/'); [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive,$_.FullName,"assets/games/dragon_wars_nes/$relative") | Out-Null }
 [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive,"$candidate/waiting.png",'assets/shared/dragon_wars_nes/waiting.png') | Out-Null
 [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive,"$projectRoot/Assets/app-assets/shared/might_and_magic_nes/battledex_frame.png",'assets/shared/might_and_magic_nes/battledex_frame.png') | Out-Null
 [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive,"$projectRoot/build/dragon-wars-nes-053/Dragon Wars (USA) (Proto).nes",'assets/fixtures/original.nes') | Out-Null
 Get-ChildItem -LiteralPath "$projectRoot/build/dragon-wars-nes-053/private-fixtures" -File -Filter '*.bin' | ForEach-Object { [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive,$_.FullName,"assets/fixtures/$($_.Name)") | Out-Null }
} finally { $archive.Dispose() }
& "$buildTools/zipalign.exe" -f 4 "$auditRoot/unsigned.apk" "$auditRoot/aligned.apk"
if ($LASTEXITCODE -ne 0) { throw 'Private crawler alignment failed' }
& "$buildTools/apksigner.bat" sign --ks "$projectRoot/Tools/signing/PixelNavigator.jks" --ks-key-alias recovery --ks-pass env:PIXELNAVIGATOR_KEYSTORE_PASSWORD --key-pass env:PIXELNAVIGATOR_KEY_PASSWORD --out "$auditRoot/audit.apk" "$auditRoot/aligned.apk"
if ($LASTEXITCODE -ne 0) { throw 'Private crawler signing failed' }
Write-Output "Private audit: $auditRoot/audit.apk"
