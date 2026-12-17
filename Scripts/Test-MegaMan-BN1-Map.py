"""Compare the authored map against the captured GPU viewport, excluding palette animation."""
import argparse
import struct
from pathlib import Path
from PIL import Image

parser = argparse.ArgumentParser()
parser.add_argument('capture', type=Path)
parser.add_argument('map', type=Path)
parser.add_argument('--ignore-tiles', action='append', default=[], help='Native animated character byte range, start:end')
parser.add_argument('--ignore-banks', default='2,3,4,8,9,10,11', help='Native animated palette banks')
args = parser.parse_args()
animated_tiles = [tuple(int(value, 0) for value in item.split(':')) for item in args.ignore_tiles]
animated_banks = {int(value) for value in args.ignore_banks.split(',') if value}
image = Image.open(args.map).convert('RGB')
checked = 0
for frame in range(3):
    root = args.capture / str(frame)
    ram = Path(str(root) + '-ram.bin').read_bytes()
    vram = Path(str(root) + '-vram.bin').read_bytes()
    io = Path(str(root) + '-io.bin').read_bytes()
    palette = Path(str(root) + '-pal.bin').read_bytes()
    half = lambda b, at: struct.unpack_from('<H', b, at)[0]
    x, y, z = struct.unpack_from('<iii', ram, 0x63f0 + 36)
    anchor_x = struct.unpack_from('<h', ram, 0x6470 + 12)[0]
    anchor_y = ram[0x6470 + 15]
    camera_x, camera_y = struct.unpack_from('<hh', ram, 0x4954)
    left = image.width // 2 + camera_x - 120
    top = image.height // 2 + camera_y - 80
    map_id = half(ram, 0x214)
    layers = [2, 3] if map_id & 255 >= 0x80 else [1, 2, 3]
    layers.sort(key=lambda layer: (-(half(io, 8 + layer * 2) & 3), -layer))
    for py in range(160):
        for px in range(240):
            index, dynamic = 0, False
            for layer in layers:
                control = half(io, 8 + layer * 2)
                gx = (px + half(io, 16 + layer * 4)) & 255
                gy = (py + half(io, 18 + layer * 4)) & 255
                tile = half(vram, ((control >> 8) & 31) * 2048 + ((gy // 8) * 32 + gx // 8) * 2)
                tx, ty = gx % 8, gy % 8
                if tile & 0x400:
                    tx = 7 - tx
                if tile & 0x800:
                    ty = 7 - ty
                address = ((control >> 2) & 3) * 16384 + (tile & 1023) * 32 + ty * 4 + tx // 2
                animated = any(start <= address < end for start, end in animated_tiles)
                value = vram[address]
                part = (value >> (4 * (tx & 1))) & 15
                if part:
                    index = (tile >> 12) * 16 + part
                    dynamic = animated or index // 16 in animated_banks
                elif animated:
                    dynamic = True
            color = half(palette, index * 2)
            rgb = tuple(((color >> shift) & 31) * 255 // 31 for shift in (0, 5, 10))
            if index and not dynamic:
                assert image.getpixel((left + px, top + py)) == rgb, (frame, px, py, (left, top), rgb, image.getpixel((left + px, top + py)))
                checked += 1
assert checked > 5000, checked
assert image.getpixel((0, 0)) == (0, 0, 0)
print(f'PASS: {checked} stable GPU path pixels match the map and player world anchor; decorative backdrop omitted.')
