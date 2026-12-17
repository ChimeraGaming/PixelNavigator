"""Verify a preserved native FF2 chest interaction against the original opaque patch."""
import argparse
import importlib.util
import json
import struct
from pathlib import Path
import numpy as np
from PIL import Image

spec = importlib.util.spec_from_file_location("pixels", Path(__file__).with_name("Test-DawnOfSouls2Pixels.py"))
pixels = importlib.util.module_from_spec(spec)
spec.loader.exec_module(pixels)
parser = argparse.ArgumentParser()
parser.add_argument("items", type=Path)
parser.add_argument("art", type=Path)
parser.add_argument("capture", type=Path)
parser.add_argument("--chest-id", type=int, default=16)
parser.add_argument("--report", type=Path)
args = parser.parse_args()
prefix = str(args.capture)
ram = Path(prefix + "-ewram.bin").read_bytes()
io = Path(prefix + "-io.bin").read_bytes()
allocation = pixels.word(ram, 0x1F1C) - 0x02000000
field = pixels.word(ram, allocation + 16) - 0x02000000
map_id = struct.unpack_from("<H", ram, field + 0x14DB6)[0]
items = json.loads(args.items.read_text())
item = next(value for value in items["maps"][str(map_id)] if value["id"] == args.chest_id)
global_state = pixels.word(ram, 0x99C) - 0x02000000
available = (ram[global_state + 0x42C + (item["id"] >> 3)] >> (item["id"] & 7)) & 1
logical = struct.unpack_from("<H", ram, field + 0x4D70 + (item["tileY"] * 48 + item["tileX"]) * 2)[0]
assert logical == (2 if available else 3)
state = "closed" if available else "opened"
frame = json.loads((args.art / "ff2_art.json").read_text())["maps"][str(map_id)][str(item["id"])][state]
camera = struct.unpack_from("<ii", ram, field + 0x14D90)
scroll = struct.unpack_from("<HH", io, 0x18)
displayed = tuple(value + ((upload - value + 128) % 256 - 128) for value, upload in zip(camera, scroll))
left = item["x"] + frame["offsetX"] - displayed[0]
top = item["y"] + frame["offsetY"] - displayed[1]
assert 0 <= left <= 224 and 0 <= top <= 144
palette = np.array([tuple((value >> shift) & 31 for shift in (0, 5, 10))
                    for value in struct.unpack("<512H", Path(prefix + "-palette.bin").read_bytes())], dtype=np.uint16)
oam = pixels.render_oam(Path(prefix + "-vram.bin").read_bytes(), palette,
                        Path(prefix + "-oam.bin").read_bytes(), struct.unpack_from("<H", io)[0])
valid = oam[top:top + 16, left:left + 16, 3] == 0
art = np.array(Image.open(args.art / frame["file"]).convert("RGB"), dtype=np.uint16)
native_rgb = np.array(Image.open(prefix + ".png").convert("RGB").crop((left, top, left + 16, top + 16)), dtype=np.uint16)
expected = (art * 31 + 127) // 255
native = (native_rgb * 31 + 127) // 255
native[:, :, 1] = ((native_rgb[:, :, 1] * 63 + 127) // 255) >> 1
equal = (expected == native).all(axis=2)
report = {"capture": prefix, "mapId": map_id, "chestId": item["id"], "state": state,
          "nativeLogicalTile": logical, "availableFlag": available,
          "screenTopLeft": [left, top], "visiblePatchPixels": int(valid.sum()),
          "occludedByNativeOam": int((~valid).sum()),
          "matchedVisiblePixels": int((valid & equal).sum()),
          "differentVisiblePixels": int((valid & ~equal).sum())}
if args.report:
    args.report.parent.mkdir(parents=True, exist_ok=True)
    args.report.write_text(json.dumps(report, indent=2) + "\n")
print(json.dumps(report))
assert valid.any() and equal[valid].all(), "Visible native chest pixels differ from exported opaque patch"
