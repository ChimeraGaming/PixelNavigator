"""Extract original Water Blue v1.4ml overworld sprites from the verified ROM."""

import hashlib
import importlib.util
import io
import json
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

ROOT = Path(__file__).resolve().parents[1]
ROM = ROOT / "build/azul_agua_beta1.4ml.gba"
PACKAGE = ROOT / "Maps/GBA/pokemon/pokemon_water_blue/v1.4ml/pokemon_water_blue_maps_v1.4ml.zip"
SHA256 = "b1a3e543dfdbd41997e6ffd9c76fb1ed883a1b5c44a09e2e2dba2751bbde6877"

spec = importlib.util.spec_from_file_location("lazarus_overworld", ROOT / "Scripts/Extract-Lazarus-Overworld.py")
sprite_tools = importlib.util.module_from_spec(spec)
spec.loader.exec_module(sprite_tools)
sprite_tools.GRAPHICS_TABLE = 0x4CD98C
sprite_tools.GRAPHICS_COUNT = 186
sprite_tools.PALETTE_RANGES = ((0x4DCC80, 0x4DCDB0), (0x4DCE5C, 0x4DCEC4))


def main():
    rom = ROM.read_bytes()
    if hashlib.sha256(rom).hexdigest() != SHA256:
        raise ValueError("Unsupported Water Blue ROM")
    with ZipFile(PACKAGE) as archive:
        objects = json.loads(archive.read("battle_dex/map_objects.json"))
        prior = {name: archive.read(name) for name in archive.namelist()}
    graphics_ids = set(range(sprite_tools.GRAPHICS_COUNT))
    graphics_ids.update(actor["graphicsId"] for entries in objects.values() for actor in entries
                        if 0 <= actor["graphicsId"] < sprite_tools.GRAPHICS_COUNT)
    colors = sprite_tools.palettes(rom)
    # Graphics 185 uses runtime OBJ palette 2, captured in map 1:0.
    follower_palette = (
        0x03E0, 0x1CEC, 0x1E3F, 0x1177, 0x14BC, 0x3B5E, 0x6739, 0x0000,
        0x2D25, 0x1ABB, 0x4295, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
    )
    colors[0x111F] = [
        ((value & 31) * 255 // 31, ((value >> 5) & 31) * 255 // 31,
         ((value >> 10) & 31) * 255 // 31, 0 if index == 0 else 255)
        for index, value in enumerate(follower_palette)
    ]
    index = {}
    skipped = []
    for graphics_id in sorted(graphics_ids):
        try:
            png, width, height = sprite_tools.sprite(rom, graphics_id, colors)
        except ValueError as error:
            skipped.append((graphics_id, str(error)))
            continue
        path = f"objects/sprites/{graphics_id}.png"
        prior[path] = png
        index[str(graphics_id)] = {"file": path, "width": width, "height": height}
    if len(index) < 180 or "92" not in index:
        raise ValueError(f"Water Blue sprite coverage too low: {len(index)}, {skipped[:20]}")
    prior["overworld_sprites/index.json"] = json.dumps(index, separators=(",", ":")).encode()
    temporary = PACKAGE.with_suffix(".zip.tmp")
    with ZipFile(temporary, "w", ZIP_DEFLATED, compresslevel=7) as archive:
        for name, content in prior.items():
            archive.writestr(name, content)
    with ZipFile(temporary) as archive:
        if archive.testzip() is not None:
            raise ValueError("Water Blue package integrity failed")
    temporary.replace(PACKAGE)
    print(f"Extracted {len(index)} original actor sprites; skipped {skipped[:20]}")


if __name__ == "__main__":
    main()
