"""Verify original upper-layer pixels against a read-only bedroom capture."""
import io
import struct
import zipfile
from pathlib import Path
from PIL import Image
import numpy as np

root = Path(__file__).resolve().parents[1]
fixture = root / 'build/issues/unbound-bedroom'
package = root / 'Maps/GBA/pokemon/pokemon_unbound/v2.1.1.1/pokemon_unbound_maps_v2.1.1.1.zip'
with zipfile.ZipFile(package) as repaired, zipfile.ZipFile(root / 'build/issues/unbound-maps-before-layers.zip') as original:
    names = [name for name in repaired.namelist() if name.endswith('.layers.png')]
    assert len(names) == 129
    for name in names:
        base = name.replace('.layers.png', '.png')
        before = np.array(Image.open(io.BytesIO(original.read(base))).convert('RGBA'))
        after = np.array(Image.open(io.BytesIO(repaired.read(base))).convert('RGBA'))
        layer = np.array(Image.open(io.BytesIO(repaired.read(name))).convert('RGBA'))
        mask = layer[:, :, 3] != 0
        assert np.array_equal(before[~mask], after[~mask]), base
        assert np.array_equal(layer[mask], after[mask]), base
    layer = Image.open(io.BytesIO(repaired.read('maps/layout_2d52fc.layers.png'))).convert('RGBA')
    vram = (fixture / 'vram.bin').read_bytes()
    palettes = (fixture / 'pal.bin').read_bytes()
    checked = 0
    # The captured map origin is six background tiles right of the ROM layout.
    for cell_x in (5, 8, 9):
        for quarter in range(4):
            map_x, map_y = cell_x * 2 + quarter % 2, 6 + quarter // 2
            tile = struct.unpack_from('<H', vram, 0xE800 + (map_y * 32 + map_x + 6) * 2)[0]
            packed = vram[(tile & 1023) * 32:(tile & 1023) * 32 + 32]
            palette = struct.unpack_from('<16H', palettes, (tile >> 12) * 32)
            for y in range(8):
                for x in range(8):
                    sx, sy = (7-x if tile & 1024 else x), (7-y if tile & 2048 else y)
                    index = packed[sy*4+sx//2] >> ((sx%2)*4) & 15
                    pixel = layer.getpixel((map_x*8+x, map_y*8+y))
                    if index:
                        color = palette[index]
                        assert pixel == ((color&31)*8, ((color>>5)&31)*8, ((color>>10)&31)*8, 255), (cell_x, quarter, x, y)
                        checked += 1
                    else:
                        assert pixel[3] == 0
    with zipfile.ZipFile(root / 'Releases/PixelNavigator_0.4.1.apk') as apk:
        assert sorted(name.removeprefix('assets/games/pokemon_unbound/') for name in apk.namelist() if name.startswith('assets/games/pokemon_unbound/') and name.endswith('.layers.png')) == sorted(names)
print(f'PASS: {checked} computer/TV upper-layer pixels match captured native VRAM/palettes; all 129 maps preserve unrelated pixels; APK bundles exactly those repairs.')
