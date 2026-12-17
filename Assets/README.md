# Application assets

- `android-res/` contains Android resources staged as the apktool project's `res/`.
- `app-assets/` contains shared application assets, game data used by the build,
  the map download registry, and the packaged GPL text.
- `artwork/` and `source-art/` preserve artwork inputs and source records.
- `build-inputs/base-resources.apk` is a small resource scaffold used to decode
  compiled helper dex. It contains only a binary manifest and resource table.

Downloadable game packages remain under the repository's `Maps/` directory.
`Scripts/on-demand-map-packs.json`, `Scripts/bundled-maps.json` and
`app-assets/game_asset_packs.json` control staging and downloads. Keep game IDs,
archive paths, checksums and install revisions in sync when intentionally changing
a package. See [map packages](../Documentation/Technical/MapPacks.md).

Do not resize, recompress or replace artwork or game data merely to reorganize the
repository. Record source and permission information for new third-party material.
See [NOTICE.md](../NOTICE.md) for source records, attribution and separate
third-party licenses.
The original project license does not relicense third-party game assets.
