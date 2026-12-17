"""Extract original Dragon Warrior III USA native map and graphics data."""
import argparse
import hashlib
import json
import struct
from pathlib import Path

ROM_SHA256 = "34f11935cb3c23102462aab9d96c09e25b81b35eef91f5e5456b2c3665734f0e"
GAME = "dragon_warrior_iii"
ROOT = Path(__file__).resolve().parents[1]


def word(data, at):
    return struct.unpack_from("<H", data, at)[0]


def address(bank, pointer):
    if not 0 <= bank < 256 or not 0x4000 <= pointer < 0x8000:
        raise ValueError("Invalid native cartridge pointer")
    return bank * 0x4000 + pointer - 0x4000


def decompress(rom, bank, pointer, destination):
    """Native ROM0:2B8A, including complete tokens and the 16-bit endpoint."""
    at = address(bank, pointer)
    size = word(rom, at)
    end = (destination + size) & 65535
    pos = at + 2
    output = bytearray()
    while True:
        flags = rom[pos]
        pos += 1
        for bit in range(8):
            if flags >> bit & 1:
                output.append(rom[pos])
                pos += 1
            else:
                token = word(rom, pos)
                pos += 2
                distance, count = token >> 4, (token & 15) + 3
                if distance == 0:
                    raise ValueError("Native stream depends on prior destination bytes")
                source = len(output) - distance
                for index in range(count):
                    output.append(output[source + index] if source + index >= 0 else 0)
            if ((destination + len(output)) & 65535) >= end:
                return bytes(output)
            if len(output) >= 65536 or pos >= (bank + 1) * 0x4000:
                raise ValueError("Unbounded native graphics stream")


def item_name(rom, ident):
    """Original English item pointer table 60:5191; omit category glyphs."""
    alphabet = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"
    contractions = {0x3E: "'s", 0x3F: "'m", 0x40: "'r", 0x41: "'t",
                    0x42: "'v", 0x43: "'l", 0x44: "'d", 0x47: "&", 0xDB: " ",
                    0x97: "?", 0x98: "!", 0x9C: "-", 0x9D: "/", 0xA7: "'",
                    0xA8: ",", 0xA9: ".", 0xAA: ";", 0xAB: "+"}
    pointer = word(rom, address(0x60, 0x5191) + ident * 2)
    pos = address(0x60, pointer)
    result = []
    for value in rom[pos:pos + 64]:
        if value == 0xF0:
            return "".join(result).strip()
        if value < len(alphabet):
            result.append(alphabet[value])
        elif value in contractions:
            result.append(contractions[value])
        elif not 0x4B <= value <= 0x62:
            raise ValueError("Unresolved native item text glyph")
    raise ValueError("Unterminated native item text")


def reward(rom, kind, ident):
    table, count, size = ((0x4413, 256, 6) if kind == 0x0C else
                          (0x4C07, 122, 6) if kind == 0x0D else
                          (0x5183, 103, 2) if kind == 0x25 else (0x4FD7, 107, 2))
    if not 0 <= ident < count:
        return None
    pointer = word(rom, address(15, table) + ident * 2)
    raw = rom[address(15, pointer):address(15, pointer) + size]
    item, aux = raw[-2:]
    result = {"reward": [item, aux], "nativeRecord": list(raw)}
    if item == 0xFE:
        amount = word(rom, address(15, 0x533A) + aux * 2)
        result.update(gold=amount, label=f"{amount:,} gold")
    elif item in (0xFC, 0xFD):
        result.update(trap=True, label="Monster trap")
    elif item == 0 or item == 0xFF:
        result["label"] = "Empty"
    else:
        result.update(itemId=item, label=item_name(rom, item))
    return result


def extract(rom, stage):
    stage.mkdir(parents=True, exist_ok=True)
    files = {}

    def emit(path, data):
        target = stage / path
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(data)
        files[path] = {"bytes": len(data), "sha256": hashlib.sha256(data).hexdigest()}
        return path

    def compact(folder, data):
        digest = hashlib.sha256(data).hexdigest()
        return emit(folder + "/" + digest[:24] + ".bin", data)

    pointers = [word(rom, address(3, 0x4B0E) + index * 2) for index in range(128)]
    boundaries = sorted(set(pointers) | {0x5022})
    catalog = {"schema": 1, "game": GAME,
               "sourceRom": {"sha256": ROM_SHA256, "md5": hashlib.md5(rom).hexdigest(),
                             "sha1": hashlib.sha1(rom).hexdigest(), "bytes": len(rom),
                             "header": list(rom[0x134:0x150]), "cartridgeHeader": list(rom[0x100:0x150])},
               "routes": [], "maps": [], "nativeWorldPrograms": {}}
    maps = {}
    streams = {}

    def stream(bank, pointer, destination):
        key = bank, pointer, destination
        if key not in streams:
            streams[key] = decompress(rom, *key)
        return streams[key]

    for group, table in enumerate(pointers):
        end = boundaries[boundaries.index(table) + 1]
        if (end - table) % 3:
            raise ValueError("Native map table is not aligned")
        routing = []
        for variant in range((end - table) // 3):
            at = address(3, table + variant * 3)
            pointer, bank = word(rom, at), rom[at + 2]
            key = f"map-{bank:02x}-{pointer:04x}"
            routing.append(key)
            if key in maps:
                maps[key]["aliases"].append([group, variant])
                continue
            raw = rom[address(bank, pointer):address(bank, pointer) + 28]
            width, height = raw[0] * 16, raw[1] * 16
            if width <= 0 or height <= 0 or width > 256 or height > 256:
                raise ValueError("Invalid native field dimensions")
            row = {"key": key, "headerBank": bank, "headerPointer": pointer,
                   "header": list(raw), "widthTiles": width, "heightTiles": height,
                   "width": width * 16, "height": height * 16, "aliases": [[group, variant]],
                   "name": f"Area {group:02X} - {variant + 1}", "world": group == 127,
                   "viewFields": list(raw[2:6])}
            palette_ptr, meta_ptr = word(raw, 6), word(raw, 8)
            table_ptrs = [word(raw, 10 + layer * 2) for layer in range(4)]
            graphics_bank, graphics_ptrs = raw[18], [word(raw, 19), word(raw, 21)]
            after = [value for value in table_ptrs + [palette_ptr] if value > meta_ptr]
            if graphics_bank == bank:
                after += [value for value in graphics_ptrs if value > meta_ptr]
            end_meta = min(after)
            if (end_meta - meta_ptr) % 8:
                raise ValueError("Unaligned original metatile dictionary")
            meta_data = rom[address(bank, meta_ptr):address(bank, end_meta)]
            graphics = [stream(graphics_bank, value, 0x8800) for value in graphics_ptrs]
            if len(graphics[0]) != 4096:
                raise ValueError("Native background bank0 is incomplete")
            palette = rom[address(bank, palette_ptr):address(bank, palette_ptr) + 128]
            if len(palette) != 128:
                raise ValueError("Native palette is incomplete")
            for ident in range(len(meta_data) // 8):
                values = meta_data[ident * 8:ident * 8 + 8]
                for quadrant in range(4):
                    vbank, tile = (values[quadrant + 4] >> 3) & 1, values[quadrant] ^ 128
                    if (tile + 1) * 16 > len(graphics[vbank]):
                        raise ValueError("A native metatile references unavailable graphics")
            source = (b"D3BG" + struct.pack("<IIIII", 1, len(meta_data) // 8,
                                          len(graphics[0]), len(graphics[1]), len(palette))
                      + meta_data + graphics[0] + graphics[1] + palette)
            row["source"] = compact("maps/sources", source)
            row["pickups"] = []
            row["unresolvedObjects"] = []
            if group != 127:
                layers = [stream(bank, value, 0xD000) for value in table_ptrs]
                row["layouts"] = [compact("maps/layouts", layer) for layer in layers]
                row["writtenCells"] = [len(layer) for layer in layers]
                for index, (kind, ident) in enumerate(zip(layers[2], layers[3])):
                    if index >= width * height:
                        break
                    if kind in (0x0C, 0x0D, 0x21, 0x22, 0x23, 0x24, 0x25):
                        obj = {"type": kind, "id": ident,
                               "tileX": index % width, "tileY": index // width}
                        native_reward = reward(rom, kind, ident)
                        if native_reward is None:
                            row["unresolvedObjects"].append(obj)
                        else:
                            obj.update(native_reward)
                            row["pickups"].append(obj)
            else:
                row["name"] = "World of Light" if variant == 0 else "World of Darkness"
                first_bank, last_bank = (0xC0, 0xC8) if variant == 0 else (0xC9, 0xCF)
                row["knownRegion"] = [0, 0 if variant == 0 else 32, 256,
                                      256 if variant == 0 else 192]
                row["cells"] = compact("worlds/cells", rom[first_bank * 0x4000:last_bank * 0x4000])
                row["variant"] = variant
                row["firstColumnWord"] = 0x1400
            maps[key] = row
            catalog["maps"].append(row)
        catalog["routes"].append(routing)

    if len(maps) != 347:
        raise ValueError("Unexpected native map-header count")
    graphics = rom[0x108000:0x128000]
    attributes = rom[address(0x40, 0x4100):address(0x40, 0x4200)]
    catalog["actorTables"] = {"graphics": emit("native/actor-graphics.bin", graphics),
                              "attributes": emit("native/actor-attributes.bin", attributes)}
    town = rom[address(3, 0x74B5):address(3, 0x74E7)]
    stages = b"".join(rom[address(3, word(rom, address(3, 0x7517) + n * 2)):
                            address(3, word(rom, address(3, 0x7517) + n * 2)) + 32]
                      for n in range(7))
    bridge = rom[0x1B49:0x1B5D]
    catalog["nativeWorldPrograms"] = {"town": compact("worlds/programs", town),
                                       "volcano": compact("worlds/programs", stages),
                                       "bridge": compact("worlds/programs", bridge)}
    # Original bank 1F animation descriptors are data, not executable programs.
    animation_tables = [word(rom, address(0x1F, 0x771E) + i * 2) for i in range(128)]
    boundaries = sorted(set(animation_tables) | {0x781E, 0x782C, 0x783C, 0x796F})
    entries = set()
    def animation_table(pointer):
        end = next(value for value in boundaries if value > pointer)
        result = [word(rom, address(0x1F, value)) for value in range(pointer, end - 1, 2)]
        entries.update(result)
        return result
    animations = {"groups": [animation_table(pointer) for pointer in animation_tables],
                  "worlds": [[word(rom, address(0x1F, base + i * 2)) for i in range(8)]
                             for base in (0x781E, 0x782C)], "programs": {}}
    entries.update(pointer for table in animations["worlds"] for pointer in table)
    for pointer in sorted(entries):
        pos = address(0x1F, pointer)
        count = rom[pos]
        if count == 0xFF:
            continue
        count_blocks = rom[pos + 5]
        destination = rom[pos + 1] * 256 + rom[pos + 2]
        source_bank, vram_bank = rom[pos + 3], rom[pos + 4]
        if count not in (4, 8) or vram_bank not in (0, 1) or not 0x8800 <= destination < 0x9800:
            raise ValueError("Unrecognized native background animation descriptor")
        frames = []
        frame_pointers = []
        for index in range(count):
            frame_pointer = rom[pos + 6 + index * 2] * 256 + rom[pos + 7 + index * 2]
            frame_pointers.append(frame_pointer)
            start = address(source_bank, frame_pointer)
            frames.append(compact("maps/animation", rom[start:start + count_blocks * 16]))
        animations["programs"][str(pointer)] = {"destination": destination, "bank": vram_bank,
                                               "frameCount": count, "frames": frames,
                                               "sourceBank": source_bank, "sourcePointers": frame_pointers}
    catalog["backgroundAnimations"] = animations
    catalog["nativeScenes"] = {"waterfall": {
        "tilemap": emit("native/scenes/waterfall-tilemap.bin", stream(0x0D, 0x751A, 0x9800)[:1024]),
        "attributes": emit("native/scenes/waterfall-attributes.bin", stream(0x0D, 0x77D4, 0x9800)[:1024]),
        "objects": emit("native/scenes/waterfall-objects.bin", rom[address(0x0D, 0x4A70):address(0x0D, 0x4F30)]),
        "backgroundX": 48
    }}
    emit("maps/catalog.json", json.dumps(catalog, separators=(",", ":")).encode())
    return catalog, files


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("rom", type=Path)
    parser.add_argument("--stage", type=Path, required=True)
    args = parser.parse_args()
    rom = args.rom.read_bytes()
    if len(rom) != 0x400000 or hashlib.sha256(rom).hexdigest() != ROM_SHA256:
        raise ValueError("Unsupported Dragon Warrior III cartridge revision")
    stage = args.stage.resolve()
    if not stage.is_relative_to((ROOT / "build/dragon-warrior-iii").resolve()):
        raise ValueError("Staging must remain inside the private DWIII build directory")
    catalog, files = extract(rom, stage)
    if hashlib.sha256(args.rom.read_bytes()).hexdigest() != ROM_SHA256:
        raise ValueError("Source cartridge changed")
    print("Extracted", len(catalog["maps"]), "original native map headers,",
          sum(len(route) for route in catalog["routes"]), "routes,", len(files), "asset data files.")


if __name__ == "__main__":
    main()
