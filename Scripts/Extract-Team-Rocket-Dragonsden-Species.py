"""Extract native TRE Johto Dex names and normal/shiny battle portraits."""

import argparse
import hashlib
import importlib.util
import io
import json
import struct
import os
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

from PIL import Image


ROOT = Path(__file__).resolve().parents[1]
ROM_ARCHIVE = Path(os.environ.get("PIXELNAVIGATOR_ROM_DIR", ROOT / "build/inputs")) / 'TRE Johto Release April 30, 2025.zip'
ROM_NAME = "TRE Johto Release April 30, 2025.gba"
ROM_SHA256 = "560c746d5b9b123dae25879979a120a1985cbb032e329b336ddfac4e83b6a6b1"
PACKAGE = (ROOT / "Maps/GBA/pokemon/pokemon_team_rocket_edition_dragonsden/"
           "johto-2025-04-30/pokemon_team_rocket_edition_dragonsden_game_assets_part01.zip")
SPECIES_COUNT = 1395
NAME_TABLE = 0x598688
STATS_TABLE = 0x5AD350
NATIONAL_TABLE = 0x5AA1F2
# Wild-facing front portraits; 0x548994 contains the rear battle sprites.
FRONT_SPRITES = 0x561520
NORMAL_PALETTES = 0x54D264
SHINY_PALETTES = 0x551B3C

spec = importlib.util.spec_from_file_location("water_blue_maps", ROOT / "Scripts/Extract-WaterBlue-Maps.py")
maps = importlib.util.module_from_spec(spec)
spec.loader.exec_module(maps)
text_spec = importlib.util.spec_from_file_location("native_text", ROOT / "Scripts/Extract-Unbound-Localization.py")
native_text = importlib.util.module_from_spec(text_spec)
text_spec.loader.exec_module(native_text)


def native_palette(rom, species, table, tag):
    at = table + species * 8
    if rom.u32(at + 4) != tag:
        raise ValueError(f"Unexpected palette tag for species {species}")
    raw = maps.decompress(rom.data, rom.ptr(at))
    if len(raw) != 32:
        raise ValueError(f"Unexpected palette length for species {species}")
    return [((value & 31) * 255 // 31,
             ((value >> 5) & 31) * 255 // 31,
             ((value >> 10) & 31) * 255 // 31,
             0 if index == 0 else 255)
            for index, value in enumerate(struct.unpack("<16H", raw))]


def sprite_indices(rom, species):
    at = FRONT_SPRITES + (species - 1) * 8
    if rom.u16(at + 4) != 2048 or rom.u16(at + 6) != species:
        raise ValueError(f"Unexpected front-sprite descriptor for species {species}")
    raw = maps.decompress(rom.data, rom.ptr(at))
    if len(raw) < 2048 or len(raw) % 2048:
        raise ValueError(f"Unexpected front-sprite length for species {species}")
    # The final placeholder species stores two frames despite its 2048-byte
    # descriptor. The first native frame is the portrait used by the game.
    raw = raw[:2048]
    return [((raw[((y // 8) * 8 + x // 8) * 32 + (y % 8) * 4 + (x % 8) // 2]
               >> ((x & 1) * 4)) & 15)
            for y in range(64) for x in range(64)]


def picture(indices, palette):
    result = Image.new("RGBA", (64, 64))
    result.putdata([palette[index] for index in indices])
    output = io.BytesIO()
    result.save(output, format="PNG", optimize=True)
    return output.getvalue()


def species_catalog(rom):
    result = []
    for species in range(1, SPECIES_COUNT + 1):
        name = native_text.decode(rom.data[NAME_TABLE + species * 11:
                                           NAME_TABLE + (species + 1) * 11])
        national = rom.u16(NATIONAL_TABLE + species * 2)
        if not 1 <= national <= 1025 or not name or set(name) <= set("?-. "):
            continue
        stats = STATS_TABLE + species * 36
        result.append({"id": species, "name": name, "nationalDex": national,
                       "type1": rom.data[stats + 6], "type2": rom.data[stats + 7]})
    if result[0]["name"] != "Bulbasaur" or result[0]["nationalDex"] != 1:
        raise ValueError("TRE species catalog does not match this release")
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--preview-dir", type=Path)
    args = parser.parse_args()
    with ZipFile(ROM_ARCHIVE) as source:
        data = source.read(ROM_NAME)
    if hashlib.sha256(data).hexdigest() != ROM_SHA256:
        raise ValueError("Supplied TRE Johto ROM does not match the verified release")
    rom = maps.Rom(data)
    catalog = species_catalog(rom)
    if args.preview_dir:
        args.preview_dir.mkdir(parents=True, exist_ok=True)
        for species in (1, 4, 18, 150):
            indices = sprite_indices(rom, species)
            for variant, table, tag in (("normal", NORMAL_PALETTES, species),
                                        ("shiny", SHINY_PALETTES, species + 5000)):
                pixels = picture(indices, native_palette(rom, species, table, tag))
                (args.preview_dir / f"{species}_{variant}.png").write_bytes(pixels)
        print(f"Previewed 4 native normal/shiny pairs; {len(catalog)} Dex entries", flush=True)
        return
    PACKAGE.parent.mkdir(parents=True, exist_ok=True)
    with ZipFile(PACKAGE, "w", ZIP_DEFLATED, compresslevel=7) as archive:
        archive.writestr("battle_dex/species.json", json.dumps(catalog, ensure_ascii=False,
                                                                separators=(",", ":")))
        for species in range(1, SPECIES_COUNT + 1):
            indices = sprite_indices(rom, species)
            archive.writestr(f"battle_dex/{species}.png",
                             picture(indices, native_palette(rom, species,
                                                             NORMAL_PALETTES, species)))
            archive.writestr(f"battle_dex/shiny/{species}.png",
                             picture(indices, native_palette(rom, species,
                                                             SHINY_PALETTES, species + 5000)))
            if species % 100 == 0:
                print(f"Rendered {species}/{SPECIES_COUNT} native portrait pairs", flush=True)
    print(f"Extracted {len(catalog)} Dex records and {SPECIES_COUNT} native normal/shiny pairs", flush=True)


if __name__ == "__main__":
    main()
