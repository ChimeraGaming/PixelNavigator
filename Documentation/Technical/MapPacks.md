# Map packages

For the code that creates and draws a game's maps, use the
[game code index](../Development/GameCodeIndex.md). The
[feature index](../Development/FeatureCodeIndex.md#02-extraction-and-map-packages)
follows downloads and asset lookup through the shared app code.

## Contents

- [01] [Public paths](#01-public-paths)
- [02] [Registry](#02-registry)
- [03] [Formats and coordinates](#03-formats-and-coordinates)
- [04] [Validation](#04-validation)

## [01] Public paths

Packages live at `Maps/<system>/<series>/<game>/<version>/<package>.zip`.
Released APKs use these download paths. Preserve them when organizing source.
BOF1 GBA stays at `Maps/GBA/breath_of_fire/breath_of_fire/usa/`, with internal
game ID `breath_of_fire_gba`.

Map folder names can differ from IDs; preserve existing `mapFolder` overrides.
Install revisions and ROM revisions are separate. Adding a data shard can
change the former without changing the supported game ROM.

## [02] Registry

`Assets/app-assets/game_asset_packs.json` contains `schema`, `branch`, and
`packs`.

| Pack field | Meaning |
| --- | --- |
| `gameId` | Stable application ID for the game |
| `displayName` | Package label |
| `version` | Existing game/package version label |
| `installVersion` | Revision used to refresh installed assets |
| `mapFolder` | Optional existing folder override |
| `installedBytes` | Sum of uncompressed shard entry sizes |
| `shards` | Downloads with `name`, `url`, `sha256` and compressed `bytes` |

`Scripts/bundled-maps.json` records `game`, `archives`, and required
`entries`. `Scripts/on-demand-map-packs.json` controls staging. Neither is the
game support matrix. A downloadable pack does not establish complete live
tracking.

## [03] Formats and coordinates

There is no universal map format. Read the extractor and consumer together.
Packages can contain PNGs, native tiles/palettes, collision or geometry data,
JSON indexes, sprites, item metadata and other game-specific resources.
Preserve entry names and units expected by the reader.

Map IDs, map headers, rooms, sprite frames and image files are different
measurements. Multiple rooms can share an ID. Do not describe ZIP or image
counts as the number of supported maps.

`Scripts/Extract-*` and `Scripts/Prepare-*` hold the extraction and staging
work; inspect their command-line parser before running them. BOF3 world
positions, GBA tile coordinates and Golden Sun fixed-point actor positions
require their existing conversions. Screenshot coordinates are not native map
coordinates.

Do not resize, recompress or convert artwork merely to standardize
directories. Collision and height semantics differ by game. See
[rendering](Rendering.md) and
[reverse-engineering notes](../ReverseEngineering/Overview.md).

## [04] Validation

Run `Scripts/Update-MapPackRegistry.ps1 -Check` to verify metadata without
changing it. `Scripts/Test-MapPacks.py` checks archive CRCs, paths, sizes,
hashes, unpacked totals and required entries. An unknown family can mean a
validator's series table is outdated; inspect it before renaming public paths.

For intentional changes, refresh affected metadata through the registry
updater. Moving an unchanged ZIP should preserve its install revision.
`Scripts/Prepare-OnDemandGamePacks.py` supplies additional staged assets not
covered by existing map archives. `Scripts/Verify-OnDemand-Maps.py` checks the
APK's on-demand rules.

A local check does not establish public URL availability. Upload required
packages before distributing an APK that depends on them. Preserve older URLs
for existing installations.
