"""Extract TRE Johto's eight original Trainer Card badge icons."""

import hashlib
import io
import json
import struct
import os
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

from PIL import Image


ROOT = Path(__file__).resolve().parents[1]
ROM_ARCHIVE = Path(os.environ.get("PIXELNAVIGATOR_ROM_DIR", ROOT / "build/inputs")) / 'TRE Johto Release April 30, 2025.zip'
ROM_NAME = "TRE Johto Release April 30, 2025.gba"
ROM_SHA256 = "560c746d5b9b123dae25879979a120a1985cbb032e329b336ddfac4e83b6a6b1"
PACKAGE = (ROOT / "Maps/GBA/pokemon/pokemon_team_rocket_edition_dragonsden/"
           "johto-2025-04-30/pokemon_team_rocket_edition_dragonsden_game_assets_part03.zip")

# Both Trainer Card variants share their first 1024 decoded badge bytes.
HOENN_GRAPHICS = 0xC656CC
KANTO_GRAPHICS = 0xC65F58
HOENN_PALETTE = 0xC655EC
KANTO_PALETTE = 0xC6560C
BADGE_FLAGS = tuple(range(0x867, 0x86F))


def decompress(rom, offset):
    if rom[offset] != 0x10:
        raise ValueError("Expected native LZ77 badge graphics")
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
                    raise ValueError("Invalid native badge graphics back-reference")
                for _ in range(count):
                    output.append(output[-distance])
            else:
                output.append(rom[cursor])
                cursor += 1
    return bytes(output)


def native_badges(rom):
    pointers = ((0xFA0B8, HOENN_GRAPHICS), (0xFA0C8, KANTO_GRAPHICS),
                (0xFB750, HOENN_PALETTE), (0xFB7A4, KANTO_PALETTE))
    for reference, offset in pointers:
        if struct.unpack_from("<I", rom, reference)[0] != 0x08000000 + offset:
            raise ValueError(f"Native Trainer Card pointer changed at {reference:#x}")
    hoenn = decompress(rom, HOENN_GRAPHICS)
    kanto = decompress(rom, KANTO_GRAPHICS)
    if len(hoenn) != 4096 or len(kanto) != 1024 or hoenn[:1024] != kanto:
        raise ValueError("Trainer Card badge graphics do not match both native variants")
    palette_bytes = rom[HOENN_PALETTE:HOENN_PALETTE + 32]
    if palette_bytes != rom[KANTO_PALETTE:KANTO_PALETTE + 32]:
        raise ValueError("Native Trainer Card badge palettes differ")
    palette = []
    for index, value in enumerate(struct.unpack("<16H", palette_bytes)):
        palette.append(((value & 31) * 255 // 31,
                        ((value >> 5) & 31) * 255 // 31,
                        ((value >> 10) & 31) * 255 // 31,
                        0 if index == 0 else 255))

    # The game draws badge i from tiles i*2, i*2+1, i*2+16 and i*2+17.
    # Four consecutive tiles combine parts of two different badges.
    strip = Image.new("RGBA", (16 * len(BADGE_FLAGS), 16))
    for badge in range(len(BADGE_FLAGS)):
        for y in range(16):
            for x in range(16):
                tile = (y // 8) * 16 + badge * 2 + x // 8
                packed = kanto[tile * 32 + (y % 8) * 4 + (x % 8) // 2]
                color = (packed >> ((x % 2) * 4)) & 15
                strip.putpixel((badge * 16 + x, y), palette[color])
        bounds = strip.crop((badge * 16, 0, (badge + 1) * 16, 16)).getbbox()
        if bounds is None or bounds[2] - bounds[0] < 8 or bounds[3] - bounds[1] < 8:
            raise ValueError(f"Incomplete native badge {badge + 1}")
    return strip, kanto, palette_bytes


def main():
    with ZipFile(ROM_ARCHIVE) as source:
        rom = source.read(ROM_NAME)
    if len(rom) != 0x2000000 or hashlib.sha256(rom).hexdigest() != ROM_SHA256:
        raise ValueError("Unsupported TRE Johto ROM")
    strip, graphics, palette = native_badges(rom)
    picture = io.BytesIO()
    strip.save(picture, format="PNG", optimize=True)
    metadata = {
        "romSha256": ROM_SHA256,
        "trainerCardGraphics": {"hoenn": HOENN_GRAPHICS, "kanto": KANTO_GRAPHICS},
        "trainerCardPalette": {"hoenn": HOENN_PALETTE, "kanto": KANTO_PALETTE},
        "badgeFlags": BADGE_FLAGS,
        "badgeSize": [16, 16],
        "nativeGraphicsSha256": hashlib.sha256(graphics).hexdigest(),
        "nativePaletteSha256": hashlib.sha256(palette).hexdigest(),
        "badgeStripSha256": hashlib.sha256(picture.getvalue()).hexdigest(),
    }
    entries = {
        "hud/badges.png": picture.getvalue(),
        "hud/badges-extraction.json": json.dumps(metadata, indent=2).encode("utf-8"),
    }
    temporary = PACKAGE.with_suffix(PACKAGE.suffix + ".tmp")
    unchanged = {}
    with ZipFile(PACKAGE) as source, ZipFile(temporary, "w", ZIP_DEFLATED,
                                            compresslevel=7) as output:
        for item in source.infolist():
            if item.filename in entries:
                continue
            data = source.read(item.filename)
            unchanged[item.filename] = hashlib.sha256(data).digest()
            output.writestr(item, data)
        for name, data in entries.items():
            output.writestr(name, data)
    with ZipFile(temporary) as check:
        if check.testzip() is not None:
            raise ValueError("TRE badge archive integrity failed")
        for name, digest in unchanged.items():
            if hashlib.sha256(check.read(name)).digest() != digest:
                raise ValueError(f"Unrelated TRE asset changed: {name}")
        for name, data in entries.items():
            if check.read(name) != data:
                raise ValueError(f"TRE badge asset mismatch: {name}")
    temporary.replace(PACKAGE)
    print(f"Packaged {len(BADGE_FLAGS)} original TRE badges, "
          f"{len(unchanged)} unrelated assets verified")


if __name__ == "__main__":
    main()
