param(
    [Parameter(Mandatory=$true)][string]$Source,
    [Parameter(Mandatory=$true)][string]$InstrumentationClass,
    [Parameter(Mandatory=$true)][string]$OutputRoot
)
$ErrorActionPreference = 'Stop'
if ([string]::IsNullOrWhiteSpace($env:PIXELNAVIGATOR_KEYSTORE_PASSWORD)) {
    throw 'Set PIXELNAVIGATOR_KEYSTORE_PASSWORD before building a signed audit APK.'
}
if ([string]::IsNullOrWhiteSpace($env:PIXELNAVIGATOR_KEY_PASSWORD)) {
    $env:PIXELNAVIGATOR_KEY_PASSWORD = $env:PIXELNAVIGATOR_KEYSTORE_PASSWORD
}
$projectRoot = Split-Path $PSScriptRoot -Parent
$auditRoot = [IO.Path]::GetFullPath((Join-Path $projectRoot $OutputRoot))
$buildRoot = [IO.Path]::GetFullPath((Join-Path $projectRoot 'build')) + [IO.Path]::DirectorySeparatorChar
if (-not $auditRoot.StartsWith($buildRoot,[StringComparison]::OrdinalIgnoreCase)) { throw 'Audit output must stay inside build' }
if ($InstrumentationClass -notmatch '^[a-zA-Z0-9_.]+$') { throw 'Invalid instrumentation class' }
$javaRoot = (Get-ChildItem -LiteralPath "$projectRoot/Tools/java" -Directory | Select-Object -First 1).FullName
$env:JAVA_HOME = $javaRoot
$platform = Join-Path $projectRoot 'Tools/android-platform/android-35/android.jar'
$buildTools = Join-Path $projectRoot 'Tools/android-build-tools/android-15'
New-Item -ItemType Directory -Path "$auditRoot/classes","$auditRoot/dex" -Force | Out-Null
& "$javaRoot/bin/javac.exe" --release 8 -encoding UTF-8 -classpath $platform -d "$auditRoot/classes" (Join-Path $projectRoot $Source)
if ($LASTEXITCODE -ne 0) { throw 'Audit Java compilation failed' }
& "$javaRoot/bin/jar.exe" cf "$auditRoot/audit.jar" -C "$auditRoot/classes" .
& "$javaRoot/bin/java.exe" -cp "$buildTools/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib $platform --output "$auditRoot/dex" "$auditRoot/audit.jar"
if ($LASTEXITCODE -ne 0) { throw 'Audit DEX compilation failed' }
$package = $InstrumentationClass.Substring(0,$InstrumentationClass.LastIndexOf('.'))
$manifest = '<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="'+$package+'"><uses-sdk android:minSdkVersion="26" android:targetSdkVersion="35"/><application android:label="Native Audit" android:debuggable="true"/><instrumentation android:name="'+$InstrumentationClass+'" android:targetPackage="com.chimeragaming.pixelnavigator" android:functionalTest="true"/></manifest>'
[IO.File]::WriteAllText("$auditRoot/AndroidManifest.xml",$manifest,[Text.UTF8Encoding]::new($false))
& "$buildTools/aapt2.exe" link -o "$auditRoot/unsigned.apk" --manifest "$auditRoot/AndroidManifest.xml" -I $platform
if ($LASTEXITCODE -ne 0) { throw 'Audit resource link failed' }
Add-Type -AssemblyName System.IO.Compression.FileSystem
$archive = [IO.Compression.ZipFile]::Open("$auditRoot/unsigned.apk",[IO.Compression.ZipArchiveMode]::Update)
try { [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive,"$auditRoot/dex/classes.dex",'classes.dex') | Out-Null } finally { $archive.Dispose() }
& "$buildTools/zipalign.exe" -f 4 "$auditRoot/unsigned.apk" "$auditRoot/aligned.apk"
if ($LASTEXITCODE -ne 0) { throw 'Audit alignment failed' }
& "$buildTools/apksigner.bat" sign --ks "$projectRoot/Tools/signing/PixelNavigator.jks" --ks-key-alias recovery --ks-pass env:PIXELNAVIGATOR_KEYSTORE_PASSWORD --key-pass env:PIXELNAVIGATOR_KEY_PASSWORD --out "$auditRoot/audit.apk" "$auditRoot/aligned.apk"
if ($LASTEXITCODE -ne 0) { throw 'Audit signing failed' }
Write-Output "Private audit: $auditRoot/audit.apk"
