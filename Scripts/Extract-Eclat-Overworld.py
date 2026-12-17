"""Extract Eclat Pourpre v2.0.1 overworld actor sprites from the ROM."""

import hashlib
import importlib.util
import json
import os
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

ROOT = Path(__file__).resolve().parents[1]
ROM = Path(os.environ.get("PIXELNAVIGATOR_ROM_DIR", ROOT / "build/inputs")) / 'Pokemon Version Eclat Pourpre V-2-0-1.gba'
PACKAGE = ROOT / "Maps/GBA/pokemon/pokemon_eclat_pourpre/v2.0.1/pokemon_eclat_pourpre_maps_v2.0.1.zip"
SHA256 = "9d7b78c11dc037b78d6cf7f6a2199106171770e936b539fb1ae031c79a8d99c6"

spec = importlib.util.spec_from_file_location("lazarus_overworld", ROOT / "Scripts/Extract-Lazarus-Overworld.py")
sprite_tools = importlib.util.module_from_spec(spec)
spec.loader.exec_module(sprite_tools)
sprite_tools.GRAPHICS_TABLE = 0x894300
sprite_tools.GRAPHICS_COUNT = 255
sprite_tools.PALETTE_RANGES = ((0x39F66C, 0x39F6C4), (0xBF1A00, 0xBF1B50))


def main():
    rom = ROM.read_bytes()
    if hashlib.sha256(rom).hexdigest() != SHA256:
        raise ValueError("Unsupported Éclat Pourpre ROM")
    colors = sprite_tools.palettes(rom)
    additions = {}
    index = {}
    for graphics_id in range(sprite_tools.GRAPHICS_COUNT):
        png, width, height = sprite_tools.sprite(rom, graphics_id, colors)
        path = f"objects/sprites/{graphics_id}.png"
        additions[path] = png
        index[str(graphics_id)] = {"file": path, "width": width, "height": height}
    additions["overworld_sprites/index.json"] = json.dumps(index, separators=(",", ":")).encode()

    temporary = PACKAGE.with_suffix(PACKAGE.suffix + ".tmp")
    with ZipFile(PACKAGE) as source, ZipFile(temporary, "w", ZIP_DEFLATED, compresslevel=7) as target:
        objects = json.loads(source.read("battle_dex/map_objects.json"))
        used_ids = {actor["graphicsId"] for actors in objects.values() for actor in actors}
        if not used_ids <= set(range(sprite_tools.GRAPHICS_COUNT)):
            raise ValueError(f"Map objects reference unknown graphics: {sorted(used_ids - set(range(sprite_tools.GRAPHICS_COUNT)))}")
        for entry in source.infolist():
            if entry.filename != "overworld_sprites/index.json" and not entry.filename.startswith("objects/sprites/"):
                target.writestr(entry, source.read(entry.filename))
        for name, content in additions.items():
            target.writestr(name, content)
    with ZipFile(temporary) as archive:
        if archive.testzip() is not None:
            raise ValueError("Updated Éclat Pourpre package failed integrity check")
        if len(json.loads(archive.read("overworld_sprites/index.json"))) != sprite_tools.GRAPHICS_COUNT:
            raise ValueError("Overworld sprite index is incomplete")
    temporary.replace(PACKAGE)
    print(f"Added {len(index)} genuine Éclat Pourpre overworld sprites; {len(used_ids)} appear in map objects")


if __name__ == "__main__":
    main()
