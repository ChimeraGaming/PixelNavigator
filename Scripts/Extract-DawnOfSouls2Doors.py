"""Extract native FF2 interactive-door placements and opaque terrain patches."""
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
CLOSED_IDS = (4, 6, 8, 12)
OPEN_IDS = {4: 5, 6: 7, 8: 10, 12: 14}


def placements(layers):
    grids = [struct.unpack("<2304H", layer) for layer in layers]
    result = []
    for cell, attributes in enumerate(grids[2]):
        if not attributes & 0x20:
            continue
        layer = 0 if grids[0][cell] in CLOSED_IDS else 1
        closed = grids[layer][cell]
        if closed not in CLOSED_IDS:
            continue
        x, y = cell % 48, cell // 48
        if closed in (8, 12) and y == 0:
            raise ValueError("Compound native door crosses the map edge")
        result.append({"cellKey": (layer << 12) | cell, "layer": layer,
                       "tileX": x, "tileY": y, "closedTile": closed,
                       "openTile": OPEN_IDS[closed]})
    return result


def extract(rom: bytes, terrain: Path, output: Path) -> dict:
    output.mkdir(parents=True, exist_ok=True)
    (output / "frames").mkdir(exist_ok=True)
    digest = hashlib.sha256(rom).hexdigest()
    assert json.loads((terrain / "catalog.json").read_text())["romSha256"] == digest
    codec = ff2.NativeCodec(rom)
    catalog = {"romSha256": digest, "gamePart": 2, "opaque": True, "maps": {}}
    total = distinct = crop_matches = reclosed_count = foreground_frames = 0
    for map_id in range(1, 393):
        record = 0x24A2A8 + map_id * 84
        ids = struct.unpack_from("<42H", rom, record)
        layers = []
        for table, selector in ((0x2499F4, 33), (0x249E4C, 34), (0x249540, 35)):
            layer = codec.decode(ff2.resource_pointer(rom, table, ids[selector] & 0x7FFF))
            if ids[selector] & 0x8000:
                import numpy as np
                layer = np.frombuffer(layer, dtype="<u2").reshape(48, 48)[:, ::-1].copy().tobytes()
            layers.append(layer)
        doors = placements(layers)
        if not doors:
            continue
        backdrop_index = ids[16]
        if backdrop_index == 0xFFFF:
            backdrop = (0, 0, 0, 255)
        else:
            palette_at = ff2.resource_pointer(rom, 0x2484A8, backdrop_index)
            color = struct.unpack_from("<H", rom, palette_at)[0]
            backdrop = tuple((((color >> shift) & 31) << 3) | (((color >> shift) & 31) >> 2)
                             for shift in (0, 5, 10)) + (255,)
        base = Image.open(terrain / f"ff2_{map_id:03d}.png").convert("RGBA")
        grids = [struct.unpack("<2304H", layer) for layer in layers[:2]]
        metatiles = {}
        for door in doors:
            x, y = door["tileX"], door["tileY"]
            compound = door["closedTile"] in (8, 12)
            first_y = y - 1 if compound else y
            height = 32 if compound else 16
            images = []
            states = ["closed", "opened"]
            above = grids[door["layer"]][(y - 1) * 48 + x] if compound else 0
            if compound and above != door["closedTile"] + 1:
                door["upperCellKey"] = (door["layer"] << 12) | ((y - 1) * 48 + x)
                door["initialUpperTile"] = above
                door["reclosedUpperTile"] = door["closedTile"] + 1
                states.append("reclosed")
                reclosed_count += 1
            for state in states:
                image = Image.new("RGBA", (16, height), backdrop)
                for row in range(first_y, y + 1):
                    cell = row * 48 + x
                    for layer in range(2):
                        tile = grids[layer][cell]
                        if layer == door["layer"]:
                            if state == "opened":
                                tile = door["openTile"] if row == y else door["openTile"] + 1
                            elif state == "reclosed":
                                tile = door["closedTile"] if row == y else door["closedTile"] + 1
                        tile &= 0x3FFF
                        if tile not in metatiles:
                            metatiles[tile] = ff2.render_metatile(rom, codec, map_id, tile)
                        image.alpha_composite(metatiles[tile], (0, (row - first_y) * 16))
                if state == "closed":
                    crop = base.crop((x * 16, first_y * 16, x * 16 + 16, (y + 1) * 16))
                    assert not ImageChops.difference(image.convert("RGB"), crop.convert("RGB")).getbbox(), f"Door crop differs on map {map_id} at {x},{y}"
                    crop_matches += 1
                assert image.getchannel("A").getextrema() == (255, 255)
                filename = f"frames/{map_id:03d}_{door['cellKey']:04x}_{state}.png"
                image.save(output / filename)
                door[state] = {"file": filename, "offsetX": -8, "offsetY": -24 if compound else -8,
                               "width": 16, "height": height}
                images.append(image.convert("RGB"))
                if door["layer"] == 1:
                    foreground = Image.new("RGBA", (16, height))
                    for row in range(first_y, y + 1):
                        tile = grids[1][row * 48 + x]
                        if state == "opened":
                            tile = door["openTile"] if row == y else door["openTile"] + 1
                        elif state == "reclosed":
                            tile = door["closedTile"] if row == y else door["closedTile"] + 1
                        tile &= 0x3FFF
                        if tile not in metatiles:
                            metatiles[tile] = ff2.render_metatile(rom, codec, map_id, tile)
                        foreground.alpha_composite(metatiles[tile], (0, (row - first_y) * 16))
                    filename = f"frames/{map_id:03d}_{door['cellKey']:04x}_{state}-foreground.png"
                    foreground.save(output / filename)
                    door.setdefault("foregroundFrames", {})[state] = {"file": filename,
                        "offsetX": -8, "offsetY": -24 if compound else -8, "width": 16, "height": height}
                    foreground_frames += 1
            if ImageChops.difference(images[0], images[1]).getbbox():
                distinct += 1
            total += 1
        catalog["maps"][str(map_id)] = doors
        print(f"Extracted native door patches for map {map_id}", flush=True)
    catalog["coverage"] = {"placements": total, "maps": len(catalog["maps"]),
                           "baseCropMatches": crop_matches, "distinctStatePairs": distinct,
                           "reclosedUpperVariants": reclosed_count, "foregroundFrames": foreground_frames}
    (output / "catalog.json").write_text(json.dumps(catalog, indent=2) + "\n")
    return catalog


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("rom", type=Path)
    parser.add_argument("terrain", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    result = extract(args.rom.read_bytes(), args.terrain, args.output)
    print(json.dumps(result["coverage"]))


if __name__ == "__main__":
    main()
