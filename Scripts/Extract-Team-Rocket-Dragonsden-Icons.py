"""Extract TRE Johto's original two-frame Pokemon party icons from its ROM."""

import hashlib
import io
import json
import struct
import os
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

from PIL import Image
from extract_clover_item_icons import decompress as item_decompress, icon as item_icon


ROOT = Path(__file__).resolve().parents[1]
ROM_ARCHIVE = Path(os.environ.get("PIXELNAVIGATOR_ROM_DIR", ROOT / "build/inputs")) / 'TRE Johto Release April 30, 2025.zip'
ROM_NAME = "TRE Johto Release April 30, 2025.gba"
ROM_SHA256 = "560c746d5b9b123dae25879979a120a1985cbb032e329b336ddfac4e83b6a6b1"
PACKAGE = (ROOT / "Maps/GBA/pokemon/pokemon_team_rocket_edition_dragonsden/"
           "johto-2025-04-30/pokemon_team_rocket_edition_dragonsden_game_assets_part03.zip")
ICON_TABLE = 0xC72408
PALETTE_INDICES = 0xC74874
PALETTE_TABLE = 0xC75190
SPECIES_COUNT = 1395
WIDTH = HEIGHT = 32
FRAME_BYTES = WIDTH * HEIGHT // 2
ITEM_ICON_TABLE = 0xD3B9E0
ITEM_ICON_COUNT = 922
MISSING_ITEM_ICON = 348


def pointer(rom, offset):
    value = struct.unpack_from("<I", rom, offset)[0] - 0x08000000
    if not 0 <= value < len(rom):
        raise ValueError(f"Invalid ROM pointer at {offset:X}")
    return value


def palette(rom, index):
    if not 0 <= index < 7:
        raise ValueError(f"Unexpected icon palette index {index}")
    address = pointer(rom, PALETTE_TABLE + index * 8)
    words = struct.unpack_from("<16H", rom, address)
    return [
        ((value & 31) * 255 // 31,
         ((value >> 5) & 31) * 255 // 31,
         ((value >> 10) & 31) * 255 // 31,
         0 if color == 0 else 255)
        for color, value in enumerate(words)
    ]


def frame_png(raw, colors):
    if len(raw) != FRAME_BYTES:
        raise ValueError("Icon frame is incomplete")
    pixels = []
    for y in range(HEIGHT):
        for x in range(WIDTH):
            tile = (y // 8) * (WIDTH // 8) + x // 8
            packed = raw[tile * 32 + (y % 8) * 4 + (x % 8) // 2]
            pixels.append(colors[(packed >> (4 * (x & 1))) & 15])
    image = Image.new("RGBA", (WIDTH, HEIGHT))
    image.putdata(pixels)
    output = io.BytesIO()
    image.save(output, "PNG", optimize=True)
    return output.getvalue()


def item_png(rom, identifier):
    at = ITEM_ICON_TABLE + identifier * 8
    graphics, palette = struct.unpack_from("<II", rom, at)
    picture = item_icon(item_decompress(rom, graphics, 288),
                        item_decompress(rom, palette, 32))
    output = io.BytesIO()
    picture.save(output, "PNG", optimize=True)
    return output.getvalue()


def main():
    with ZipFile(ROM_ARCHIVE) as source:
        rom = source.read(ROM_NAME)
    if len(rom) != 0x2000000 or hashlib.sha256(rom).hexdigest() != ROM_SHA256:
        raise ValueError("Unsupported TRE Johto ROM")
    for field, expected in ((0x138, ICON_TABLE), (0x13C, PALETTE_INDICES),
                            (0x140, PALETTE_TABLE)):
        if pointer(rom, field) != expected:
            raise ValueError("TRE native icon tables changed")
    palettes = [palette(rom, index) for index in range(7)]
    temporary = PACKAGE.with_suffix(PACKAGE.suffix + ".tmp")
    PACKAGE.parent.mkdir(parents=True, exist_ok=True)
    index = {}
    item_count = 0
    with ZipFile(temporary, "w", ZIP_DEFLATED, compresslevel=7) as archive:
        for species in range(1, SPECIES_COUNT + 1):
            image_at = pointer(rom, ICON_TABLE + species * 4)
            if image_at + 2 * FRAME_BYTES > len(rom):
                raise ValueError(f"Incomplete icon for species {species}")
            palette_index = rom[PALETTE_INDICES + species]
            if palette_index >= len(palettes):
                raise ValueError(f"Invalid icon palette for species {species}")
            paths = []
            for frame in range(2):
                raw = rom[image_at + frame * FRAME_BYTES:image_at + (frame + 1) * FRAME_BYTES]
                if not any(raw):
                    raise ValueError(f"Empty icon frame {frame} for species {species}")
                path = f"icons/{species}-{frame}.png"
                archive.writestr(path, frame_png(raw, palettes[palette_index]))
                paths.append(path)
            index[str(species)] = {"frames": paths, "palette": palette_index}
        archive.writestr("party_icons/index.json", json.dumps(index, separators=(",", ":")))
        for identifier in range(ITEM_ICON_COUNT):
            if identifier == MISSING_ITEM_ICON:
                continue
            archive.writestr(f"hud/native/items/{identifier}.png", item_png(rom, identifier))
            item_count += 1
    with ZipFile(temporary) as archive:
        if archive.testzip() is not None:
            raise ValueError("TRE native icon asset ZIP failed integrity check")
        if len(archive.namelist()) != 2 * SPECIES_COUNT + 1 + ITEM_ICON_COUNT - 1:
            raise ValueError("TRE native icon coverage is incomplete")
        for identifier in (0, 4, 31, 101, 465, 700, 900):
            if archive.read(f"hud/native/items/{identifier}.png") != item_png(rom, identifier):
                raise ValueError(f"TRE item artwork mismatch for {identifier}")
    temporary.replace(PACKAGE)
    print(f"Extracted {SPECIES_COUNT} native TRE party icons, two frames each; "
          f"{item_count} native item icons")


if __name__ == "__main__":
    main()
