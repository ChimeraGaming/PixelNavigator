"""Extract original Super Mario Bros. Deluxe v1.1 level maps from a local ROM.

PyBoy is used only as an offline level decoder. This never changes the running
game on a device. The ROM stays outside the published map package.
"""

import argparse
import hashlib
import io
import json
import os
import subprocess
import sys
import zipfile
from pathlib import Path

from PIL import Image, ImageChops


ROM_SHA256 = "db81dd4acbd0c7a3b9004f169ee278450c764c842ae777abd28073fbedf4078b"
GAME = "super_mario_bros_deluxe"
TILE_TABLE = 0x12 * 0x4000
INTERACTION_TABLE = 3 * 0x4000 + (0x6D16 - 0x4000)
NORMAL_SPRITE_POINTERS = 5 * 0x4000 + (0x5217 - 0x4000)
SUPER_SPRITE_POINTERS = 0x12 * 0x4000 + (0x6B14 - 0x4000)

SPRITE_NAMES = {
    2: "Koopa Troopa", 3: "Koopa Troopa", 4: "Goomba", 5: "Cheep-Cheep",
    6: "Cheep-Cheep", 7: "Cheep-Cheep", 8: "Cheep-Cheep", 9: "Flagpole",
    10: "Castle flag", 11: "Coin", 12: "Power-up", 15: "Firebar",
    23: "Hammer Bro", 25: "Piranha Plant", 26: "Bowser", 28: "Toad or Peach",
    31: "Podoboo", 37: "Bullet Bill", 38: "Paratroopa", 44: "Blooper",
    46: "Lakitu", 47: "Spiny egg", 48: "Spiny", 49: "Buzzy Beetle",
    70: "Boo", 71: "Piranha Plant", 77: "Trampoline",
}
ITEM_TYPES = {2: "Item block", 4: "Coin", 7: "Hidden item", 8: "Multi-coin block", 11: "Red coin", 12: "Red coin block"}
REWARDS = {
    0x01: "Coin", 0x25: "Star", 0x26: "Mushroom / Fire Flower",
    0x27: "Coin", 0x3E: "Coin", 0x3F: "1-Up Mushroom",
    0x40: "Mushroom / Fire Flower", 0x41: "1-Up Mushroom",
    0x24: "Multiple coins", 0x55: "Vine", 0x56: "Red coin",
    0x74: "Mushroom / Fire Flower", 0x75: "Poison Mushroom",
    0x76: "Poison Mushroom", 0x96: "Poison Mushroom",
}
DISPLAY_COLORS = {
    (216, 0, 0): (192, 96, 109),
    (112, 104, 0): (135, 114, 79),
    (248, 176, 16): (229, 180, 139),
    (248, 248, 248): (246, 243, 246),
    (0, 128, 16): (93, 128, 60),
    (152, 72, 0): (155, 100, 86),
    (248, 192, 152): (233, 203, 191),
    (0, 136, 136): (115, 171, 165),
    (248, 216, 176): (239, 218, 204),
    (144, 144, 112): (156, 159, 147),
}


def display_colors(sprite):
    sprite.putdata([(*DISPLAY_COLORS.get(pixel[:3], pixel[:3]), pixel[3])
                    for pixel in sprite.getdata()])
    return sprite


def rgb555(value):
    return tuple(((value >> shift) & 31) * 255 // 31 for shift in (0, 5, 10))


def palette(pyboy):
    old = pyboy.memory[0xFF68]
    raw = []
    for i in range(64):
        pyboy.memory[0xFF68] = i
        raw.append(pyboy.memory[0xFF69])
    pyboy.memory[0xFF68] = old
    return [rgb555(raw[i] | (raw[i + 1] << 8)) for i in range(0, 64, 2)]


def sprite_spawns(rom, stage, super_players):
    table = SUPER_SPRITE_POINTERS if super_players else NORMAL_SPRITE_POINTERS
    pointer = rom[table + stage * 2] | rom[table + stage * 2 + 1] << 8
    bank = 0x12 if super_players else 5
    pos = bank * 0x4000 + pointer - 0x4000
    results = []
    for _ in range(512):
        if rom[pos] == 0xFF:
            break
        record = rom[pos:pos + 6]
        if len(record) < 6:
            break
        kind = record[5]
        screen = (record[3] >> 4) + (16 if record[2] & 15 else 0)
        x = screen * 256 + (record[3] & 15) * 16
        y = (record[1] & 0x7F) * 16
        results.append({"x": x, "y": y, "id": kind, "name": SPRITE_NAMES.get(kind, f"Object {kind:02X}")})
        pos += 6
    return results


def tile_pixels(vram, bank, tile, attr, colors):
    tile_address = 0x1000 + tile * 16 if tile < 128 else 0x800 + (tile - 128) * 16
    # LCDC selects signed tile numbers in the 8800-97FF region.
    # 00-7F map to 9000-97F0 and 80-FF map to 8800-8FF0.
    data = vram[(attr >> 3) & 1]
    offset = tile_address
    pixels = Image.new("RGB", (8, 8))
    for y in range(8):
        lo, hi = data[offset + y * 2:offset + y * 2 + 2]
        for x in range(8):
            bit = 7 - x
            shade = ((lo >> bit) & 1) | (((hi >> bit) & 1) << 1)
            pixels.putpixel((x, y), colors[(attr & 7) * 4 + shade])
    if attr & 0x20:
        pixels = pixels.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
    if attr & 0x40:
        pixels = pixels.transpose(Image.Transpose.FLIP_TOP_BOTTOM)
    return pixels


def level_map(pyboy, rom, stage, super_players, sublevel_override=None):
    pyboy.game_wrapper.start_game(level=stage, super_player_levels=super_players)
    pyboy.tick(70)
    target_sublevel = stage if sublevel_override is None else sublevel_override
    if pyboy.memory[0xC162] != target_sublevel:
        # Underground stages begin in a short surface entrance sublevel.
        # Ask the offline emulator to load the stage's main sublevel directly.
        pyboy.memory[0xC162] = target_sublevel
        pyboy.memory[0xC163] = stage
        pyboy.memory[0xFFB5] = 0x06
        pyboy.tick(90)
    if pyboy.memory[0xFFB5] != 0x0B:
        raise RuntimeError(f"Stage {stage:02X} did not enter gameplay")
    sublevel = pyboy.memory[0xC162]
    screen_count = pyboy.memory[0xC161] + 1
    if screen_count < 1 or screen_count > 32:
        raise RuntimeError(f"Invalid stage width: {screen_count}")
    color_table = palette(pyboy)
    vram = [bytes(pyboy.memory[bank, 0x8000:0x9800]) for bank in (0, 1)]
    tile_table = rom[TILE_TABLE:TILE_TABLE + 0x800]
    metatiles = []
    for index in range(256):
        image = Image.new("RGB", (16, 16))
        for part in range(4):
            attr, tile = tile_table[index * 8 + part * 2:index * 8 + part * 2 + 2]
            image.paste(tile_pixels(vram, (attr >> 3) & 1, tile, attr, color_table), ((part % 2) * 8, (part // 2) * 8))
        metatiles.append(image)
    banks = [bytes(pyboy.memory[bank, 0xD000:0xDFFF] + [pyboy.memory[bank, 0xDFFF]]) for bank in (6, 7)]
    tile_atlas = Image.new("RGB", (256, 256))
    for index, tile in enumerate(metatiles):
        tile_atlas.paste(tile, ((index % 16) * 16, (index // 16) * 16))
    image = Image.new("RGB", (screen_count * 256, 256))
    items = []
    pipes = []
    for screen in range(screen_count):
        data = banks[screen // 16]
        base = (screen % 16) * 256
        for row in range(16):
            for col in range(16):
                tile = data[base + row * 16 + col]
                x, y = screen * 256 + col * 16, row * 16
                image.paste(metatiles[tile], (x, y))
                kind = rom[INTERACTION_TABLE + tile]
                if kind in ITEM_TYPES:
                    items.append({"x": x, "y": y, "tile": tile, "kind": kind,
                                  "name": REWARDS.get(tile, ITEM_TYPES[kind])})
                if kind == 9:
                    pipes.append({"x": x + 16, "y": y, "direction": "down"})
                elif kind == 5 and tile == 0x28:
                    pipes.append({"x": x, "y": y + 16, "direction": "right"})
    objects = [o for o in sprite_spawns(rom, sublevel, super_players) if o["x"] < image.width]
    return image, {"sublevel": sublevel, "screens": screen_count, "items": items,
                   "objects": objects, "pipes": pipes}, tile_atlas


def world_screen(pyboy):
    pyboy.memory[0xFFB5] = 0x04
    pyboy.memory[0xFFB6] = 0
    pyboy.tick(80)
    return pyboy.screen.image.convert("RGB")


def mario_animation(pyboy):
    def capture(size):
        state = io.BytesIO()
        pyboy.save_state(state)
        pyboy.tick(1)
        foreground = pyboy.screen.image.convert("RGB")
        state.seek(0)
        pyboy.load_state(state)
        control = pyboy.memory[0xFF40]
        pyboy.memory[0xFF40] = control & ~2
        pyboy.tick(1)
        background = pyboy.screen.image.convert("RGB")
        state.seek(0)
        pyboy.load_state(state)
        x = pyboy.memory[0xFFA7] | pyboy.memory[0xFFA8] << 8
        y = pyboy.memory[0xFFA9] | pyboy.memory[0xFFAA] << 8
        camera_x = pyboy.memory[0xFFB8] | pyboy.memory[0xFFB9] << 8
        camera_y = pyboy.memory[0xFFBA]
        screen_x = x - camera_x + 8
        screen_y = y - camera_y + 24
        bounds = (screen_x - 8, screen_y - (23 if size else 7), screen_x + 8, screen_y + 9)
        sprite = foreground.crop(bounds).convert("RGBA")
        mask = ImageChops.difference(foreground.crop(bounds), background.crop(bounds)).convert("L")
        sprite.putalpha(mask.point(lambda value: 255 if value else 0))
        return display_colors(sprite)

    frames = {}
    initial = io.BytesIO()
    pyboy.save_state(initial)
    for size, name in ((0, "small"), (1, "big")):
        initial.seek(0)
        pyboy.load_state(initial)
        pyboy.memory[0xC1C5] = size
        pyboy.tick(3)
        frames[f"{name}_idle"] = capture(size)
        pyboy.button_press("right")
        for frame in range(30):
            pyboy.tick(1)
            if frame in (9, 22):
                frames[f"{name}_walk_{0 if frame == 9 else 1}"] = capture(size)
        pyboy.button_release("right")
        initial.seek(0)
        pyboy.load_state(initial)
        pyboy.memory[0xC1C5] = size
        pyboy.tick(3)
        pyboy.button_press("a")
        pyboy.tick(8)
        frames[f"{name}_jump"] = capture(size)
        pyboy.button_release("a")
    return frames


def actor_animations(rom_path, catalog, pyboy_class):
    target_ids = (2, 3, 4, 23, 25, 26, 28, 37, 38, 44, 46, 47, 48, 49, 71)
    dynamic = {37: ("original", 17, 272), 47: ("original", 12, 464),
               48: ("original", 20, 506)}
    animations = {}
    for actor_id in target_ids:
        candidates = []
        for level in catalog["levels"]:
            for actor in level["objects"]:
                if actor["id"] != actor_id:
                    continue
                nearby = min((abs(actor["x"] - other["x"]) for other in level["objects"]
                              if other is not actor), default=999)
                score = (actor["x"] > 800, nearby < 48, actor["x"], level["group"] != "original")
                candidates.append((score, level, actor))
        candidates.sort(key=lambda row: row[0])
        if actor_id in dynamic:
            group, stage, x = dynamic[actor_id]
            candidates.insert(0, ((False, False, x, False),
                                  {"group": group, "id": stage}, {"x": x}))
        for _, level, spawn in candidates[:8]:
            pyboy = pyboy_class(str(rom_path), window="null")
            pyboy.set_emulation_speed(0)
            captures = []
            try:
                pyboy.game_wrapper.start_game(level=level["id"],
                                              super_player_levels=level["group"] == "super_players")
                pyboy.tick(70)
                target = spawn["x"]
                if actor_id in (26, 28):
                    for advance in range(240, target, 64):
                        advance_player = max(32, advance - 48)
                        advance_camera = max(0, advance - 128)
                        pyboy.memory[0xFFA7] = advance_player & 255
                        pyboy.memory[0xFFA8] = advance_player >> 8
                        pyboy.memory[0xFFB8] = advance_camera & 255
                        pyboy.memory[0xFFB9] = advance_camera >> 8
                        pyboy.tick(3)
                player_x = max(32, target - 48)
                camera_x = max(0, target - 128)
                pyboy.memory[0xFFA7] = player_x & 255
                pyboy.memory[0xFFA8] = player_x >> 8
                pyboy.memory[0xFFB8] = camera_x & 255
                pyboy.memory[0xFFB9] = camera_x >> 8
                for tick in range(160 if actor_id == 48 else 95):
                    pyboy.tick(1)
                    if tick < 5 or tick % 5:
                        continue
                    live = bytes(pyboy.memory[1, 0xD000:0xD05A])
                    camera_x = pyboy.memory[0xFFB8] | pyboy.memory[0xFFB9] << 8
                    camera_y = pyboy.memory[0xFFBA]
                    for slot in range(15):
                        if not live[slot] or live[15 + slot] != actor_id:
                            continue
                        x = live[30 + slot] | live[45 + slot] << 8
                        y = live[60 + slot] | live[75 + slot] << 8
                        if abs(x - spawn["x"]) > 96 or not 24 <= x - camera_x <= 132:
                            continue
                        state = io.BytesIO()
                        pyboy.save_state(state)
                        pyboy.tick(1)
                        foreground = pyboy.screen.image.convert("RGB")
                        state.seek(0)
                        pyboy.load_state(state)
                        pyboy.memory[0xFF40] &= ~2
                        pyboy.tick(1)
                        background = pyboy.screen.image.convert("RGB")
                        state.seek(0)
                        pyboy.load_state(state)
                        sx, sy = x - camera_x, y - camera_y
                        bounds = (sx - 16, sy - 32, sx + 48, sy + 32)
                        sprite = foreground.crop(bounds).convert("RGBA")
                        mask = ImageChops.difference(foreground.crop(bounds), background.crop(bounds)).convert("L")
                        sprite.putalpha(mask.point(lambda value: 255 if value else 0))
                        opaque = sum(1 for pixel in sprite.getdata() if pixel[3])
                        if opaque >= 12:
                            captures.append((opaque, display_colors(sprite)))
                        break
            finally:
                pyboy.stop()
            if not captures:
                continue
            first = captures[0][1]
            second = next((sprite for count, sprite in captures[1:7]
                           if count >= captures[0][0] * .7 and
                           ImageChops.difference(first, sprite).getbbox()), first)
            animations[actor_id] = (first, second)
            print("actor", actor_id, level["group"], level["id"], spawn["x"],
                  "pixels", captures[0][0], flush=True)
            break
    return animations


def item_icons(rom_path, pyboy_class):
    # Capture the reward sprites after hitting known blocks in an offline game.
    cases = {
        "coin": (False, 0, 240, 0, 28, 11),
        "mushroom": (False, 0, 320, 0, 100, 12),
        "flower": (False, 0, 320, 1, 100, 12),
        "star": (True, 8, 432, 0, 100, 12),
        "one_up": (True, 40, 560, 0, 100, 12),
        "poison": (True, 0, 448, 0, 100, 12),
    }
    icons = {}
    for name, (super_players, stage, target, size, frame, kind) in cases.items():
        pyboy = pyboy_class(str(rom_path), window="null")
        pyboy.set_emulation_speed(0)
        try:
            pyboy.game_wrapper.start_game(level=stage, super_player_levels=super_players)
            pyboy.tick(70)
            player_x, camera_x = target - 8, max(0, target - 80)
            pyboy.memory[0xFFA7] = player_x & 255
            pyboy.memory[0xFFA8] = player_x >> 8
            pyboy.memory[0xFFB8] = camera_x & 255
            pyboy.memory[0xFFB9] = camera_x >> 8
            pyboy.memory[0xC1C5] = size
            pyboy.tick(6)
            pyboy.button_press("a")
            for tick in range(frame + 1):
                pyboy.tick(1)
                if tick == 16:
                    pyboy.button_release("a")
            actors = bytes(pyboy.memory[1, 0xD000:0xD05A])
            positions = [(actors[30 + slot] | actors[45 + slot] << 8,
                          actors[60 + slot] | actors[75 + slot] << 8)
                         for slot in range(15) if actors[slot] and actors[15 + slot] == kind]
            if not positions:
                raise RuntimeError(f"Could not capture {name} reward")
            x, y = min(positions, key=lambda point: abs(point[0] - target))
            camera_x = pyboy.memory[0xFFB8] | pyboy.memory[0xFFB9] << 8
            camera_y = pyboy.memory[0xFFBA]
            bounds = (x - camera_x, y - camera_y + 1,
                      x - camera_x + 16, y - camera_y + 17)
            state = io.BytesIO()
            pyboy.save_state(state)
            pyboy.tick(1)
            foreground = pyboy.screen.image.convert("RGB")
            state.seek(0)
            pyboy.load_state(state)
            pyboy.memory[0xFF40] &= ~2
            pyboy.tick(1)
            background = pyboy.screen.image.convert("RGB")
            icon = foreground.crop(bounds).convert("RGBA")
            mask = ImageChops.difference(foreground.crop(bounds), background.crop(bounds)).convert("L")
            icon.putalpha(mask.point(lambda value: 255 if value else 0))
            if not icon.getbbox():
                raise RuntimeError(f"Empty {name} reward sprite")
            if name == "coin":
                centered = Image.new("RGBA", (16, 16))
                centered.paste(icon.crop((0, 0, 8, 16)), (4, 0))
                icon = centered
            icons[name] = display_colors(icon)
        finally:
            pyboy.stop()

    multiple = Image.new("RGBA", (16, 16))
    coin = icons["coin"].crop((4, 0, 12, 16))
    multiple.alpha_composite(coin, (0, 0))
    multiple.alpha_composite(coin, (8, 0))
    icons["multiple_coins"] = multiple

    pyboy = pyboy_class(str(rom_path), window="null")
    pyboy.set_emulation_speed(0)
    try:
        pyboy.game_wrapper.start_game(level=36, super_player_levels=True)
        pyboy.tick(70)
        pyboy.memory[0xFFA7] = 72
        pyboy.memory[0xFFA8] = 2
        pyboy.memory[0xFFB8] = 0
        pyboy.memory[0xFFB9] = 2
        pyboy.memory[0xFFA9] = 128
        pyboy.tick(4)
        pyboy.button_press("a")
        pyboy.tick(61)
        vine = pyboy.screen.image.convert("RGB").crop((76, 24, 92, 40)).convert("RGBA")
        vine.putalpha(Image.new("L", vine.size))
        vine.putdata([(*pixel[:3], 0 if pixel[2] > 180 and pixel[2] > pixel[0] + 70
                       and pixel[2] > pixel[1] + 60 else 255) for pixel in vine.getdata()])
        icons["vine"] = display_colors(vine)
    finally:
        pyboy.stop()
    return icons


def flag_icons(rom_path, pyboy_class):
    # Capture both flags from a completed 1-1 run in an offline emulator.
    pyboy = pyboy_class(str(rom_path), window="null")
    pyboy.set_emulation_speed(0)
    icons = {}
    try:
        pyboy.game_wrapper.start_game(level=0)
        pyboy.tick(70)
        for advance in range(240, 3050, 64):
            player_x, camera_x = advance - 48, advance - 128
            pyboy.memory[0xFFA7] = player_x & 255
            pyboy.memory[0xFFA8] = player_x >> 8
            pyboy.memory[0xFFB8] = camera_x & 255
            pyboy.memory[0xFFB9] = camera_x >> 8
            pyboy.tick(3)
        pyboy.memory[0xFFA7] = 0
        pyboy.memory[0xFFA8] = 12
        pyboy.memory[0xFFB8] = 0xD0
        pyboy.memory[0xFFB9] = 11
        pyboy.tick(10)
        pyboy.button_press("right")
        for tick in range(801):
            if tick == 43:
                pyboy.memory[0xFFA7] = 0x42
                pyboy.memory[0xFFA8] = 12
                pyboy.memory[0xFFA9] = 0x60
                pyboy.memory[0xFFAA] = 0
            pyboy.tick(1)
            if tick not in (180, 800):
                continue
            state = io.BytesIO()
            pyboy.save_state(state)
            pyboy.tick(1)
            foreground = pyboy.screen.image.convert("RGB")
            state.seek(0)
            pyboy.load_state(state)
            pyboy.memory[0xFF40] &= ~2
            pyboy.tick(1)
            background = pyboy.screen.image.convert("RGB")
            state.seek(0)
            pyboy.load_state(state)
            name, bounds = ("pole", (24, 92, 40, 108)) if tick == 180 else ("castle", (62, 32, 78, 48))
            sprite = foreground.crop(bounds).convert("RGBA")
            mask = ImageChops.difference(foreground.crop(bounds), background.crop(bounds)).convert("L")
            sky = foreground.getpixel((0, 40))
            sprite.putalpha(Image.new("L", sprite.size))
            sprite.putdata([(*pixel[:3], 255 if mask.getpixel((index % 16, index // 16))
                             and pixel[:3] != sky else 0)
                            for index, pixel in enumerate(sprite.getdata())])
            if not sprite.getbbox():
                raise RuntimeError(f"Could not capture {name} flag")
            icons[name] = display_colors(sprite)
    finally:
        pyboy.stop()
    return icons


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("rom", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--pyboy-path", type=Path, default=Path("build/pydeps"))
    parser.add_argument("--normal-only", action="store_true")
    parser.add_argument("--update-sprites", action="store_true")
    parser.add_argument("--update-items", action="store_true")
    parser.add_argument("--update-tiles", action="store_true")
    parser.add_argument("--update-flags", action="store_true")
    parser.add_argument("--render-room", nargs=2, metavar=("GROUP", "ID"))
    args = parser.parse_args()
    rom = args.rom.read_bytes()
    if hashlib.sha256(rom).hexdigest() != ROM_SHA256:
        raise SystemExit("ROM is not Super Mario Bros. Deluxe USA/Europe v1.1")
    sys.path.insert(0, str(args.pyboy_path.resolve()))
    from pyboy import PyBoy
    args.output.parent.mkdir(parents=True, exist_ok=True)
    if args.render_room:
        group, number = args.render_room
        sublevel = int(number, 16)
        pyboy = PyBoy(str(args.rom), window="null")
        pyboy.set_emulation_speed(0)
        try:
            image, data, tiles = level_map(pyboy, rom, 0, group == "super_players", sublevel)
        finally:
            pyboy.stop()
        image.save(args.output, format="PNG", optimize=True)
        tiles.save(args.output.with_suffix(".tiles.png"), format="PNG", optimize=True)
        args.output.with_suffix(".json").write_text(json.dumps(data), encoding="utf-8")
        return
    if args.update_items:
        icons = item_icons(args.rom, PyBoy)
        temporary = args.output.with_suffix(".tmp.zip")
        with zipfile.ZipFile(args.output, "r") as source, zipfile.ZipFile(temporary, "w") as target:
            for entry in source.infolist():
                if not entry.filename.startswith("maps/items/"):
                    target.writestr(entry, source.read(entry.filename))
            for name, icon in icons.items():
                stream = io.BytesIO()
                icon.save(stream, format="PNG", optimize=True)
                target.writestr(f"maps/items/{name}.png", stream.getvalue(),
                                compress_type=zipfile.ZIP_DEFLATED)
        os.replace(temporary, args.output)
        print(f"Updated {len(icons)} item icons in {args.output}")
        return
    if args.update_flags:
        icons = flag_icons(args.rom, PyBoy)
        temporary = args.output.with_suffix(".tmp.zip")
        with zipfile.ZipFile(args.output, "r") as source, zipfile.ZipFile(temporary, "w") as target:
            for entry in source.infolist():
                if not entry.filename.startswith("maps/flags/"):
                    target.writestr(entry, source.read(entry.filename))
            for name, icon in icons.items():
                stream = io.BytesIO()
                icon.save(stream, format="PNG", optimize=True)
                target.writestr(f"maps/flags/{name}.png", stream.getvalue(),
                                compress_type=zipfile.ZIP_DEFLATED)
        os.replace(temporary, args.output)
        print(f"Updated {len(icons)} flag sprites in {args.output}")
        return
    if args.update_tiles:
        with zipfile.ZipFile(args.output) as existing:
            catalog = json.loads(existing.read("maps/catalog.json"))
        atlases = {}
        for entry in catalog["levels"] + catalog["sublevels"]:
            room = entry in catalog["sublevels"]
            pyboy = PyBoy(str(args.rom), window="null")
            pyboy.set_emulation_speed(0)
            try:
                _, _, atlas = level_map(pyboy, rom, entry["id"] if not room else 0,
                                        entry["group"] == "super_players",
                                        entry["id"] if room else None)
            finally:
                pyboy.stop()
            stream = io.BytesIO()
            atlas.save(stream, format="PNG", optimize=True)
            atlases[entry["image"].replace("maps/", "maps/tiles/", 1)] = stream.getvalue()
        temporary = args.output.with_suffix(".tmp.zip")
        with zipfile.ZipFile(args.output, "r") as source, zipfile.ZipFile(temporary, "w") as target:
            for entry in source.infolist():
                if not entry.filename.startswith("maps/tiles/"):
                    target.writestr(entry, source.read(entry.filename))
            for name, data in atlases.items():
                target.writestr(name, data, compress_type=zipfile.ZIP_DEFLATED)
        os.replace(temporary, args.output)
        print(f"Updated {len(atlases)} tile atlases in {args.output}")
        return
    if args.update_sprites:
        with zipfile.ZipFile(args.output) as existing:
            catalog = json.loads(existing.read("maps/catalog.json"))
        pyboy = PyBoy(str(args.rom), window="null")
        pyboy.set_emulation_speed(0)
        try:
            level_map(pyboy, rom, 0, False)
            frames = mario_animation(pyboy)
        finally:
            pyboy.stop()
        actors = actor_animations(args.rom, catalog, PyBoy)
        temporary = args.output.with_suffix(".tmp.zip")
        with zipfile.ZipFile(args.output, "r") as source, zipfile.ZipFile(temporary, "w") as target:
            for entry in source.infolist():
                if (entry.filename == "maps/mario.png" or entry.filename.startswith("maps/mario_") or
                        entry.filename.startswith("maps/actors/")):
                    continue
                target.writestr(entry, source.read(entry.filename))
            for name, frame in {"": frames["small_idle"], **frames}.items():
                stream = io.BytesIO()
                frame.save(stream, format="PNG", optimize=True)
                path = f"maps/mario_{name}.png" if name else "maps/mario.png"
                target.writestr(path, stream.getvalue(), compress_type=zipfile.ZIP_DEFLATED)
            for actor_id, poses in actors.items():
                for pose, sprite in enumerate(poses):
                    stream = io.BytesIO()
                    sprite.save(stream, format="PNG", optimize=True)
                    target.writestr(f"maps/actors/{actor_id}_{pose}.png", stream.getvalue(),
                                    compress_type=zipfile.ZIP_DEFLATED)
        os.replace(temporary, args.output)
        print(f"Updated {len(frames)} Mario animation frames in {args.output}")
        return
    catalog = {"game": GAME, "version": "v1.1", "romSha256": ROM_SHA256, "levels": [], "sublevels": []}
    with zipfile.ZipFile(args.output, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=8) as archive:
        for group, count in (("original", 32), ("super_players", 0 if args.normal_only else 52)):
            for stage in range(count):
                pyboy = PyBoy(str(args.rom), window="null")
                pyboy.set_emulation_speed(0)
                try:
                    image, data, tiles = level_map(pyboy, rom, stage, group == "super_players")
                    if group == "original" and stage == 0:
                        walk_frames = mario_animation(pyboy)
                        mario = walk_frames["small_idle"]
                    screen = world_screen(pyboy)
                finally:
                    pyboy.stop()
                world_index, number = divmod(stage, 4)
                name = f"{world_index + 1}-{number + 1}"
                path = f"maps/{group}/{name}.png"
                world_path = f"maps/worlds/{group}/{name}.png"
                stream = io.BytesIO()
                image.save(stream, format="PNG", optimize=True)
                archive.writestr(path, stream.getvalue())
                stream = io.BytesIO()
                tiles.save(stream, format="PNG", optimize=True)
                archive.writestr(path.replace("maps/", "maps/tiles/", 1), stream.getvalue())
                # The map graphic occupies the center of the game's world screen.
                # Keep each stage's screen so Mario sits at the game's own node.
                world_image = screen.crop((0, 39, 160, 103))
                stream = io.BytesIO()
                world_image.save(stream, format="PNG", optimize=True)
                archive.writestr(world_path, stream.getvalue())
                if group == "original" and stage == 0:
                    stream = io.BytesIO()
                    mario.save(stream, format="PNG", optimize=True)
                    archive.writestr("maps/mario.png", stream.getvalue())
                    for frame_name, walk in walk_frames.items():
                        stream = io.BytesIO()
                        walk.save(stream, format="PNG", optimize=True)
                        archive.writestr(f"maps/mario_{frame_name}.png", stream.getvalue())
                catalog["levels"].append({"group": group, "id": stage, "world": world_index + 1, "level": number + 1,
                                          "name": name, "image": path, "worldImage": world_path,
                                          "width": image.width, "height": image.height, **data})
                print(group, name, image.size, len(data["items"]), len(data["objects"]), flush=True)
            extra_range = range(0x20, 0x3A) if group == "original" else range(0x34, 0x64)
            if count:
                for sublevel in extra_range:
                    temporary = Path("build/mario-room-temp") / f"{group}-{sublevel:02x}.png"
                    temporary.parent.mkdir(parents=True, exist_ok=True)
                    try:
                        subprocess.run([sys.executable, str(Path(__file__).resolve()), str(args.rom), str(temporary),
                                        "--pyboy-path", str(args.pyboy_path), "--render-room", group, f"{sublevel:02x}"],
                                       check=True, timeout=5, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
                    except (subprocess.CalledProcessError, subprocess.TimeoutExpired):
                        print(group, f"room {sublevel:02X} is not loadable", flush=True)
                        continue
                    data = json.loads(temporary.with_suffix(".json").read_text(encoding="utf-8"))
                    image_bytes = temporary.read_bytes()
                    tile_bytes = temporary.with_suffix(".tiles.png").read_bytes()
                    image = Image.open(io.BytesIO(image_bytes))
                    path = f"maps/{group}/rooms/{sublevel:02x}.png"
                    archive.writestr(path, image_bytes)
                    archive.writestr(path.replace("maps/", "maps/tiles/", 1), tile_bytes)
                    catalog["sublevels"].append({"group": group, "id": sublevel, "name": f"Room {sublevel:02X}",
                                                  "image": path, "width": image.width, "height": image.height, **data})
                    print(group, f"room {sublevel:02X}", image.size, flush=True)
        for actor_id, poses in actor_animations(args.rom, catalog, PyBoy).items():
            for pose, sprite in enumerate(poses):
                stream = io.BytesIO()
                sprite.save(stream, format="PNG", optimize=True)
                archive.writestr(f"maps/actors/{actor_id}_{pose}.png", stream.getvalue())
        for name, icon in item_icons(args.rom, PyBoy).items():
            stream = io.BytesIO()
            icon.save(stream, format="PNG", optimize=True)
            archive.writestr(f"maps/items/{name}.png", stream.getvalue())
        for name, icon in flag_icons(args.rom, PyBoy).items():
            stream = io.BytesIO()
            icon.save(stream, format="PNG", optimize=True)
            archive.writestr(f"maps/flags/{name}.png", stream.getvalue())
        archive.writestr("maps/catalog.json", json.dumps(catalog, separators=(",", ":")))
    print(f"Wrote {args.output} with {len(catalog['levels'])} stages and {len(catalog['sublevels'])} rooms")


if __name__ == "__main__":
    main()
