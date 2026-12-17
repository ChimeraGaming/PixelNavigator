"""Extract TRE Johto's original overworld object artwork from its verified ROM."""

import hashlib
import importlib.util
import json
import struct
import os
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile


ROOT = Path(__file__).resolve().parents[1]
ROM_ARCHIVE = Path(os.environ.get("PIXELNAVIGATOR_ROM_DIR", ROOT / "build/inputs")) / 'TRE Johto Release April 30, 2025.zip'
ROM_NAME = "TRE Johto Release April 30, 2025.gba"
ROM_SHA256 = "560c746d5b9b123dae25879979a120a1985cbb032e329b336ddfac4e83b6a6b1"
PACKAGE = (ROOT / "Maps/GBA/pokemon/pokemon_team_rocket_edition_dragonsden/"
           "johto-2025-04-30/pokemon_team_rocket_edition_dragonsden_game_assets_part02.zip")
GRAPHICS_TABLE = 0xBA3880
# TRE's ROM accessor clamps ID 542 to its fallback and resolves IDs 543-558
# through save variables 0x4010-0x401F. Only 0-541 have fixed artwork.
GRAPHICS_COUNT = 542
PALETTES_START = 0xBA4114
PALETTES_END = 0xBA46BC

spec = importlib.util.spec_from_file_location(
    "lazarus_overworld", ROOT / "Scripts/Extract-Lazarus-Overworld.py")
sprites = importlib.util.module_from_spec(spec)
spec.loader.exec_module(sprites)
sprites.GRAPHICS_TABLE = GRAPHICS_TABLE


def native_palettes(rom):
    result = {}
    for at in range(PALETTES_START, PALETTES_END, 8):
        address = sprites.pointer(rom, at)
        tag = struct.unpack_from("<H", rom, at + 4)[0]
        words = struct.unpack_from("<16H", rom, address)
        result[tag] = [
            ((value & 31) * 255 // 31,
             ((value >> 5) & 31) * 255 // 31,
             ((value >> 10) & 31) * 255 // 31,
             0 if index == 0 else 255)
            for index, value in enumerate(words)
        ]
    return result


def main():
    with ZipFile(ROM_ARCHIVE) as source:
        rom = source.read(ROM_NAME)
    if len(rom) != 0x2000000 or hashlib.sha256(rom).hexdigest() != ROM_SHA256:
        raise ValueError("Unsupported TRE Johto ROM")
    if sprites.pointer(rom, GRAPHICS_TABLE) != 0xB9EB70:
        raise ValueError("TRE overworld graphics table changed")
    colors = native_palettes(rom)
    native = {}
    index = {}
    skipped = []
    for graphics_id in range(GRAPHICS_COUNT):
        try:
            png, width, height = sprites.sprite(rom, graphics_id, colors)
        except ValueError as error:
            skipped.append((graphics_id, str(error)))
            continue
        path = f"objects/sprites/{graphics_id}.png"
        native[path] = png
        index[str(graphics_id)] = {
            "file": path, "width": width, "height": height,
        }
    if len(index) != GRAPHICS_COUNT - 1 or skipped != [
            (254, "Missing palette 1156 for graphics 254")]:
        raise ValueError(f"Unexpected TRE sprite coverage: {len(index)}, {skipped[:20]}")
    native["overworld_sprites/index.json"] = json.dumps(
        index, separators=(",", ":")).encode()
    PACKAGE.parent.mkdir(parents=True, exist_ok=True)
    temporary = PACKAGE.with_suffix(PACKAGE.suffix + ".tmp")
    with ZipFile(temporary, "w", ZIP_DEFLATED, compresslevel=7) as archive:
        for name, content in native.items():
            archive.writestr(name, content)
    with ZipFile(temporary) as archive:
        if archive.testzip() is not None:
            raise ValueError("TRE overworld asset ZIP failed integrity check")
        if len(json.loads(archive.read("overworld_sprites/index.json"))) != len(index):
            raise ValueError("TRE overworld sprite index is incomplete")
    temporary.replace(PACKAGE)
    print(f"Extracted {len(index)} original TRE actor sprites; "
          f"{len(skipped)} graphics ID uses a runtime palette")


if __name__ == "__main__":
    main()
