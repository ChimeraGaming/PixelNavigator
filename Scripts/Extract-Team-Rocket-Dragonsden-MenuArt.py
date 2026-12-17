"""Package TRE Johto's captured native menu layers and cartridge font."""

import argparse
import hashlib
import io
import json
import struct
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

from render_gba_menu_capture import background, colors, objects, word


ROOT = Path(__file__).resolve().parents[1]
ROM_SHA256 = "560c746d5b9b123dae25879979a120a1985cbb032e329b336ddfac4e83b6a6b1"
PACKAGE = (ROOT / "Maps/GBA/pokemon/pokemon_team_rocket_edition_dragonsden/"
           "johto-2025-04-30/pokemon_team_rocket_edition_dragonsden_game_assets_part03.zip")
FONT = 0xD719DC
WIDTHS = 0xD799DC


def menu_layer(folder, index):
    data = {name: (folder / f"0-{name}.bin").read_bytes()
            for name in ("io", "pal", "vram", "oam")}
    if len(data["io"]) != 0x60 or len(data["pal"]) != 0x400 or len(data["vram"]) != 0x18000 or len(data["oam"]) != 0x400:
        raise ValueError("Incomplete native GBA menu capture")
    display = word(data["io"], 0)
    if display & 7 or not display & (0x100 << index):
        raise ValueError("Unexpected native menu display mode")
    image = background(data["vram"], colors(data["pal"]),
                       word(data["io"], 8 + 2 * index),
                       word(data["io"], 0x10 + 4 * index),
                       word(data["io"], 0x12 + 4 * index))
    return image, data


def png(image):
    stream = io.BytesIO()
    image.save(stream, "PNG", optimize=True)
    return stream.getvalue()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("rom_archive", type=Path)
    parser.add_argument("party_capture", type=Path)
    parser.add_argument("bag_capture", type=Path)
    parser.add_argument("--key-bag-capture", type=Path)
    args = parser.parse_args()
    with ZipFile(args.rom_archive) as source:
        rom = source.read("TRE Johto Release April 30, 2025.gba")
    if len(rom) != 0x2000000 or hashlib.sha256(rom).hexdigest() != ROM_SHA256:
        raise ValueError("Unsupported TRE Johto ROM")
    if struct.unpack_from("<I", rom, 0x683C)[0] != 0x08000000 + FONT or \
       struct.unpack_from("<I", rom, 0x6844)[0] != 0x08000000 + WIDTHS:
        raise ValueError("TRE font references changed")
    font = rom[FONT:FONT + 32768]
    widths = rom[WIDTHS:WIDTHS + 512]
    if len(font) != 32768 or len(widths) != 512:
        raise ValueError("TRE font is incomplete")
    characters = (ROOT / "Assets/app-assets/games/pokemon_clover/hud/native/font_map.json")
    mapping = json.loads(characters.read_text(encoding="utf-8"))
    if mapping.get("A") != 0xBB or mapping.get("é") != 0x1B:
        raise ValueError("Gen 3 character encoding changed")
    party, party_data = menu_layer(args.party_capture, 1)
    bag, bag_data = menu_layer(args.bag_capture, 2)
    party_frames, _ = menu_layer(args.party_capture, 0)
    party_objects = objects(party_data["vram"], party_data["oam"],
                            colors(party_data["pal"], 512))
    bag_objects = objects(bag_data["vram"], bag_data["oam"],
                          colors(bag_data["pal"], 512))
    from PIL import Image
    empty_slots = Image.new("RGBA", (240, 160))
    empty_slots.paste(party_frames.crop((96, 8, 240, 135)), (96, 8))
    backpack = bag_objects[1].crop((43, 34, 91, 98))
    if backpack.getbbox() is None:
        raise ValueError("Bag capture is missing native backpack art")
    entries = {
        "hud/native/font_normal.bin": font,
        "hud/native/width_normal.bin": widths,
        "hud/native/font_map.json": characters.read_bytes(),
        "hud/native/party_background.png": png(party),
        "hud/native/party_empty_slots.png": png(empty_slots),
        "hud/native/party_cancel_ball.png": png(party_objects[2].crop((183, 137, 204, 158))),
        "hud/native/bag_background.png": png(bag),
        "hud/native/bag_header_chevrons.png": png(bag_objects[0]),
        "hud/native/bag_sprite.png": png(backpack),
    }
    if args.key_bag_capture is not None:
        _, key_data = menu_layer(args.key_bag_capture, 2)
        key_objects = objects(key_data["vram"], key_data["oam"],
                              colors(key_data["pal"], 512))
        key_backpack = key_objects[1].crop((43, 34, 91, 98))
        back_arrow = key_objects[1].crop((4, 70, 36, 98))
        if key_backpack.getbbox() is None or back_arrow.getbbox() is None:
            raise ValueError("Key Items capture is missing native Bag art")
        # The Key Items frame has the settled header arrows; the Potion capture
        # catches them one animation pixel away from their resting position.
        entries["hud/native/bag_header_chevrons.png"] = png(key_objects[0])
        entries["hud/native/bag_sprite_key_open.png"] = png(key_backpack)
        entries["hud/native/bag_back_arrow.png"] = png(back_arrow)
    temporary = PACKAGE.with_suffix(PACKAGE.suffix + ".tmp")
    with ZipFile(PACKAGE) as source, ZipFile(temporary, "w", ZIP_DEFLATED, compresslevel=7) as output:
        for old in source.infolist():
            if old.filename not in entries:
                output.writestr(old, source.read(old.filename))
        for name, payload in entries.items():
            output.writestr(name, payload)
    with ZipFile(temporary) as check:
        if check.testzip() is not None:
            raise ValueError("TRE menu archive integrity failed")
        for name, payload in entries.items():
            if check.read(name) != payload:
                raise ValueError(f"TRE menu asset mismatch: {name}")
        if check.read("hud/native/font_normal.bin") != rom[FONT:FONT + 32768] or \
           check.read("hud/native/width_normal.bin") != rom[WIDTHS:WIDTHS + 512]:
            raise ValueError("Packaged native font differs from this exact ROM")
    temporary.replace(PACKAGE)
    print("Packaged TRE native Party/Bag layers and exact cartridge font")


if __name__ == "__main__":
    main()
