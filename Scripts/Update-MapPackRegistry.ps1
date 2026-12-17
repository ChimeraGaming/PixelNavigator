param([switch]$Check)
$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path $PSScriptRoot -Parent
$mapsRoot = [IO.Path]::GetFullPath((Join-Path $projectRoot 'Maps'))
$registryPath = Join-Path $projectRoot 'Assets/app-assets/game_asset_packs.json'
$registry = Get-Content -LiteralPath $registryPath -Raw -Encoding UTF8 | ConvertFrom-Json
$baseUrl = "https://raw.githubusercontent.com/ChimeraGaming/PixelNavigator/$($registry.branch)/"
Add-Type -AssemblyName System.IO.Compression.FileSystem
$updated = 0
$shardCount = 0
foreach ($pack in $registry.packs) {
    $contentChanged = $false
    [long]$installedBytes = 0
    foreach ($shard in $pack.shards) {
        if (-not $shard.url.StartsWith($baseUrl, [StringComparison]::Ordinal)) { throw "Unexpected map URL: $($shard.url)" }
        $relative = $shard.url.Substring($baseUrl.Length)
        $parts = $relative.Split('/')
        $mapFolder = if ($pack.mapFolder) { $pack.mapFolder } else { $pack.gameId }
        if ($parts.Length -ne 6 -or $parts[0] -ne 'Maps' -or $parts[3] -ne $mapFolder -or $parts[5] -ne $shard.name) {
            throw "Expected Maps/<system>/<series>/<game>/<version>/<package>.zip: $relative"
        }
        $path = [IO.Path]::GetFullPath((Join-Path $projectRoot $relative))
        if (-not $path.StartsWith($mapsRoot + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) { throw "Invalid map path: $relative" }
        $file = Get-Item -LiteralPath $path
        $digest = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash.ToLowerInvariant()
        $archive = [IO.Compression.ZipFile]::OpenRead($path)
        try {
            foreach ($entry in $archive.Entries) {
                if ($entry.FullName.StartsWith('/') -or $entry.FullName.Contains('\') -or $entry.FullName.Split('/') -contains '..') { throw "Invalid ZIP entry: $($entry.FullName)" }
                $installedBytes += $entry.Length
            }
        } finally { $archive.Dispose() }
        if ($shard.bytes -ne $file.Length -or $shard.sha256 -ne $digest) {
            $contentChanged = $true
            $shard.bytes = $file.Length
            $shard.sha256 = $digest
        }
        $shardCount++
    }
    if ($contentChanged -or $pack.installedBytes -ne $installedBytes) {
        if ($Check) { throw "Map metadata is stale for $($pack.gameId). Run Scripts/Update-MapPackRegistry.ps1." }
        $pack.installedBytes = $installedBytes
        if ($contentChanged) {
            $revision = if ($pack.installVersion) { $pack.installVersion } else { $pack.version }
            if ($revision -match '^(.*)-r(\d+)$') {
                $revision = "$($Matches[1])-r$([long]$Matches[2] + 1)"
            } else { $revision += '-r1' }
            $pack | Add-Member -NotePropertyName installVersion -NotePropertyValue $revision -Force
        }
        Write-Output "Updated map metadata: $($pack.gameId) ($installedBytes installed bytes)"
        $updated++
    }
}
if ($updated -gt 0) {
    $json = $registry | ConvertTo-Json -Depth 20 -Compress
    [IO.File]::WriteAllText($registryPath, $json, [Text.UTF8Encoding]::new($false))
}
Write-Output "Verified $shardCount download ZIPs across $($registry.packs.Count) game packs."
