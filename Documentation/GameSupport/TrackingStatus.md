# Game tracking routes

## Contents

- [01] [Summary](#01-summary)
- [02] [Seasons and Battle Network 4-6](#02-seasons-and-battle-network-4-6)
- [03] [The Pokemon helper name](#03-the-pokemon-helper-name)
- [04] [The Precursor Legacy](#04-the-precursor-legacy)
- [05] [Jak II, Jak 3 and The Lost Frontier](#05-jak-ii-jak-3-and-the-lost-frontier)
- [06] [Tracker registration](#06-tracker-registration)

## [01] Summary

The registry contains 79 profiles: 76 LIVE and three LAUNCH_ONLY. A profile's
label and its route in `MainActivity` describe how the companion opens. The
dedicated views then read game state and draw the live map.

| Games | Registry label | Tracker route |
| --- | --- | --- |
| Oracle of Seasons | LIVE | Dedicated Seasons view |
| Battle Network 4: Red Sun | LIVE | Dedicated Red Sun view |
| Battle Network 5: Team Colonel | LIVE | Dedicated Team Colonel view |
| Battle Network 6: Cybeast Gregar | LIVE | Dedicated Gregar view |
| Pokemon Sunset, Water Blue and Eclat Pourpre | LIVE | Shared FireRed reader with per-game configurations |
| Pokemon Team Rocket Edition (Dragonsden) | LIVE | Team Rocket configuration and shared reader |
| Jak and Daxter: The Precursor Legacy | LIVE | Precursor state reader and tracking view |
| Jak II, Jak 3 and The Lost Frontier | LAUNCH_ONLY | ROM and launch handling |

See [Registered games](SupportedGames.md) for the full list and
[GameRegistry](../../Android/smali_classes3/com/chimeragaming/pixelnavigator/GameRegistry.smali)
for the profile definitions. LIVE describes the implemented route; each
game's version and package requirements still apply.

## [02] Seasons and Battle Network 4-6

MainActivity dispatches these games to dedicated trackers before it reaches
the general LIVE/PREVIEW flag gate. Their polling loops read game memory and
update map/player state; they are not just launch buttons or static map
previews. The registry also labels these profiles LIVE, so the library cards
show the live-companion status.

- Oracle of Seasons: [activity route](../../Android/smali_classes3/com/chimeragaming/pixelnavigator/MainActivity.smali#L21997); [live poll()](../../Android/source/com/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView.java#L322).
- Mega Man Battle Network 4: Red Sun: [activity route](../../Android/smali_classes3/com/chimeragaming/pixelnavigator/MainActivity.smali#L22097); [live poll()](../../Android/source/com/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView.java#L59).
- Mega Man Battle Network 5: Team Colonel: [activity route](../../Android/smali_classes3/com/chimeragaming/pixelnavigator/MainActivity.smali#L22106); [live poll()](../../Android/source/com/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView.java#L59).
- Mega Man Battle Network 6: Cybeast Gregar: [activity route](../../Android/smali_classes3/com/chimeragaming/pixelnavigator/MainActivity.smali#L22115); [live poll()](../../Android/source/com/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView.java#L59).

Battle Network 4-6 use the shared native sprite reader, with separate scene
readers for the supported editions:

- [readSceneBn4RedSun()](../../Android/source/com/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites.java#L150).
- [readSceneBn5TeamColonel()](../../Android/source/com/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites.java#L187).
- [readSceneBn6CybeastGregar()](../../Android/source/com/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites.java#L226).

These methods read the game's own map/player/actor data. The dedicated views
check ROM identity, select the packaged map and draw live positions. Battle
Network 1-3 also use live trackers; see the [game code index](../Development/GameCodeIndex.md).

## [03] The Pokemon helper name

[pokemonLaunchOnly()](../../Android/smali_classes3/com/chimeragaming/pixelnavigator/GameRegistry.smali#L3123) constructs profiles with
[TrackingSupport.LIVE](../../Android/smali_classes3/com/chimeragaming/pixelnavigator/GameRegistry.smali#L3199). The four profiles listed above use this helper. Their
copy operations retain that tracking field.

The shared config lookup calls [WaterBlueTrackerConfig.find()](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs.smali#L5368) for
Sunset, Water Blue and Eclat. [the helper implementation](../../Android/source/com/chimeragaming/pixelnavigator/ui/WaterBlueTrackerConfig.java#L14) supplies their game-specific
configurations. Team Rocket is selected in
[the Team Rocket branch](../../Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs.smali#L5198).

## [04] The Precursor Legacy

Precursor has a dedicated activity route and live memory/state implementation.
Its registry label is LIVE.

- [Dedicated Precursor route](../../Android/smali_classes3/com/chimeragaming/pixelnavigator/MainActivity.smali#L21860).
- [PrecursorState.read()](../../Android/source/com/chimeragaming/pixelnavigator/games/jak/PrecursorState.java#L100) reads the running game state.
- [PrecursorTrackingView](../../Android/source/com/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView.java#L55) handles polling and presentation.

The terrain and stitched world view are indexed in the
[game code guide](../Development/GameCodeIndex.md#12-jak-and-daxter).


## [05] Jak II, Jak 3 and The Lost Frontier

Jak II, Jak 3 and The Lost Frontier have registry entries, ROM/launch handling
and shared Jak launch notices. The inspected checkout does not contain
dedicated tracker dispatch for those IDs or their own live state readers. They
do not inherit Precursor's renderer merely by belonging to the same series.

See [JakGameSupport](../../Android/source/com/chimeragaming/pixelnavigator/ui/JakGameSupport.java#L8) for the launch/patch notice handling, and
[showCompanion()](../../Android/smali_classes3/com/chimeragaming/pixelnavigator/MainActivity.smali#L21709) for tracker selection. The general flag gate eventually
returns to the library with "Tracker unavailable for this game" when no route
can handle a profile.

These three profiles use LAUNCH_ONLY in the registry and support index.

## [06] Tracker registration

The registry labels Seasons, Battle Network 4-6 and Precursor as LIVE. Tracker
selection still needs a matching route in `showCompanion()` and the game's own
state reader. Changing a label does not create a tracker.

For format and rendering tests, see:

- [Seasons map packs](../../Scripts/tests/OracleSeasonsMapPackTest.py#L16).
- [Team Rocket map topology](../../Scripts/tests/TreJohtoMapTopologyTest.java#L3).
- [Testing guide](../Development/Testing.md).
