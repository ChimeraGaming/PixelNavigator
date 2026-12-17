"""Extract the eight original 2.1.1.1 Trainer Card badge sprites."""
import argparse
import struct
from pathlib import Path
from PIL import Image


def decompress(rom, offset):
    if rom[offset] != 0x10:
        raise ValueError("Expected native LZ77 graphics")
    size = int.from_bytes(rom[offset + 1:offset + 4], "little")
    output = bytearray()
    cursor = offset + 4
    while len(output) < size:
        flags = rom[cursor]
        cursor += 1
        for bit in range(7, -1, -1):
            if len(output) >= size:
                break
            if flags & (1 << bit):
                first, second = rom[cursor:cursor + 2]
                cursor += 2
                count = (first >> 4) + 3
                distance = ((first & 15) << 8 | second) + 1
                if distance > len(output):
                    raise ValueError("Invalid native graphics back-reference")
                for _ in range(count):
                    output.append(output[-distance])
            else:
                output.append(rom[cursor])
                cursor += 1
    if len(output) != size:
        raise ValueError("Native graphics size differs")
    return output


# Native Trainer Card sprite sheets and their original palettes, v2.1.1.1.
SHEETS = ((0x1FC31FC, 0x1FC351C, 2048), (0x1FC3544, 0x1FC3724, 1024),
          (0x1FC374C, 0x1FC385C, 512), (0x1FC3880, 0x1FC3960, 512))
FRAMES = ((0, 0), (0, 1), (0, 2), (0, 3), (1, 0), (2, 0), (1, 1), (3, 0))


def extract(rom):
    sheets = []
    for graphics, colors, expected in SHEETS:
        data = decompress(rom, graphics)
        values = decompress(rom, colors)
        if len(data) != expected or len(values) != 32:
            raise ValueError("Unexpected native Trainer Card badge data")
        palette = [((v & 31) * 8, ((v >> 5) & 31) * 8,
                    ((v >> 10) & 31) * 8, 0 if n == 0 else 255)
                   for n, v in enumerate(struct.unpack("<16H", values))]
        sheets.append((data, palette))
    strip = Image.new("RGBA", (256, 32))
    for badge, (sheet, frame) in enumerate(FRAMES):
        data, palette = sheets[sheet]
        for y in range(32):
            for x in range(32):
                tile = frame * 16 + (y // 8) * 4 + x // 8
                packed = data[tile * 32 + (y % 8) * 4 + (x % 8) // 2]
                index = (packed >> ((x % 2) * 4)) & 15
                strip.putpixel((badge * 32 + x, y), palette[index])
        bounds = strip.crop((badge * 32, 0, (badge + 1) * 32, 32)).getbbox()
        if bounds is None or bounds[3] - bounds[1] < (8 if badge == 1 else 16):
            raise ValueError("Incomplete native badge frame")
    return strip


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("rom", type=Path)
    parser.add_argument("--output", type=Path, default=Path(__file__).resolve().parents[1] /
                        "Assets/app-assets/games/pokemon_unbound/hud/badges.png")
    args = parser.parse_args()
    extract(args.rom.read_bytes()).save(args.output)
    print("Extracted all eight complete original Unbound badges.")
