"""Export Clover's map links from the supported v1.3.3 ROM."""
import hashlib
import json
import re
import struct
import zipfile
from io import BytesIO
from pathlib import Path

from PIL import Image


ROOT = Path(__file__).resolve().parents[1]
ROM = ROOT / "build/gba-party-comparisons/roms/pokemon_clover.gba"
MAPS = ROOT / "Maps/GBA/pokemon/pokemon_clover/v1.3.3/pokemon_clover_maps_v1.3.3.zip"
OUTPUT = ROOT / "Assets/app-assets/games/pokemon_clover/catalog/map_exits.json"
SHA256 = "42f99abd548934d77999ac3eb563fb9bc70a34701d37a262b21b882a43a8bdd9"


def extract(rom, archive):
    if hashlib.sha256(rom).hexdigest() != SHA256:
        raise ValueError("Expected Pokemon Clover v1.3.3 ROM")
    word = lambda at: struct.unpack_from("<I", rom, at)[0]
    offset = lambda pointer: pointer - 0x08000000
    groups = [offset(word(0x3526A8 + index * 4)) for index in range(43)]
    result = {}
    with zipfile.ZipFile(archive) as maps:
        for name in maps.namelist():
            match = re.fullmatch(r"maps/map_(\d+)_(\d+)\.png", name)
            if match is None:
                continue
            group, number = map(int, match.groups())
            header = offset(word(groups[group] + number * 4))
            layout, events, _, connections = [offset(word(header + index * 4)) for index in range(4)]
            width, height = word(layout), word(layout + 4)
            picture = Image.open(BytesIO(maps.read(name)))
            if picture.size != (width * 16, height * 16):
                raise ValueError(f"Clover map dimensions changed: {name}")
            warps = []
            if 0 <= events < len(rom) - 20:
                count = rom[events + 1]
                source = offset(word(events + 8))
                if count > 100 or count and not 0 <= source <= len(rom) - count * 8:
                    raise ValueError(f"Invalid native warp array: {name}")
                for index in range(count):
                    x, y, elevation, target_warp, target_number, target_group = struct.unpack_from(
                        "<hhBBBB", rom, source + index * 8
                    )
                    warps.append(dict(x=x, y=y, warp=index, elevation=elevation,
                                      targetWarp=target_warp, target=f"{target_group}:{target_number}"))
            edges = []
            if 0 <= connections < len(rom) - 8:
                count, source = word(connections), offset(word(connections + 4))
                if count > 16 or count and not 0 <= source <= len(rom) - count * 12:
                    raise ValueError(f"Invalid native map connection: {name}")
                for index in range(count):
                    direction, shift, target_group, target_number = struct.unpack_from(
                        "<IiBB", rom, source + index * 12
                    )
                    edges.append(dict(direction=direction, shift=shift,
                                      target=f"{target_group}:{target_number}"))
            result[f"{group}:{number}"] = dict(width=width, height=height,
                                                 warps=warps, connections=edges)
    for data in result.values():
        for link in data["warps"] + data["connections"]:
            link["available"] = link["target"] in result
    return dict(romSha256=SHA256, maps=result)


if __name__ == "__main__":
    data = extract(ROM.read_bytes(), MAPS)
    OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    OUTPUT.write_text(json.dumps(data, separators=(",", ":")), encoding="utf-8")
    print(f"Exported {len(data['maps'])} Clover maps and "
          f"{sum(len(item['warps']) for item in data['maps'].values())} warps")
