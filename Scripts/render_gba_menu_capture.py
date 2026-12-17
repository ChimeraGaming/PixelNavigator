"""Render the visible tile and object layers from a captured GBA menu frame.

This is an asset inspection tool. It reads the original emulator memory capture
without drawing replacement artwork.
"""
import argparse
import struct
from pathlib import Path
from PIL import Image


def word(data, offset):
    return struct.unpack_from('<H', data, offset)[0]


def colors(raw, offset=0):
    result = []
    for index in range(256):
        value = word(raw, offset + index * 2)
        result.append(((value & 31) * 255 // 31,
                       ((value >> 5) & 31) * 255 // 31,
                       ((value >> 10) & 31) * 255 // 31, 255))
    return result


def background(vram, palette, control, hscroll, vscroll):
    color256 = bool(control & 0x80)
    char_base = ((control >> 2) & 3) * 0x4000
    screen_base = ((control >> 8) & 31) * 0x800
    size = (control >> 14) & 3
    width = 512 if size & 1 else 256
    height = 512 if size & 2 else 256
    image = Image.new('RGBA', (240, 160))
    pixels = image.load()
    for y in range(160):
        sy = (y + vscroll) % height
        for x in range(240):
            sx = (x + hscroll) % width
            block = (sx // 256) + (sy // 256) * (width // 256)
            entry = word(vram, screen_base + block * 0x800 +
                         ((sy // 8) % 32 * 32 + (sx // 8) % 32) * 2)
            tile = entry & 1023
            tx = 7 - sx % 8 if entry & 0x400 else sx % 8
            ty = 7 - sy % 8 if entry & 0x800 else sy % 8
            if color256:
                index = vram[char_base + tile * 64 + ty * 8 + tx]
            else:
                byte = vram[char_base + tile * 32 + ty * 4 + tx // 2]
                index = (byte >> (tx % 2 * 4)) & 15
            if index:
                pixels[x, y] = palette[index if color256 else (entry >> 12) * 16 + index]
    return image


def objects(vram, oam, palette):
    shapes = (((8, 8), (16, 16), (32, 32), (64, 64)),
              ((16, 8), (32, 8), (32, 16), (64, 32)),
              ((8, 16), (8, 32), (16, 32), (32, 64)))
    layers = [Image.new('RGBA', (240, 160)) for _ in range(4)]
    for index in reversed(range(128)):
        a, b, c = struct.unpack_from('<HHH', oam, index * 8)
        if a & 0x300 == 0x200:
            continue
        shape, size = (a >> 14) & 3, (b >> 14) & 3
        if shape == 3:
            continue
        width, height = shapes[shape][size]
        affine = bool(a & 0x100)
        matrix = (256, 0, 0, 256)
        if affine:
            base = ((b >> 9) & 31) * 32
            matrix = tuple(struct.unpack_from('<h', oam, base + n * 8 + 6)[0]
                           for n in range(4))
        x, y = b & 511, a & 255
        if x >= 256:
            x -= 512
        if y >= 160:
            y -= 256
        if x <= -width or x >= 240 or y <= -height or y >= 160:
            continue
        color256 = bool(a & 0x2000)
        base = (c & 1023) * 32
        bank = (c >> 12) & 15
        priority = (c >> 10) & 3
        image = layers[priority]
        pixels = image.load()
        for ty in range(height):
            dest_y = y + ty
            if not 0 <= dest_y < 160:
                continue
            for tx in range(width):
                dest_x = x + tx
                if not 0 <= dest_x < 240:
                    continue
                if affine:
                    sx = ((matrix[0] * (tx - width // 2) +
                           matrix[1] * (ty - height // 2)) >> 8) + width // 2
                    sy = ((matrix[2] * (tx - width // 2) +
                           matrix[3] * (ty - height // 2)) >> 8) + height // 2
                    if not 0 <= sx < width or not 0 <= sy < height:
                        continue
                else:
                    sx = width - 1 - tx if b & 0x1000 else tx
                    sy = height - 1 - ty if b & 0x2000 else ty
                tile_offset = (sy // 8 * (width // 8) + sx // 8) * (64 if color256 else 32)
                if color256:
                    color = vram[0x10000 + base + tile_offset + (sy % 8) * 8 + sx % 8]
                else:
                    byte = vram[0x10000 + base + tile_offset + (sy % 8) * 4 + sx % 8 // 2]
                    color = (byte >> ((sx % 8) % 2 * 4)) & 15
                if color:
                    pixels[dest_x, dest_y] = palette[color if color256 else bank * 16 + color]
    return layers


def render(folder):
    prefix = folder / '0-'
    io = (folder / '0-io.bin').read_bytes()
    vram = (folder / '0-vram.bin').read_bytes()
    palette_data = (folder / '0-pal.bin').read_bytes()
    oam = (folder / '0-oam.bin').read_bytes()
    display = word(io, 0)
    if display & 7:
        raise ValueError('Only GBA text background mode 0 is supported')
    bg_palette = colors(palette_data)
    sprite_palette = colors(palette_data, 512)
    frame = Image.new('RGBA', (240, 160), bg_palette[0])
    backgrounds = []
    for index in range(4):
        if display & (0x100 << index):
            control = word(io, 8 + index * 2)
            background_image = background(vram, bg_palette, control,
                                          word(io, 0x10 + index * 4),
                                          word(io, 0x12 + index * 4))
            backgrounds.append((control & 3, index, background_image))
    sprites = objects(vram, oam, sprite_palette) if display & 0x1000 else []
    for priority in reversed(range(4)):
        for _, _, layer in sorted((part for part in backgrounds if part[0] == priority),
                                  key=lambda part: part[1], reverse=True):
            frame.alpha_composite(layer)
        if sprites:
            frame.alpha_composite(sprites[priority])
    return frame


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('capture', type=Path)
    parser.add_argument('output', type=Path)
    args = parser.parse_args()
    render(args.capture).save(args.output)
