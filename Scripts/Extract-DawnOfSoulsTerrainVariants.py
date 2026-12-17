"""Extract FF1 native story-dependent world terrain remaps."""
import argparse
import importlib.util
import json
import struct
from pathlib import Path

spec = importlib.util.spec_from_file_location("maps", Path(__file__).with_name("Extract-DawnOfSoulsMaps.py"))
maps = importlib.util.module_from_spec(spec)
spec.loader.exec_module(maps)
REMAPS = {"beforeBridge": 0x216770, "bridgeBuilt": 0x216B70}


def extract(data: bytes, output: Path) -> dict:
    output.mkdir(parents=True, exist_ok=True)
    metadata = {"variantFiles": {"canalOpen": "ff1_000.png"},
                "selection": "event 11: canalOpen; else event 3: bridgeBuilt; else beforeBridge",
                "remapOffsets": {}, "changedTiles": {}}
    layout = maps.decompress(data, maps.pointer(data, maps.MAP_RECORDS))
    width, height = struct.unpack_from("<HH", layout, 4)
    tiles = struct.unpack_from(f"<{width * height}H", layout, 8)
    for variant, offset in REMAPS.items():
        remap = struct.unpack_from("<512H", data, offset)
        filename = "ff1_000_" + ("before_bridge" if variant == "beforeBridge" else "bridge_built") + ".png"
        maps.render_map(data, 0, tile_remap=remap).save(output / filename)
        metadata["variantFiles"][variant] = filename
        metadata["remapOffsets"][variant] = offset
        metadata["changedTiles"][variant] = [{"x": index % width, "y": index // width,
                                              "from": tile, "to": remap[tile]}
                                             for index, tile in enumerate(tiles) if remap[tile] != tile]
    (output / "world-variants.json").write_text(json.dumps(metadata, indent=2) + "\n")
    return metadata


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("rom", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    result = extract(args.rom.read_bytes(), args.output)
    print("Extracted two native world remap variants; raw base terrain is canalOpen")
    print({name: len(changes) for name, changes in result["changedTiles"].items()})


if __name__ == "__main__":
    main()
