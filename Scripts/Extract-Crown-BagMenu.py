"""Extract Crown Beta 1 v9's own Bag screen graphics from the original ROM.

Every asset comes from the pointers loaded by Crown's Bag module. When read-only
memory captures of the real Bag are present under build/crown-bag/live, each
asset is checked pixel for pixel against the captured VRAM before writing.
"""

import hashlib
import struct
import sys
from pathlib import Path
from PIL import Image

ROM_MD5 = "2f344190e3c288fea360fa3e13f2c614"
ROOT = Path(__file__).resolve().parents[1]
OUTPUT = ROOT / "Assets/app-assets/games/pokemon_crown/hud/native"
LIVE = ROOT / "build/crown-bag/live"
sys.path.insert(0, str(ROOT / "Scripts"))
from render_gba_menu_capture import background, colors, word  # noqa: E402

# Pointers from the Bag module's literal pools at 0x09203358 to 0x09205250.
BASE_TILES, BASE_MAP, BASE_PALETTE = 0x092AC1F8, 0x092AC044, 0x092AC028
PANEL_TILES, PANEL_MAP = 0x092AC5B4, 0x092AC4A8
BAG_TILES, BAG_PALETTE = 0x092ACD40, 0x092ACD18
POCKET_TILES, POCKET_PALETTE = 0x092AC8B4, 0x092AC8A0
CARD_TILES, CARD_PALETTE = 0x092ACCC0, 0x092ACCAC
ARROW_TILES, ARROW_PALETTE = 0x092ACB18, 0x092ACAFC
SMALL_FONT, SMALL_WIDTHS = 0x1EAF00, 0x1EEF00

rom = Path(sys.argv[1]).read_bytes()
if hashlib.md5(rom).hexdigest() != ROM_MD5:
    raise SystemExit("Expected Pokemon Crown Beta 1 v9")


def lz(pointer):
    at = pointer - 0x08000000
    if rom[at] != 0x10:
        raise ValueError("Missing original Bag graphics at %#x" % pointer)
    size = int.from_bytes(rom[at + 1:at + 4], "little")
    at += 4
    output = bytearray()
    while len(output) < size:
        flags = rom[at]
        at += 1
        for bit in range(7, -1, -1):
            if len(output) >= size:
                break
            if flags & (1 << bit):
                command = (rom[at] << 8) | rom[at + 1]
                at += 2
                distance = (command & 0xFFF) + 1
                if distance > len(output):
                    raise ValueError("Invalid Bag graphics back reference")
                for _ in range((command >> 12) + 3):
                    output.append(output[-distance])
            else:
                output.append(rom[at])
                at += 1
    return bytes(output)


def screen(tiles, tilemap, palette):
    vram = bytearray(0x18000)
    vram[:len(tiles)] = tiles
    vram[31 * 0x800:32 * 0x800] = tilemap[:0x800]
    return background(bytes(vram), palette, 31 << 8, 0, 0)


def sprite(tiles, palette, index, size):
    tile_count = (size // 8) ** 2
    data = tiles[index * tile_count * 32:(index + 1) * tile_count * 32]
    image = Image.new("RGBA", (size, size))
    pixels = image.load()
    for tile in range(tile_count):
        for y in range(8):
            for x in range(8):
                value = data[tile * 32 + y * 4 + x // 2] >> (x % 2 * 4) & 15
                if value:
                    pixels[tile % (size // 8) * 8 + x, tile // (size // 8) * 8 + y] = palette[value]
    return image


def check(label, expected, actual):
    a, b = expected.convert("RGBA"), actual.convert("RGBA")
    if a.size != b.size or any(
            p != q and (p[3] or q[3]) for p, q in zip(a.getdata(), b.getdata())):
        raise ValueError(label + " does not match the captured game screen")
    print("verified", label)


def capture(name):
    folder = LIVE / name
    if not (folder / "0-vram.bin").exists():
        return None
    return {key: (folder / ("0-%s.bin" % key)).read_bytes() for key in ("io", "vram", "pal", "oam")}


def captured_sprite(data, x, y, size, priority=None):
    for index in range(128):
        a, b, c = struct.unpack_from("<HHH", data["oam"], index * 8)
        if a & 0x300 == 0x200 or (b & 511) != x or (a & 255) != y:
            continue
        if priority is not None and (c >> 10) & 3 != priority:
            continue
        palette = colors(data["pal"], 512)
        tiles = data["vram"][0x10000 + (c & 1023) * 32:]
        bank = palette[(c >> 12) * 16:(c >> 12) * 16 + 16]
        return sprite(tiles, bank, 0, size)
    raise ValueError("Captured Bag sprite not found at %d,%d" % (x, y))


def main():
    OUTPUT.mkdir(parents=True, exist_ok=True)
    base_palette = colors(lz(BASE_PALETTE) + bytes(480))
    base = screen(lz(BASE_TILES), lz(BASE_MAP), base_palette)
    panel = screen(lz(PANEL_TILES), lz(PANEL_MAP), base_palette)
    # BG2 (panel, priority 2) sits under BG1 (base, priority 1).
    combined = panel.copy()
    combined.alpha_composite(base)
    bag = lz(BAG_TILES)
    bag_palette = colors(lz(BAG_PALETTE) + bytes(480))
    pockets = lz(POCKET_TILES)
    pocket_palette = colors(lz(POCKET_PALETTE) + bytes(480))
    card = sprite(lz(CARD_TILES), colors(lz(CARD_PALETTE) + bytes(480)), 0, 32)
    bags = [sprite(bag, bag_palette, n, 64) for n in range(6)]
    cards = [sprite(pockets, pocket_palette, n, 32) for n in range(5)]

    pocket_x = (22, 63, 104, 146, 187)
    for pocket, name in enumerate(("items", "medicine", "balls", "key", "berries")):
        live = capture(name)
        if live is None:
            continue
        live_palette = colors(live["pal"])
        layer2 = background(live["vram"], live_palette, word(live["io"], 12), 0, 0)
        layer2.alpha_composite(background(live["vram"], live_palette, word(live["io"], 10), 0, 0))
        check("background (" + name + ")", combined, layer2)
        check("Bag sprite for pocket " + name, bags[pocket + 1], captured_sprite(live, 33, 39, 64))
        check("pocket card " + name, cards[pocket], captured_sprite(live, pocket_x[pocket], 13, 32))
        if name == "medicine":
            check("selection card", card, captured_sprite(live, 134, 42, 32, 2))
            check("Potion icon", Image.open(OUTPUT / "icons/33.png"), captured_sprite(live, 134, 42, 32, 1))

    windows()
    item_rules()
    combined.save(OUTPUT / "bag_background.png")
    for n, image in enumerate(bags):
        image.save(OUTPUT / ("bag_sprite_%d.png" % n))
    for n, image in enumerate(cards):
        image.save(OUTPUT / ("bag_pocket_%d.png" % n))
    card.save(OUTPUT / "bag_item_card.png")
    small = rom[SMALL_FONT:SMALL_FONT + 16384]
    widths = rom[SMALL_WIDTHS:SMALL_WIDTHS + 512]
    (OUTPUT / "font_small.bin").write_bytes(small)
    (OUTPUT / "width_small.bin").write_bytes(widths)
    print("wrote Crown Bag assets to", OUTPUT)


ITEMS, ITEM_SIZE = 0x09BC6DD0, 68
HEAL_CHECK, REVIVE_CHECK = 0x09238FB1, 0x09239019
PERCENT_LIST = 0x09BC3A24


def item_rules():
    """Crown's own Bag menu and Use rules for every item, read from its 68-byte rows.

    Menu builder 0x09202AE0: Key Items offer Use; other pockets offer Use, Give and Toss;
    Register follows when bit 1 of row byte 2 is set. Healing items share Use handler
    0x092389A9 and are told apart by the party check at row offset 0x34. Items in the list
    at 0x09BC3A24 restore that percentage of maximum HP; others restore row byte 1 HP.
    """
    import json
    percent = set()
    at = PERCENT_LIST - 0x08000000
    while int.from_bytes(rom[at:at + 2], "little"):
        percent.add(int.from_bytes(rom[at:at + 2], "little"))
        at += 2
    rules = {}
    for item in range(1, 133):
        row = rom[ITEMS - 0x08000000 + item * ITEM_SIZE:][:ITEM_SIZE]
        check = int.from_bytes(row[0x34:0x38], "little")
        use = "heal" if check == HEAL_CHECK else "revive" if check == REVIVE_CHECK else "game"
        rules[str(item)] = {"pocket": row[0], "register": bool(row[2] & 2), "use": use,
                            "amount": row[1], "percent": item in percent}
    (OUTPUT / "items.json").write_text(json.dumps(rules, separators=(",", ":")), encoding="utf-8")
    print("wrote", len(rules), "item rules;", sum(r["use"] != "game" for r in rules.values()), "healing items")


def window_layer(name):
    live = capture(name)
    if live is None:
        raise SystemExit("Capture of Crown's own " + name + " window is required")
    return background(live["vram"], colors(live["pal"]), word(live["io"], 8), 0, 0)


def blank_text(image, text_colors):
    """Replace captured text pixels with the window's own white fill."""
    pixels = image.load()
    for y in range(image.height):
        for x in range(image.width):
            if pixels[x, y][3] and pixels[x, y][:3] in text_colors:
                pixels[x, y] = (255, 255, 255, 255)
    return image


def windows():
    """Bag pop-ups. Frames are cut from Crown's own screens with the captured text removed."""
    text = {(98, 98, 98), (205, 205, 205)}
    menu = window_layer("items-menu-repel")
    x0, y0, x1, y1 = 144, 64, 216, 144  # 9 by 10 tile item menu
    pieces = {"tl": (x0, y0), "t": (x0 + 8, y0), "tr": (x1 - 8, y0), "l": (x0, y0 + 8), "r": (x1 - 8, y0 + 8),
              "bl": (x0, y1 - 8), "b": (x0 + 8, y1 - 8), "br": (x1 - 8, y1 - 8), "c": (x1 - 16, y1 - 16)}
    tiles = {key: blank_text(menu.crop((x, y, x + 8, y + 8)), text) for key, (x, y) in pieces.items()}

    def build(width, height):
        image = Image.new("RGBA", (width * 8, height * 8))
        for ty in range(height):
            for tx in range(width):
                row = "t" if ty == 0 else "b" if ty == height - 1 else ""
                column = "l" if tx == 0 else "r" if tx == width - 1 else ""
                image.paste(tiles[(row + column) or "c"], (tx * 8, ty * 8))
        return image

    # The 6 by 8 tile window for three options must rebuild exactly from the same pieces.
    check("item menu frame", blank_text(window_layer("medicine-menu-water").crop((144, 80, 192, 144)), text), build(6, 8))
    for key, image in tiles.items():
        image.save(OUTPUT / ("bag_menu_%s.png" % key))
    blank_text(window_layer("msg-no-healing").crop((0, 96, 232, 144)), text).save(OUTPUT / "bag_message.png")
    blank_text(window_layer("step2-after-give").crop((0, 96, 240, 144)), text).save(OUTPUT / "party_message.png")
    blank_text(window_layer("toss-quantity").crop((72, 48, 128, 80)), text).save(OUTPUT / "bag_quantity.png")
    blank_text(window_layer("toss-confirm").crop((16, 40, 128, 88)), text).save(OUTPUT / "bag_confirm.png")
    arrows = sprite(lz(ARROW_TILES), colors(lz(ARROW_PALETTE) + bytes(480)), 1, 16)
    live = capture("toss-quantity")
    check("quantity arrows", arrows, captured_sprite(live, 110, 56, 16))
    arrows.save(OUTPUT / "bag_quantity_arrows.png")
    # Crown's SELECT button sign follows "Potion was registered to " at x 146.
    message = window_layer("step3-after-register")
    pixels = message.load()
    points = [(x, y) for y in range(104, 124) for x in range(144, 200) if pixels[x, y][3] and pixels[x, y][:3] == (98, 98, 98)]
    left, top = min(p[0] for p in points), min(p[1] for p in points)
    right, bottom = max(p[0] for p in points) + 1, max(p[1] for p in points) + 1
    glyph = Image.new("RGBA", (right - left, bottom - top))
    for x, y in points:
        glyph.putpixel((x - left, y - top), (98, 98, 98, 255))
    glyph.save(OUTPUT / "bag_select_button.png")
    print("SELECT sign offset from text origin", left - 146, top - 106)


if __name__ == "__main__":
    main()
