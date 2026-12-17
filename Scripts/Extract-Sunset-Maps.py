"""Extract original Sunset Edition 1.0.5 maps and placed items from the supplied ROM."""

import argparse
import hashlib
import importlib.util
import io
import json
import os
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

ROOT = Path(__file__).resolve().parents[1]
ROM = Path(os.environ.get("PIXELNAVIGATOR_ROM_DIR", ROOT / "build/inputs")) / 'Pokemon Sunset (1.0.5).gba'
PACKAGE = ROOT / "Maps/GBA/pokemon/pokemon_sunset_edition/v1.0.5/pokemon_sunset_edition_maps_v1.0.5.zip"
SHA256 = "3a920af919a7cd0cf906bf1e89831793ad2a66bc7c742a962191fba0b82e5a2f"

spec = importlib.util.spec_from_file_location("water_blue_maps", ROOT / "Scripts/Extract-WaterBlue-Maps.py")
maps = importlib.util.module_from_spec(spec)
spec.loader.exec_module(maps)
maps.GROUP_TABLE = 0x3526F8
maps.GROUP_COUNT = 42
maps.METATILE_BYTES = 16
maps.METATILE_LAYERS = 2


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--preview-dir", type=Path)
    args = parser.parse_args()
    data = ROM.read_bytes()
    if hashlib.sha256(data).hexdigest() != SHA256:
        raise ValueError("Unsupported Sunset Edition ROM")
    rom = maps.Rom(data)
    starts = [rom.ptr(maps.GROUP_TABLE + group * 4) for group in range(maps.GROUP_COUNT)]
    entries = []
    for group, start in enumerate(starts):
        end = starts[group + 1] if group + 1 < len(starts) else 0x3526F4
        for number in range((end - start) // 4):
            header = rom.ptr(start + number * 4)
            entries.append((group, number, header, rom.ptr(header)))
    if len(entries) < 350:
        raise ValueError(f"Sunset map catalog too small: {len(entries)}")
    objects = maps.object_catalog(rom, entries)
    items = maps.item_catalog(rom, entries)
    cache = {}
    if args.preview_dir:
        args.preview_dir.mkdir(parents=True, exist_ok=True)
        for group, number, _, layout in entries[:4]:
            maps.render_map(rom, layout, cache).save(args.preview_dir / f"map_{group}_{number}.png")
        print(f"Previewed {len(cache)} tileset pairs")
        return
    PACKAGE.parent.mkdir(parents=True, exist_ok=True)
    with ZipFile(PACKAGE, "w", ZIP_DEFLATED, compresslevel=7) as archive:
        archive.writestr("battle_dex/map_objects.json", json.dumps(objects, separators=(",", ":")))
        archive.writestr("battle_dex/map_items.json", json.dumps(items, separators=(",", ":")))
        for group, number, _, layout in entries:
            picture = maps.render_map(rom, layout, cache)
            output = io.BytesIO()
            picture.save(output, format="PNG", optimize=True)
            archive.writestr(f"maps/map_{group}_{number}.png", output.getvalue())
    print(f"Extracted {len(entries)} Sunset maps, {sum(len(v) for v in items.values())} items, "
          f"{sum(len(v) for v in objects.values())} actors using {len(cache)} tileset pairs")


if __name__ == "__main__":
    main()
