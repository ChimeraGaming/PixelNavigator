"""Extract Pokemon Eclat Pourpre v2.0.1 maps from the supplied ROM."""

import argparse
import hashlib
import importlib.util
import io
import json
import runpy
import struct
import os
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
ROM = Path(os.environ.get("PIXELNAVIGATOR_ROM_DIR", ROOT / "build/inputs")) / 'Pokemon Version Eclat Pourpre V-2-0-1.gba'
PACKAGE = ROOT / "Maps/GBA/pokemon/pokemon_eclat_pourpre/v2.0.1/pokemon_eclat_pourpre_maps_v2.0.1.zip"
SHA256 = "9d7b78c11dc037b78d6cf7f6a2199106171770e936b539fb1ae031c79a8d99c6"
GROUP_TABLE = 0x34CAF8
GROUP_COUNT = 43
MAP_COUNT = 425

# These maps have nonstandard or placeholder event records. Their tile layouts
# are valid; skip only their unreliable object and item metadata.
SKIP_EVENT_MAPS = {(1, 28), (1, 42), (1, 56), (3, 20), (3, 22)}

spec = importlib.util.spec_from_file_location("water_blue_maps", ROOT / "Scripts/Extract-WaterBlue-Maps.py")
maps = importlib.util.module_from_spec(spec)
spec.loader.exec_module(maps)
maps.GROUP_TABLE = GROUP_TABLE
maps.GROUP_COUNT = GROUP_COUNT
maps.METATILE_BYTES = 16
maps.METATILE_LAYERS = 2
maps.GRAPHICS_ID_OFFSET = 1

SPECIES_NAMES = 0xB24900
SPECIES_INFO = 0xB35500
SPECIES_TO_NATIONAL = 0x8654FE
FRONT_SPRITES = 0x923400
NORMAL_PALETTES = 0xB31600
SHINY_PALETTES = 0xB3C100


def native_name(data, species, characters):
    raw = data[SPECIES_NAMES + species * 11:SPECIES_NAMES + (species + 1) * 11]
    result = []
    for value in raw:
        if value == 255:
            break
        if value not in characters:
            raise ValueError(f"Unknown species-name byte {value:02X} at {species}")
        result.append(characters[value])
    return "".join(result).strip().title()


def front_sprite(rom, species, palette_table):
    picture = FRONT_SPRITES + species * 8
    palette = palette_table + species * 8
    # The ROM header points to the full normal and shiny palette tables. The
    # later species use a different sprite descriptor, though their LZ data
    # still expands to 64x64 4bpp tiles and a 16-color palette.
    legacy = (rom.u16(picture + 4) == 2048
              and rom.u16(picture + 6) == species
              and rom.u32(palette + 4)
              == species + (500 if palette_table == SHINY_PALETTES else 0))
    extended = (species >= 440 and rom.u32(picture + 4) == 256
                and rom.u32(palette + 4) == 0x08000000)
    if not (legacy or extended):
        return None
    raw = maps.decompress(rom.data, rom.ptr(picture))
    colors = maps.decompress(rom.data, rom.ptr(palette))
    if (len(raw) < 2048 or len(raw) % 2048
            or len(colors) < 32 or len(colors) % 32):
        raise ValueError(f"Invalid native sprite for species {species}")
    palette_rgba = []
    for index, color in enumerate(struct.unpack("<16H", colors[:32])):
        palette_rgba.append(((color & 31) * 255 // 31,
                             ((color >> 5) & 31) * 255 // 31,
                             ((color >> 10) & 31) * 255 // 31,
                             0 if index == 0 else 255))
    picture = Image.new("RGBA", (64, 64))
    picture.putdata([
        palette_rgba[(raw[((y // 8) * 8 + x // 8) * 32 + (y % 8) * 4 + (x % 8) // 2]
                      >> ((x & 1) * 4)) & 15]
        for y in range(64) for x in range(64)
    ])
    output = io.BytesIO()
    picture.save(output, format="PNG", optimize=True)
    return output.getvalue()


def species_catalog(rom, archive):
    spec = importlib.util.spec_from_file_location("eclat_native_text", ROOT / "Scripts/Extract-Unbound-Localization.py")
    native_text = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(native_text)
    with ZipFile(ROOT / "Maps/GBA/pokemon/pokemon_radical_red/v4.1/pokemon_radical_red_maps_v4.1.zip") as reference:
        reference_files = set(reference.namelist())
        species = []
        native_art = reference_art = shiny_art = 0
        for number in range(1, 861):
            national = rom.u16(SPECIES_TO_NATIONAL + number * 2)
            if not 1 <= national <= 807:
                continue
            name = native_name(rom.data, number, native_text.CHARS)
            if not name or name == "--------":
                continue
            stats = SPECIES_INFO + number * 28
            species.append({"id": number, "name": name,
                            "nationalDex": national,
                            "type1": rom.data[stats + 6],
                            "type2": rom.data[stats + 7]})
            normal = front_sprite(rom, number, NORMAL_PALETTES)
            if normal is not None:
                native_art += 1
            else:
                fallback = f"battle_dex/{national}.png"
                if fallback in reference_files:
                    normal = reference.read(fallback)
                    reference_art += 1
            if normal is not None:
                archive.writestr(f"battle_dex/{number}.png", normal)
            shiny = front_sprite(rom, number, SHINY_PALETTES)
            if shiny is not None:
                shiny_art += 1
                archive.writestr(f"battle_dex/shiny/{number}.png", shiny)
        archive.writestr("battle_dex/species.json", json.dumps(species, ensure_ascii=False, separators=(",", ":")))
    print(f"Dex: {len(species)} named species, {native_art} native portraits, "
          f"{reference_art} reference portraits, {shiny_art} native shiny portraits")


def entries(rom):
    starts = [rom.ptr(GROUP_TABLE + group * 4) for group in range(GROUP_COUNT)]
    result = []
    for group, start in enumerate(starts):
        end = starts[group + 1] if group + 1 < GROUP_COUNT else GROUP_TABLE
        if end < start or (end - start) % 4:
            raise ValueError(f"Invalid map group {group}")
        for number in range((end - start) // 4):
            header = rom.ptr(start + number * 4)
            result.append((group, number, header, rom.ptr(header)))
    if len(result) != MAP_COUNT:
        raise ValueError(f"Expected {MAP_COUNT} maps, got {len(result)}")
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--preview-dir", type=Path)
    args = parser.parse_args()
    data = ROM.read_bytes()
    if hashlib.sha256(data).hexdigest() != SHA256:
        raise ValueError("Unsupported Eclat Pourpre ROM")
    rom = maps.Rom(data)
    all_entries = entries(rom)
    valid_events = [entry for entry in all_entries if entry[:2] not in SKIP_EVENT_MAPS]

    if args.preview_dir:
        args.preview_dir.mkdir(parents=True, exist_ok=True)
        for group, number, _, layout in all_entries[:8]:
            maps.render_map(rom, layout, {}).save(args.preview_dir / f"map_{group}_{number}.png")
        return

    objects = maps.object_catalog(rom, valid_events)
    items = maps.item_catalog(rom, valid_events)
    tiles = {}
    PACKAGE.parent.mkdir(parents=True, exist_ok=True)
    with ZipFile(PACKAGE, "w", ZIP_DEFLATED, compresslevel=7) as archive:
        archive.writestr("battle_dex/map_objects.json", json.dumps(objects, separators=(",", ":")))
        archive.writestr("battle_dex/map_items.json", json.dumps(items, separators=(",", ":")))
        species_catalog(rom, archive)
        for group, number, _, layout in all_entries:
            picture = maps.render_map(rom, layout, tiles)
            output = io.BytesIO()
            picture.save(output, format="PNG", optimize=True)
            archive.writestr(f"maps/map_{group}_{number}.png", output.getvalue())
    print(f"Extracted {len(all_entries)} maps, {sum(map(len, objects.values()))} objects, "
          f"{sum(map(len, items.values()))} items using {len(tiles)} tileset pairs")
    runpy.run_path(str(ROOT / "Scripts/Repair-Eclat-Shiny-Art.py"), run_name="__main__")
    runpy.run_path(str(ROOT / "Scripts/Extract-Eclat-Overworld.py"), run_name="__main__")
    print(PACKAGE)


if __name__ == "__main__":
    main()
