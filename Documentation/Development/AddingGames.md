# Adding games and families

## Contents

- [01] [Choose the scope](#01-choose-the-scope)
- [02] [Integration points](#02-integration-points)
- [03] [Maps and data](#03-maps-and-data)
- [04] [Families](#04-families)
- [05] [Verification](#05-verification)

## [01] Choose the scope

Use GitHub Issues for game, map and feature requests. Record the title,
system, region, revision, translation or patch, and emulator/core. Define the
first useful feature, such as launching, map browsing or live tracking. A
launch entry does not establish live tracking.

Use another game's reader only when its actual layout matches. Related games
can change map tables, pointers, item IDs and coordinate units. Crown, for
example, has different item IDs and map scripts from FireRed despite its
FireRed-style map headers.

## [02] Integration points

1. Read [architecture](Architecture.md) and the closest implementation under
   `Android/source/.../games/` and `Android/smali*/.../games/`.
2. Choose a stable game ID and family/category ID. Search the entire source
   tree for the nearest working game's ID; integration spans Java and smali.
3. Add a profile in
   `Android/smali_classes3/com/chimeragaming/pixelnavigator/GameRegistry.smali`.
   Update the array allocation and element assignments consistently.
4. Add the real launch, ROM-selection, tracker and game-page dispatch for the
   new ID. Check `MainActivity` smali and relevant Java helpers. A registry
   entry alone does not create a tracker.
5. Keep readers and views with their game. Check ROM identity, pointer ranges,
   read lengths and transitions before publishing a frame. Keep intentional
   memory actions separate from ordinary reading.
6. Add compile stubs only for signatures the recovered runtime supplies.
   Follow the helper compiler's source and dex selection.

Document unresolved fields as unknown. Do not invent addresses or mark an
unfinished feature as released.

## [03] Maps and data

Keep packages at `Maps/<system>/<series>/<game>/<version>/<package>.zip` and
preserve existing internal paths. Some game IDs and map folder names differ;
use the existing `mapFolder` mapping. See
[map packages](../Technical/MapPacks.md).

Update relevant extractors, `Scripts/bundled-maps.json`,
`Scripts/on-demand-map-packs.json`, and the asset registry when the game uses
them. To change an existing map, preserve its ID and archive entry path,
rebuild the affected package, update metadata, and test its rendering and
transitions. State whether geometry, artwork, collision, height, exits or
labels changed.

Record new discoveries under `Documentation/ReverseEngineering/`, including
input version/hash, offsets, units, extraction commands and remaining
unknowns. Game artwork, extracted data and third-party patches retain separate
rights; read `NOTICE.md` before adding material.

## [04] Families

Reuse an existing family/category when appropriate. For a new family, add its
name and permitted artwork through `GameFamiliesHome.java` and set its
category on the game profiles. Check `SystemFamilies.java` and filtering so it
appears under the right system. Package grouping and validator series tables
must agree.

Create shared family code only when there is actual shared behavior. Do not
add empty family directories or generic placeholder renderers.

## [05] Verification

Run the existing tests nearest the changed reader or parser, validate
packages, and build using the documented script. Use isolated saves and
captured fixtures for write actions. Preserve ongoing game progress.

Check wrong-ROM rejection, reconnection, movement, room changes, battle
entry/exit, configuration persistence, and both 1920 x 1080 and 1240 x 1080
layouts. Check collision, height, zoom and widescreen only where implemented.
Report unavailable ROM/device checks explicitly.

A pull request should state what changed, why, affected games, exact version,
tests and remaining limitations. Include permitted fixtures, never ROMs,
private saves, signing keys, sensitive logs or recovery archives.
