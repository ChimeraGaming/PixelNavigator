# Dawn of Souls part routing and assets

The combined profile routes two separate field engines and asset sets. This
page explains that routing and the package lookup shared by both parts.

## Contents

- [01] [Independent engines](#01-independent-engines)
- [02] [Title selection and downloads](#02-title-selection-and-downloads)
- [03] [Version and asset identity](#03-version-and-asset-identity)

## [01] Independent engines

The combined game profile does not imply a shared field engine. FF1 and FF2
have separate map, actor, treasure and collection layouts. Part routing must
clear incompatible terrain, frame and actor caches even when both parts report
the same numeric map ID. The current readers also reject mixed
pointer/resource transitions.

FF2's constructor at `0x08014AE8` initializes one byte and vtable
`0x08EDC468`; the upper 24 bits of the first word are padding. Valid captures
contain both `0xFFFFFF00` and `0x40837400`. Do not require an exact full-word
signature. See [the FF2 engine notes](DawnOfSouls-FF2.md).

FF1's player anchor differs from NPC offsets. The player uses draw-record
`+0x34/+0x36` relative to viewport center `(120,80)`. NPC `+0x64/+0x66` remain
valid. Applying them to player padding can put its art 8,738 pixels away. See
[the visual correction](DawnOfSouls-Visual-Audit.md).

## [02] Title selection and downloads

Title-selection assets are separate from per-game runtime packages. Shared
download/welcome checks run before custom tracker routes. `GameAssetArchive`
reads verified extracted files for former embedded-ZIP implementations.
On-demand preparation preserves required migrated assets; startup staging
keeps only needed title-menu resources. Asset coverage is checked by
`Scripts/Verify-OnDemand-Maps.py`.

Displayed ROM version labels remain independent of package install revisions.
The downloader must validate size, SHA-256, safe paths, duplicate entries and
required coverage before exposing installed files. Offline reuse should read
the verified extracted assets without a live download server.

## [03] Version and asset identity

Use the current registry and package metadata for build identity and asset
counts. ROM version labels identify the game image; package revisions identify
the extracted assets. They serve different lookups.

The [map package guide](../../Technical/MapPacks.md) describes package
identity, installation and integrity checks. The [testing guide](../../Development/Testing.md)
covers extraction and captured-state fixtures.
