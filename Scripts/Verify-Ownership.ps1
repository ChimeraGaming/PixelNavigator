param([string]$ApkPath)
$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path $PSScriptRoot -Parent
$copyright = 'Copyright © 2026 ChimeraGaming. All rights reserved.'
$identifier = 'ChimeraGaming:PixelNavigator:2026:db15ff38-603f-4a51-8a8e-51425225cb20'
$record = Get-Content -LiteralPath "$PSScriptRoot/ownership-baseline.json" -Raw -Encoding UTF8 | ConvertFrom-Json
if ($record.identifier -cne $identifier -or $record.copyright -cne $copyright) {
    throw 'The ownership baseline was altered.'
}
foreach ($file in $record.protectedFiles) {
    $path = Join-Path $projectRoot $file.path
    if (-not (Test-Path -LiteralPath $path) -or
        (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash -ine $file.sha256) {
        throw "Ownership protection failed: $($file.path) is missing or altered."
    }
}
$source = Get-Content -LiteralPath "$projectRoot/Android/source/com/chimeragaming/pixelnavigator/ui/Ownership.java" -Raw -Encoding UTF8
$smali = Get-Content -LiteralPath "$projectRoot/Android/smali_classes3/com/chimeragaming/pixelnavigator/ui/Ownership.smali" -Raw -Encoding UTF8
$smali = $smali.Replace('\u00a9', '©').Replace('\u00A9', '©')
foreach ($text in @($source, $smali)) {
    if (-not $text.Contains($copyright) -or -not $text.Contains($identifier)) {
        throw 'The internal code ownership constants are missing or altered.'
    }
}
[xml]$manifest = Get-Content -LiteralPath "$projectRoot/Android/AndroidManifest.xml" -Raw -Encoding UTF8
$ns = 'http://schemas.android.com/apk/res/android'
$marker = @($manifest.manifest.application.'meta-data' | Where-Object {
    $_.GetAttribute('name', $ns) -ceq 'com.chimeragaming.pixelnavigator.ownership'
})
if ($marker.Count -ne 1 -or $marker[0].GetAttribute('value', $ns) -cne $identifier) {
    throw 'The ownership manifest metadata is missing or altered.'
}
if ($ApkPath) {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $zip = [IO.Compression.ZipFile]::OpenRead((Resolve-Path -LiteralPath $ApkPath).Path)
    try {
        $asset = $zip.GetEntry('assets/ownership.json')
        if (-not $asset) { throw 'The APK ownership asset is missing.' }
        $reader = [IO.StreamReader]::new($asset.Open(), [Text.Encoding]::UTF8)
        try { $json = $reader.ReadToEnd() | ConvertFrom-Json } finally { $reader.Dispose() }
        if ($json.owner -cne 'ChimeraGaming' -or $json.copyright -cne $copyright -or $json.identifier -cne $identifier) {
            throw 'The APK ownership asset was altered.'
        }
        $codeFound = $false
        $manifestFound = $false
        foreach ($entry in $zip.Entries) {
            if ($entry.FullName -notmatch '^classes\d*\.dex$|^AndroidManifest\.xml$') { continue }
            $stream = $entry.Open()
            $buffer = [IO.MemoryStream]::new()
            try { $stream.CopyTo($buffer); $bytes = $buffer.ToArray() }
            finally { $stream.Dispose(); $buffer.Dispose() }
            $utf8 = [Text.Encoding]::UTF8.GetString($bytes)
            if ($entry.FullName -eq 'AndroidManifest.xml') {
                $manifestFound = $utf8.Contains($identifier) -or [Text.Encoding]::Unicode.GetString($bytes).Contains($identifier)
            } elseif ($utf8.Contains('Lcom/chimeragaming/pixelnavigator/ui/Ownership;') -and
                $utf8.Contains($copyright) -and $utf8.Contains($identifier)) {
                $codeFound = $true
            }
        }
        if (-not $codeFound) { throw 'The compiled ownership class or constants are missing from the APK.' }
        if (-not $manifestFound) { throw 'The ownership identifier is missing from the APK manifest.' }
    } finally { $zip.Dispose() }
    Write-Output 'Verified packaged ChimeraGaming ownership markers.'
} else {
    Write-Output 'Verified source ChimeraGaming ownership markers and protected file hashes.'
}
