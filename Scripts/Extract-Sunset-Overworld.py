"""Extract original Sunset Edition 1.0.5 overworld sprites from the supplied ROM."""

import hashlib
import importlib.util
import json
import os
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

ROOT = Path(__file__).resolve().parents[1]
ROM = Path(os.environ.get("PIXELNAVIGATOR_ROM_DIR", ROOT / "build/inputs")) / 'Pokemon Sunset (1.0.5).gba'
PACKAGE = ROOT / "Maps/GBA/pokemon/pokemon_sunset_edition/v1.0.5/pokemon_sunset_edition_maps_v1.0.5.zip"
SHA256 = "3a920af919a7cd0cf906bf1e89831793ad2a66bc7c742a962191fba0b82e5a2f"

spec = importlib.util.spec_from_file_location("lazarus_overworld", ROOT / "Scripts/Extract-Lazarus-Overworld.py")
sprite_tools = importlib.util.module_from_spec(spec)
spec.loader.exec_module(sprite_tools)
sprite_tools.GRAPHICS_TABLE = 0x39FE00
sprite_tools.GRAPHICS_COUNT = 152
sprite_tools.PALETTE_RANGES = ((0x3A51A8, 0x3A5238), (0x3A52CC, 0x3A532C),
                               (0x45F47C, 0x45F4DC))


def main():
    rom = ROM.read_bytes()
    if hashlib.sha256(rom).hexdigest() != SHA256:
        raise ValueError("Unsupported Sunset Edition ROM")
    with ZipFile(PACKAGE) as archive:
        objects = json.loads(archive.read("battle_dex/map_objects.json"))
        contents = {name: archive.read(name) for name in archive.namelist()}
    ids = set(range(sprite_tools.GRAPHICS_COUNT))
    ids.update(actor["graphicsId"] for entries in objects.values() for actor in entries
               if 0 <= actor["graphicsId"] < sprite_tools.GRAPHICS_COUNT)
    colors = sprite_tools.palettes(rom)
    index, skipped = {}, []
    for graphics_id in sorted(ids):
        try:
            png, width, height = sprite_tools.sprite(rom, graphics_id, colors)
        except ValueError as error:
            skipped.append((graphics_id, str(error)))
            continue
        path = f"objects/sprites/{graphics_id}.png"
        contents[path] = png
        index[str(graphics_id)] = {"file": path, "width": width, "height": height}
    if len(index) < 140 or "92" not in index:
        raise ValueError(f"Sunset sprite coverage too low: {len(index)}, {skipped[:20]}")
    contents["overworld_sprites/index.json"] = json.dumps(index, separators=(",", ":")).encode()
    temporary = PACKAGE.with_suffix(".zip.tmp")
    with ZipFile(temporary, "w", ZIP_DEFLATED, compresslevel=7) as archive:
        for name, content in contents.items():
            archive.writestr(name, content)
    with ZipFile(temporary) as archive:
        if archive.testzip() is not None:
            raise ValueError("Sunset package integrity failed")
    temporary.replace(PACKAGE)
    print(f"Extracted {len(index)} Sunset actor sprites; skipped {skipped[:20]}")


if __name__ == "__main__":
    main()
