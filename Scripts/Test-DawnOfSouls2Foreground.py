"""Verify original FF2 foreground packaging and native actor occlusion pixels."""
import argparse
import importlib.util
import json
import struct
from pathlib import Path
import numpy as np
from PIL import Image

spec = importlib.util.spec_from_file_location("pixels", Path(__file__).parent / "tests/dawnofsouls/Test-DawnOfSouls2Pixels.py")
pixels = importlib.util.module_from_spec(spec)
spec.loader.exec_module(pixels)
parser = argparse.ArgumentParser()
parser.add_argument("terrain", type=Path)
parser.add_argument("foreground", type=Path)
parser.add_argument("capture", type=Path)
parser.add_argument("--report", type=Path)
args = parser.parse_args()
catalog = json.loads((args.foreground / "catalog.json").read_text())
assert set(catalog["maps"]) == {str(value) for value in range(1, 393)}
assert catalog["romSha256"] == json.loads((args.terrain / "catalog.json").read_text())["romSha256"]
exclusions = 0
for key, frame in catalog["maps"].items():
    image = np.array(Image.open(args.foreground / frame["foregroundFile"]))
    base = np.array(Image.open(args.terrain / f"ff2_{int(key):03d}.png").convert("RGBA"))
    assert image.shape == (768, 768, 4)
    assert set(np.unique(image[:, :, 3])) <= {0, 255}
    valid = image[:, :, 3] != 0
    assert np.array_equal(image[valid], base[valid])
    assert not image[~valid].any()
    for left, top, right, bottom in frame["dynamicDoorExclusions"]:
        assert key == "96" and (left, top, right, bottom) == (112, 240, 128, 272)
        assert not image[top:bottom, left:right].any()
        exclusions += 1
assert exclusions == 1
prefix = str(args.capture)
ram = Path(prefix + "-ewram.bin").read_bytes()
io = Path(prefix + "-io.bin").read_bytes()
vram = Path(prefix + "-vram.bin").read_bytes()
allocation = pixels.word(ram, 0x1F1C) - 0x02000000
field = pixels.word(ram, allocation + 16) - 0x02000000
map_id = struct.unpack_from("<H", ram, field + 0x14DB6)[0]
camera = struct.unpack_from("<ii", ram, field + 0x14D90)
scroll = struct.unpack_from("<HH", io, 0x18)
camera = tuple(value + ((upload - value + 128) % 256 - 128) for value, upload in zip(camera, scroll))
palette = np.array([tuple((value >> shift) & 31 for shift in (0, 5, 10)) for value in struct.unpack("<512H", Path(prefix + "-palette.bin").read_bytes())], dtype=np.uint16)
oam = pixels.render_oam(vram, palette, Path(prefix + "-oam.bin").read_bytes(), struct.unpack_from("<H", io)[0])
native_rgb = np.array(Image.open(prefix + ".png").convert("RGB"), dtype=np.uint16)
native = (native_rgb * 31 + 127) // 255
native[:, :, 1] = ((native_rgb[:, :, 1] * 63 + 127) // 255) >> 1
foreground = np.array(Image.open(args.foreground / catalog["maps"][str(map_id)]["foregroundFile"]))
control = struct.unpack_from("<H", io, 0xC)[0]
assert not control & 0xC080
char_base, map_base = ((control >> 2) & 3) * 0x4000, ((control >> 8) & 31) * 0x800
count = 0
for y, x in zip(*np.where(oam[:, :, 3] != 0)):
    wx, wy = (int(x) + scroll[0]) & 255, (int(y) + scroll[1]) & 255
    entry = struct.unpack_from("<H", vram, map_base + ((wy // 8) * 32 + wx // 8) * 2)[0]
    sx = 7 - (wx & 7) if entry & 0x400 else wx & 7
    sy = 7 - (wy & 7) if entry & 0x800 else wy & 7
    value = vram[char_base + (entry & 1023) * 32 + sy * 4 + sx // 2]
    value = (value >> ((sx & 1) * 4)) & 15
    if value and (control & 3) < (oam[y, x, 3] >> 1):
        pixel = foreground[(int(y) + camera[1]) % 768, (int(x) + camera[0]) % 768]
        assert pixel[3] == 255
        color = (pixel[:3].astype(np.uint16) * 31 + 127) // 255
        assert np.array_equal(color, native[y, x])
        count += 1
assert count > 0
report = {"normalForegroundMaps": 392, "dynamicDoorExclusions": exclusions,
          "nativeCapture": prefix, "mapId": map_id, "nativeOccludedActorPixels": count,
          "matchedOriginalForegroundPixels": count, "differentForegroundPixels": 0}
if args.report:
    args.report.parent.mkdir(parents=True, exist_ok=True)
    args.report.write_text(json.dumps(report, indent=2) + "\n")
print(json.dumps(report))
