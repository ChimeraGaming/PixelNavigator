# Configuration

## Contents

- [01] [Developer inputs](#01-developer-inputs)
- [02] [Installed settings](#02-installed-settings)
- [03] [Compatibility](#03-compatibility)

## [01] Developer inputs

`Android/AndroidManifest.xml` supplies package/version metadata.
`Scripts/Build-App.ps1` and `Scripts/Compile-Helpers.ps1` define the build.
Keep local tool paths and signing credentials private. Contributor keys create
their own signing identity and cannot update maintainer-signed installations
without Android's normal signature constraints.

See [map packages](MapPacks.md) for the asset registry, required-entry list
and on-demand staging list. Do not change game IDs, offsets or map data merely
to standardize formatting.

## [02] Installed settings

Preference keys are part of installation compatibility. Examples from
maintained Java code:

| Store | Example consumer/use |
| --- | --- |
| `pixelnavigator_settings` | `JakGameSupport` reads the `quick_launch` toggle |
| `pixelnavigator_roms` | ROM selection used by `RomVersions` |
| `pixelnavigator_rom_versions` | Selected version metadata in `RomVersions` |
| `pixelnavigator_mod_notices` | Per-game acknowledgements in `JakGameSupport` |

This is not an exhaustive preference schema. Search `getSharedPreferences` and
the existing key before editing. Preserve per-game and per-screen separation.

`Assets/app-assets/rom_versions.json` supplies alternate version entries for
`RomVersions.java`. Version labels differ from pack install revisions. A ROM
source URL is not evidence of redistribution permission.

## [03] Compatibility

Preserve package name, preference stores/keys, stored ROM URIs, map
identifiers and save formats. Use existing selection paths instead of
rewriting settings during source reorganization. If a setting must change
meaning, document and test an explicit migration against an existing
installation and first launch. Source cleanup alone does not justify a
version-code change or new release.
