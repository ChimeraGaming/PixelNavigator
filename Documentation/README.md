# PixelNavigator - Guide index

Use this page to find setup instructions, development guides and game research.
Each long guide has numbered sections and a linked contents list.

## Contents

- [00] [Find the game or feature code](#00-find-the-game-or-feature-code)
- [01] [Install and play](#01-install-and-play)
- [02] [Build and contribute](#02-build-and-contribute)
- [03] [Maps, memory and rendering](#03-maps-memory-and-rendering)
- [04] [Game research and patches](#04-game-research-and-patches)
- [05] [Licenses and attribution](#05-licenses-and-attribution)

## [00] Find the game or feature code

| Question | Guide |
| --- | --- |
| Where are Pokemon trainer headers and parties? | [Trainer-data guide](ReverseEngineering/DataLocations/PokemonTrainers.md) |
| Where are BN2-6 enemy, chip and encounter tables? | [Battle-data guide](ReverseEngineering/DataLocations/MegaManBattleData.md) |
| Where inside each game were maps, enemies, bosses, items and graphics found? | [Game data index](ReverseEngineering/GameDataIndex.md) |
| How did the Pokemon maps work? | [Pokemon map walkthrough](Development/PokemonMaps.md) |
| How did BOF III and IV handle their 3D maps? | [BOF III/IV map walkthrough](Development/BreathOfFireMaps.md) |
| Where are each game's readers, maps and drawing code? | [Game code index](Development/GameCodeIndex.md) |
| Where are downloads, memory reads, menus and screen switching? | [Feature code index](Development/FeatureCodeIndex.md) |
| Where is a particular game or ROM version registered? | [All 79 profiles](Development/RegisteredGameCode.md) |

The walkthroughs follow the data from extraction to the displayed map. The code
indexes link directly to source files and selected method definitions.
The [tracking-label audit](GameSupport/TrackingStatus.md) explains the corrected
live/launch classifications, including Seasons, Battle Network and Precursor.

## [01] Install and play

- [Getting started](../First_Steps.md): installation, initial setup and help.
- [Compatibility chart](GameSupport/CompatibilityChart.md): features by game.
- [Registered games](GameSupport/SupportedGames.md): game IDs, versions and packs.
- [Emulator integration](GameSupport/Emulators.md): the RetroArch memory bridge.
- [Pokemon fan maps](GameSupport/PokemonFanMaps.md): the RPG Maker XP project.

For connection or version problems, start with About > FAQ in the app.

## [02] Build and contribute

Read these in order if you are new to the code:

1. [Building](GettingStarted/Building.md): dependencies and your first APK.
2. [Architecture](Development/Architecture.md): source layout and game dispatch.
3. [Contributing](../CONTRIBUTING.md): changes, reports and pull requests.
4. [Testing](Development/Testing.md): host checks, fixtures and device tests.
5. [Adding games](Development/AddingGames.md): profiles, readers and map packs.

The build uses Windows and PowerShell. Game-specific tests may need a matching
ROM or captured state supplied locally; those inputs are outside the repository.

## [03] Maps, memory and rendering

- [Map packages](Technical/MapPacks.md): download paths, metadata and checks.
- [Configuration](Technical/Configuration.md): build inputs and installed settings.
- [Memory tracking](Technical/MemoryTracking.md): snapshots, coordinates and timing.
- [Rendering](Technical/Rendering.md): native formats, layers and screen layouts.

## [04] Game research and patches

Start with the [research overview](ReverseEngineering/Overview.md) for the
per-game index and how to record offsets, versions and test evidence.
[Additional research](ReverseEngineering/OtherGames.md) links Castlevania,
Dragon Ball Z, Metroid, Mega Man and Pokemon runtime findings.

Patch guides:

- [Breath of Fire GBA DrWarp](../Romhacking/GBA/BOF1/README.md)
- [Breath of Fire GBA map catalog](../Romhacking/GBA/BOF1/MAPS.md)
- [Breath of Fire III damage limit](../Romhacking/PS1/BOF3/README.md)

Use the exact game version listed in each guide. Historical results cover the
recorded scenes and fixtures; they do not imply a complete playthrough.

## [05] Licenses and attribution

- [Project license](../LICENSE): GPL version 3 only for original project material.
- [Notices](../NOTICE.md): original material, bundled libraries and game assets.
- [Third-party inventory](../ThirdParty/README.md): dependencies and tool licenses.
- [Library provenance](../ThirdParty/Provenance.md): upstream comparisons.
- [Asset sources](../ThirdParty/AssetSources.md): game assets and artwork records.
- [Security](../SECURITY.md): private reports and credential handling.
