"""Extract FF2 original indexed field sprite frames for native live palettes."""
import argparse
import hashlib
import importlib.util
import json
import struct
from pathlib import Path

spec = importlib.util.spec_from_file_location("sprites", Path(__file__).with_name("Extract-DawnOfSoulsSprites.py"))
sprites = importlib.util.module_from_spec(spec)
spec.loader.exec_module(sprites)
GRAPHICS = 0x243208
SHAPES = 0x243398
SPRITE_COUNT = 100


def world_graphics(data, codec, variant):
    """Reconstruct native OBJ uploads selected by physical story flags +0x4C4."""
    graphics = bytearray(0x1800)
    resources = [(0x5C20EC, 0), (0x5C232C, 0x380)]
    if not variant & 1:
        resources.append((0x5C387C, 0xB80))
    if variant & 2:
        resources.append((0x5C3B4C, 0x300))
    for resource, destination in resources:
        decoded = codec.decode(resource)
        if struct.unpack_from("<I", decoded)[0] != 1:
            raise ValueError("Unexpected world object graphics type")
        graphics[destination:destination + len(decoded) - 8] = decoded[8:]
    return bytes(graphics)


def extract_world_objects(data, output, catalog, colors):
    spec = importlib.util.spec_from_file_location("ff2", Path(__file__).parent / "tests/dawnofsouls/Probe-DawnOfSoulsFF2.py")
    ff2 = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(ff2)
    codec = ff2.NativeCodec(data)
    variants = [world_graphics(data, codec, value) for value in range(4)]
    bases = {}
    for slot in range(10):
        record = 0x25A2FC + slot * 12
        bases[data[record]] = struct.unpack_from("<H", data, record + 8)[0]
    if set(bases) != set(range(10)):
        raise ValueError("Unexpected native world object kinds")
    for kind, base in sorted(bases.items()):
        sprite_id = 100 + kind
        shape = sprites.maps.pointer(data, 0x25A2D4 + kind * 4)
        directory = output / str(sprite_id)
        directory.mkdir(exist_ok=True)
        frames = {}
        for index, frame in enumerate(sprites.frame_offsets(data, shape)):
            address = f"{frame + 0x08000000:08x}"
            files = {}
            saved = {}
            for variant, graphics in enumerate(variants):
                # Native OAM tile base is added to every piece in the shape.
                image, x, y = sprites.render_frame(data, bytes(8) + graphics[base * 32:], colors, frame)
                pixels = image.tobytes()
                filename = saved.get(pixels)
                if filename is None:
                    filename = f"{sprite_id}/{address}-v{variant}.png"
                    image.save(output / filename)
                    saved[pixels] = filename
                files[str(variant)] = filename
            frames[address] = {"file": files["0"], "variantFiles": files,
                               "offsetX": x, "offsetY": y, "width": image.width,
                               "height": image.height, "index": index, "indexed": True}
        catalog["sprites"][str(sprite_id)] = {"worldObject": True, "objectKind": kind,
                                               "nativeTileBase": base, "frames": frames}


def extract(data: bytes, output: Path) -> dict:
    output.mkdir(parents=True, exist_ok=True)
    catalog = {"romSha256": hashlib.sha256(data).hexdigest(), "gamePart": 2,
               "paletteMode": "live-obj", "sprites": {}}
    colors = [(index, 0, 0, 255) for index in range(256)]
    for sprite_id in range(SPRITE_COUNT):
        sources = [(sprites.maps.pointer(data, SHAPES + sprite_id * 4),
                    sprites.maps.pointer(data, GRAPHICS + sprite_id * 4))]
        # Native getters E6148/E619C select this authored override for late slots.
        special_id = struct.unpack_from("<H", data, 0x25A2A8)[0]
        if sprite_id == special_id:
            sources.append((sprites.maps.pointer(data, 0x25A2A8 + 8),
                            sprites.maps.pointer(data, 0x25A2A8 + 4)))
        frames = {}
        if len(sprites.graphics_at(data, sources[0][1])) == 8:
            catalog["sprites"][str(sprite_id)] = {"frames": {}, "externalGraphics": True,
                "reason": "Native graphics resource has zero tiles; no authored NPC definition references this ID."}
            continue
        (output / str(sprite_id)).mkdir(exist_ok=True)
        for shape, graphic in sources:
            graphics = sprites.graphics_at(data, graphic)
            for index, frame in enumerate(sprites.frame_offsets(data, shape)):
                if any(piece["paletteBank"] != 0 for piece in sprites.frame_pieces(data, frame)):
                    raise ValueError("FF2 frame has an unsupported relative palette bank")
                image, x, y = sprites.render_frame(data, graphics, colors, frame)
                address = f"{frame + 0x08000000:08x}"
                filename = f"{sprite_id}/{address}.png"
                image.save(output / filename)
                frames[address] = {"file": filename, "offsetX": x, "offsetY": y,
                                   "width": image.width, "height": image.height,
                                   "index": index, "indexed": True}
        catalog["sprites"][str(sprite_id)] = {"frames": frames}
    extract_world_objects(data, output, catalog, colors)
    references = set()
    definitions = 0
    unique_lists = set()
    for map_id in range(393):
        index = struct.unpack_from("<H", data, 0x24A2A8 + map_id * 84 + 0x4E)[0]
        pointer, count, zero = struct.unpack_from("<IHH", data, 0x243528 + index * 8)
        offset = pointer - 0x08000000
        if (offset, count) in unique_lists:
            continue
        unique_lists.add((offset, count))
        for entry in range(count):
            sprite_id = data[offset + entry * 20]
            definitions += 1
            if sprite_id != 255:
                references.add(sprite_id)
    if any(not catalog["sprites"][str(sprite_id)]["frames"] for sprite_id in references):
        raise ValueError("An authored map NPC has no original sprite frames")
    catalog["coverage"] = {"mapDescriptors": 393, "uniqueNpcLists": len(unique_lists),
        "authoredNpcDefinitions": definitions, "referencedSpriteIds": sorted(references),
        "worldObjectKinds": 10, "worldObjectProfiles": 4,
        "externalGraphicsIds": [int(key) for key, value in catalog["sprites"].items() if value.get("externalGraphics")]}
    (output / "catalog.json").write_text(json.dumps(catalog, indent=2) + "\n")
    return catalog


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("rom", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    result = extract(args.rom.read_bytes(), args.output)
    print(f"Extracted {len(result['sprites'])} FF2 sprites and {sum(len(s['frames']) for s in result['sprites'].values())} indexed frames")


if __name__ == "__main__":
    main()
