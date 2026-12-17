"""Extract the original FF1 field sprite frames from a Dawn of Souls ROM."""
from __future__ import annotations

import argparse
import hashlib
import importlib.util
import json
import struct
from pathlib import Path

from PIL import Image

_spec = importlib.util.spec_from_file_location("dawn_maps", Path(__file__).with_name("Extract-DawnOfSoulsMaps.py"))
maps = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(maps)

SPRITE_RECORDS = 0x21D2F4
SPRITE_COUNT = 200
SHAPES = 0x21CCE4
GRAPHICS = 0x21CEC4
PALETTES = 0x21D0AC
SHAPE_COUNT = 120
GRAPHICS_COUNT = 122
PALETTE_COUNT = 146
SIZES = (
    ((8, 8), (16, 16), (32, 32), (64, 64)),
    ((16, 8), (32, 8), (32, 16), (64, 32)),
    ((8, 16), (8, 32), (16, 32), (32, 64)),
)


def graphics_at(data: bytes, offset: int) -> bytes:
    if data[offset] == 0x10:
        result = maps.decompress(data, offset)
    else:
        if struct.unpack_from("<I", data, offset)[0] != 1:
            raise ValueError(f"Unknown graphics resource at {offset:06X}")
        tile_count, depth = struct.unpack_from("<HH", data, offset + 4)
        result = data[offset:offset + 8 + tile_count * (64 if depth else 32)]
    if len(result) < 8 or struct.unpack_from("<I", result)[0] != 1:
        raise ValueError("Invalid field graphics header")
    tile_count, depth = struct.unpack_from("<HH", result, 4)
    if depth != 0 or len(result) != 8 + tile_count * 32:
        raise ValueError("Unsupported field graphics depth or size")
    return result


def graphics_resource(data: bytes, index: int) -> bytes:
    if not 0 <= index < GRAPHICS_COUNT:
        raise ValueError(f"Invalid field graphics ID {index}")
    return graphics_at(data, maps.pointer(data, GRAPHICS + index * 4))


def sprite_resource(data: bytes, sprite_id: int) -> tuple[int, bytes, list]:
    if not 0 <= sprite_id < SPRITE_COUNT:
        raise ValueError(f"Invalid field sprite ID {sprite_id}")
    shape, graphics, palette = struct.unpack_from("<III", data, SPRITE_RECORDS + sprite_id * 12)
    if not 0 <= shape < SHAPE_COUNT or not 0 <= palette < PALETTE_COUNT:
        raise ValueError(f"Invalid field sprite resources for {sprite_id}")
    shape_offset = maps.pointer(data, SHAPES + shape * 4)
    if struct.unpack_from("<I", data, shape_offset)[0] != 4:
        raise ValueError(f"Unsupported shape resource at {shape_offset:06X}")
    colors = maps.palette_colors(data, maps.pointer(data, PALETTES + palette * 4))
    return shape_offset, graphics_resource(data, graphics), colors


def frame_offsets(data: bytes, shape: int) -> list[int]:
    count = struct.unpack_from("<H", data, shape + 4)[0]
    table = shape + struct.unpack_from("<H", data, shape + 8)[0] * 2
    if not 1 <= count <= 256 or table + count * 2 > len(data):
        raise ValueError("Invalid sprite frame table")
    return [shape + struct.unpack_from("<H", data, table + frame * 2)[0] * 2
            for frame in range(count)]


def frame_pieces(data: bytes, offset: int) -> list[dict]:
    count = struct.unpack_from("<H", data, offset)[0]
    if not 0 <= count <= 128 or offset + 2 + count * 6 > len(data):
        raise ValueError(f"Invalid OAM piece count at {offset:06X}")
    result = []
    for index in range(count):
        a, b, c = struct.unpack_from("<HHH", data, offset + 2 + index * 6)
        if a & 0x0300 or a >> 14 >= len(SIZES) or a & 0x2000:
            raise ValueError(f"Unsupported OAM format at {offset:06X}")
        width, height = SIZES[a >> 14][b >> 14]
        x, y = b & 511, a & 255
        result.append({"x": x - 512 if x >= 256 else x,
                       "y": y - 256 if y >= 128 else y,
                       "width": width, "height": height,
                       "flipX": bool(b & 0x1000), "flipY": bool(b & 0x2000),
                       "tile": c & 1023, "paletteBank": c >> 12})
    return result


def render_frame(data: bytes, graphics: bytes, colors: list, frame: int) -> tuple[Image.Image, int, int]:
    pieces = frame_pieces(data, frame)
    if not pieces:
        return Image.new("RGBA", (1, 1)), 0, 0
    left = min(p["x"] for p in pieces)
    top = min(p["y"] for p in pieces)
    right = max(p["x"] + p["width"] for p in pieces)
    bottom = max(p["y"] + p["height"] for p in pieces)
    image = Image.new("RGBA", (right - left, bottom - top))
    for piece in reversed(pieces):
        width, height = piece["width"], piece["height"]
        layer = Image.new("RGBA", (width, height))
        pixels = layer.load()
        for y in range(height):
            for x in range(width):
                sx = width - 1 - x if piece["flipX"] else x
                sy = height - 1 - y if piece["flipY"] else y
                tile = piece["tile"] + (sy // 8) * (width // 8) + sx // 8
                offset = 8 + tile * 32 + (sy % 8) * 4 + (sx % 8) // 2
                if offset >= len(graphics):
                    raise ValueError(f"Sprite tile {tile} exceeds graphics at frame {frame:06X}")
                value = (graphics[offset] >> (4 * (sx & 1))) & 15
                if value:
                    palette_index = piece["paletteBank"] * 16 + value
                    if palette_index >= len(colors):
                        raise ValueError(f"Sprite palette exceeds resource at frame {frame:06X}")
                    pixels[x, y] = colors[palette_index]
        image.alpha_composite(layer, (piece["x"] - left, piece["y"] - top))
    return image, left, top


def extract(data: bytes, output: Path) -> dict:
    if data[0xA0:0xA8] != b"FF1&2DAW":
        raise ValueError("This is not a Dawn of Souls ROM")
    catalog = {"romSha256": hashlib.sha256(data).hexdigest(), "sprites": {}}
    output.mkdir(parents=True, exist_ok=True)
    for sprite_id in range(SPRITE_COUNT):
        shape, graphics, colors = sprite_resource(data, sprite_id)
        frames = {}
        directory = output / str(sprite_id)
        directory.mkdir(exist_ok=True)
        for index, frame in enumerate(frame_offsets(data, shape)):
            image, x, y = render_frame(data, graphics, colors, frame)
            address = f"{frame + 0x08000000:08x}"
            filename = f"{sprite_id}/{address}.png"
            image.save(output / filename)
            frames[address] = {"file": filename, "offsetX": x, "offsetY": y,
                               "width": image.width, "height": image.height,
                               "index": index}
        catalog["sprites"][str(sprite_id)] = {"shapeAddress": f"{shape + 0x08000000:08x}",
                                              "frames": frames}
    shape, graphics_offset, palette_offset = 0x5B9EB4, 0x5B9F08, 0x5BA110
    graphics = graphics_at(data, graphics_offset)
    colors = maps.palette_colors(data, palette_offset)
    frames = {}
    (output / "objects/chest").mkdir(parents=True, exist_ok=True)
    for index, frame in enumerate(frame_offsets(data, shape)):
        image, x, y = render_frame(data, graphics, colors, frame)
        address = f"{frame + 0x08000000:08x}"
        filename = f"objects/chest/{address}.png"
        image.save(output / filename)
        frames[address] = {"file": filename, "offsetX": x, "offsetY": y,
                           "width": image.width, "height": image.height, "index": index}
    catalog["objects"] = {"chest": {"shapeAddress": "085b9eb4", "frames": frames}}
    (output / "catalog.json").write_text(json.dumps(catalog, indent=2) + "\n")
    return catalog


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("rom", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    result = extract(args.rom.read_bytes(), args.output)
    count = sum(len(sprite["frames"]) for sprite in result["sprites"].values())
    print(f"Extracted {len(result['sprites'])} FF1 field sprites and {count} frame variants")


if __name__ == "__main__":
    main()
