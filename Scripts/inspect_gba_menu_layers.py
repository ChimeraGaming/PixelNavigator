"""Save individual layers from a captured GBA menu for asset inspection."""

import argparse
from pathlib import Path

from PIL import Image

import render_gba_menu_capture as gba


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('capture', type=Path)
    parser.add_argument('output', type=Path)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    io = (args.capture / '0-io.bin').read_bytes()
    vram = (args.capture / '0-vram.bin').read_bytes()
    palette = (args.capture / '0-pal.bin').read_bytes()
    oam = (args.capture / '0-oam.bin').read_bytes()
    display = gba.word(io, 0)
    for index in range(4):
        if display & (0x100 << index):
            image = gba.background(vram, gba.colors(palette), gba.word(io, 8 + index * 2),
                                   gba.word(io, 0x10 + index * 4),
                                   gba.word(io, 0x12 + index * 4))
            image.save(args.output / f'bg{index}.png')
    if display & 0x1000:
        for index, image in enumerate(gba.objects(vram, oam, gba.colors(palette, 512))):
            image.save(args.output / f'obj{index}.png')
    gba.render(args.capture).save(args.output / 'composite.png')


if __name__ == '__main__':
    main()
