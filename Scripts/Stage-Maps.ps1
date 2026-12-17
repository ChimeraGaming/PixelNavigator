param([Parameter(Mandatory=$true)][string]$Destination)
$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path $PSScriptRoot -Parent
Add-Type -AssemblyName System.IO.Compression.FileSystem
$groups = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'bundled-maps.json') -Raw | ConvertFrom-Json
$onDemand = @(Get-Content -LiteralPath (Join-Path $PSScriptRoot 'on-demand-map-packs.json') -Raw | ConvertFrom-Json)
$digest = [Security.Cryptography.SHA256]::Create()
foreach ($group in $groups) {
    if ($onDemand -contains $group.game) { continue }
    $gameRoot = [IO.Path]::GetFullPath((Join-Path $Destination "games/$($group.game)"))
    if ($group.game -eq 'breath_of_fire_iii') {
        $generatedRoot = [IO.Path]::GetFullPath((Join-Path $projectRoot 'build')) + [IO.Path]::DirectorySeparatorChar
        $renderingRoot = [IO.Path]::GetFullPath((Join-Path $gameRoot 'maps/rendering'))
        if (Test-Path -LiteralPath $renderingRoot) {
            if (-not $renderingRoot.StartsWith($generatedRoot, [StringComparison]::OrdinalIgnoreCase) -or
                -not $renderingRoot.StartsWith($gameRoot + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) {
                throw 'Stale BOF3 rendering cleanup is restricted to generated build files.'
            }
            Remove-Item -LiteralPath $renderingRoot -Recurse -Force
        }
    }
    $pending = @{}
    foreach ($entry in $group.entries) {
        if (($group.game.StartsWith('pokemon_') -or $group.game -eq 'mariomon') -and $group.game -ne 'pokemon_crystal_awakening' -and
            ($entry.StartsWith('battle_dex/') -or $entry.StartsWith('hud/'))) { continue }
        $pending[$entry] = $true
    }
    foreach ($archivePath in $group.archives) {
        $archive = [IO.Compression.ZipFile]::OpenRead((Join-Path $projectRoot $archivePath))
        try {
            foreach ($entry in $archive.Entries) {
                $nativeMenu = ($group.game.StartsWith('pokemon_') -or $group.game -eq 'mariomon') -and $entry.FullName.StartsWith('menus/') -and -not $entry.FullName.EndsWith('/')
                if (-not $pending.ContainsKey($entry.FullName) -and -not $nativeMenu) { continue }
                $target = [IO.Path]::GetFullPath((Join-Path $gameRoot $entry.FullName))
                if (-not $target.StartsWith($gameRoot + [IO.Path]::DirectorySeparatorChar)) { throw 'Invalid map entry path' }
                if ([IO.File]::Exists($target) -and (Get-Item -LiteralPath $target).Length -eq $entry.Length) {
                    $zipStream = $entry.Open()
                    $existing = [IO.File]::OpenRead($target)
                    try {
                        $expectedHash = [Convert]::ToBase64String($digest.ComputeHash($zipStream))
                        $existingHash = [Convert]::ToBase64String($digest.ComputeHash($existing))
                    } finally { $zipStream.Dispose(); $existing.Dispose() }
                    if ($expectedHash -eq $existingHash) { $pending.Remove($entry.FullName); continue }
                }
                [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($target)) | Out-Null
                [IO.Compression.ZipFileExtensions]::ExtractToFile($entry, $target, $true)
                $pending.Remove($entry.FullName)
            }
        } finally { $archive.Dispose() }
    }
    if ($pending.Count -gt 0) { throw "Missing bundled maps for $($group.game): $($pending.Keys -join ', ')" }
}
$liquidArchive = Join-Path $projectRoot 'Maps/PS2/jak_and_daxter/jak_precursor_legacy_ps2/usa-r4/jak_precursor_legacy_ps2_liquids_usa.zip'
$liquidRoot = Join-Path $Destination 'jak_precursor_liquids'
$archive = [IO.Compression.ZipFile]::OpenRead($liquidArchive)
try {
    $names = @{}
    foreach ($entry in $archive.Entries) {
        if ($entry.FullName -cnotmatch '^(index\.json|[a-z0-9]+\.(png|pnj3))$' -or
            $names.ContainsKey($entry.FullName) -or $entry.Length -le 0 -or $entry.Length -gt 8MB) {
            throw "Invalid Precursor liquid map entry: $($entry.FullName)"
        }
        $names[$entry.FullName] = $true
    }
    if (-not $names.ContainsKey('index.json')) { throw 'Missing Precursor liquid map index' }
    [IO.Directory]::CreateDirectory($liquidRoot) | Out-Null
    foreach ($entry in $archive.Entries) {
        [IO.Compression.ZipFileExtensions]::ExtractToFile($entry, (Join-Path $liquidRoot $entry.FullName), $true)
    }
} finally { $archive.Dispose() }
$worldArchive = Join-Path $projectRoot 'Maps/PS2/jak_and_daxter/jak_precursor_legacy_ps2/usa-r5/jak_precursor_legacy_ps2_world_usa.zip'
$worldRoot = Join-Path $Destination 'jak_precursor_world'
$archive = [IO.Compression.ZipFile]::OpenRead($worldArchive)
try {
    $names = @{}
    foreach ($entry in $archive.Entries) {
        if ($entry.FullName -cnotmatch '^(index\.json|[a-z0-9_-]+\.webp)$' -or
            $names.ContainsKey($entry.FullName) -or $entry.Length -le 0 -or $entry.Length -gt 8MB) {
            throw "Invalid Precursor world map entry: $($entry.FullName)"
        }
        $names[$entry.FullName] = $true
    }
    if (-not $names.ContainsKey('index.json')) { throw 'Missing Precursor world map index' }
    [IO.Directory]::CreateDirectory($worldRoot) | Out-Null
    foreach ($entry in $archive.Entries) {
        [IO.Compression.ZipFileExtensions]::ExtractToFile($entry, (Join-Path $worldRoot $entry.FullName), $true)
    }
} finally { $archive.Dispose() }
$digest.Dispose()
$pythonRuntime = if ($env:PIXELNAVIGATOR_PYTHON) {
    $env:PIXELNAVIGATOR_PYTHON
} else {
    (Get-Command python -ErrorAction Stop).Source
}
& $pythonRuntime -X utf8 (Join-Path $PSScriptRoot 'stage_pokemon_assets.py') $Destination
if ($LASTEXITCODE -ne 0) { throw 'Pokemon archive staging failed' }
