# Pokemon fan maps

## Contents

- [01] [Which project to use](#01-which-project-to-use)
- [02] [Ongoing work](#02-ongoing-work)
- [03] [Changing native Pokemon support](#03-changing-native-pokemon-support)

## [01] Which project to use

PixelNavigator contains ROM-based Pokemon trackers and companion helpers.
[Fanmake Pokemon Maps](https://github.com/ChimeraGaming/FanmakePokemonMaps_Android)
is the separate project for RPG Maker XP fan game maps and its player
integrations. Work in this repository does not replace that project's
implementation.

Use the [game inventory](SupportedGames.md) to find registered ROM versions
and the [feature chart](CompatibilityChart.md) to check individual features.

## [02] Ongoing work

Fan map development is active. Kirin/player integration, FOV zoom, widescreen
and other improvements depend on the game and player version. Check that
project's implementation and test notes for what works and what is planned.
Record game and feature requests in
[GitHub Issues](https://github.com/ChimeraGaming/PixelNavigator/issues).

## [03] Changing native Pokemon support

Start with `PokemonGamePages`, `PokemonRamReader`, the game-specific native
menu helpers and the recovered `games/generic/FireRedGameConfigs`
implementation. Pokemon games and hacks can use different memory layouts and
menu features. Keep existing game IDs, map IDs, per-game settings and player
defaults. Check changes against the exact ROM or patch version rather than
assuming another game's reader will work unchanged.
