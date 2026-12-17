import pathlib
import struct
import sys


def main():
    captures = [pathlib.Path(name) for name in sys.argv[1:]]
    if not captures:
        raise SystemExit('usage: Bof2RamProbe.py capture [capture ...]')
    iram = [(folder / '0-iram.bin').read_bytes() for folder in captures]
    io = [(folder / '0-io.bin').read_bytes() for folder in captures]
    addresses = (list(range(0x263c, 0x2670, 2))
                 + list(range(0x4d50, 0x4d80, 2))
                 + list(range(0x1140, 0x1220, 2)))
    for offset in addresses:
        values = [struct.unpack_from('<H', data, offset)[0] for data in iram]
        if offset < 0x1140 or len(set(values)) > 1:
            print(f'{0x03000000 + offset:08X}: ' + ' '.join(f'{value:04X}' for value in values))
    for offset in range(0x10, 0x20, 2):
        values = [struct.unpack_from('<H', data, offset)[0] for data in io]
        print(f'{0x04000000 + offset:08X}: ' + ' '.join(f'{value:04X}' for value in values))
    for folder in captures:
        data = (folder / '0-oam.bin').read_bytes()
        print('OAM', folder.name)
        for slot in range(128):
            a0, a1, a2 = struct.unpack_from('<HHH', data, slot * 8)
            if a0 == 0x00e0 and a1 == 0 and a2 == 0x03ff:
                continue
            if not a0 & 0x0100 and a0 & 0x0200:
                continue
            x, y = a1 & 511, a0 & 255
            if x >= 256:
                x -= 512
            if y >= 160:
                y -= 256
            if -64 <= x < 240 and -64 <= y < 160:
                print(f'  {slot:03}: {x:4} {y:4} {a0:04X} {a1:04X} {a2:04X}')


if __name__ == '__main__':
    main()
