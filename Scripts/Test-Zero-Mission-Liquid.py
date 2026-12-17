"""Compare restored liquid pixels with independently captured native BG0 graphics."""
import io
import json
import struct
import zipfile
from pathlib import Path
import numpy as np
from PIL import Image

root = Path(__file__).resolve().parent.parent
capture = root / 'build/issues/metroid-zero/liquid'
rom = (root / 'build/imports/mega/042/Metroid - Zero Mission.gba').read_bytes()
info = json.loads((root / 'build/issues/metroid/references/mf-zm-info-main/json/zm/data.json').read_text(encoding='utf-8'))
entries = {entry['name']: entry for entry in info}
address = lambda name: entries[name]['addr']['U']
iram = (capture / '0-iram.bin').read_bytes()
ram = (capture / '0-ram.bin').read_bytes()
vram = (capture / '0-vram.bin').read_bytes()
palette = (capture / '0-pal.bin').read_bytes()
u16 = lambda data, at: struct.unpack_from('<H', data, at)[0]
u32 = lambda data, at: struct.unpack_from('<I', data, at)[0]
area, room = iram[0x54:0x56]
assert area == 0 and room == 9, 'The recorded liquid-room fixture changed'
tileset = address('sTilesetEntries') + iram[0xbc] * 20
metatiles = u32(rom, tileset + 12) - 0x08000000 + 2
bg0 = u32(iram, 0x9c) - 0x02000000
width, height = u16(iram, 0xa0), u16(iram, 0xa2)
package = root / 'Maps/GBA/metroid/metroid_zero_mission/usa-rev0/metroid_zero_mission_maps_usa_rev0_part01.zip'
with zipfile.ZipFile(package) as archive:
    image = np.array(Image.open(io.BytesIO(archive.read(f'rooms/{area}_{room}.png'))).convert('RGBA'))
stable, liquid_tiles = 0, 0
for by in range(height):
    for bx in range(width):
        block = u16(ram, bg0 + (by * width + bx) * 2)
        for part in range(4):
            tile = u16(rom, metatiles + block * 8 + part * 2)
            index = tile & 1023
            if index >= 64:
                continue
            slot, sub = divmod(index, 4)
            native = 0x5730 + slot * 12
            effect = iram[native + 5]
            if effect not in (5, 6, 7, 8, 9, 10, 11, 15, 16, 30, 31, 32):
                continue
            start = u32(iram, native + 8) - 0x08000000
            frames = max(1, iram[native + 3])
            liquid_tiles += 1
            for y in range(8):
                for x in range(8):
                    sx = 7 - x if tile & 0x400 else x
                    sy = 7 - y if tile & 0x800 else y
                    byte = sy * 4 + sx // 2
                    shift = (sx & 1) * 4
                    phases = [(rom[start + n * 128 + sub * 32 + byte] >> shift) & 15 for n in range(frames)]
                    if not phases[0] or len(set(phases)) != 1:
                        continue
                    live = (vram[0x4000 + index * 32 + byte] >> shift) & 15
                    assert live == phases[0], 'Native liquid graphics disagree with the original program'
                    color = u16(palette, ((tile >> 12) * 16 + live) * 2)
                    expected = [(color & 31) * 255 // 31, ((color >> 5) & 31) * 255 // 31, ((color >> 10) & 31) * 255 // 31, 255]
                    px = bx * 16 + (part % 2) * 8 + x
                    py = by * 16 + (part // 2) * 8 + y
                    assert list(image[py, px]) == expected, f'Missing native liquid pixel at {px},{py}'
                    stable += 1
assert stable >= 256 and liquid_tiles >= 8, (stable, liquid_tiles)
print(f'{stable} phase-independent liquid pixels across {liquid_tiles} tiles match captured native VRAM and palette')
