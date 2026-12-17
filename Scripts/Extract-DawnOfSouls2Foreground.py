"""Extract original transparent FF2 BG2 foregrounds for native actor occlusion."""
import argparse
import hashlib
import importlib.util
import json
import struct
from pathlib import Path
import numpy as np
from PIL import Image

spec = importlib.util.spec_from_file_location("ff2", Path(__file__).parent / "tests/dawnofsouls/Probe-DawnOfSoulsFF2.py")
ff2 = importlib.util.module_from_spec(spec)
spec.loader.exec_module(ff2)


def foreground_mask(rom, codec, map_id):
    ids = struct.unpack_from("<42H", rom, 0x24A2A8 + map_id * 84)
    graphics = bytearray(0x8000)
    for slot, index in enumerate(ids[:16]):
        if index != 0xFFFF:
            graphics[slot * 0x800:(slot + 1) * 0x800] = codec.decode(ff2.resource_pointer(rom, 0x247EB4, index))
    packed = np.frombuffer(graphics, dtype=np.uint8).reshape(1024, 8, 4)
    pixels = np.empty((1024, 8, 8), dtype=np.uint8)
    pixels[:, :, 0::2] = packed & 15
    pixels[:, :, 1::2] = packed >> 4
    layer = codec.decode(ff2.resource_pointer(rom, 0x249E4C, ids[34] & 0x7FFF))
    grid = np.frombuffer(layer, dtype="<u2").reshape(48, 48)
    if ids[34] & 0x8000:
        grid = grid[:, ::-1]
    grid = grid & 0x3FFF
    tsa = ff2.resource_pointer(rom, 0x247D94, ids[32] & 0x7FFF)
    metatiles = {}
    for tile in np.unique(grid):
        mask = np.zeros((16, 16), dtype=bool)
        for corner, entry in enumerate(struct.unpack_from("<4H", rom, tsa + int(tile) * 8)):
            piece = pixels[entry & 1023] != 0
            if entry & 0x400:
                piece = piece[:, ::-1]
            if entry & 0x800:
                piece = piece[::-1]
            x, y = (corner & 1) * 8, (corner >> 1) * 8
            mask[y:y + 8, x:x + 8] = piece
        metatiles[int(tile)] = mask
    masks = np.stack([metatiles[int(tile)] for tile in grid.flat])
    return masks.reshape(48, 48, 16, 16).transpose(0, 2, 1, 3).reshape(768, 768)


def extract(rom, terrain, doors, output):
    digest = hashlib.sha256(rom).hexdigest()
    assert json.loads((terrain / "catalog.json").read_text())["romSha256"] == digest
    assert doors["romSha256"] == digest
    output.mkdir(parents=True, exist_ok=True)
    (output / "foreground").mkdir(exist_ok=True)
    catalog = {"romSha256": digest, "gamePart": 2, "nativePriority": 2, "maps": {}}
    codec = ff2.NativeCodec(rom)
    dynamic_doors = 0
    for map_id in range(1, 393):
        mask = foreground_mask(rom, codec, map_id)
        removed = []
        for door in doors["maps"].get(str(map_id), []):
            if door["layer"] != 1:
                continue
            first_y = door["tileY"] - (1 if door["closedTile"] in (8, 12) else 0)
            x, top, bottom = door["tileX"] * 16, first_y * 16, (door["tileY"] + 1) * 16
            mask[top:bottom, x:x + 16] = False
            removed.append([x, top, x + 16, bottom])
            dynamic_doors += 1
        image = np.array(Image.open(terrain / f"ff2_{map_id:03d}.png").convert("RGBA"))
        image[~mask] = 0
        filename = f"foreground/ff2_{map_id:03d}.png"
        Image.fromarray(image).save(output / filename)
        catalog["maps"][str(map_id)] = {"foregroundFile": filename,
            "foregroundPixels": int(mask.sum()), "dynamicDoorExclusions": removed}
    assert dynamic_doors == 1
    catalog["coverage"] = {"normalMaps": 392, "dynamicUpperDoors": dynamic_doors}
    (output / "catalog.json").write_text(json.dumps(catalog, indent=2) + "\n")
    return catalog


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("rom", type=Path)
    parser.add_argument("terrain", type=Path)
    parser.add_argument("doors", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    result = extract(args.rom.read_bytes(), args.terrain, json.loads(args.doors.read_text()), args.output)
    print(json.dumps(result["coverage"]))


if __name__ == "__main__":
    main()
