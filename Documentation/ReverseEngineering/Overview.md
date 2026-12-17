# Reverse-engineering notes

For the code behind each game, use the
[game code index](../Development/GameCodeIndex.md). For step-by-step map paths,
see [Pokemon](../Development/PokemonMaps.md) and
[Breath of Fire III/IV](../Development/BreathOfFireMaps.md).

For the original game files, archive sections and ROM tables, start with the
[game data index](GameDataIndex.md). It covers every registered profile and
links the original data locations to the corresponding game code and tools.

## Contents

- [01] [Scope and evidence](#01-scope-and-evidence)
- [02] [Existing findings](#02-existing-findings)
- [03] [Reproducing research](#03-reproducing-research)
- [04] [Recording new findings](#04-recording-new-findings)

## [01] Scope and evidence

These documents preserve game-specific findings from existing extractors,
readers and recorded investigations. Historical test counts describe those
investigations and do not establish complete playthrough coverage.

Offsets apply to the identified ROM/disc version. Distinguish ROM offsets,
absolute emulated addresses, core memory offsets and structure-relative
offsets. Validate game identity before using them. Unknown fields and
hypotheses must remain marked as such.

## [02] Existing findings

| Game | Notes |
| --- | --- |
| Final Fantasy I, Dawn of Souls | [Atlas and actors](FinalFantasy/DawnOfSouls-Atlas.md), [items and events](FinalFantasy/DawnOfSouls-Items.md), [visual layers](FinalFantasy/DawnOfSouls-Visual-Audit.md) |
| Final Fantasy II, Dawn of Souls | [Native engine](FinalFantasy/DawnOfSouls-FF2.md), [treasure](FinalFantasy/DawnOfSouls-FF2-Items.md), [visual resources](FinalFantasy/DawnOfSouls-FF2-Visual-Audit.md) |
| Dawn of Souls integration | [Part routing and download behavior](FinalFantasy/DawnOfSouls-Integration.md) |
| Final Fantasy IV Advance | [Map and validation scope](FinalFantasy/FinalFantasyIV.md) |
| Final Fantasy V Advance | [Native backgrounds, actors and treasure](FinalFantasy/FinalFantasyV.md) |
| Dragon Warrior I & II | [Native positions, chests and brightness](DragonQuest/DragonWarrior.md) |
| Breath of Fire GBA | [Map catalog](../../Romhacking/GBA/BOF1/MAPS.md), [ROM research](../../Romhacking/GBA/BOF1/README.md), [DrWarp and runtime](BreathOfFire.md) |
| Breath of Fire III | [Existing ROM notes](../../Romhacking/PS1/BOF3/README.md), [field memory](BreathOfFire.md), [rendering](../Technical/Rendering.md) |
| Pokemon Crown and Unbound | [Native data differences](Pokemon.md) |
| Golden Sun | [State, sprites, lighting and items](GoldenSun.md) |
| Metroid: Zero Mission | [Native slot offsets](OtherGames.md) |

The maintained Java game directories, recovered smali game packages and
`Scripts/Extract-*` tools contain additional exact definitions. This index is
not a claim that every binary format in the repository has been fully decoded.

## [03] Reproducing research

Use a matching locally supplied game image and the relevant extractor's
command line. Follow its existing bounds/identity checks. Run native decoder
fixtures in isolated memory and keep original images and saves unchanged. Some
historical `build/` reports and captured states are private local evidence and
are not distributed; regenerate equivalent inputs to reproduce their
comparisons.

For graphics, compare matching RAM/VRAM/OAM/palette/IO snapshots. A screenshot
captured after a different frame or immediately after state restoration can be
stale. Preserve the distinction between native world positions and displayed
camera/OAM positions rather than adding a global offset to hide differences.

## [04] Recording new findings

Include exact version and hash, address space, offset, field width, byte
order, units, record stride, valid range and the source routine or fixture
that proves the interpretation. Describe collection flag polarity and
visibility separately from inventory contents. State which cases were tested
and which remain unknown.

Use searchable numbered sections for long notes. Keep reusable technical
findings here and private progress logs, prompts, device identifiers,
credentials and capture archives outside the public documentation.
