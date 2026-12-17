$ErrorActionPreference = 'Stop'
if ([string]::IsNullOrWhiteSpace($env:PIXELNAVIGATOR_KEYSTORE_PASSWORD)) {
    throw 'Set PIXELNAVIGATOR_KEYSTORE_PASSWORD before building a signed audit APK.'
}
if ([string]::IsNullOrWhiteSpace($env:PIXELNAVIGATOR_KEY_PASSWORD)) {
    $env:PIXELNAVIGATOR_KEY_PASSWORD = $env:PIXELNAVIGATOR_KEYSTORE_PASSWORD
}
$projectRoot = Split-Path $PSScriptRoot -Parent
$auditRoot = Join-Path $projectRoot 'build/pool-radiance-nes-053/private-display-audit'
$javaRoot = Join-Path $projectRoot 'Tools/java/jdk-17.0.20.1+1'
$env:JAVA_HOME = $javaRoot
$platform = Join-Path $projectRoot 'Tools/android-platform/android-35/android.jar'
$buildTools = Join-Path $projectRoot 'Tools/android-build-tools/android-15'
New-Item -ItemType Directory -Path "$auditRoot/classes","$auditRoot/dex" -Force | Out-Null
$source = @((Join-Path $projectRoot 'Scripts/tests/device/PoolRadianceCandidateAudit.java')) + @(Get-ChildItem -LiteralPath "$projectRoot/Android/source/com/chimeragaming/pixelnavigator/games/poolradiance" -Filter '*.java' | ForEach-Object FullName)
& "$javaRoot/bin/javac.exe" --release 8 -encoding UTF-8 -classpath "$platform;$projectRoot/build/about/classes;$projectRoot/build/about/stubs" -d "$auditRoot/classes" @source
if ($LASTEXITCODE -ne 0) { throw 'Private crawler audit compilation failed' }
& "$javaRoot/bin/jar.exe" cf "$auditRoot/audit.jar" -C "$auditRoot/classes" .
& "$javaRoot/bin/java.exe" -cp "$buildTools/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib $platform --classpath "$projectRoot/build/about/about-page.jar" --output "$auditRoot/dex" "$auditRoot/audit.jar"
if ($LASTEXITCODE -ne 0) { throw 'Private crawler audit DEX failed' }
$manifest = '<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="com.chimeragaming.pixelnavigator.crawlerpoolaudit"><uses-sdk android:minSdkVersion="26" android:targetSdkVersion="35"/><application android:label="Native Audit" android:debuggable="true"/><instrumentation android:name="com.chimeragaming.pixelnavigator.crawlerpoolaudit.PoolRadianceCandidateAudit" android:targetPackage="com.chimeragaming.pixelnavigator" android:functionalTest="true"/></manifest>'
[IO.File]::WriteAllText("$auditRoot/AndroidManifest.xml",$manifest,[Text.UTF8Encoding]::new($false))
& "$buildTools/aapt2.exe" link -o "$auditRoot/unsigned.apk" --manifest "$auditRoot/AndroidManifest.xml" -I $platform
if ($LASTEXITCODE -ne 0) { throw 'Private crawler resource link failed' }
Add-Type -AssemblyName System.IO.Compression.FileSystem
$archive = [IO.Compression.ZipFile]::Open("$auditRoot/unsigned.apk",[IO.Compression.ZipArchiveMode]::Update)
try {
 [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive,"$auditRoot/dex/classes.dex",'classes.dex') | Out-Null
 $candidate = "$projectRoot/build/pool-radiance-nes-053/asset-candidate"
 Get-ChildItem -LiteralPath "$candidate/maps","$candidate/battle","$candidate/world" -File -Recurse | ForEach-Object { $relative = [IO.Path]::GetRelativePath($candidate,$_.FullName).Replace('\','/'); [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive,$_.FullName,"assets/games/pool_of_radiance_nes/$relative") | Out-Null }
 [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive,"$candidate/waiting.png",'assets/shared/pool_of_radiance_nes/waiting.png') | Out-Null
 [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive,"$projectRoot/Assets/app-assets/shared/might_and_magic_nes/battledex_frame.png",'assets/shared/might_and_magic_nes/battledex_frame.png') | Out-Null
 [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive,"$projectRoot/build/pool-radiance-nes-053/AD&D Pool of Radiance (U).nes",'assets/fixtures/original.nes') | Out-Null
 foreach($capture in @('slums-13-2','slums-native-orc-battle','slums-native-auto-outcome-2')) { foreach($suffix in @('ram.bin','sram.bin')) { [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive,"$projectRoot/build/pool-radiance-nes-053/native-session-1/$capture.$suffix","assets/fixtures/$capture.$suffix") | Out-Null } }
 foreach($capture in @('secret-uncollected','secret-after-take-menu')) { foreach($suffix in @('ram.bin','sram.bin')) { [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive,"$projectRoot/build/pool-radiance-nes-053/native-session-2/$capture.$suffix","assets/fixtures/$capture.$suffix") | Out-Null } }
} finally { $archive.Dispose() }
& "$buildTools/zipalign.exe" -f 4 "$auditRoot/unsigned.apk" "$auditRoot/aligned.apk"
if ($LASTEXITCODE -ne 0) { throw 'Private crawler alignment failed' }
& "$buildTools/apksigner.bat" sign --ks "$projectRoot/Tools/signing/PixelNavigator.jks" --ks-key-alias recovery --ks-pass env:PIXELNAVIGATOR_KEYSTORE_PASSWORD --key-pass env:PIXELNAVIGATOR_KEY_PASSWORD --out "$auditRoot/audit.apk" "$auditRoot/aligned.apk"
if ($LASTEXITCODE -ne 0) { throw 'Private crawler signing failed' }
Write-Output "Private audit: $auditRoot/audit.apk"
