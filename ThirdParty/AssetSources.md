# Asset source and rights inventory

## Contents

- [01] [Scope](#01-scope)
- [02] [Source groups](#02-source-groups)
- [03] [Maintaining source records](#03-maintaining-source-records)

## [01] Scope

The original project GPL designation does not relicense game artwork,
extracted data, game logos, cover scans or third-party patches. Existing map
packages remain at their current public paths. The maintainer confirms that
existing third-party approvals and attributions have already been handled.
This inventory records source information without changing any asset or its
separate license.

[asset-sources.json](asset-sources.json) lists game asset directories and the
nine existing box-art source records. Those records contain five
owner-supplied labels and four externally sourced scans. Neither label
establishes copyright ownership or a redistribution grant.

## [02] Source groups

| Group | Observed content | Existing evidence and limit |
| --- | --- | --- |
| Public map packages | 234 ZIPs under Maps plus two legacy Mega Man ZIPs | Kept at existing URLs; game-derived material retains its owners' rights |
| Staged game resources | 52,730 files under Assets/app-assets/games | Grouped by game ID in the JSON inventory; extraction provenance is separate from permission |
| Covers and game/family/system logos | 62 resource cover files, 34 shared box-art files, 33 logo files | Some source records exist; counts include different uses and may duplicate artwork |
| Application interface images | 25 non-game/system/library resource images | Includes app art, HUD images, RetroArch and RetroAchievements imagery; names alone do not establish original ownership |
| Library PNG resources | 166 images in AndroidX resource families | 55 are byte-identical to resources in official AppCompat 1.7.0/Core 1.15.0 artifacts; remaining decompiled resources were not declared byte-identical |
| Source artwork and local artwork inputs | Assets/source-art and Assets/artwork | A supplied image is not automatically licensed for onward distribution |
| Patch-related material | Romhacking and Assets/app-assets/patches | Preserve patch authors and distinguish original project patcher code from game instructions/data |

No standalone TTF or OTF font files were found under Assets. Game-derived
bitmap glyphs remain game data and are covered by the same separate-rights
boundary.

## [03] Maintaining source records

The maintainer's confirmation for the existing material is recorded in
`asset-sources.json`. Retain existing creators, source references, licenses
and attribution. Record the corresponding information when adding new
material. Third-party material does not become original GPL material through
this inventory.

Existing map URLs remain stable for installed APKs. No package placement or
third-party license is changed by this record update.
