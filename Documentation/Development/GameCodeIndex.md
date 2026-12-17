# Game code index

Find the game below, then follow its map/resource code, state reader and drawing
code. Tool links show the existing extraction or packaging entry points.
Some features share a file, so a file can appear under more than one role.

- [Original game files and data tables](../ReverseEngineering/GameDataIndex.md)
- [Every registered game and version](RegisteredGameCode.md)
- [Shared app features](FeatureCodeIndex.md)
- [Pokemon map walkthrough](PokemonMaps.md)
- [Breath of Fire III and IV map walkthrough](BreathOfFireMaps.md)

Java links point to maintained helpers. Smali links point to recovered runtime
implementations where there is no maintained Java replacement. Compile stubs
supply signatures only; they are not the implementation to edit.

A source link describes where work lives, not a complete compatibility rating.
Check the [game inventory](../GameSupport/SupportedGames.md) for tracking routes
and the [label audit](../GameSupport/TrackingStatus.md) for the earlier registry flags
and their corrections. Tools may require local ROMs, staged inputs
or reference modules.

## Contents

- [[01] Pokemon](#01-pokemon)
- [[02] Breath of Fire](#02-breath-of-fire)
- [[03] Final Fantasy](#03-final-fantasy)
- [[04] Dragon Quest](#04-dragon-quest)
- [[05] Castlevania](#05-castlevania)
- [[06] Dragon Ball Z](#06-dragon-ball-z)
- [[07] Metroid](#07-metroid)
- [[08] Mega Man](#08-mega-man)
- [[09] The Legend of Zelda](#09-the-legend-of-zelda)
- [[10] Golden Sun](#10-golden-sun)
- [[11] Kingdom Hearts](#11-kingdom-hearts)
- [[12] Jak and Daxter](#12-jak-and-daxter)
- [[13] NES dungeon games](#13-nes-dungeon-games)
- [[14] Wizardry](#14-wizardry)
- [[15] Super Mario](#15-super-mario)

## [01] Pokemon

Start with [how Pokemon maps work](PokemonMaps.md). It separates shared GBA
configuration from Crown, Clover, Unbound, Odyssey, SoulGold, Crystal, Monomyth
and Team Rocket work, and links their actual catalog, reader and draw methods.
RPG Maker XP fan maps belong to the [separate project](../GameSupport/PokemonFanMaps.md).

## [02] Breath of Fire

Read the [BOF III/IV 3D map walkthrough](BreathOfFireMaps.md) for the
geometry, camera, texture and actor paths. GBA and Dragon Quarter use separate
implementations listed below.

### Breath of Fire GBA

- Map/resource entry: [Bof1GbaMap.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap.java).
- State/coordinates: [Bof1GbaState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState.java).
- Drawing/view: [Bof1GbaTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView.java).
- Extraction/packaging: [Extract-Bof1-Gba.py](../../Scripts/Extract-Bof1-Gba.py).

### Breath of Fire II GBA

- Map/resource entry: [Bof2GbaLiveAtlas.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas.java).
- State/coordinates: [Bof2GbaState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState.java).
- Drawing/view: [Bof2GbaTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView.java).
- Extraction/packaging: [Extract-Bof2-Gba.py](../../Scripts/Extract-Bof2-Gba.py), [Render-Bof2-Gba-Maps.py](../../Scripts/Render-Bof2-Gba-Maps.py).

### Breath of Fire III

- Map/resource entry: [Bof3Geometry.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry.java).
- State/coordinates: [Bof3FieldState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState.java).
- Drawing/view: [Bof3NativeMap.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap.java).
- Extraction/packaging: [Extract-Bof3-Maps.py](../../Scripts/Extract-Bof3-Maps.py), [Export-Bof3-Geometry.py](../../Scripts/Export-Bof3-Geometry.py).

### Breath of Fire IV

- Map/resource entry: [Bof4FieldMap.java](../../Android/source/com/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap.java).
- State/coordinates: [BreathOfFireIVMemoryReader.smali](../../Android/smali_classes9/com/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader.smali).
- Drawing/view: [BreathOfFireIVTrackingView.smali](../../Android/smali_classes9/com/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView.smali).
- Extraction/packaging: [Extract-Bof4-Maps.py](../../Scripts/Extract-Bof4-Maps.py), [Export-Bof4-Geometry.py](../../Scripts/Export-Bof4-Geometry.py).

### Breath of Fire Dragon Quarter

- Map/resource entry: [DragonQuarterTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView.java).
- State/coordinates: [DragonQuarterState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState.java).
- Drawing/view: [DragonQuarterTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView.java).
- Extraction/packaging: [Extract-DragonQuarter-Maps.py](../../Scripts/Extract-DragonQuarter-Maps.py), [Extract-DragonQuarter-Rendering.py](../../Scripts/Extract-DragonQuarter-Rendering.py).

## [03] Final Fantasy

FF1 and FF2 share selection and atlas infrastructure, but use separate state,
item and resource decoders. See the [FF1/FF2 research index](../ReverseEngineering/Overview.md#02-existing-findings).

### Final Fantasy I and II Dawn of Souls

For the second game's state and pickups, also read
[DawnOfSouls2State.java](../../Android/source/com/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State.java)
and [DawnOfSouls2Items.java](../../Android/source/com/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2Items.java).

- Map/resource entry: [DawnOfSoulsAtlas.java](../../Android/source/com/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas.java).
- State/coordinates: [DawnOfSoulsReader.java](../../Android/source/com/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader.java).
- Drawing/view: [DawnOfSoulsTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView.java).
- Extraction/packaging: [Extract-DawnOfSoulsMaps.py](../../Scripts/Extract-DawnOfSoulsMaps.py), [Package-DawnOfSoulsAtlas.py](../../Scripts/Package-DawnOfSoulsAtlas.py), [Package-DawnOfSouls2Atlas.py](../../Scripts/Package-DawnOfSouls2Atlas.py).

### Final Fantasy III NES

- Map/resource entry: [FinalFantasyIIIAtlas.java](../../Android/source/com/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas.java).
- State/coordinates: [FinalFantasyIIIState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState.java).
- Drawing/view: [FinalFantasyIIITrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView.java).
- Extraction/packaging: [ff3-extract-atlas.py](../../Scripts/ff3-extract-atlas.py).

### Final Fantasy IV Advance

- Map/resource entry: [FinalFantasyIVAtlas.java](../../Android/source/com/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas.java).
- State/coordinates: [FinalFantasyIVState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState.java).
- Drawing/view: [FinalFantasyIVTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView.java).
- Extraction/packaging: [Prepare-Final-Fantasy-IV-Pack.py](../../Scripts/Prepare-Final-Fantasy-IV-Pack.py).

### Final Fantasy V Advance

- Map/resource entry: [FinalFantasyVAtlas.java](../../Android/source/com/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas.java).
- State/coordinates: [FinalFantasyVState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState.java).
- Drawing/view: [FinalFantasyVTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView.java).
- Extraction/packaging: [Prepare-Final-Fantasy-V-Pack.py](../../Scripts/Prepare-Final-Fantasy-V-Pack.py).

### Final Fantasy VI Advance

- Map/resource entry: [FinalFantasyVIAtlas.java](../../Android/source/com/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas.java).
- State/coordinates: [FinalFantasyVIState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState.java).
- Drawing/view: [FinalFantasyVITrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView.java).
- Extraction/packaging: [Extract-Final-Fantasy-VI-Atlas.py](../../Scripts/Extract-Final-Fantasy-VI-Atlas.py), [Prepare-Final-Fantasy-VI-Pack.py](../../Scripts/Prepare-Final-Fantasy-VI-Pack.py).

## [04] Dragon Quest

### Dragon Warrior I and II

- Map/resource entry: [DragonWarriorAtlas.java](../../Android/source/com/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas.java).
- State/coordinates: [DragonWarriorState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState.java).
- Drawing/view: [DragonWarriorTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView.java).
- Extraction/packaging: [Extract-Dragon-Warrior-Maps.py](../../Scripts/Extract-Dragon-Warrior-Maps.py).

### Dragon Warrior III

- Map/resource entry: [DragonWarriorIIIAtlas.java](../../Android/source/com/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas.java).
- State/coordinates: [DragonWarriorIIIState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState.java).
- Drawing/view: [DragonWarriorIIITrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView.java).
- Extraction/packaging: [Extract-Dragon-Warrior-III-Maps.py](../../Scripts/Extract-Dragon-Warrior-III-Maps.py).

### Dragon Quest IV

- Map/resource entry: [DragonQuestIVAtlas.java](../../Android/source/com/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas.java).
- State/coordinates: [DragonQuestIVState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState.java).
- Drawing/view: [DragonQuestIVScenePainter.java](../../Android/source/com/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter.java).
- Extraction/packaging: [Extract-Dq4-Native.py](../../Scripts/Extract-Dq4-Native.py), [Export-Dq4-Scenes.py](../../Scripts/Export-Dq4-Scenes.py).

### Dragon Quest V PS2

- Map/resource entry: [DragonQuestVAtlas.java](../../Android/source/com/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas.java).
- State/coordinates: [DragonQuestVState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState.java).
- Drawing/view: [DragonQuestVScenePainter.java](../../Android/source/com/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter.java).
- Extraction/packaging: [Extract-Dq5-Native.py](../../Scripts/Extract-Dq5-Native.py), [Extract-Dq5-Scenes.py](../../Scripts/Extract-Dq5-Scenes.py), [Build-Dq5-Native-Atlas.py](../../Scripts/Build-Dq5-Native-Atlas.py).

## [05] Castlevania

The `castlevaniadsv` package here serves Aria and Harmony on GBA.
[Research notes](../ReverseEngineering/Castlevania.md) describe the separate
coordinate, entity and gate paths.

### Circle of the Moon

- Map/resource entry: [CastlevaniaCotmBackground.smali](../../Android/smali_classes4/com/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmBackground.smali).
- State/coordinates: [CotmEntities.java](../../Android/source/com/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities.java).
- Drawing/view: [CastlevaniaCotmTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView.java).
- Extraction/packaging: [Extract-Castlevania.rb](../../Scripts/Extract-Castlevania.rb), [Package-Castlevania.py](../../Scripts/Package-Castlevania.py).

### Aria of Sorrow and Harmony of Dissonance

- Map/resource entry: [DsvTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView.java).
- State/coordinates: [DsvEntities.java](../../Android/source/com/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities.java).
- Drawing/view: [DsvTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView.java).
- Extraction/packaging: [Extract-Castlevania.rb](../../Scripts/Extract-Castlevania.rb), [Package-Castlevania.py](../../Scripts/Package-Castlevania.py).

## [06] Dragon Ball Z

### The Legacy of Goku

- Map/resource entry: [LegacyOfGokuMapCatalog.smali](../../Android/smali_classes11/com/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog.smali).
- State/coordinates: [Legacy1State.java](../../Android/source/com/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State.java).
- Drawing/view: [LegacyOfGokuTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView.java).
- Extraction/packaging: [Extract-Legacy1-Sprites.py](../../Scripts/Extract-Legacy1-Sprites.py).

### The Legacy of Goku II

- Map/resource entry: [Legacy2TrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView.java).
- State/coordinates: [Legacy2State.java](../../Android/source/com/chimeragaming/pixelnavigator/games/legacy2/Legacy2State.java).
- Drawing/view: [Legacy2TrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView.java).
- Extraction/packaging: [Extract-Legacy2.py](../../Scripts/Extract-Legacy2.py).

### Buu's Fury

- Map/resource entry: [BuuFuryTrackingView.smali](../../Android/smali_classes9/com/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView.smali).
- State/coordinates: [BuuFuryLiveOamReader.smali](../../Android/smali_classes9/com/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader.smali).
- Drawing/view: [BuuFuryTrackingView.smali](../../Android/smali_classes9/com/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView.smali).

## [07] Metroid

### Classic NES Series Metroid

- Map/resource entry: [ClassicMetroidState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState.java).
- State/coordinates: [ClassicMetroidState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState.java).
- Drawing/view: [ClassicMetroidTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView.java).
- Extraction/packaging: [Extract-Classic-Metroid.py](../../Scripts/Extract-Classic-Metroid.py).

### Metroid Fusion

- Map/resource entry: [FusionRooms.java](../../Android/source/com/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms.java).
- State/coordinates: [MetroidFusionMemoryReader.smali](../../Android/smali_classes9/com/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader.smali).
- Drawing/view: [MetroidFusionTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView.java).
- Extraction/packaging: [Extract-Metroid-Sprites.py](../../Scripts/Extract-Metroid-Sprites.py).

### Metroid Zero Mission

- Map/resource entry: [ZeroRooms.java](../../Android/source/com/chimeragaming/pixelnavigator/games/metroidzero/ZeroRooms.java).
- State/coordinates: [ZeroEntities.java](../../Android/source/com/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities.java).
- Drawing/view: [ZeroMissionTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView.java).
- Extraction/packaging: [Extract-Zero-Mission.py](../../Scripts/Extract-Zero-Mission.py).

## [08] Mega Man

### Battle Network 1

- Map/resource entry: [MegaManBn1MapCatalog.smali](../../Android/smali_classes15/com/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog.smali).
- State/coordinates: [MegaManBn1MemoryReader.smali](../../Android/smali_classes15/com/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MemoryReader.smali).
- Drawing/view: [MegaManBn1TrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1TrackingView.java).
- Extraction/packaging: [Extract-MegaMan-BN1-Maps.py](../../Scripts/Extract-MegaMan-BN1-Maps.py).

### Battle Network 2

- Map/resource entry: [MegaManBn2TrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView.java).
- State/coordinates: [MegaManBn2TrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView.java).
- Drawing/view: [MegaManBn2TrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/megamanbn2/MegaManBn2TrackingView.java).
- Extraction/packaging: [Extract-MegaMan-BN2-Maps.py](../../Scripts/Extract-MegaMan-BN2-Maps.py).

### Battle Network 3 Blue

- Map/resource entry: [MegaManBn3BlueTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/megamanbn3/MegaManBn3BlueTrackingView.java).
- State/coordinates: [MegaManBn3BlueTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/megamanbn3/MegaManBn3BlueTrackingView.java).
- Drawing/view: [MegaManBn3BlueTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/megamanbn3/MegaManBn3BlueTrackingView.java).
- Extraction/packaging: [Extract-MegaMan-BN3-Maps.py](../../Scripts/Extract-MegaMan-BN3-Maps.py).

### Battle Network 4 Red Sun

- Map/resource entry: [MegaManBn4RedSunTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView.java).
- State/coordinates: [MegaManBn4RedSunTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView.java).
- Drawing/view: [MegaManBn4RedSunTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView.java).
- Extraction/packaging: [Extract-MegaMan-BN4-Maps.py](../../Scripts/Extract-MegaMan-BN4-Maps.py).

### Battle Network 5 Team Colonel

- Map/resource entry: [MegaManBn5TeamColonelTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView.java).
- State/coordinates: [MegaManBn5TeamColonelTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView.java).
- Drawing/view: [MegaManBn5TeamColonelTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/megamanbn5/MegaManBn5TeamColonelTrackingView.java).
- Extraction/packaging: [Extract-MegaMan-BN5-Maps.py](../../Scripts/Extract-MegaMan-BN5-Maps.py).

### Battle Network 6 Cybeast Gregar

- Map/resource entry: [MegaManBn6CybeastGregarTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView.java).
- State/coordinates: [MegaManBn6CybeastGregarTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView.java).
- Drawing/view: [MegaManBn6CybeastGregarTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView.java).
- Extraction/packaging: [Extract-MegaMan-BN6-Maps.py](../../Scripts/Extract-MegaMan-BN6-Maps.py).

## [09] The Legend of Zelda

### A Link to the Past GBA

- Map/resource entry: [AlttpBackground.java](../../Android/source/com/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpBackground.java).
- State/coordinates: [AlttpState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState.java).
- Drawing/view: [AlttpTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView.java).

### Oracle of Ages

- Map/resource entry: [OracleAgesTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView.java).
- State/coordinates: [OracleAgesTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView.java).
- Drawing/view: [OracleAgesTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView.java).
- Extraction/packaging: [Extract-Oracle-Ages-Maps.py](../../Scripts/Extract-Oracle-Ages-Maps.py).

### Oracle of Seasons

- Map/resource entry: [OracleSeasonsTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView.java).
- State/coordinates: [OracleSeasonsTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView.java).
- Drawing/view: [OracleSeasonsTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView.java).
- Extraction/packaging: [Extract-Oracle-Seasons-Maps.py](../../Scripts/Extract-Oracle-Seasons-Maps.py).

### The Minish Cap

- Map/resource entry: [MinishCapMapDecoder.smali](../../Android/smali_classes13/com/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder.smali).
- State/coordinates: [MinishCapMemoryReader.smali](../../Android/smali_classes13/com/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader.smali).
- Drawing/view: [MinishCapTrackingView.smali](../../Android/smali_classes13/com/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView.smali).

## [10] Golden Sun

### Golden Sun

- Map/resource entry: [GoldenSunTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView.java).
- State/coordinates: [GoldenSunState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState.java).
- Drawing/view: [GoldenSunTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView.java).
- Extraction/packaging: [Extract-GoldenSun.py](../../Scripts/Extract-GoldenSun.py), [Package-GoldenSun-World.py](../../Scripts/Package-GoldenSun-World.py).

## [11] Kingdom Hearts

### Chain of Memories

- Map/resource entry: [KingdomHeartsComRoomRenderer.smali](../../Android/smali_classes11/com/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer.smali).
- State/coordinates: [KingdomHeartsComMemoryReader.smali](../../Android/smali_classes11/com/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader.smali).
- Drawing/view: [KingdomHeartsComTrackingView.smali](../../Android/smali_classes11/com/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView.smali).

## [12] Jak and Daxter

The terrain/world implementation below is for The Precursor Legacy. Jak II,
Jak 3 and The Lost Frontier have separate registry entries; this does not assign
them this renderer or claim they have live tracking. See
[registered games](RegisteredGameCode.md).

### The Precursor Legacy

- Map/resource entry: [PrecursorWorldLayout.java](../../Android/source/com/chimeragaming/pixelnavigator/games/jak/PrecursorWorldLayout.java).
- State/coordinates: [PrecursorState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/jak/PrecursorState.java).
- Drawing/view: [PrecursorTerrainView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView.java).
- Extraction/packaging: [Prepare-PrecursorWorldSurface.py](../../Scripts/Prepare-PrecursorWorldSurface.py), [Prepare-PrecursorWorldWater.py](../../Scripts/Prepare-PrecursorWorldWater.py).

## [13] NES dungeon games

### The Bard's Tale

- Map/resource entry: [BardsTaleTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView.java).
- State/coordinates: [BardsTaleState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState.java).
- Drawing/view: [BardsTaleTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView.java).
- Extraction/packaging: [Extract-Bards-Tale-Maps.py](../../Scripts/Extract-Bards-Tale-Maps.py).

### Dragon Wars

- Map/resource entry: [DragonWarsAtlas.java](../../Android/source/com/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas.java).
- State/coordinates: [DragonWarsState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState.java).
- Drawing/view: [DragonWarsTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView.java).
- Extraction/packaging: [Extract-Dragon-Wars-Maps.py](../../Scripts/Extract-Dragon-Wars-Maps.py).

### Might and Magic

- Map/resource entry: [MightMagicTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView.java).
- State/coordinates: [MightMagicState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState.java).
- Drawing/view: [MightMagicTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView.java).
- Extraction/packaging: [Extract-Might-Magic-Nes-Maps.py](../../Scripts/Extract-Might-Magic-Nes-Maps.py).

### Pool of Radiance

- Map/resource entry: [PoolRadianceAtlas.java](../../Android/source/com/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas.java).
- State/coordinates: [PoolRadianceState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState.java).
- Drawing/view: [PoolRadianceTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView.java).
- Extraction/packaging: [Extract-Pool-Radiance-Maps.py](../../Scripts/Extract-Pool-Radiance-Maps.py).

### Swords and Serpents

- Map/resource entry: [SwordsSerpentsAtlas.java](../../Android/source/com/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas.java).
- State/coordinates: [SwordsSerpentsState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState.java).
- Drawing/view: [SwordsSerpentsTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView.java).
- Extraction/packaging: [Extract-Swords-Serpents-Maps.py](../../Scripts/Extract-Swords-Serpents-Maps.py).

## [14] Wizardry

### Proving Grounds of the Mad Overlord

- Map/resource entry: [WizardryAtlas.java](../../Android/source/com/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas.java).
- State/coordinates: [WizardryState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/wizardry/WizardryState.java).
- Drawing/view: [WizardryTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/wizardry/WizardryTrackingView.java).
- Extraction/packaging: [Extract-Wizardry-Nes-Maps.py](../../Scripts/Extract-Wizardry-Nes-Maps.py).

### Knight of Diamonds and Legacy of Llylgamyn

- Map/resource entry: [WizardryScenarioAtlas.java](../../Android/source/com/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas.java).
- State/coordinates: [WizardryScenarioState.java](../../Android/source/com/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState.java).
- Drawing/view: [WizardryScenarioTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView.java).
- Extraction/packaging: [Extract-Wizardry-Scenarios.py](../../Scripts/Extract-Wizardry-Scenarios.py).

## [15] Super Mario

### Super Mario Bros Deluxe

- Map/resource entry: [MarioDeluxeTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView.java).
- State/coordinates: [MarioDeluxeTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView.java).
- Drawing/view: [MarioDeluxeTrackingView.java](../../Android/source/com/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView.java).
- Extraction/packaging: [Extract-Super-Mario-Deluxe-Maps.py](../../Scripts/Extract-Super-Mario-Deluxe-Maps.py).
