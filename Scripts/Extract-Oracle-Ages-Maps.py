"""Package Oracle of Ages room art from the original disassembly assets.

The disassembly contains decompressed graphics and room layouts, not the ROM.
No executable game data is included in the resulting map package.
"""

from __future__ import annotations

import io
import json
import re
import zipfile
from collections import Counter
from pathlib import Path

from PIL import Image


ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "build/oracles-disasm/oracles-disasm-master"
DEST = ROOT / "Maps/GBC/zelda/oracle_of_ages/usa/oracle_of_ages_maps_usa.zip"
GAME = SOURCE / "data/ages"


def sections(path: Path, pattern: str) -> dict[int, str]:
    source = path.read_text()
    markers = list(re.finditer(pattern, source, re.M))
    return {int(match.group(1), 16): source[match.end(): markers[index + 1].start()
            if index + 1 < len(markers) else len(source)]
            for index, match in enumerate(markers)}


def tokens(section: str) -> list[str]:
    return re.findall(r"\$[0-9a-fA-F]+|\b[A-Z][A-Z0-9_]+\b", "\n".join(
        line.split(";", 1)[0] for line in section.splitlines() if ".db " in line))


def gfx_entries(section: str) -> list[tuple[str, int]]:
    result = []
    for name, address in re.findall(r"\bm_GfxHeader\s+(\w+),\s*\$([0-9a-fA-F]{4})", section):
        result.append((name, int(address, 16)))
    return result


def gfx_data(name: str) -> bytes | None:
    for root in (SOURCE / "test/gfx_compressible_encoded/ages",
                 SOURCE / "test/gfx_compressible_encoded/common"):
        path = root / (name + ".bin")
        if path.exists():
            return path.read_bytes()
    return None


def palette_data() -> dict[str, list[tuple[int, int, int]]]:
    result = {}
    name = None
    for line in (GAME / "paletteData.s").read_text().splitlines():
        match = re.match(r"^(\w+):", line)
        if match:
            name = match.group(1)
            result[name] = []
        colors = re.findall(r"\$([0-9a-fA-F]+)", line) if "m_RGB16" in line else []
        if name and len(colors) == 3:
            result[name].append(tuple(int(color, 16) for color in colors))
    return result


PALETTE_MATCH = {
    (6, 17, 0): (105, 128, 67), (16, 28, 2): (177, 193, 111),
    (0, 0, 0): (0, 0, 0), (25, 17, 1): (197, 149, 113),
    (16, 10, 0): (133, 99, 78), (31, 28, 2): (240, 203, 141),
    (0, 10, 22): (55, 119, 160), (4, 22, 31): (118, 192, 219),
    (31, 31, 24): (245, 235, 216),
}


def color(rgb: tuple[int, int, int]) -> tuple[int, int, int]:
    if rgb in PALETTE_MATCH:
        return PALETTE_MATCH[rgb]
    r, g, b = ((channel / 31) ** 1.7 for channel in rgb)
    corrected = (
        .94 * (.82 * r + .24 * g - .06 * b),
        .94 * (.125 * r + .665 * g + .21 * b),
        .94 * (.195 * r + .075 * g + .73 * b),
    )
    channels = [max(0, min(31, round(max(0, value) ** (1 / 2.2) * 31))) for value in corrected]
    return tuple((channel << 3) | (channel >> 2) for channel in channels)


def parse_palettes(section: str, definitions: dict[str, list[tuple[int, int, int]]]
                   ) -> dict[int, list[tuple[int, int, int]]]:
    palettes = {}
    for start, count, name in re.findall(r"m_PaletteHeaderBg\s+(\d+),\s*(\d+),\s*(\w+)", section):
        colors = definitions.get(name, [])
        for index in range(int(count)):
            set_colors = colors[index * 4:index * 4 + 4]
            if len(set_colors) == 4:
                palettes[int(start) + index] = [color(rgb) for rgb in set_colors]
    return palettes


def png(image: Image.Image) -> bytes:
    stream = io.BytesIO()
    image.save(stream, format="PNG", optimize=True)
    return stream.getvalue()


def item_icons(archive: zipfile.ZipFile) -> list[str]:
    """Package item silhouettes cut from the original Ages sprite sheets."""
    compressed = SOURCE / "gfx_compressible/ages"
    plain = SOURCE / "gfx/ages"
    crops = {
        "Rupees": (compressed / "spr_common_items.png", 24, 0, 8, 16, 0),
        "Ring": (compressed / "spr_quest_items_5.png", 32, 0, 8, 16, 3),
        "Gasha Seed": (compressed / "spr_quest_items_5.png", 40, 0, 8, 16, 0),
        "Compass": (compressed / "spr_map_compass_keys_bookofseals.png", 16, 0, 16, 16, 3),
        "Map": (compressed / "spr_map_compass_keys_bookofseals.png", 0, 0, 16, 16, 3),
        "Small Key": (compressed / "spr_map_compass_keys_bookofseals.png", 48, 0, 8, 16, 3),
        "Boss Key": (compressed / "spr_map_compass_keys_bookofseals.png", 32, 0, 16, 16, 3),
        "Heart Piece": (compressed / "spr_common_items.png", 8, 0, 8, 16, 2),
        "Slate": (compressed / "spr_quest_items_1.png", 104, 0, 16, 16, 3),
        "Switch Hook": (plain / "spr_item_icons_2.png", 120, 0, 8, 16, 4),
        "Shooter": (compressed / "spr_quest_items_3.png", 0, 0, 16, 16, 4),
        "Cane Of Somaria": (compressed / "spr_quest_items_2.png", 0, 0, 16, 16, 2),
        "Mermaid Suit": (compressed / "spr_quest_items_3.png", 16, 0, 16, 16, 1),
        "Bracelet": (plain / "spr_item_icons_2.png", 72, 0, 8, 16, 4),
        "Bombs": (compressed / "spr_common_items.png", 64, 0, 8, 16, 1),
    }
    native = palette_data()["standardSpritePaletteData"]
    sources = {}
    for item, (path, x, y, width, height, palette_index) in crops.items():
        source = sources.setdefault(path, Image.open(path).convert("P"))
        crop = source.crop((x, y, x + width, y + height))
        colors = [(0, 0, 0, 0)] + [(*color(rgb), 255)
                  for rgb in native[palette_index * 4 + 1:palette_index * 4 + 4]]
        icon = Image.new("RGBA", crop.size)
        icon.putdata([colors[index] for index in crop.get_flattened_data()])
        archive.writestr("maps/items/" + item.lower().replace(" ", "_") + ".png", png(icon))
    return list(crops)


def chest_item_name(symbol: str, treasure_subids: dict[str, int],
                    ring_names: dict[int, str]) -> str:
    kind = re.sub(r"_[0-9a-fA-F]{2}$", "", symbol.removeprefix("TREASURE_OBJECT_"))
    if kind == "RING":
        ring_id = treasure_subids.get(symbol, 0xff)
        return (ring_names[ring_id].replace("_", " ").title()
                if ring_id in ring_names else "Unappraised Ring")
    if kind == "RUPEES":
        value_id = treasure_subids.get(symbol, 0xff)
        values = {1: 1, 3: 5, 4: 10, 5: 20, 7: 30, 11: 50,
                  12: 100, 13: 200, 15: 300}
        amount = values.get(value_id)
        colors = {1: "Green Rupee", 5: "Blue Rupee", 20: "Red Rupee",
                  50: "Purple Rupee", 100: "Gold Rupee"}
        if amount is not None:
            return f"{colors[amount]} ({amount})" if amount in colors else f"{amount} Rupees"
    return kind.replace("_", " ").title()


def placed_actors() -> list[dict[str, int]]:
    """Read fixed overworld and dungeon actors from the original room object lists."""
    source = (SOURCE / "objects/ages/mainData.s").read_text()
    markers = list(re.finditer(r"^group([0-5])Map([0-9a-f]{2})ObjectData:", source, re.M))
    actors = []
    pattern = re.compile(r"^\s*obj_(Interaction|SpecificEnemyA|SpecificEnemyB)\s+(.+)$")
    for index, marker in enumerate(markers):
        end = markers[index + 1].start() if index + 1 < len(markers) else len(source)
        group, room = int(marker.group(1)), int(marker.group(2), 16)
        for line in source[marker.end():end].splitlines():
            match = pattern.match(line.split(";", 1)[0])
            if not match:
                continue
            values = re.findall(r"\$([0-9a-fA-F]{2})\b", match.group(2))
            if match.group(1) == "Interaction" and len(values) in (4, 5):
                actor_id, sub_id, y, x = (int(v, 16) for v in values[:4])
                kind = 1
            elif match.group(1) == "SpecificEnemyA" and len(values) == 5:
                _, actor_id, sub_id, y, x = (int(v, 16) for v in values)
                kind = 2
            elif match.group(1) == "SpecificEnemyB" and len(values) == 5:
                actor_id, sub_id, y, x, _ = (int(v, 16) for v in values)
                kind = 2
            else:
                continue
            if x < (256 if group >= 4 else 160) and y < (176 if group >= 4 else 128):
                actors.append({"group": group, "room": room, "kind": kind,
                               "id": actor_id, "subId": sub_id, "x": x, "y": y})
    enemy_source = (SOURCE / "objects/ages/enemyData.s").read_text()
    enemy_markers = list(re.finditer(
        r"^group([0-5])Map([0-9a-f]{2})EnemyObjectData:", enemy_source, re.M))
    for index, marker in enumerate(enemy_markers):
        end = enemy_markers[index + 1].start() if index + 1 < len(enemy_markers) else len(enemy_source)
        block = enemy_source[marker.end():end]
        # Consecutive room labels share the following object list.
        cursor = index + 1
        while not re.search(r"^\s*obj_", block, re.M) and cursor < len(enemy_markers):
            end = enemy_markers[cursor + 1].start() if cursor + 1 < len(enemy_markers) else len(enemy_source)
            block = enemy_source[enemy_markers[cursor].end():end]
            cursor += 1
        group, room = int(marker.group(1)), int(marker.group(2), 16)
        for line in block.splitlines():
            match = re.match(r"^\s*obj_SpecificEnemy([AB])\s+(.+)$", line.split(";", 1)[0])
            if not match:
                continue
            values = [int(value, 16) for value in re.findall(r"\$([0-9a-fA-F]{2})\b", match.group(2))]
            if match.group(1) == "A" and len(values) == 5:
                _, actor_id, sub_id, y, x = values
            elif match.group(1) == "A" and len(values) == 4:
                actor_id, sub_id, y, x = values
            elif match.group(1) == "B" and len(values) == 5:
                actor_id, sub_id, y, x, _ = values
            else:
                continue
            if x < (256 if group >= 4 else 160) and y < (176 if group >= 4 else 128):
                actors.append({"group": group, "room": room, "kind": 2,
                               "id": actor_id, "subId": sub_id, "x": x, "y": y})
    return list({(entry["group"], entry["room"], entry["kind"], entry["id"],
                  entry["subId"], entry["x"], entry["y"]): entry for entry in actors}.values())


def enemy_previews() -> list[dict[str, int]]:
    main = (SOURCE / "objects/ages/mainData.s").read_text()
    enemy = (SOURCE / "objects/ages/enemyData.s").read_text()
    sections = list(re.finditer(r"^group([0-5])Map([0-9a-f]{2})ObjectData:", main, re.M))
    previews = []
    for index, marker in enumerate(sections):
        body = main[marker.end():sections[index + 1].start()
                    if index + 1 < len(sections) else len(main)]
        pointers = re.findall(r"obj_Pointer\s+(group[0-5]Map[0-9a-f]{2}EnemyObjectData)", body)
        blocks = [body]
        for pointer in pointers:
            found = re.search(rf"^{pointer}:(.*?)(?=^\w+:|\Z)", enemy, re.M | re.S)
            if found:
                blocks.append(found.group(1))
        seen = set()
        for block in blocks:
            for actor_id, sub_id in re.findall(
                    r"obj_RandomEnemy\s+\$[0-9a-f]{2}\s+\$([0-9a-f]{2})\s+\$([0-9a-f]{2})",
                    block, re.I):
                key = (int(actor_id, 16), int(sub_id, 16))
                if key in seen:
                    continue
                seen.add(key)
                previews.append({"group": int(marker.group(1)),
                                 "room": int(marker.group(2), 16),
                                 "id": key[0], "subId": key[1]})
    return previews


def actor_icons(archive: zipfile.ZipFile, placements: list[dict[str, int]]) -> list[int]:
    """Use the original interaction graphics and OAM parts for unseen actors."""
    gfx_source = (GAME / "objectGfxHeaders.s").read_text()
    gfx_names = {int(index, 16): name for index, name in re.findall(
        r"/\* \$([0-9a-f]{2}) \*/ m_ObjectGfxHeader (spr_\w+)", gfx_source)}
    interaction_source = (GAME / "interactionData.s").read_text()
    gfx_by_actor = {int(index, 16): int(gfx, 16) for index, gfx in re.findall(
        r"/\* \$([0-9a-f]{2}) \*/ m_InteractionData \$([0-9a-f]{2}) \$[0-9a-f]{2} \$[0-9a-f]{2}",
        interaction_source)}
    subid_gfx = {}
    pending_subids = []
    for line in interaction_source.splitlines():
        label = re.match(r"^interaction([0-9a-f]{2})SubidData:", line)
        if label:
            if pending_subids and any(key[0] == pending_subids[-1] for key in subid_gfx):
                pending_subids.clear()
            pending_subids.append(int(label.group(1), 16))
            continue
        gfx = re.match(r"\s*m_InteractionSubidData\s+\$([0-9a-f]{2})", line)
        if gfx:
            for actor_id in pending_subids:
                subid = sum(1 for key in subid_gfx if key[0] == actor_id)
                subid_gfx[actor_id, subid] = int(gfx.group(1), 16)
            continue
        if line.strip() and not line.lstrip().startswith(";"):
            pending_subids.clear()
    pointer_source = (GAME / "interactionAnimations.s").read_text()
    oam_pointers = {}
    active = []
    has_pointer = False
    for line in pointer_source.splitlines():
        label = re.match(r"^interaction([0-9a-f]{2})OamDataPointers:", line)
        if label:
            if has_pointer:
                active.clear()
                has_pointer = False
            active.append(label.group(1))
            continue
        pointer = re.match(r"\s*\.dw (interactionOamData\w+)", line)
        if pointer:
            for actor_id in active:
                oam_pointers.setdefault(actor_id, []).append(pointer.group(1))
            has_pointer = True
    oam_source = (GAME / "interactionOamData.s").read_text()
    blocks = dict(re.findall(r"^(interactionOamData\w+):\n(.*?)(?=^interactionOamData\w+:|\Z)",
                             oam_source, re.M | re.S))
    colors = ((0, 0, 0, 0), (42, 47, 48, 255), (114, 153, 126, 255),
              (244, 220, 176, 255))
    result = []
    for actor_id, subid in sorted({(entry["id"], entry["subId"]) for entry in placements
                                   if entry["kind"] == 1}):
        name = gfx_names.get(subid_gfx.get((actor_id, subid), gfx_by_actor.get(actor_id, 0)))
        pointers = oam_pointers.get(f"{actor_id:02x}", [])
        if not name or not pointers:
            continue
        path = next((root / (name + ".png") for root in (
            SOURCE / "gfx_compressible/ages", SOURCE / "gfx_compressible/common",
            SOURCE / "gfx/ages", SOURCE / "gfx/common")
            if (root / (name + ".png")).exists()), None)
        if path is None:
            continue
        source = Image.open(path).convert("P")
        columns = source.width // 8
        icon = None
        for pointer in pointers:
            if pointer not in blocks:
                continue
            values = [re.findall(r"\$([0-9a-fA-F]{2})", line)
                      for line in blocks[pointer].splitlines() if ".db" in line]
            if not values or len(values[0]) != 1:
                continue
            count = int(values[0][0], 16)
            parts = [[int(value, 16) for value in row] for row in values[1:count + 1]
                     if len(row) == 4]
            if len(parts) != count or not 1 <= count <= 16:
                continue
            canvas = Image.new("RGBA", (48, 48))
            valid = True
            for y, x, tile, flags in parts:
                strip = (tile & 0xfe) // 2
                sx, sy = (strip % columns) * 8, (strip // columns) * 16
                if sy + 16 > source.height:
                    valid = False
                    break
                piece = source.crop((sx, sy, sx + 8, sy + 16))
                if flags & 0x20:
                    piece = piece.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
                if flags & 0x40:
                    piece = piece.transpose(Image.Transpose.FLIP_TOP_BOTTOM)
                rgba = Image.new("RGBA", piece.size)
                rgba.putdata([colors[pixel] for pixel in piece.get_flattened_data()])
                dx = 24 + (x if x < 128 else x - 256)
                dy = 24 + (y if y < 128 else y - 256) - 8
                canvas.alpha_composite(rgba, (dx, dy))
            if valid and canvas.getbbox() is not None:
                icon = canvas.crop(canvas.getbbox())
                break
        if icon is None or icon.width > 48 or icon.height > 48:
            continue
        archive.writestr(f"maps/actors/interaction_{actor_id:02x}_{subid:02x}.png", png(icon))
        if actor_id not in result:
            archive.writestr(f"maps/actors/interaction_{actor_id:02x}.png", png(icon))
            result.append(actor_id)
    return result


def enemy_icons(archive: zipfile.ZipFile, placements: list[dict[str, int]],
                previews: list[dict[str, int]]) -> list[int]:
    """Extract fixed enemy art from the original sprite sheets and OAM data."""
    gfx_source = (GAME / "objectGfxHeaders.s").read_text()
    gfx_names = {int(index, 16): name for index, name in re.findall(
        r"/\* \$([0-9a-f]{2}) \*/ m_ObjectGfxHeader (spr_\w+)", gfx_source)}
    enemy_source = (GAME / "enemyData.s").read_text()
    gfx_by_enemy = {int(index, 16): int(gfx, 16) for index, gfx in re.findall(
        r"/\* 0x([0-9a-f]{2}) \*/ m_EnemyData \$([0-9a-f]{2}) ", enemy_source)}
    pointer_source = (GAME / "enemyAnimations.s").read_text()
    oam_pointers = {}
    pending = []
    for line in pointer_source.splitlines():
        label = re.match(r"^enemy([0-9a-f]{2})OamDataPointers:", line)
        if label:
            pending.append(label.group(1))
            continue
        pointer = re.match(r"\s*\.dw (enemyOamData\w+)", line)
        if pointer:
            for actor_id in pending:
                oam_pointers[actor_id] = pointer.group(1)
        pending.clear()
    oam_source = (GAME / "enemyOamData.s").read_text()
    blocks = dict(re.findall(r"^(enemyOamData\w+):[^\n]*\n(.*?)(?=^enemyOamData\w+:|\Z)",
                             oam_source, re.M | re.S))
    colors = ((0, 0, 0, 0), (45, 44, 42, 255), (132, 126, 90, 255),
              (220, 203, 142, 255))
    result = []
    ids = {entry["id"] for entry in placements if entry["kind"] == 2}
    ids.update(entry["id"] for entry in previews)
    for actor_id in sorted(ids):
        name = gfx_names.get(gfx_by_enemy.get(actor_id, 0))
        pointer = oam_pointers.get(f"{actor_id:02x}")
        if not name or not pointer or pointer not in blocks:
            continue
        path = next((root / (name + ".png") for root in (
            SOURCE / "gfx_compressible/ages", SOURCE / "gfx_compressible/common",
            SOURCE / "gfx/ages", SOURCE / "gfx/common")
            if (root / (name + ".png")).exists()), None)
        if path is None:
            continue
        values = [re.findall(r"\$([0-9a-fA-F]{2})", line)
                  for line in blocks[pointer].splitlines() if ".db" in line]
        if not values or len(values[0]) != 1:
            continue
        count = int(values[0][0], 16)
        parts = [[int(value, 16) for value in row] for row in values[1:count + 1]
                 if len(row) == 4]
        if len(parts) != count or not 1 <= count <= 16:
            continue
        source = Image.open(path).convert("P")
        columns = source.width // 8
        canvas = Image.new("RGBA", (64, 64))
        valid = True
        for y, x, tile, flags in parts:
            strip = (tile & 0xfe) // 2
            sx, sy = (strip % columns) * 8, (strip // columns) * 16
            if sy + 16 > source.height:
                valid = False
                break
            piece = source.crop((sx, sy, sx + 8, sy + 16))
            if flags & 0x20:
                piece = piece.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
            if flags & 0x40:
                piece = piece.transpose(Image.Transpose.FLIP_TOP_BOTTOM)
            rgba = Image.new("RGBA", piece.size)
            rgba.putdata([colors[pixel] for pixel in piece.get_flattened_data()])
            dx = 32 + (x if x < 128 else x - 256)
            dy = 32 + (y if y < 128 else y - 256) - 8
            canvas.alpha_composite(rgba, (dx, dy))
        if not valid or canvas.getbbox() is None:
            continue
        icon = canvas.crop(canvas.getbbox())
        if icon.width > 64 or icon.height > 64:
            continue
        archive.writestr(f"maps/actors/enemy_{actor_id:02x}.png", png(icon))
        result.append(actor_id)
    return result


def link_frames(archive: zipfile.ZipFile) -> tuple[int, list[list[int]]]:
    """Rebuild Link's original animation frames from the source gfx and OAM tables."""
    animation = (GAME / "specialObjectAnimationData.s").read_text()
    gfx_section = animation.split("specialObject00GfxPointers:", 1)[1].split(
        "specialObject00OamDataPointers:", 1)[0]
    pointers = re.findall(r"m_SpecialObjectGfxPointer\s+\$([0-9a-fA-F]+)\s+"
                          r"spr_link\s+\$([0-9a-fA-F]+)\s+\$([0-9a-fA-F]+)", gfx_section)
    oam_section = animation.split("specialObject09OamDataPointers:", 1)[1].split(
        "specialObject02GfxPointers:", 1)[0]
    oam_pointers = re.findall(r"\.dw\s+(oamData\w+)", oam_section)
    oam_source = (GAME / "specialObjectOamData.s").read_text()
    oam_blocks = dict(re.findall(r"^(oamData\w+):\s*\n(.*?)(?=^oamData\w+:|\Z)",
                                 oam_source, re.M | re.S))
    sheet = Image.open(SOURCE / "gfx/common/spr_link.png").convert("P")
    colors = ((0, 0, 0, 0), (0, 0, 0, 255), (111, 152, 97, 255),
              (241, 211, 185, 255))

    def tile(index: int) -> Image.Image:
        frame, part = divmod(index, 4)
        x = (frame % 8) * 16 + (part // 2) * 8
        y = (frame // 8) * 16 + (part % 2) * 8
        return sheet.crop((x, y, x + 8, y + 8))

    anchors = []
    for frame, (layout_text, offset_text, size_text) in enumerate(pointers[:256]):
        layout, offset, size = (int(value, 16) for value in
                                (layout_text, offset_text, size_text))
        if layout >= len(oam_pointers):
            continue
        lines = [list(map(lambda value: int(value, 16),
                          re.findall(r"\$([0-9a-fA-F]{2})", line)))
                 for line in oam_blocks[oam_pointers[layout]].splitlines()
                 if ".db " in line]
        if not lines:
            anchors.append([0, 0, 0])
            continue
        anchors.append(lines[1][:3] if len(lines) > 1 else [0, 0, 0])
        image = Image.new("RGBA", (64, 64))
        pixels = image.load()
        for y_position, x_position, sprite_tile, flags in lines[1:1 + lines[0][0]]:
            x_position = x_position if x_position < 128 else x_position - 256
            y_position = y_position if y_position < 128 else y_position - 256
            for row in range(16):
                source_tile = (sprite_tile & 0xfe) + row // 8
                if source_tile >= size:
                    continue
                source = tile(offset // 16 + source_tile)
                for column in range(8):
                    px = 7 - column if flags & 0x20 else column
                    py = 7 - row % 8 if flags & 0x40 else row % 8
                    color_index = source.getpixel((px, py))
                    x = 24 + x_position + column
                    y = 16 + y_position + row
                    if color_index and 0 <= x < 64 and 0 <= y < 64:
                        pixels[x, y] = colors[color_index]
        archive.writestr(f"maps/link_frame_{frame:03d}.png", png(image))
    return min(256, len(pointers)), anchors


def draw_metatile(pixels, x: int, y: int, metatile: int,
                  mapping: bytes, vram: bytes, palettes: dict,
                  palette_pixels=None) -> None:
    base = metatile * 8
    if base + 8 > len(mapping):
        return
    for sub in range(4):
        tile, attr = mapping[base + sub], mapping[base + sub + 4]
        palette = palettes.get(attr & 7, [(0, 0, 0)] * 4)
        offset = 0x1000 + (tile if tile < 128 else tile - 256) * 16
        data = vram[offset:offset + 16]
        if len(data) != 16:
            continue
        ox, oy = x + (sub & 1) * 8, y + (sub >> 1) * 8
        for row in range(8):
            source_y = 7 - row if attr & 0x40 else row
            low, high = data[source_y * 2:source_y * 2 + 2]
            for column in range(8):
                source_x = column if attr & 0x20 else 7 - column
                index = ((high >> source_x) & 1) * 2 + ((low >> source_x) & 1)
                pixels[ox + column, oy + row] = palette[index]
                if palette_pixels is not None:
                    palette_pixels[ox + column, oy + row] = (attr & 7, index, 0)


def portal_icon(archive: zipfile.ZipFile) -> None:
    source = Image.open(SOURCE / "gfx_compressible/ages/spr_timeportal.png").convert("P")
    colors = ((0, 0, 0, 0), (11, 39, 92, 255),
              (39, 127, 197, 255), (129, 231, 246, 255))
    image = Image.new("RGBA", (16, 16))
    # The game's portal animation uses paired, mirrored 8x16 OAM strips.
    strip = source.crop((40, 0, 48, 16))
    mirror = strip.transpose(Image.Transpose.FLIP_LEFT_RIGHT).transpose(Image.Transpose.FLIP_TOP_BOTTOM)
    for y in range(16):
        for x in range(16):
            image.putpixel((x, y), colors[(strip if x < 8 else mirror).getpixel((x % 8, y)) & 3])
    archive.writestr("maps/portal.png", png(image))


def dungeon_floors(room_records: list[dict], tilesets: dict,
                   mapping_aliases: dict) -> list[dict]:
    layouts = (SOURCE / "data/ages/dungeonLayouts.s").read_text()
    data = (SOURCE / "data/ages/dungeonData.s").read_text()
    result = []
    for match in re.finditer(r"^dungeonData([0-9a-f]{2}):\s*\n\s*m_DungeonData\s+>wGroup([45])RoomFlags,.*?dungeon([0-9a-f]{2})Layout,\s*\$([0-9a-f]{2}),\s*\$([0-9a-f]{2})", data, re.M | re.I):
        dungeon, group, layout, count, base = (int(match.group(n), 16) for n in (1, 2, 3, 4, 5))
        block = re.search(rf"^dungeon{layout:02x}Layout:\s*\n(.*?)(?=^dungeon[0-9a-f]{{2}}Layout:|\Z)", layouts, re.M | re.S | re.I)
        if block is None:
            continue
        numbers = [int(value, 16) for value in re.findall(r"\$([0-9a-f]{2})", block.group(1), re.I)]
        for floor in range(count):
            cells = numbers[floor * 64:(floor + 1) * 64]
            rooms = [{"room": room, "column": index % 8, "row": index // 8}
                     for index, room in enumerate(cells) if room]
            if rooms:
                result.append({"dungeon": dungeon, "group": group, "baseFloor": base,
                               "floor": floor, "rooms": rooms})
    # Dungeon 0e is the engine's shared address grid for unrelated caves and
    # buildings. A map edge joins two rooms only when the source collision data
    # leaves a matching opening on both sides. Keep each connected area apart.
    shared = next((entry for entry in result if entry["group"] == 5 and
                   entry["dungeon"] == 0x0e), None)
    if shared is not None:
        result.remove(shared)
        room_lookup = {(entry["group"], entry["room"]): entry
                       for entry in room_records}
        cells = {(entry["column"], entry["row"]): entry["room"]
                 for entry in shared["rooms"] if (5, entry["room"]) in room_lookup}
        collisions = {}
        for room in cells.values():
            tileset = tilesets[room_lookup[(5, room)]["tileset"]]
            mapping = mapping_aliases.get(tileset[5], tileset[5])
            path = SOURCE / f"tileset_layouts/ages/tilesetCollisions{mapping:02x}.bin"
            collisions[room] = path.read_bytes()

        def open_edge(room: int, column: int, row: int) -> bool:
            layout = bytes.fromhex(room_lookup[(5, room)]["layout"])
            return collisions[room][layout[row * 16 + column]] in (0, 16)

        neighbors = {room: set() for room in cells.values()}
        for (column, row), room in cells.items():
            right = cells.get((column + 1, row))
            if right is not None and any(open_edge(room, 14, y) and
                                         open_edge(right, 0, y)
                                         for y in range(1, 10)):
                neighbors[room].add(right)
                neighbors[right].add(room)
            below = cells.get((column, row + 1))
            if below is not None and any(open_edge(room, x, 10) and
                                         open_edge(below, x, 0)
                                         for x in range(1, 15)):
                neighbors[room].add(below)
                neighbors[below].add(room)
        seen = set()
        for room in cells.values():
            if room in seen:
                continue
            component = {room}
            pending = [room]
            while pending:
                for neighbor in neighbors[pending.pop()] - component:
                    component.add(neighbor)
                    pending.append(neighbor)
            seen.update(component)
            result.append({"dungeon": 0x100 + min(component), "group": 5,
                           "baseFloor": 3, "floor": 0,
                           "rooms": [entry for entry in shared["rooms"]
                                     if entry["room"] in component]})
    return result


def heart_placements() -> list[dict]:
    source = (SOURCE / "objects/ages/mainData.s").read_text()
    markers = list(re.finditer(r"^group([0-5])Map([0-9a-f]{2})ObjectData:", source, re.M))
    result = []
    for index, marker in enumerate(markers):
        end = markers[index + 1].start() if index + 1 < len(markers) else len(source)
        for y, x in re.findall(r"obj_Interaction\s+\$dc\s+\$07\s+\$([0-9a-f]{2})\s+\$([0-9a-f]{2})", source[marker.end():end], re.I):
            result.append({"group": int(marker.group(1)), "room": int(marker.group(2), 16),
                           "x": int(x, 16), "y": int(y, 16)})
    return result


def seed_trees(rooms: list[dict]) -> list[dict]:
    layouts = {(room["group"], room["room"]): bytes.fromhex(room["layout"])
               for room in rooms}
    source = (SOURCE / "objects/ages/mainData.s").read_text()
    markers = list(re.finditer(r"^group([01])Map([0-9a-f]{2})ObjectData:",
                               source, re.M))
    trees = []
    names = ("Ember Seeds", "Scent Seeds", "Pegasus Seeds", "Gale Seeds",
             "Mystery Seeds")
    for index, marker in enumerate(markers):
        group, room = int(marker.group(1)), int(marker.group(2), 16)
        body = source[marker.end():markers[index + 1].start()
                      if index + 1 < len(markers) else len(source)]
        match = re.search(r"obj_SpecificEnemy[AB]\s+\$[0-9a-f]{2}\s+\$5a\s+\$([0-9a-f]{2})", body, re.I)
        layout = layouts.get((group, room))
        if not match or layout is None or 0x6e not in layout:
            continue
        seed_type = int(match.group(1), 16) >> 4
        if seed_type >= len(names):
            continue
        cell = layout.index(0x6e)
        trees.append({"group": group, "room": room,
                      "x": (room & 15) * 160 + (cell % 10) * 16 + 16,
                      "y": (room >> 4) * 128 + (cell // 10) * 16 + 16,
                      "type": seed_type, "name": names[seed_type]})
    return trees


def seed_icons(archive: zipfile.ZipFile) -> None:
    sheet = Image.open(SOURCE / "gfx_compressible/ages/spr_common_items.png").convert("P")
    palette_source = (GAME / "paletteData.s").read_text().split("standardSpritePaletteData:", 1)[1]
    palette_values = [tuple(int(value, 16) for value in triplet)
                      for triplet in re.findall(r"m_RGB16\s+\$([0-9a-f]{2})\s+\$([0-9a-f]{2})\s+\$([0-9a-f]{2})",
                                                palette_source[:1000])]
    palette_numbers = (2, 3, 1, 1, 0)
    for seed_type, palette_number in enumerate(palette_numbers):
        source = sheet.crop((72 + seed_type * 8, 0, 80 + seed_type * 8, 16))
        image = Image.new("RGBA", (8, 16))
        colors = [(0, 0, 0, 0)] + [(*color(palette_values[palette_number * 4 + shade]), 255)
                                       for shade in range(1, 4)]
        image.putdata([colors[value] for value in source.get_flattened_data()])
        archive.writestr(f"maps/seeds/{seed_type}.png", png(image))


def boss_health() -> dict[str, int]:
    text = (GAME / "enemyData.s").read_text()
    extra = text.split("extraEnemyData:", 1)[1]
    health = {int(index, 16): int(value, 16) for value, index in re.findall(
        r"\.db\s+\$[0-9a-f]{2}\s+\$[0-9a-f]{2}\s+\$[0-9a-f]{2}\s+\$([0-9a-f]{2})\s*;\s*0x([0-9a-f]{2})",
        extra, re.I)}
    result = {}
    for boss_id, data_index in re.findall(
            r"/\* 0x([0-9a-f]{2}) \*/\s+m_EnemyData\s+\$[0-9a-f]{2}\s+\$[0-9a-f]{2}\s+\$([0-9a-f]{2})",
            text, re.I):
        enemy = int(boss_id, 16)
        if not (enemy <= 7 or 0x70 <= enemy <= 0x7f):
            continue
        maximum = health.get(int(data_index, 16) & 0x7f, 0)
        if 0 < maximum < 0x7f:
            result[str(enemy)] = maximum
    for sub_id, data_index in enumerate((0x1a, 0x1a, 0x31, 0x32)):
        maximum = health.get(data_index, 0)
        if 0 < maximum < 0x7f:
            result[f"{0x73}:{sub_id}"] = maximum
    return result


def main() -> None:
    if not SOURCE.exists():
        raise SystemExit("Oracle disassembly source is missing from build/oracles-disasm")
    records = sections(GAME / "tilesets.s", r"^\s*; 0x([0-9a-fA-F]{2})\s*$")
    gfx = sections(GAME / "gfxHeaders.s", r"^m_GfxHeaderStart\s+\$([0-9a-fA-F]{2}),")
    unique = sections(GAME / "uniqueGfxHeaders.s", r"^m_UniqueGfxHeaderStart\s+\$([0-9a-fA-F]{2}),")
    palette_sections = sections(GAME / "paletteHeaders.s", r"^m_PaletteHeaderStart\s+\$([0-9a-fA-F]{2}),")
    palette_definitions = palette_data()
    symbols = {}
    for path, pattern in ((GAME / "gfxHeaders.s", "m_GfxHeaderStart"),
                          (GAME / "uniqueGfxHeaders.s", "m_UniqueGfxHeaderStart"),
                          (GAME / "paletteHeaders.s", "m_PaletteHeaderStart")):
        for number, name in re.findall(rf"^{pattern}\s+\$([0-9a-fA-F]{{2}}),\s*(\w+)", path.read_text(), re.M):
            symbols[name] = int(number, 16)
    tilesets = {}
    for index, section in records.items():
        values = tokens(section)
        if len(values) < 8:
            continue
        parsed = [symbols.get(value, int(value[1:], 16) if value.startswith("$") else -1)
                  for value in values[:8]]
        if min(parsed) < 0:
            continue
        tilesets[index] = parsed
    groups = [(SOURCE / f"rooms/ages/group{number}Tilesets.bin").read_bytes()
              for number in range(6)]
    mapping_aliases = {}
    pending_groups = []
    for line in (GAME / "tilesetHeaders.s").read_text().splitlines():
        group_match = re.match(r"^tilesetLayoutGroup([0-9a-fA-F]{2}):", line)
        if group_match:
            pending_groups.append(int(group_match.group(1), 16))
        mapping_match = re.search(r"m_TilesetLayoutHeader\s+\$00\s+tilesetMappings([0-9a-fA-F]{2})", line)
        if mapping_match:
            for alias in pending_groups:
                mapping_aliases[alias] = int(mapping_match.group(1), 16)
            pending_groups.clear()
    mapping_root = SOURCE / "tileset_layouts/ages"
    layout_root = SOURCE / "rooms/ages"
    gfx_cache = {}
    mapping_cache = {}
    palette_cache = {}
    room_records = []
    missing = Counter()
    object_names = {}
    for category, stems in {"interaction": ("interactions",),
                            "enemy": ("enemies",),
                            "item": ("treasure", "items")}.items():
        names = {}
        for folder in ("common", "ages"):
            for stem in stems:
                path = SOURCE / f"constants/{folder}/{stem}.s"
                if not path.exists():
                    continue
                for symbolic, number in re.findall(r"^\.define\s+(\w+)\s+\$([0-9a-fA-F]{2})\b", path.read_text(), re.M):
                    if not symbolic.endswith("_UNUSED") and not symbolic.startswith("INTERAC_STUB"):
                        names[int(number, 16)] = symbolic
                if category == "item":
                    for symbolic, number in re.findall(r"^\s*((?:ITEM|TREASURE)_\w+)\s+db\s*;\s*(?:\$|0x)([0-9a-fA-F]{2})\b", path.read_text(), re.M):
                        names[int(number, 16)] = symbolic
        object_names[category] = names
    treasure_subids = {}
    for value, symbol in re.findall(
            r"m_TreasureSubid\s+\$[0-9a-fA-F]{2},\s*\$([0-9a-fA-F]{2}),"
            r"\s*\$[0-9a-fA-F]{2},\s*\$[0-9a-fA-F]{2},\s*(TREASURE_OBJECT_\w+)",
            (GAME / "treasureObjectData.s").read_text()):
        treasure_subids[symbol] = int(value, 16)
    treasure_ids = {name: int(number, 16) for name, number in re.findall(
        r"^\s*TREASURE_(\w+)\s+db\s*;\s*\$([0-9a-fA-F]{2})",
        (SOURCE / "constants/common/treasure.s").read_text(), re.M)}
    ring_names = {int(number, 16): name for name, number in re.findall(
        r"^\s*(\w+_RING(?:_L[123])?)\s+db\s*;\s*\$([0-9a-fA-F]{2})",
        (SOURCE / "constants/common/rings.s").read_text(), re.M)}
    treasure_names = {}
    for symbol in treasure_subids:
        match = re.match(r"TREASURE_OBJECT_(\w+)_([0-9a-fA-F]{2})$", symbol)
        if match and match.group(1) in treasure_ids:
            treasure_names[f"{treasure_ids[match.group(1)]}:{int(match.group(2), 16)}"] = (
                chest_item_name(symbol, treasure_subids, ring_names))
    chests = []
    chest_group = None
    for line in (GAME / "chestData.s").read_text().splitlines():
        group_match = re.match(r"^chestGroup([0-7])Data:", line)
        if group_match:
            chest_group = int(group_match.group(1))
        chest_match = re.search(r"m_ChestData\s+\$([0-9a-fA-F]{2}),\s*\$([0-9a-fA-F]{2}),\s*(TREASURE_OBJECT_\w+)", line)
        if chest_group is None or not chest_match:
            continue
        position, room = (int(number, 16) for number in chest_match.group(1, 2))
        symbol = chest_match.group(3)
        treasure = symbol.removeprefix("TREASURE_OBJECT_")
        if treasure.startswith("NONE_"):
            continue
        item = re.sub(r"_[0-9a-fA-F]{2}$", "", treasure).replace("_", " ").title()
        chests.append({"group": chest_group, "room": room,
                       "x": (position & 15) * 16 + 8,
                       "y": (position >> 4) * 16 + 8, "item": item,
                       "name": chest_item_name(symbol, treasure_subids, ring_names)})
    exits = []
    worlds = {0: Image.new("RGB", (2560, 2048)),
              1: Image.new("RGB", (2560, 2048))}
    DEST.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(DEST, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=6) as archive:
        rendered_tilesets = set()
        for group, table in enumerate(groups):
            for room, tileset_byte in enumerate(table):
                tileset = tilesets.get(tileset_byte & 0x7f)
                if not tileset:
                    missing["tileset"] += 1
                    continue
                unique_id, gfx_id, palette_id, mapping_id, layout_group = tileset[2:7]
                mapping_id=mapping_aliases.get(mapping_id,mapping_id)
                room_type = "large" if group >= 4 else "small"
                layout_path = layout_root / room_type / f"room{layout_group:02x}{room:02x}.bin"
                mapping_path = mapping_root / f"tilesetMappings{mapping_id:02x}.bin"
                if not layout_path.exists() or not mapping_path.exists():
                    missing["layout"] += 1
                    continue
                layout = layout_path.read_bytes()
                width = 16 if room_type == "large" else 10
                height = 11 if room_type == "large" else 8
                if len(layout) != width * height:
                    missing["room-size"] += 1
                    continue
                if (gfx_id, unique_id) not in gfx_cache:
                    vram = bytearray(0x2000)
                    absent = []
                    for name, address in gfx_entries(gfx.get(gfx_id, "")) + gfx_entries(unique.get(unique_id & 0x7f, "")):
                        if not 0x8000 <= address < 0xa000:
                            continue
                        data = gfx_data(name)
                        if data is None:
                            absent.append(name)
                            continue
                        # The low address bit selects VRAM bank 1 in gfx headers.
                        offset = (address & 0xfffe) - 0x8000
                        vram[offset:min(0x2000, offset + len(data))] = data[:0x2000 - offset]
                    gfx_cache[(gfx_id, unique_id)] = (bytes(vram), absent)
                vram, absent = gfx_cache[(gfx_id, unique_id)]
                if absent:
                    missing["gfx"] += 1
                    continue
                if mapping_id not in mapping_cache:
                    mapping_cache[mapping_id] = mapping_path.read_bytes()
                mapping = mapping_cache[mapping_id]
                if palette_id not in palette_cache:
                    palette_cache[palette_id] = parse_palettes(palette_sections.get(0x0f, ""), palette_definitions)
                    palette_cache[palette_id].update(parse_palettes(palette_sections.get(palette_id, ""), palette_definitions))
                palettes = palette_cache[palette_id]
                tileset_id = tileset_byte & 0x7f
                if tileset_id not in rendered_tilesets:
                    sheet = Image.new("RGB", (256, 256))
                    sheet_pixels = sheet.load()
                    for metatile in range(256):
                        draw_metatile(sheet_pixels, (metatile & 15) * 16,
                                      (metatile >> 4) * 16, metatile,
                                      mapping, vram, palettes)
                    archive.writestr(f"maps/tilesets/{tileset_id:02x}.png", png(sheet))
                    rendered_tilesets.add(tileset_id)
                image = Image.new("RGB", (width * 16, height * 16))
                pixels = image.load()
                palette_image = Image.new("RGB", image.size) if group == 0 and room == 0x38 else None
                palette_pixels = palette_image.load() if palette_image is not None else None
                for my in range(height):
                    for mx in range(width):
                        draw_metatile(pixels, mx * 16, my * 16,
                                      layout[my * width + mx], mapping, vram, palettes,
                                      palette_pixels)
                name = f"maps/rooms/{group:01x}{room:02x}.png"
                archive.writestr(name, png(image))
                if palette_image is not None:
                    archive.writestr("maps/room_palette_indices/038.png", png(palette_image))
                if group in worlds:
                    worlds[group].paste(image, ((room & 15) * 160, (room >> 4) * 128))
                room_records.append({"group": group, "room": room, "image": name,
                                     "tileset": tileset_byte & 0x7f,
                                     "width": width * 16, "height": height * 16,
                                     "layout": layout.hex()})
        for group, image in worlds.items():
            archive.writestr(f"maps/world_{group}.png", png(image))
        room_lookup = {(entry["group"], entry["room"]): entry for entry in room_records}
        for chest in chests:
            room_entry = room_lookup.get((chest["group"], chest["room"]))
            if room_entry is None:
                continue
            width = 16 if chest["group"] >= 4 else 10
            layout = bytes.fromhex(room_entry["layout"])
            position = (chest["y"] // 16) * width + chest["x"] // 16
            chest["hidden"] = layout[position] != 0xf1
            chest["tileset"] = room_entry["tileset"]
        archive.writestr("maps/sword_tiles.png",
                         (SOURCE / "gfx/common/spr_swords.png").read_bytes())
        seed_icons(archive)
        portal_icon(archive)
        icon_names = item_icons(archive)
        placements = [entry for entry in placed_actors()
                      if (entry["group"], entry["room"]) in room_lookup]
        previews = [entry for entry in enemy_previews()
                    if (entry["group"], entry["room"]) in room_lookup]
        actor_icon_ids = actor_icons(archive, placements)
        enemy_icon_ids = enemy_icons(archive, placements, previews)
        link_frame_count, link_anchors = link_frames(archive)
        link_sheet = Image.open(SOURCE / "gfx/common/spr_link.png").convert("P")
        for direction, row, columns, mirror in (
            ("up", 0, (0, 1), False), ("down", 1, (0, 1), False),
            ("left", 0, (2, 3), False), ("right", 0, (2, 3), True)):
            for frame, column in enumerate(columns):
                source = link_sheet.crop((column * 16, row * 16, column * 16 + 16, row * 16 + 16))
                sprite = Image.new("RGBA", (16, 16))
                sw, target = source.load(), sprite.load()
                colors = ((0, 0, 0, 0), (0, 0, 0, 255),
                          (111, 152, 97, 255), (241, 211, 185, 255))
                for y in range(16):
                    for x in range(16):
                        target[x, y] = colors[sw[15 - x if mirror else x, y]]
                archive.writestr(f"maps/link_{direction}_{frame}.png", png(sprite))
        archive.writestr("maps/catalog.json", json.dumps({"game": "zelda_oracle_of_ages",
            "source": "Oracle of Ages original room graphics and layouts", "rooms": room_records,
            "objectNames": object_names, "treasureNames": treasure_names,
            "chests": chests, "exits": exits,
            "seedTrees": seed_trees(room_records), "bossHealth": boss_health(),
            "dungeonFloors": dungeon_floors(room_records, tilesets, mapping_aliases),
            "heartPlacements": heart_placements(),
            "itemIcons": icon_names,
            "placedActors": placements, "enemyPreviews": previews,
            "actorIcons": actor_icon_ids,
            "enemyIcons": enemy_icon_ids,
            "linkFrames": link_frame_count, "linkOamAnchors": link_anchors},
            separators=(",", ":")))
    print(f"Packaged {len(room_records)} original rooms in {DEST}")
    print("Unrendered:", dict(missing))


if __name__ == "__main__":
    main()
