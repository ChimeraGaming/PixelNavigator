"""Extract FF1 original transparent BG2 foregrounds for every authored map/profile."""
import argparse
import hashlib
import importlib.util
import json
import struct
import zipfile
from io import BytesIO
from pathlib import Path
import numpy as np
from PIL import Image

spec = importlib.util.spec_from_file_location("maps", Path(__file__).with_name("Extract-DawnOfSoulsMaps.py"))
maps = importlib.util.module_from_spec(spec)
spec.loader.exec_module(maps)


def foreground_mask(rom, map_id, alternate=False, remap=None):
    record = maps.MAP_RECORDS + map_id * maps.MAP_RECORD_SIZE
    layout = maps.decompress(rom, maps.pointer(rom, record))
    width, height = struct.unpack_from("<HH", layout, 4)
    tileset_id = struct.unpack_from("<I", rom, record + 4)[0]
    tileset = maps.TILESETS + tileset_id * 36
    tsa = maps.decompress(rom, maps.pointer(rom, tileset))
    graphics = maps.decompress(rom, maps.pointer(rom, tileset + 4))
    eight_bit = bool(graphics[6])
    tile_size = 64 if eight_bit else 32
    count = (len(graphics) - 8) // tile_size
    pixels = np.zeros((1024, 8, 8), dtype=np.uint8)
    if eight_bit:
        pixels[:count] = np.frombuffer(graphics[8:8 + count * 64], dtype=np.uint8).reshape(count, 8, 8)
    else:
        packed = np.frombuffer(graphics[8:8 + count * 32], dtype=np.uint8).reshape(count, 8, 4)
        pixels[:count, :, 0::2] = packed & 15
        pixels[:count, :, 1::2] = packed >> 4
    # Native FF1 reserves this final VRAM character as the blank tile.
    pixels[1023] = 0
    grid = np.frombuffer(layout, dtype="<u2", count=width * height, offset=8).copy()
    if remap is not None:
        grid = np.array(remap, dtype=np.uint16)[grid]
    masks = {}
    for tile in np.unique(grid):
        index = int(tile) & 0x3FF
        base = 12 + (index >> 4) * 256 + (index & 15) * 4 + 0x40 + (0x1000 if alternate else 0)
        mask = np.zeros((16, 16), dtype=bool)
        for ty in range(2):
            for tx in range(2):
                entry = struct.unpack_from("<H", tsa, base + ty * 0x80 + tx * 2)[0]
                piece = pixels[entry & 1023] != 0
                if entry & 0x400:
                    piece = piece[:, ::-1]
                if entry & 0x800:
                    piece = piece[::-1]
                mask[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8] = piece
        masks[int(tile)] = mask
    tiles = np.stack([masks[int(tile)] for tile in grid])
    return tiles.reshape(height, width, 16, 16).transpose(0, 2, 1, 3).reshape(height * 16, width * 16)


def extract(rom, package, output):
    digest = hashlib.sha256(rom).hexdigest()
    output.mkdir(parents=True, exist_ok=True)
    (output / "foreground").mkdir(exist_ok=True)
    result = {"romSha256": digest, "gamePart": 1, "nativePriority": 1, "maps": {}}
    total = 0
    with zipfile.ZipFile(package) as bundle:
        catalog = json.loads(bundle.read("maps/catalog.json"))
        assert catalog["romSha256"] == digest and len(catalog["maps"]) == 212
        for map_id in range(212):
            entry = catalog["maps"][str(map_id)]
            variants = [("foregroundFile", entry["file"], False, None, "normal")]
            if "alternateFile" in entry:
                variants.append(("alternateForegroundFile", entry["alternateFile"], True, None, "alternate"))
            metadata = {}
            if map_id == 0:
                metadata["variantForegroundFiles"] = {}
                for name, offset in (("beforeBridge", 0x216770), ("bridgeBuilt", 0x216B70)):
                    remap = struct.unpack_from("<512H", rom, offset)
                    variants.append((name, entry["variantFiles"][name], False, remap, name))
            for key, original_file, alternate, remap, suffix in variants:
                mask = foreground_mask(rom, map_id, alternate, remap)
                image = np.array(Image.open(BytesIO(bundle.read("maps/" + original_file))).convert("RGBA"))
                assert image.shape[:2] == mask.shape
                image[~mask] = 0
                filename = f"foreground/ff1_{map_id:03d}_{suffix}.png"
                Image.fromarray(image).save(output / filename)
                if key in ("foregroundFile", "alternateForegroundFile"):
                    metadata[key] = filename
                else:
                    metadata["variantForegroundFiles"][key] = filename
                total += 1
            if map_id == 0:
                metadata["variantForegroundFiles"]["canalOpen"] = metadata["foregroundFile"]
            result["maps"][str(map_id)] = metadata
    result["coverage"] = {"maps": 212, "images": total, "alternateForegrounds": 125, "worldProfiles": 3}
    assert total == 339
    (output / "catalog.json").write_text(json.dumps(result, indent=2) + "\n")
    return result


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("rom", type=Path)
    parser.add_argument("package", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    result = extract(args.rom.read_bytes(), args.package, args.output)
    print(json.dumps(result["coverage"]))


if __name__ == "__main__":
    main()
