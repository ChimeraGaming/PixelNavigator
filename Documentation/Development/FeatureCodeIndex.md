# Feature code index

Use this index when the question is about an app feature rather than one game.
For example: where a pack is downloaded, how memory reads reach a map, or where
the Bag page chooses its game-specific implementation.

For individual map implementations, use the [game code index](GameCodeIndex.md).
For exact game IDs and profile declarations, use the
[registered-game lookup](RegisteredGameCode.md).

## Contents

- [[01] Game registration and dispatch](#01-game-registration-and-dispatch)
- [[02] Extraction and map packages](#02-extraction-and-map-packages)
- [[03] Memory tracking and rendering](#03-memory-tracking-and-rendering)
- [[04] Bag Party Dex and game actions](#04-bag-party-dex-and-game-actions)
- [[05] Library navigation and settings](#05-library-navigation-and-settings)
- [[06] Emulator setup and screen selection](#06-emulator-setup-and-screen-selection)
- [[07] Updates achievements and builds](#07-updates-achievements-and-builds)

## [01] Game registration and dispatch

- Registered IDs, versions and tracking labels: [GameRegistry.smali](../../Android/smali_classes3/com/chimeragaming/pixelnavigator/GameRegistry.smali).
- Profile fields: [GameProfile.smali](../../Android/smali_classes3/com/chimeragaming/pixelnavigator/GameProfile.smali).
- Activity navigation and game dispatch: [MainActivity.smali](../../Android/smali_classes3/com/chimeragaming/pixelnavigator/MainActivity.smali). Search for
  the exact game ID or tracking view class to follow its branch.
- Family groups: [GameFamiliesHome.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/GameFamiliesHome.java) and [SystemFamilies.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/SystemFamilies.java).

A registry entry, downloaded pack and live tracker are separate pieces. Keep
those links together when adding a game. [Adding games](AddingGames.md) describes
the integration work; [Architecture](Architecture.md) explains Java/smali callers.

## [02] Extraction and map packages

Follow the data in this order:

1. Choose the game-specific tool from the [game index](GameCodeIndex.md).
2. Read the pack metadata in [game_asset_packs.json](../../Assets/app-assets/game_asset_packs.json).
3. Follow downloads in [GameAssetPackManager.downloadShard()](../../Android/smali_classes12/com/chimeragaming/pixelnavigator/assets/GameAssetPackManager.smali#L359) and installed storage in
   [GameAssetPackStore.smali](../../Android/smali_classes12/com/chimeragaming/pixelnavigator/assets/GameAssetPackStore.smali).
4. Follow runtime reads through [GameAssetOpener.open()](../../Android/source/com/chimeragaming/pixelnavigator/ui/GameAssetOpener.java#L22) and archive handling in
   [GameAssetArchive.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/GameAssetArchive.java).
5. Follow the selected game's catalog/atlas and view in the [game index](GameCodeIndex.md).

Staging decisions are in [bundled-maps.json](../../Scripts/bundled-maps.json) and
[on-demand-map-packs.json](../../Scripts/on-demand-map-packs.json). Validation starts with
[Test-MapPacks.py](../../Scripts/Test-MapPacks.py) and [Update-MapPackRegistry.ps1](../../Scripts/Update-MapPackRegistry.ps1).
See [map package formats](../Technical/MapPacks.md) for fields and stable URLs.

## [03] Memory tracking and rendering

- UDP reads: [read()](../../Android/smali_classes11/com/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient.smali#L1050).
- Batched requests: [readBatch()](../../Android/smali_classes11/com/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient.smali#L1375).
- Address-space policy: [RetroArchMemoryAddressSpace.smali](../../Android/smali_classes11/com/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace.smali).
- Game readers and draw code: [game code index](GameCodeIndex.md).
- Pokemon catalog/reader/draw chain: [Pokemon maps](PokemonMaps.md).
- Native geometry/camera chain: [BOF III and IV maps](BreathOfFireMaps.md).
- Jak OpenGL terrain: [PrecursorTerrainView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView.java); world tile placement:
  [PrecursorWorldView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView.java) and [PrecursorWorldLayout.java](../../Android/source/com/chimeragaming/pixelnavigator/games/jak/PrecursorWorldLayout.java).

Read [memory tracking](../Technical/MemoryTracking.md) for snapshot consistency
and timing, and [rendering](../Technical/Rendering.md) for coordinate systems.
The map picture, live state, foreground layers and final viewport can have
separate caches and update paths.

## [04] Bag Party Dex and game actions

The shared page entry point is [PokemonGamePages.install()](../../Android/source/com/chimeragaming/pixelnavigator/ui/PokemonGamePages.java#L89). Its constructor
selects native menus and actions by game ID. [PokemonRamReader.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/PokemonRamReader.java)
supplies game-dependent menu data.

| Game | Menu code | Action code |
| --- | --- | --- |
| Crystal | [CrystalNativeMenus.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/CrystalNativeMenus.java) | [CrystalRamActions.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/CrystalRamActions.java) |
| Clover | [CloverNativeMenus.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/CloverNativeMenus.java) | [CloverRamActions.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/CloverRamActions.java) |
| Crown | [CrownNativeMenus.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/CrownNativeMenus.java) | [CrownRamActions.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/CrownRamActions.java) |
| Unbound | [UnboundNativeMenus.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/UnboundNativeMenus.java) | [UnboundRamActions.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/UnboundRamActions.java) |
| Odyssey | [OdysseyNativeMenus.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus.java) | [OdysseyRamActions.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/OdysseyRamActions.java) |
| Monomyth | [MonomythNativeMenus.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/MonomythNativeMenus.java) | [MonomythRamActions.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/MonomythRamActions.java) |
| Team Rocket | [TreJohtoNativeMenus.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus.java) | [TreJohtoRamActions.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/TreJohtoRamActions.java) |

Other battle/item implementations stay with their game: [Bof3NativeBattle.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle.java),
[Bof4BattlePanel.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel.java), [GoldenSunBattleState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState.java) and
[WizardryBattle.java](../../Android/source/com/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle.java) are examples. Use the game index for their readers.

An action can write game memory. Read the corresponding guards and tests rather
than copying an operation into another game's layout.

## [05] Library navigation and settings

- Library/family presentation: [GameFamiliesHome.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/GameFamiliesHome.java) and [SystemFamilies.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/SystemFamilies.java).
- Shared header: [ShellHeader.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/ShellHeader.java).
- Game map shell: [GameMapShell.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/GameMapShell.java) and [CompanionHudView.smali](../../Android/smali_classes10/com/chimeragaming/pixelnavigator/ui/CompanionHudView.smali).
- ROM library selection: [RomLibrarySetup.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/RomLibrarySetup.java).
- ROM/version choices: [RomVersions.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/RomVersions.java).
- Persistent settings: [PixelNavigatorSettings.smali](../../Android/smali_classes3/com/chimeragaming/pixelnavigator/PixelNavigatorSettings.smali).
- About/FAQ: [AboutPage.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/AboutPage.java) and [FaqDialog.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/FaqDialog.java).

See [configuration](../Technical/Configuration.md) for preference stores and
compatibility. Many controls have per-game or per-screen state.

## [06] Emulator setup and screen selection

- Setup sequence: [RetroArchSetupFlow.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow.java).
- Version/setup rules: [RetroArchSetupPolicy.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy.java).
- Connection checks: [RetroArchSetupConnection.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection.java).
- Move companion and RetroArch: [ScreenSwitcher.switchScreens()](../../Android/source/com/chimeragaming/pixelnavigator/ui/ScreenSwitcher.java#L124).
- Display-specific helpers: [ThorScreen.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/ThorScreen.java).

ScreenSwitcher uses Android display-targeted activity options. It discovers the
second display instead of assuming its ID will always be the same. See the
[emulator guide](../GameSupport/Emulators.md) for the transport and setup scope.

## [07] Updates achievements and builds

- Release/prerelease checks: [PrereleaseUpdateCheck.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck.java).
- APK installation: [AppUpdateInstaller.smali](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/updates/AppUpdateInstaller.smali).
- Achievement UI/linking: [RetroAchievementsControl.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/RetroAchievementsControl.java) and [RetroAchievementsLink.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/RetroAchievementsLink.java).
- Build entry: [Build-App.ps1](../../Scripts/Build-App.ps1).
- Java-to-staged-smali compilation: [Compile-Helpers.ps1](../../Scripts/Compile-Helpers.ps1).
- ROM-free test runner: [Test-Host.ps1](../../Scripts/Test-Host.ps1).

Follow [Building](../GettingStarted/Building.md) and [Testing](Testing.md) for
commands and required inputs. Tool source links do not mean a device audit is
safe to run against an active game; inspect its actions first.
