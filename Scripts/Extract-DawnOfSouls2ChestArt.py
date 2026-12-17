"""Extract FF2 original opaque chest patches over their authored terrain layers."""
import argparse
import hashlib
import importlib.util
import json
import struct
from pathlib import Path
from PIL import Image, ImageChops

spec = importlib.util.spec_from_file_location("ff2", Path(__file__).parent / "tests/dawnofsouls/Probe-DawnOfSoulsFF2.py")
ff2 = importlib.util.module_from_spec(spec)
spec.loader.exec_module(ff2)


def extract(rom: bytes, items: dict, output: Path) -> dict:
    if items["romSha256"] != hashlib.sha256(rom).hexdigest():
        raise ValueError("Item catalog and terrain ROM differ")
    output.mkdir(parents=True, exist_ok=True)
    (output / "ff2_chests").mkdir(exist_ok=True)
    codec = ff2.NativeCodec(rom)
    catalog = {"romSha256": items["romSha256"], "maps": {}, "opaque": True}
    total = 0
    distinct = 0
    for map_id, placements in items["maps"].items():
        if not placements:
            continue
        map_id_int = int(map_id)
        terrain, metadata, layers, graphics, palette = ff2.map_terrain(rom, codec, map_id_int)
        colors = [tuple((((value >> shift) & 31) << 3) | (((value >> shift) & 31) >> 2)
                        for shift in (0, 5, 10)) + (255,)
                  for value in struct.unpack("<256H", palette)]
        metatiles = {}
        area = {}
        for item in placements:
            x, y = item["x"] // 16, item["y"] // 16
            cell = y * 48 + x
            actual = [struct.unpack_from("<H", layer, cell * 2)[0] for layer in layers]
            if actual[0] != 2:
                raise ValueError(f"Chest {map_id}/{item['id']} is not on native closed tile2: {actual[0]}")
            variants = {}
            for state, base_tile in (("closed", 2), ("opened", 3)):
                image = Image.new("RGBA", (16, 16), colors[0])
                for tile in [base_tile] + actual[1:2]:
                    tile &= 0x3FFF
                    if tile not in metatiles:
                        metatiles[tile] = ff2.render_metatile(rom, codec, map_id_int, tile)
                    image.alpha_composite(metatiles[tile])
                if state == "closed":
                    crop = terrain.crop((x * 16, y * 16, x * 16 + 16, y * 16 + 16))
                    if ImageChops.difference(image.convert("RGB"), crop.convert("RGB")).getbbox():
                        raise ValueError(f"Closed chest patch differs from base terrain at {map_id}/{item['id']}")
                if image.getchannel("A").getextrema() != (255, 255):
                    raise ValueError("Chest patch leaves old terrain visible")
                filename = f"ff2_chests/{map_id_int:03d}_{item['id']:03d}_{state}.png"
                image.save(output / filename)
                variants[state] = {"file": filename, "offsetX": -8, "offsetY": -8,
                                   "width": 16, "height": 16}
            closed = Image.open(output / variants["closed"]["file"])
            opened = Image.open(output / variants["opened"]["file"])
            if ImageChops.difference(closed.convert("RGB"), opened.convert("RGB")).getbbox():
                distinct += 1
            area[str(item["id"])] = variants
            total += 1
        catalog["maps"][map_id] = area
    catalog["coverage"] = {"placements": total, "baseCropMatches": total,
                           "nativeBaseTile": 2, "nativeOpenedTile": 3, "distinctStatePairs": distinct}
    (output / "ff2_art.json").write_text(json.dumps(catalog, indent=2) + "\n")
    return catalog


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("rom", type=Path)
    parser.add_argument("items", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    result = extract(args.rom.read_bytes(), json.loads(args.items.read_text()), args.output)
    print(f"Extracted {result['coverage']['placements']} closed/open opaque chest patch pairs")


if __name__ == "__main__":
    main()
