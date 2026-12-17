"""Compare original atlas terrain and native actors with a preserved mGBA video frame."""
import argparse
import json
import struct
from pathlib import Path
import numpy as np
from PIL import Image

parser = argparse.ArgumentParser()
parser.add_argument("assets", type=Path)
parser.add_argument("capture", type=Path, help="Capture prefix without .png or -ewram.bin")
parser.add_argument("--report", type=Path)
parser.add_argument("--foreground-assets", type=Path, help="Separate original foreground metadata/staging")
parser.add_argument("--allow-differences", action="store_true")
args = parser.parse_args()
prefix = str(args.capture)
ram = Path(prefix + "-ewram.bin").read_bytes()
core = np.array(Image.open(prefix + ".png").convert("RGB"))
word = lambda at: struct.unpack_from("<I", ram, at)[0]
half = lambda at: struct.unpack_from("<h", ram, at)[0]
field = word(0x1F1C) - 0x02000000 + 16
scene = field + 0xBE0
map_id = word(0x1F20)
assert word(scene + 12) == map_id, "Capture is in a map transition"
mode, alternate = word(scene + 48), word(scene + 16)
mode_mask = 0x18 if mode != 1 else (0x10 if not alternate else 8)
queued_camera_x, queued_camera_y = struct.unpack_from("<ii", ram, scene + 0x34)
camera_x, camera_y = queued_camera_x, queued_camera_y
io_path = Path(prefix + "-io.bin")
if io_path.exists():
    io = io_path.read_bytes()
    scroll_x, scroll_y = struct.unpack_from("<HH", io, 0x18)
    queued_scroll_x, queued_scroll_y = struct.unpack_from("<ii", ram, scene + 0x3C)
    camera_x += ((scroll_x - queued_scroll_x + 256) & 511) - 256
    camera_y += ((scroll_y - queued_scroll_y + 256) & 511) - 256
map_catalog = json.loads((args.assets / "maps/catalog.json").read_text())["maps"]
record = map_catalog[str(map_id)]
filename = record["file"]
if map_id == 0 and "variantFiles" in record:
    flag = lambda n: bool(ram[0x2094 + n // 8] & (1 << (n & 7)))
    filename = record["variantFiles"]["canalOpen" if flag(11) else "bridgeBuilt" if flag(3) else "beforeBridge"]
elif mode == 1 and alternate:
    filename = record["alternateFile"]
terrain = np.array(Image.open(args.assets / "maps" / filename).convert("RGBA"))
height, width = terrain.shape[:2]
rows = np.arange(camera_y, camera_y + 160) % height
cols = np.arange(camera_x, camera_x + 240) % width
image = Image.fromarray(terrain[rows][:, cols])


def relative(x, y):
    rx = (x - queued_camera_x - 120 + width // 2) % width - width // 2 + 120
    ry = (y - queued_camera_y - 80 + height // 2) % height - height // 2 + 80
    return rx, ry


def draw(path, frame, x, y):
    x, y = relative(x, y)
    image.alpha_composite(Image.open(args.assets / path / frame["file"]),
                          (x + frame["offsetX"], y + frame["offsetY"]))


object_drawings = []
player_priority = word(field + 0x908C) & 3
doors = json.loads((args.assets / "doors/catalog.json").read_text())
if mode_mask & 8:
    opened = [struct.unpack_from("<hh", ram, field + offset) for offset in (0x90C4, 0x90C8)]
    frames = doors["tilesets"].get(str(record["tilesetId"]), {}).get("frames", {})
    for door in doors["maps"][str(map_id)]:
        if (door["tileX"], door["tileY"]) in opened:
            continue
        frame = frames[str(door["frame"])]
        object_drawings.append(("doors", frame, door["tileX"] * 16 + 8, door["tileY"] * 16 + 8, player_priority))
sprite_catalog = json.loads((args.assets / "sprites/catalog.json").read_text())
actors = []
for slot in range(-1, 38):
    offset = field + (0x9050 if slot < 0 else 0x90EC + slot * 0xAC)
    flags = struct.unpack_from("<H", ram, offset + 0x88)[0]
    if slot < 0:
        if not flags & 1:
            continue
    elif (flags & 3) != 3 or not flags & mode_mask:
        continue
    coordinate = 0x1F28 if slot < 0 else 0x1F44 + slot * 8
    x, y = struct.unpack_from("<hh", ram, coordinate)
    sprite = ram[offset]
    address = f"{word(offset + 0x1C):08x}"
    frame = sprite_catalog["sprites"][str(sprite)]["frames"][address]
    if slot < 0:
        # Use the player's published native draw anchor, not NPC-only padding.
        x += half(offset + 0x34) - 120
        y += half(offset + 0x36) - 80
    else:
        x += half(offset + 0x64)
        y += half(offset + 0x66) - 3
    actors.append((y, x, frame, word(offset + 0x3C) & 3))
foreground_root = args.foreground_assets or (args.assets / "maps")
foreground_record = (json.loads((foreground_root / "catalog.json").read_text())["maps"][str(map_id)]
                     if args.foreground_assets else record)
foreground_file = foreground_record.get("foregroundFile")
if map_id == 0 and "variantForegroundFiles" in foreground_record:
    foreground_file = foreground_record["variantForegroundFiles"]["canalOpen" if flag(11) else "bridgeBuilt" if flag(3) else "beforeBridge"]
elif mode == 1 and alternate:
    foreground_file = foreground_record.get("alternateForegroundFile")
foreground_pixels = 0
for behind in (True, False):
    for path, frame, x, y, priority in object_drawings:
        if (priority >= 2) == behind:
            draw(path, frame, x, y)
    for y, x, frame, priority in sorted(actors, key=lambda actor: actor[0]):
        if (priority >= 2) == behind:
            draw("sprites", frame, x, y)
    if behind and foreground_file:
        foreground = np.array(Image.open(foreground_root / foreground_file).convert("RGBA"))
        assert foreground.shape == terrain.shape
        crop = foreground[rows][:, cols]
        foreground_pixels = int((crop[:, :, 3] != 0).sum())
        image.alpha_composite(Image.fromarray(crop))
result = np.array(image.convert("RGB"))
# Atlas PNGs expand RGB555 channels; mGBA may output RGB565. Compare source precision.
# RGB565 uses six green bits. Recover the original five rather than shifting
# expanded PNG channels, which would misclassify valid low green values.
source_precision = ((result.astype(np.uint16) * 31 + 127) // 255).astype(np.uint8)
core_precision = ((core.astype(np.uint16) * 31 + 127) // 255).astype(np.uint8)
core_precision[:, :, 1] = (((core[:, :, 1].astype(np.uint16) * 63 + 127) // 255) >> 1).astype(np.uint8)
equal = (source_precision == core_precision).all(axis=2)
valid = np.ones(equal.shape, dtype=bool)
# Native area-name and menu windows are separate from the atlas. Derive their
# occupied pixels from enabled UI background layers, without a guessed crop.
if io_path.exists() and Path(prefix + "-vram.bin").exists():
    vram = Path(prefix + "-vram.bin").read_bytes()
    display = struct.unpack_from("<H", io)[0]
    main_priority = min(struct.unpack_from("<H", io, 8 + bg * 2)[0] & 3 for bg in (2, 3))
    for bg in (0, 1):
        control = struct.unpack_from("<H", io, 8 + bg * 2)[0]
        if not display & (1 << (8 + bg)) or control & 3 > main_priority:
            continue
        sx, sy = struct.unpack_from("<HH", io, 16 + bg * 4)
        wide = 512 if control & 0x4000 else 256
        high = 512 if control & 0x8000 else 256
        for y in range(160):
            for x in range(240):
                px, py = (x + sx) % wide, (y + sy) % high
                block = px // 256 + (py // 256) * (wide // 256)
                entry_offset = ((control >> 8) & 31) * 2048 + block * 2048 + ((py % 256) // 8 * 32 + (px % 256) // 8) * 2
                entry = struct.unpack_from("<H", vram, entry_offset)[0]
                tx, ty = px % 8, py % 8
                if entry & 0x400: tx = 7 - tx
                if entry & 0x800: ty = 7 - ty
                base = ((control >> 2) & 3) * 0x4000
                if control & 0x80:
                    value = vram[base + (entry & 1023) * 64 + ty * 8 + tx]
                else:
                    value = (vram[base + (entry & 1023) * 32 + ty * 4 + tx // 2] >> (4 * (tx & 1))) & 15
                if value: valid[y, x] = False
report = {"mapId": map_id, "camera": [camera_x, camera_y], "nativeActors": len(actors),
          "queuedCamera": [queued_camera_x, queued_camera_y],
          "foregroundFile": foreground_file, "foregroundPixels": foreground_pixels,
          "actorPriorities": [a[3] for a in actors],
          "comparedPixels": int(valid.sum()), "ignoredNativeUiPixels": int((~valid).sum()),
          "matchedPixels": int((equal & valid).sum()),
          "differentPixels": int((~equal & valid).sum()), "precision": "native RGB555"}
if args.report:
    args.report.parent.mkdir(parents=True, exist_ok=True)
    args.report.write_text(json.dumps(report, indent=2) + "\n")
    image.save(args.report.with_suffix(".png"))
print(json.dumps(report))
assert args.allow_differences or equal[valid].all(), "Atlas frame differs from preserved native video"
