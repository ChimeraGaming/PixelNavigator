"""Extract Dragon Quarter enemy records from the USA disc's INIT.EMI."""

import argparse
import hashlib
import json
import pathlib
import struct

from importlib.machinery import SourceFileLoader


disc_reader = SourceFileLoader(
    "dragon_quarter_disc", str(pathlib.Path(__file__).with_name("Inspect-DragonQuarter-Disc.py"))
).load_module()

SOURCE = "IMAGE/SYSTEM/INIT.EMI"
RECORD_SIZE = 0xF8
RECORD_COUNT = 97


def extract(disc_path):
    with disc_path.open("rb") as disc:
        descriptor = disc_reader.read_extent(disc, 16, 2048)
        if descriptor[:7] != b"\x01CD001\x01":
            raise ValueError("ISO 9660 primary volume descriptor not found")
        root = descriptor[156:190]
        lba, size = struct.unpack_from("<I", root, 2)[0], struct.unpack_from("<I", root, 10)[0]
        source = next((disc_reader.read_extent(disc, item_lba, item_size)
                       for name, item_lba, item_size, directory in disc_reader.entries(disc, lba, size)
                       if name == SOURCE and not directory), None)
    if source is None:
        raise ValueError(f"Missing {SOURCE}")
    section_count = struct.unpack_from("<I", source)[0]
    if section_count <= 3:
        raise ValueError("Missing enemy section")
    cursor = 2048
    for index in range(4):
        section_size, kind, address, flags = struct.unpack_from("<4I", source, 16 + index * 16)
        if index == 3:
            if section_size != RECORD_SIZE * RECORD_COUNT or address != 0x116A000:
                raise ValueError("Unexpected enemy section layout")
            table = source[cursor:cursor + section_size]
            break
        cursor += (section_size + 2047) // 2048 * 2048
    enemies = []
    for index in range(RECORD_COUNT):
        record = table[index * RECORD_SIZE:(index + 1) * RECORD_SIZE]
        name = record[:24].split(b"\0", 1)[0].decode("shift_jis")
        if not name or any(ord(char) < 32 for char in name):
            raise ValueError(f"Invalid enemy name at {index}")
        # Native 0x10133b0 copies the unsigned halfword level; the upper halfword is separate data.
        level = struct.unpack_from("<H", record, 24)[0]
        hp = struct.unpack_from("<I", record, 28)[0]
        enemies.append({"id": index, "name": name, "level": level, "hp": hp})
    return {"schema": 1, "source": SOURCE, "sha256": hashlib.sha256(table).hexdigest(),
            "recordSize": RECORD_SIZE, "enemies": enemies}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("disc", type=pathlib.Path)
    parser.add_argument("output", type=pathlib.Path)
    args = parser.parse_args()
    result = extract(args.disc)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"Extracted {len(result['enemies'])} original enemy records to {args.output}")


if __name__ == "__main__":
    main()
