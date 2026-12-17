# Pokemon maps - From assets to the tracker

Follow your game's route into its catalog, state reader and drawing code. The RPG Maker XP fan-map project is separate; see
[Pokemon fan maps](../GameSupport/PokemonFanMaps.md).

For each hack's original ROM tables, species data and item sources, see [where the Pokemon data was found](../ReverseEngineering/DataLocations/Pokemon.md).

## Contents

- [[01] The map path](#01-the-map-path)
- [[02] Crown](#02-crown)
- [[03] Clover](#03-clover)
- [[04] Unbound](#04-unbound)
- [[05] Odyssey and SoulGold](#05-odyssey-and-soulgold)
- [[06] Shared GBA configurations](#06-shared-gba-configurations)
- [[07] Monomyth and Team Rocket](#07-monomyth-and-team-rocket)
- [[08] Crystal Awakening](#08-crystal-awakening)
- [[09] Map packages](#09-map-packages)

## [01] The map path

1. Extraction and processing tools prepare pictures, map connections, palettes,
   objects and item records from the matching game version.
2. A catalog connects the game's map identity to its packaged resources.
3. The state reader supplies the current map, player position and game state.
4. The tracking view positions the map, player, objects and pickup markers.
5. Separate foreground or native-layer helpers handle occlusion where supported.

The same FireRed-style header does not make two hacks interchangeable. Use the
layout and catalog for the exact game. Existing extraction tools sometimes add
links or overlays to an already prepared pack; they are not all complete map
image exporters. The links below identify their actual part of the work.

## [02] Crown

Crown has its own catalogs and state reader. Its script/item tables differ
from ordinary FireRed. Start with the [Crown findings](../ReverseEngineering/Pokemon.md#01-crown-beta-1-v9)
for the data layout, then follow these entry points:

- Catalog: [CrownMapCatalog.smali](../../Android/smali_classes6/com/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapCatalog.smali).
- Live position: [CrownStateReader.readLocation()](../../Android/smali_classes6/com/chimeragaming/pixelnavigator/games/pokemoncrown/CrownStateReader.smali#L384).
- Resource selection: [CrownTrackingView.loadMap()](../../Android/smali_classes6/com/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView.smali#L4312).
- Final drawing: [CrownTrackingView.onDraw()](../../Android/smali_classes6/com/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView.smali#L6543).
- Browse maps without moving the player: [CrownMapBrowser.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/CrownMapBrowser.java).
- Extraction/enrichment: [Extract-Crown-MapLinks.py](../../Scripts/Extract-Crown-MapLinks.py), [Extract-Crown-MapPalettes.py](../../Scripts/Extract-Crown-MapPalettes.py), [Extract-Crown-MapItems.py](../../Scripts/Extract-Crown-MapItems.py).

## [03] Clover

Clover keeps its own map assets, object layers and state interpretation.
Follow its reader rather than assigning Crown's pointers or item records to
it.

- Resource selection: [CloverMapCatalog.smali](../../Android/smali_classes7/com/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapCatalog.smali) and [CloverMapAsset.smali](../../Android/smali_classes7/com/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapAsset.smali).
- Live state: [CloverStateReader.smali](../../Android/smali_classes7/com/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader.smali).
- Drawing and object layers: [CloverTrackingView.smali](../../Android/smali_classes7/com/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView.smali) and [CloverObjectLayerCatalog.smali](../../Android/smali_classes7/com/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerCatalog.smali).
- Preview navigation: [CloverMapBrowser.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/CloverMapBrowser.java).
- Exit extraction: [extract_clover_exits.py](../../Scripts/extract_clover_exits.py).

## [04] Unbound

The ordinary map and the upper-tile overlay are separate resources. The layer
helper combines them only when their dimensions match. Preview navigation is
separate from live player movement.

- Catalog and current location: [UnboundMapCatalog.smali](../../Android/smali_classes11/com/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapCatalog.smali) and [UnboundStateReader.smali](../../Android/smali_classes11/com/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader.smali).
- Map bitmap loading: [UnboundTrackingView.loadMapBitmap()](../../Android/smali_classes11/com/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView.smali#L4983).
- Drawing: [UnboundTrackingView.onDraw()](../../Android/smali_classes11/com/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView.smali#L6816).
- Upper tiles: [UnboundMapLayers.apply()](../../Android/source/com/chimeragaming/pixelnavigator/ui/UnboundMapLayers.java#L16).
- Map preview and exits: [UnboundMapBrowser.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/UnboundMapBrowser.java) and [extract_unbound_exits.py](../../Scripts/extract_unbound_exits.py).
- Native layer repair: [repair()](../../Scripts/Repair-Unbound-MapLayers.py#L15); [Test-Unbound-MapLayers.py](../../Scripts/Test-Unbound-MapLayers.py) checks the result.

See [Unbound findings](../ReverseEngineering/Pokemon.md#02-unbound-2111-english)
and [runtime timing](../ReverseEngineering/PokemonRuntime.md) for state guards,
map changes and the recorded limits.

## [05] Odyssey and SoulGold

These have dedicated map catalogs, object readers and trackers. Use each
game's memory layout alongside its catalog.

- Odyssey: [OdysseyMapCatalog.smali](../../Android/smali_classes12/com/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapCatalog.smali), [OdysseyMemoryLayout.smali](../../Android/smali_classes12/com/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMemoryLayout.smali), [OdysseyStateReader.smali](../../Android/smali_classes12/com/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader.smali) and [OdysseyTrackingView.smali](../../Android/smali_classes12/com/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView.smali).
- SoulGold: [SoulGoldMapCatalog.smali](../../Android/smali_classes5/com/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog.smali), [SoulGoldMemoryLayout.smali](../../Android/smali_classes5/com/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMemoryLayout.smali), [SoulGoldStateReader.smali](../../Android/smali_classes5/com/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader.smali) and [SoulGoldTrackingView.smali](../../Android/smali_classes5/com/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView.smali).

## [06] Shared GBA configurations

The shared path starts with [FireRedGameConfigs.smali](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs.smali). It selects
game-specific configuration consumed by [FireRedTrackingView.smali](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView.smali).
The catalog and object definitions are in [FireRedAssetCatalog.smali](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog.smali) and
[FireRedMapObject.smali](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedMapObject.smali).

Search for the exact game ID in the configuration file. This path includes
several FireRed/Emerald hacks, Mariomon, Elysium parts A/B and the Odyssey II
demo. Heart & Soul and Emerald Rogue also have additional game-specific
helpers:

- [HeartAndSoulMemoryLayout.smali](../../Android/smali_classes3/com/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulMemoryLayout.smali).
- [EmeraldRogueRuntimeMapReader.smali](../../Android/smali_classes11/com/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader.smali).

Use the [registered-game lookup](RegisteredGameCode.md) for exact profile IDs.
Some other variants have dedicated tools or resource paths, so the presence of
a FireRed-style view alone is not a substitute for checking the selected profile.
Use the game-specific tools below for the retained extraction work.

Water Blue also has
[WaterBlueTrackerConfig.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/WaterBlueTrackerConfig.java)
and [WaterBlueBundledMaps.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/WaterBlueBundledMaps.java).
Sunset and Eclat have game-specific branches in the shared tracker; use their
source links in the registered-game lookup to find those branches.

Map tools:

- [Extract-Dreamstone-Overworld.py](../../Scripts/Extract-Dreamstone-Overworld.py).
- [Extract-EliteRedux-Overworld.py](../../Scripts/Extract-EliteRedux-Overworld.py).
- [Extract-Hearth-Overworld.py](../../Scripts/Extract-Hearth-Overworld.py).
- [Extract-Lazarus-Overworld.py](../../Scripts/Extract-Lazarus-Overworld.py).
- [Extract-Mariomon-Overworld.py](../../Scripts/Extract-Mariomon-Overworld.py).
- [Extract-Sunset-Maps.py](../../Scripts/Extract-Sunset-Maps.py).
- [Extract-WaterBlue-Maps.py](../../Scripts/Extract-WaterBlue-Maps.py).

## [07] Monomyth and Team Rocket

These use shared infrastructure plus additional per-game map and actor
helpers. For layer/actor behavior, read the helper as well as the shared
tracker.

- Monomyth extraction: [Extract-Monomyth-Maps.py](../../Scripts/Extract-Monomyth-Maps.py).
- Native layers and sprite occlusion: [MonomythMapLayers.prepare()](../../Android/source/com/chimeragaming/pixelnavigator/ui/MonomythMapLayers.java#L39) and [occlude()](../../Android/source/com/chimeragaming/pixelnavigator/ui/MonomythMapLayers.java#L56).
- Monomyth layer integration: [Integrate-Monomyth-Layers.py](../../Scripts/Integrate-Monomyth-Layers.py); [Test-Monomyth-Atlas.py](../../Scripts/Test-Monomyth-Atlas.py) checks the atlas.
- Team Rocket map extraction: [Extract-Team-Rocket-Dragonsden-Maps.py](../../Scripts/Extract-Team-Rocket-Dragonsden-Maps.py).
- Connected maps and actors: [TreJohtoMapAtlas.frame()](../../Android/source/com/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas.java#L298) and [TreJohtoMapTopology.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology.java).

## [08] Crystal Awakening

Crystal is a Game Boy Color path, separate from the GBA configurations above.

- Extraction and packaging: [extract_crystal_awakening.py](../../Scripts/extract_crystal_awakening.py) and [package_crystal_awakening.py](../../Scripts/package_crystal_awakening.py).
- Resources and drawing: [CrystalAssets.java](../../Android/source/com/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAssets.java) and [CrystalAwakeningTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView.java).

## [09] Map packages

Pack staging is in [stage_pokemon_assets.py](../../Scripts/stage_pokemon_assets.py). Asset lookup passes
through [PokemonBundleInput.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/PokemonBundleInput.java) and [GameAssetOpener.java](../../Android/source/com/chimeragaming/pixelnavigator/ui/GameAssetOpener.java) as used
by the selected consumer.

[Map packages](../Technical/MapPacks.md) explains the registry, shards and
stable download paths. [Testing](Testing.md) explains which checks use local
ROMs or captures. Test the selected map and game version; a successful extraction
or catalog lookup does not by itself verify live placement or occlusion.

For Bag, Party, Dex and settings rather than maps, use the
[feature index](FeatureCodeIndex.md#04-bag-party-dex-and-game-actions).
