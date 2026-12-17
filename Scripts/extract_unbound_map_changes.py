"""Render the supported ROM's story-opened Icicle Cave passage metatiles."""
import argparse
import hashlib
import struct
from pathlib import Path
from PIL import Image


def extract(rom):
    if hashlib.md5(rom).hexdigest() != '9cad8e771940e7f7094d13911552cef0':
        raise ValueError('Expected Unbound English 2.1.1.1')
    word = lambda at: struct.unpack_from('<I', rom, at)[0]
    half = lambda at: struct.unpack_from('<H', rom, at)[0]
    offset = lambda pointer: pointer - 0x08000000

    def graphics(tileset):
        at = offset(word(tileset + 4))
        if not rom[tileset]:
            return rom[at:at + 640 * 32]
        if rom[at] != 0x10:
            raise ValueError('Unexpected graphics compression')
        size = word(at) >> 8
        at += 4
        out = bytearray()
        while len(out) < size:
            flags = rom[at]
            at += 1
            for bit in range(7, -1, -1):
                if len(out) >= size:
                    break
                if flags & (1 << bit):
                    first, second = rom[at:at + 2]
                    at += 2
                    count = (first >> 4) + 3
                    distance = ((first & 15) << 8 | second) + 1
                    for _ in range(count):
                        out.append(out[-distance])
                else:
                    out.append(rom[at])
                    at += 1
        return out

    primary, secondary = 0x2d4a94, 0x2d4e24
    gfx = [graphics(primary), graphics(secondary)]
    palette = [offset(word(t + 8)) for t in (primary, secondary)]
    blocks = [offset(word(t + 12)) for t in (primary, secondary)]
    # Read the native MapLoad SetMetatile script, including collision values.
    changes = []
    at = 0x1eaa814
    while rom[at] == 0xa2:
        changes.append(struct.unpack_from('<HHHH', rom, at + 1))
        at += 9
    expected = [(1, 6, 0x319, 1), (2, 6, 0x31a, 1), (1, 7, 0x321, 1),
                (2, 7, 0x322, 1), (1, 8, 0x329, 1), (2, 8, 0x32a, 1), (3, 7, 0x32b, 0)]
    if changes != expected or rom[at] != 3:
        raise ValueError('Native passage script does not match')
    image = Image.new('RGBA', (48, 48))
    for x, y, metatile, _ in changes:
        bank = int(metatile >= 640)
        block = blocks[bank] + (metatile - bank * 640) * 16
        for layer in range(2):
            for quadrant in range(4):
                tile = half(block + (layer * 4 + quadrant) * 2)
                index, colors = tile & 1023, tile >> 12
                tilebank = int(index >= 640)
                data = gfx[tilebank][(index - tilebank * 640) * 32:][:32]
                for py in range(8):
                    for px in range(8):
                        sx = 7 - px if tile & 0x400 else px
                        sy = 7 - py if tile & 0x800 else py
                        value = (data[sy * 4 + sx // 2] >> ((sx & 1) * 4)) & 15
                        if layer and value == 0:
                            continue
                        color = half(palette[int(colors >= 7)] + (colors * 16 + value) * 2)
                        image.putpixel(((x - 1) * 16 + quadrant % 2 * 8 + px,
                                        (y - 6) * 16 + quadrant // 2 * 8 + py),
                                       ((color & 31) * 8, ((color >> 5) & 31) * 8, ((color >> 10) & 31) * 8, 255))
    return image


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('rom', type=Path)
    parser.add_argument('--output', type=Path, default=Path('Assets/app-assets/games/pokemon_unbound/hud/native/map_changes/icicle_passage.png'))
    args = parser.parse_args()
    args.output.parent.mkdir(parents=True, exist_ok=True)
    extract(args.rom.read_bytes()).save(args.output)
    print('Extracted seven original passage metatiles (48x48)')
