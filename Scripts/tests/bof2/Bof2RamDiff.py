import pathlib
import struct
import sys


def u16(data, offset):
    return struct.unpack_from('<H', data, offset)[0]


def u32(data, offset):
    return struct.unpack_from('<I', data, offset)[0]


def main():
    left = pathlib.Path(sys.argv[1])
    right = pathlib.Path(sys.argv[2])
    for name, base in [('io', 0x04000000), ('iram', 0x03000000), ('ram', 0x02000000)]:
        a = (left / ('0-' + name + '.bin')).read_bytes()
        b = (right / ('0-' + name + '.bin')).read_bytes()
        changed = sum(x != y for x, y in zip(a, b))
        print(name, 'bytes changed', changed)
        hits = []
        for offset in range(0, len(a) - 3, 2):
            before = u16(a, offset)
            after = u16(b, offset)
            delta = (after - before + 0x8000) % 0x10000 - 0x8000
            if delta and -64 <= delta <= 64:
                hits.append((offset, before, after, delta))
        if name == 'io':
            for offset, before, after, delta in hits:
                print(f'  {base + offset:08X}: {before:04X} -> {after:04X}, delta {delta:+}')
        else:
            print('small u16 changes', len(hits))
            for offset, before, after, delta in hits[:250]:
                print(f'  {base + offset:08X}: {before:04X} -> {after:04X}, delta {delta:+}')


if __name__ == '__main__':
    main()
