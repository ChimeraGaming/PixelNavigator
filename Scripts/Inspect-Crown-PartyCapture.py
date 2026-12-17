"""Inspect the captured Crown Party screen layers and sprites."""
import struct
import sys
from pathlib import Path
from render_gba_menu_capture import background, colors, objects, word

folder = Path(sys.argv[1]) if len(sys.argv)>1 else Path('build/crown-party-now')
io = (folder / '0-io.bin').read_bytes()
vram = (folder / '0-vram.bin').read_bytes()
pal = (folder / '0-pal.bin').read_bytes()
oam = (folder / '0-oam.bin').read_bytes()
for index in range(4):
    control = word(io, 8 + index * 2)
    print('BG', index, hex(control), 'priority', control & 3,
          'char', (control >> 2) & 3, 'map', (control >> 8) & 31,
          'enabled', bool(word(io, 0) & (0x100 << index)))
    if word(io, 0) & (0x100 << index):
        background(vram, colors(pal), control,
                   word(io, 0x10 + index * 4),
                   word(io, 0x12 + index * 4)).save(folder / f'layer-{index}.png')
for priority, layer in enumerate(objects(vram, oam, colors(pal, 512))):
    layer.save(folder / f'objects-{priority}.png')
for index in range(128):
    a, b, c = struct.unpack_from('<HHH', oam, index * 8)
    if a & 0x300 == 0x200:
        continue
    x, y = b & 511, a & 255
    if x >= 256:
        x -= 512
    if y >= 160:
        y -= 256
    if -64 < x < 240 and -64 < y < 160:
        print('OBJ', index, 'x', x, 'y', y, 'a', hex(a), 'b', hex(b),
              'c', hex(c), 'priority', (c >> 10) & 3,
              'tile', c & 1023, 'pal', (c >> 12) & 15)
        isolated = bytearray(oam)
        for other in range(128):
            if other != index:
                struct.pack_into('<H', isolated, other * 8, 0x0200)
        for priority, layer in enumerate(objects(vram, bytes(isolated), colors(pal, 512))):
            if layer.getbbox():
                layer.save(folder / f'object-{index}-{priority}.png')
