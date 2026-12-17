"""Index the original BOF3 raw data track and extract requested disc files."""
import argparse
import json
import struct
from pathlib import Path


class Disc:
    def __init__(self, path):
        self.stream = path.open('rb')

    def read(self, lba, size):
        result = bytearray()
        while len(result) < size:
            self.stream.seek(lba * 2352 + 24)
            result.extend(self.stream.read(min(2048, size - len(result))))
            lba += 1
        return bytes(result)

    def files(self):
        pvd = self.read(16, 2048)
        assert pvd[1:6] == b'CD001'
        root = pvd[156:190]
        result = []

        def walk(record, prefix):
            lba, size = struct.unpack_from('<I', record, 2)[0], struct.unpack_from('<I', record, 10)[0]
            data = self.read(lba, size)
            at = 0
            while at < len(data):
                length = data[at]
                if not length:
                    at = (at // 2048 + 1) * 2048
                    continue
                row = data[at:at+length]
                at += length
                name = row[33:33+row[32]]
                if name in (b'\0', b'\1'):
                    continue
                name = prefix + '/' + name.decode('ascii').split(';')[0]
                if row[25] & 2:
                    walk(row, name)
                else:
                    result.append({'name': name, 'lba': struct.unpack_from('<I', row, 2)[0],
                                   'size': struct.unpack_from('<I', row, 10)[0]})
        walk(root, '')
        return result


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--root', type=Path, default=Path('build/issues/bof3'))
    parser.add_argument('--extract', nargs='*', default=[])
    args = parser.parse_args()
    disc = Disc(args.root / 'game.bin')
    files = disc.files()
    (args.root / 'files.json').write_text(json.dumps(files, indent=2) + '\n')
    for row in files:
        if any(pattern.lower() in row['name'].lower() for pattern in args.extract):
            output = args.root / 'disc' / row['name'].lstrip('/')
            output.parent.mkdir(parents=True, exist_ok=True)
            output.write_bytes(disc.read(row['lba'], row['size']))
            print(row['name'], row['size'])
    print('Indexed', len(files), 'original disc files')


if __name__ == '__main__':
    main()
