import argparse
import pathlib
import struct

SECTOR = 2048
DATA_OFFSET = 0
DATA_SIZE = 2048


def read_extent(disc, lba, length):
    result = bytearray()
    for index in range((length + DATA_SIZE - 1) // DATA_SIZE):
        disc.seek((lba + index) * SECTOR + DATA_OFFSET)
        result.extend(disc.read(DATA_SIZE))
    return bytes(result[:length])


def entries(disc, lba, length, prefix=""):
    data = read_extent(disc, lba, length)
    offset = 0
    while offset < len(data):
        size = data[offset]
        if not size:
            offset = (offset // DATA_SIZE + 1) * DATA_SIZE
            continue
        record = data[offset:offset + size]
        offset += size
        if len(record) < 34:
            continue
        name = record[33:33 + record[32]].decode("ascii", "replace")
        if name in ("\x00", "\x01"):
            continue
        name = name.split(";", 1)[0]
        child_lba = struct.unpack_from("<I", record, 2)[0]
        child_size = struct.unpack_from("<I", record, 10)[0]
        path = prefix + name
        yield path, child_lba, child_size, bool(record[25] & 2)
        if record[25] & 2:
            yield from entries(disc, child_lba, child_size, path + "/")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("disc", type=pathlib.Path)
    parser.add_argument("--extract")
    parser.add_argument("--output", type=pathlib.Path)
    args = parser.parse_args()
    with args.disc.open("rb") as disc:
        descriptor = read_extent(disc, 16, DATA_SIZE)
        if descriptor[:7] != b"\x01CD001\x01":
            raise ValueError("ISO 9660 primary volume descriptor not found")
        root = descriptor[156:190]
        root_lba = struct.unpack_from("<I", root, 2)[0]
        root_size = struct.unpack_from("<I", root, 10)[0]
        for path, lba, size, directory in entries(disc, root_lba, root_size):
            print(f"{size:>10} {lba:>8} {path}{'/' if directory else ''}")
            if args.extract and path.lower() == args.extract.lower():
                if directory or args.output is None:
                    raise ValueError("Specify an output file for a regular file")
                args.output.parent.mkdir(parents=True, exist_ok=True)
                args.output.write_bytes(read_extent(disc, lba, size))


if __name__ == "__main__":
    main()
