"""Extract original FF1 door graphics, palettes and authored placements."""
import argparse
import hashlib
import importlib.util
import json
import struct
from pathlib import Path

spec = importlib.util.spec_from_file_location("sprites", Path(__file__).with_name("Extract-DawnOfSoulsSprites.py"))
sprites = importlib.util.module_from_spec(spec)
spec.loader.exec_module(sprites)
maps = sprites.maps


def extract(data: bytes, output: Path) -> dict:
    output.mkdir(parents=True, exist_ok=True)
    catalog = {"romSha256": hashlib.sha256(data).hexdigest(), "tilesets": {}, "maps": {}}
    for tileset_id in range(maps.TILESET_COUNT):
        tileset = maps.TILESETS + tileset_id * 36
        address = struct.unpack_from("<I", data, tileset + 32)[0]
        if not address:
            continue
        resource = maps.pointer(data, tileset + 32)
        shape = maps.pointer(data, resource)
        graphics = sprites.graphics_at(data, maps.pointer(data, resource + 4))
        banks = maps.pointer(data, resource + 8)
        bank_count = struct.unpack_from("<I", data, resource + 12)[0]
        if not 1 <= bank_count <= 16:
            raise ValueError("Invalid native door palette count")
        # Native initialization copies door colors from the second terrain palette.
        palette = maps.palette_colors(data, maps.pointer(data, tileset + 12))
        colors = []
        for bank in data[banks:banks + bank_count]:
            selected = palette[bank * 16:(bank + 1) * 16]
            if len(selected) != 16:
                raise ValueError("Door palette bank exceeds terrain palette")
            colors.extend(selected)
        frames = {}
        (output / str(tileset_id)).mkdir(exist_ok=True)
        for index, frame in enumerate(sprites.frame_offsets(data, shape)):
            image, x, y = sprites.render_frame(data, graphics, colors, frame)
            filename = f"{tileset_id}/{frame + 0x08000000:08x}.png"
            image.save(output / filename)
            frames[str(index)] = {"file": filename, "offsetX": x, "offsetY": y,
                                  "width": image.width, "height": image.height,
                                  "address": f"{frame + 0x08000000:08x}"}
        catalog["tilesets"][str(tileset_id)] = {"frames": frames}
    for map_id in range(maps.MAP_COUNT):
        record = maps.MAP_RECORDS + map_id * maps.MAP_RECORD_SIZE
        tileset_id = struct.unpack_from("<I", data, record + 4)[0]
        count = struct.unpack_from("<I", data, record + 28)[0]
        placements = []
        if count:
            offset = maps.pointer(data, record + 24)
            frames = catalog["tilesets"][str(tileset_id)]["frames"]
            for index in range(count):
                x, y, frame, pad = data[offset + index * 4:offset + index * 4 + 4]
                if str(frame) not in frames or pad:
                    raise ValueError(f"Unknown authored door format on map {map_id}")
                placements.append({"tileX": x, "tileY": y, "frame": frame})
        catalog["maps"][str(map_id)] = placements
    (output / "catalog.json").write_text(json.dumps(catalog, indent=2) + "\n")
    return catalog


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("rom", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    result = extract(args.rom.read_bytes(), args.output)
    print(f"Extracted {sum(map(len, result['maps'].values()))} authored doors and {len(result['tilesets'])} door tilesets")


if __name__ == "__main__":
    main()
