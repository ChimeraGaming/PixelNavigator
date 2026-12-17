# Contributing

PixelNavigator development, bug reports, feature requests, game requests and
map requests are handled through
[GitHub Issues](https://github.com/ChimeraGaming/PixelNavigator/issues) and
pull requests.

## Contents

- [01] [Make a change](#01-make-a-change)
- [02] [Code and documentation](#02-code-and-documentation)
- [03] [Report a problem or request](#03-report-a-problem-or-request)
- [04] [Licenses and attribution](#04-licenses-and-attribution)

## [01] Make a change

1. Fork the repository and clone your fork.
2. Follow [Building](Documentation/GettingStarted/Building.md) to prepare the
   local dependencies and build an unsigned APK. Keep your own signing key
   outside Git.
3. Find the relevant implementation using the
   [architecture guide](Documentation/Development/Architecture.md) and
   [game support inventory](Documentation/GameSupport/SupportedGames.md).
4. Make a focused change. Preserve game IDs, offsets, save formats, settings
   keys, package URLs and existing game-specific behavior.
5. Run the applicable [checks](Documentation/Development/Testing.md). State
   which ROM version, emulator, screen and game states you actually tested.
6. Open a pull request describing the problem, change, affected games, tests
   and remaining limitations.

## [02] Code and documentation

Use straightforward code and ordinary comments. Explain unusual game formats,
coordinate systems and memory layouts. Use numbered searchable sections in
long technical files where navigation benefits. Avoid adding a framework or
dependency for a small change.

See [Adding games](Documentation/Development/AddingGames.md) for game and
family integration, and [map packages](Documentation/Technical/MapPacks.md)
for map updates. Record reverse-engineering evidence, the exact version and
what is still unknown in
[Documentation/ReverseEngineering](Documentation/ReverseEngineering/Overview.md).

## [03] Report a problem or request

For a bug or compatibility issue, provide the app version, system, exact game
version/region/patch, emulator and core version, reproduction steps, expected
behavior and actual behavior. Include screenshots where useful. For a new
game, map or feature, describe the desired behavior and link relevant public
technical references. Do not attach ROMs, save data, memory dumps, signing
keys or secrets.

## [04] Licenses and attribution

Original project contributions are licensed under GPL-3.0-only. Keep existing
attribution and identify separately licensed material. Before adding
third-party code or assets, record their source, license and permission in
[NOTICE.md](NOTICE.md). Public availability of game art is not permission to
redistribute it.
