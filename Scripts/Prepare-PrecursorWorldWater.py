"""Add shoreline water underlays without changing the baked terrain tiles."""

import argparse
from io import BytesIO
import json
import math
from pathlib import Path
import struct
from zipfile import ZIP_STORED, ZipFile

from PIL import Image, ImageChops, ImageDraw, ImageFilter, ImageFont


AREAS = {
    "village2": ("Rock Village", 76, 24, 10),
    "misty": ("Misty Island", 48, 8, 1.5),
}
UNITS_PER_PIXEL = 2


def read_native_ocean(mesh):
    data = mesh.read_bytes()
    magic, *_, texture_count, part_count = struct.unpack_from("<4s6fII", data)
    if magic != b"PNJ3":
        raise ValueError(f"Invalid native liquid mesh {mesh}")
    position = struct.calcsize("<4s6fII")
    for _ in range(texture_count):
        size, = struct.unpack_from("<I", data, position)
        position += 4 + size
    for _ in range(part_count):
        count, indices, texture, _, _, _, _, *factor = struct.unpack_from("<IIiIII5f", data, position)
        position += struct.calcsize("<IIiIII5f")
        if count == 4 and indices == 6 and texture < 0:
            y = [struct.unpack_from("<f", data, position + vertex * 36 + 4)[0] for vertex in range(4)]
            if y == [0] * 4:
                return tuple(round(channel * 255) for channel in factor[:3])
        position += count * 36 + indices * 4
    raise ValueError(f"No native far ocean plane found in {mesh}")


def place(canvas, image, source_bounds, target_bounds, method=Image.Resampling.BILINEAR):
    left, top, right, bottom = source_bounds
    x0, z0, x1, z1 = target_bounds
    sx, sz = canvas.width / (x1 - x0), canvas.height / (z1 - z0)
    x, y, w, h = (round((left - x0) * sx), round((top - z0) * sz),
                  round((right - left) * sx), round((bottom - top) * sz))
    if w > 0 and h > 0 and x < canvas.width and y < canvas.height and x + w > 0 and y + h > 0:
        image = image.resize((w, h), method)
        if canvas.mode == "RGBA":
            canvas.alpha_composite(image, (x, y))
        else:
            canvas.paste(image, (x, y))


def clip_polygon(polygon, normal_x, normal_z, plane):
    if not polygon:
        return []
    result = []
    first_x, first_z = polygon[-1]
    first_dist = plane - normal_x * first_x - normal_z * first_z
    for x, z in polygon:
        dist = plane - normal_x * x - normal_z * z
        if (dist >= 0) != (first_dist >= 0):
            fraction = first_dist / (first_dist - dist)
            result.append((first_x + (x - first_x) * fraction, first_z + (z - first_z) * fraction))
        if dist >= 0:
            result.append((x, z))
        first_x, first_z, first_dist = x, z, dist
    return result


def volume_polygons(planes, bounds):
    if len(planes) % 6:
        raise ValueError("Water volume requires six planes per box")
    left, top, right, bottom = bounds
    for start in range(0, len(planes), 6):
        polygon = [(left, top), (right, top), (right, bottom), (left, bottom)]
        for nx, _, nz, distance in planes[start:start + 6]:
            # The ocean underlay is rendered at native Y=0. GOAL uses 4096 units per meter.
            polygon = clip_polygon(polygon, nx, nz, distance / 4096)
        if len(polygon) >= 3:
            yield polygon


def native_water_mask(actors, size, bounds):
    mask = Image.new("L", size)
    left, top, _, _ = bounds
    volumes = 0
    for actor in actors:
        lump = actor["lump"]
        if actor["etype"] != "water-vol" or lump.get("water-height", [None])[0] != 0:
            continue
        layer = Image.new("L", size)
        draw = ImageDraw.Draw(layer)
        for key, alpha in (("vol", 255), ("cutoutvol", 0)):
            for polygon in volume_polygons(lump.get(key, []), bounds):
                draw.polygon([((x - left) / UNITS_PER_PIXEL, (z - top) / UNITS_PER_PIXEL)
                              for x, z in polygon], fill=alpha)
                if alpha:
                    volumes += 1
        mask = ImageChops.lighter(mask, layer)
    if not volumes or mask.getbbox() is None:
        raise ValueError("No authored surface water volumes overlap the scene")
    return mask, volumes


def shoreline(scene_image, scene_bounds, close_distance, soft_distance, volume_blur, color, actors):
    left, top, right, bottom = scene_bounds
    padding = close_distance + soft_distance * 4
    bounds = (math.floor((left - padding) / UNITS_PER_PIXEL) * UNITS_PER_PIXEL,
              math.floor((top - padding) / UNITS_PER_PIXEL) * UNITS_PER_PIXEL,
              math.ceil((right + padding) / UNITS_PER_PIXEL) * UNITS_PER_PIXEL,
              math.ceil((bottom + padding) / UNITS_PER_PIXEL) * UNITS_PER_PIXEL)
    size = (round((bounds[2] - bounds[0]) / UNITS_PER_PIXEL),
            round((bounds[3] - bounds[1]) / UNITS_PER_PIXEL))
    mask = Image.new("L", size)
    place(mask, scene_image.getchannel("A"), scene_bounds, bounds)
    mask = mask.point(lambda alpha: 255 if alpha >= 128 else 0)
    close_size = 2 * round(close_distance / UNITS_PER_PIXEL) + 1
    # The local scene cut drops ocean behind gaps between docks, shoals and cliffs.
    # Close those shoreline gaps in X/Z, then fill the enclosed water catchment.
    mask = mask.filter(ImageFilter.MaxFilter(close_size)).filter(ImageFilter.MinFilter(close_size))
    ImageDraw.floodfill(mask, (0, 0), 127)
    mask = mask.point(lambda value: 0 if value == 127 else 255)
    soft_size = 2 * round(soft_distance / UNITS_PER_PIXEL) + 1
    mask = mask.filter(ImageFilter.MaxFilter(soft_size)).filter(ImageFilter.GaussianBlur(soft_size / 4))
    authored_water, volume_count = native_water_mask(actors, size, bounds)
    # Water volumes stop where the game no longer simulates swimming. A broader
    # fade makes Rock Village's open shoreline read as water beyond that cutoff.
    authored_water = authored_water.filter(ImageFilter.GaussianBlur(volume_blur))
    mask = ImageChops.multiply(mask, authored_water)
    mask = mask.point(lambda value: value if value >= 4 else 0)
    box = mask.getbbox()
    if box is None:
        raise ValueError("Native shoreline is empty")
    output = Image.new("RGBA", size, (*color, 255))
    output.putalpha(mask)
    a, b, c, d = box
    return (output.crop(box), [bounds[0] + a * UNITS_PER_PIXEL, bounds[1] + b * UNITS_PER_PIXEL,
                               bounds[0] + c * UNITS_PER_PIXEL, bounds[1] + d * UNITS_PER_PIXEL], volume_count)


def make_preview(name, bounds, water, archive, manifest, output):
    left, top, right, bottom = bounds
    framing = (left - 20, top - 20, right + 20, bottom + 20)
    size = (round(framing[2] - framing[0]), round(framing[3] - framing[1]))
    original = Image.new("RGBA", size, (2, 7, 17, 255))
    updated = original.copy()
    place(updated, water, bounds, framing)
    for tile in manifest["tiles"]:
        x, z, r, b = tile["boundsXZ"]
        if x >= framing[2] or z >= framing[3] or r <= framing[0] or b <= framing[1]:
            continue
        with Image.open(BytesIO(archive.read(tile["image"]))) as image:
            terrain = image.convert("RGBA")
        place(original, terrain, tile["boundsXZ"], framing)
        place(updated, terrain, tile["boundsXZ"], framing)
    preview = Image.new("RGB", (size[0] * 2 + 14, size[1] + 34), (2, 7, 17))
    preview.paste(original.convert("RGB"), (0, 34))
    preview.paste(updated.convert("RGB"), (size[0] + 14, 34))
    font = ImageFont.truetype("C:/Windows/Fonts/segoeui.ttf", 18)
    draw = ImageDraw.Draw(preview)
    draw.text((10, 4), f"{name} before", fill="white", font=font)
    draw.text((size[0] + 24, 4), f"{name} with shoreline water", fill="white", font=font)
    preview.save(output)


def build(args):
    with ZipFile(args.tracking) as tracking, ZipFile(args.surface) as source:
        scenes = {scene["id"]: scene for scene in json.loads(tracking.read("maps/atlas.json"))["scenes"]}
        manifest = json.loads(source.read("index.json"))
        water_tiles = []
        for area, (label, close, soft, volume_blur) in AREAS.items():
            scene = scenes[area]
            color = read_native_ocean(args.liquids / f"{area}.pnj3")
            actors = json.loads((args.entities / f"{area}-actors.json").read_text())
            with Image.open(BytesIO(tracking.read("maps/" + scene["image"]))) as source_map:
                image, bounds, volumes = shoreline(source_map.convert("RGBA"), scene["boundsXZ"],
                                                   close, soft, volume_blur, color, actors)
            if args.preview:
                args.preview.mkdir(parents=True, exist_ok=True)
                make_preview(label, bounds, image, source, manifest, args.preview / f"water-{area}-comparison.png")
            tile = {"id": "water-" + area, "image": "water-" + area + ".webp", "boundsXZ": bounds}
            with BytesIO() as data:
                image.save(data, format="WEBP", lossless=True, method=6)
                water_tiles.append((tile, data.getvalue()))
            print(tile, image.size, color, f"{volumes} native water volume polygons")

        manifest["water"] = [tile for tile, _ in water_tiles]
        args.output.parent.mkdir(parents=True, exist_ok=True)
        with ZipFile(args.output, "w", ZIP_STORED) as output:
            for item in source.infolist():
                if item.filename != "index.json":
                    output.writestr(item, source.read(item))
            for tile, data in water_tiles:
                output.writestr(tile["image"], data)
            output.writestr("index.json", json.dumps(manifest, separators=(",", ":")))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("tracking", type=Path)
    parser.add_argument("surface", type=Path)
    parser.add_argument("liquids", type=Path)
    parser.add_argument("entities", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--preview", type=Path)
    build(parser.parse_args())
