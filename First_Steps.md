# PixelNavigator - Getting started

## Contents

- [01] [Before you install](#01-before-you-install)
- [02] [Install and set up](#02-install-and-set-up)
- [03] [If something does not work](#03-if-something-does-not-work)
- [04] [For developers](#04-for-developers)

## [01] Before you install

You need a compatible Android device, a supported game version and the
emulator listed for that game. Check the
[compatibility chart](Documentation/GameSupport/CompatibilityChart.md) and
[game versions](Documentation/GameSupport/SupportedGames.md) before choosing a
ROM or patch. Available maps and tracking features vary by game.

Back up existing saves and settings before replacing an installation. APKs
signed with different keys cannot update each other normally. An unsigned
development APK needs signing before Android can install it.

## [02] Install and set up

1. Download the appropriate APK from
   [GitHub Releases](https://github.com/ChimeraGaming/PixelNavigator/releases)
   and install it.
2. Open PixelNavigator. Use its RetroArch linker and follow the setup prompts.
   Use the supported Nightly build offered by the linker. See the
   [emulator notes](Documentation/GameSupport/Emulators.md) for requirements.
3. Select your ROM library when prompted. Choose the supported region and
   patch version for the game you want to play.
4. Install or update the game's map pack when prompted.
5. Choose the emulator and launch display, then launch the game through the
   existing controls.

## [03] If something does not work

Open About > FAQ for connection and game-version help. Check the selected ROM,
app version and map pack before reporting a problem.

If the problem remains,
[open an issue](https://github.com/ChimeraGaming/PixelNavigator/issues) with
the app version, exact game/region/patch, emulator/core version, map pack
version, device, screen and steps to reproduce it. Include a screenshot if it
helps. Keep ROMs, save data, credentials and personal logs out of public
reports.

## [04] For developers

Start with [Building](Documentation/GettingStarted/Building.md) and
[Contributing](CONTRIBUTING.md). The
[architecture guide](Documentation/Development/Architecture.md) explains where
the code lives.
[Earlier setup screenshots](Documentation/GettingStarted/SetupScreenshots.md)
are kept for reference and may differ from the current release.
