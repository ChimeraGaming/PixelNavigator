"""Render overhead Dragon Quarter maps from the original room meshes and textures."""

import argparse
import io
import json
import math
import pathlib
import struct
import zipfile
from importlib.machinery import SourceFileLoader

import numpy as np
from PIL import Image, ImageDraw


HERE = pathlib.Path(__file__).parent
scene = SourceFileLoader("dragon_quarter_rendering", str(HERE / "Extract-DragonQuarter-Rendering.py")).load_module()


def triangles_for_room(groups, bounds):
    result = []
    for material, points, coordinates, shades in groups:
        points = np.asarray(points, dtype=np.float32)
        coordinates = np.asarray(coordinates, dtype=np.float32)
        shades = np.asarray([list(shade) for shade in shades], dtype=np.uint8)
        group_triangles = []
        group_area = 0.0
        for index in range(2, len(points)):
            if shades[index, 3] & 1:
                continue
            world = points[index - 2:index + 1]
            if not np.isfinite(world).all() or np.any(np.all(world == 0, axis=1)):
                continue
            if not np.any(shades[index - 2:index + 1, :3]):
                continue
            center_x, _, center_z = world.mean(axis=0)
            if not (bounds[0] - 15 <= center_x <= bounds[2] + 15
                    and bounds[1] - 15 <= center_z <= bounds[3] + 15):
                continue
            projected = world[:, (0, 2)]
            edge1, edge2 = projected[1] - projected[0], projected[2] - projected[0]
            area = abs(edge1[0] * edge2[1] - edge1[1] * edge2[0]) / 2
            if area < .02:
                continue
            group_area += area
            group_triangles.append((world, coordinates[index - 2:index + 1],
                                    shades[index - 2:index + 1, :3], material))
        if group_area < 20000 or np.mean(shades[:, :3]) < 75:
            result.extend(group_triangles)
    return result


def height_cap(triangles):
    planes = {}
    for world, _, _, _ in triangles:
        if np.ptp(world[:, 1]) > 2:
            continue
        edge1, edge2 = world[1, (0, 2)] - world[0, (0, 2)], world[2, (0, 2)] - world[0, (0, 2)]
        area = abs(edge1[0] * edge2[1] - edge1[1] * edge2[0]) / 2
        if area < 1:
            continue
        level = round(float(world[:, 1].mean()) / 2) * 2
        planes[level] = planes.get(level, 0) + area
    if not planes:
        return 45
    threshold = max(planes.values()) * .22
    floor = min((level for level, area in planes.items() if area >= threshold), key=abs)
    return 45 if -20 <= floor <= 30 else floor + 12


def render_topdown(triangles, textures, bounds, cap, geometry):
    min_x, min_z, max_x, max_z = bounds
    scale = min(8.0, 1900.0 / max(max_x - min_x, max_z - min_z))
    width = max(64, int(math.ceil((max_x - min_x) * scale)) + 32)
    height = max(64, int(math.ceil((max_z - min_z) * scale)) + 32)
    frame = np.empty((height, width, 3), dtype=np.uint8)
    frame[:] = (2, 7, 17)
    zbuffer = np.full((height, width), -np.inf, dtype=np.float32)
    pixels_drawn = 0
    for world, uv, shades, material in triangles:
        if max(world[:, 1]) > cap:
            continue
        points = (world[:, (0, 2)] - (min_x, min_z)) * scale + 16
        x0, y0 = np.maximum(np.floor(points.min(axis=0)).astype(int), 0)
        x1, y1 = np.minimum(np.ceil(points.max(axis=0)).astype(int) + 1, [width, height])
        if x1 <= x0 or y1 <= y0:
            continue
        xx, yy = np.meshgrid(np.arange(x0, x1) + .5, np.arange(y0, y1) + .5)
        denominator = ((points[1, 1] - points[2, 1]) * (points[0, 0] - points[2, 0])
                       + (points[2, 0] - points[1, 0]) * (points[0, 1] - points[2, 1]))
        if abs(denominator) < .01:
            continue
        a = ((points[1, 1] - points[2, 1]) * (xx - points[2, 0])
             + (points[2, 0] - points[1, 0]) * (yy - points[2, 1])) / denominator
        b = ((points[2, 1] - points[0, 1]) * (xx - points[2, 0])
             + (points[0, 0] - points[2, 0]) * (yy - points[2, 1])) / denominator
        c = 1 - a - b
        rows, columns = np.nonzero((a >= 0) & (b >= 0) & (c >= 0))
        if not len(rows):
            continue
        wa, wb, wc = a[rows, columns], b[rows, columns], c[rows, columns]
        depth = wa * world[0, 1] + wb * world[1, 1] + wc * world[2, 1]
        visible = depth >= zbuffer[y0 + rows, x0 + columns]
        if not visible.any():
            continue
        rows, columns = rows[visible], columns[visible]
        wa, wb, wc = wa[visible], wb[visible], wc[visible]
        zbuffer[y0 + rows, x0 + columns] = depth[visible]
        if material < len(textures):
            texture = textures[material]
            u = (wa * uv[0, 0] + wb * uv[1, 0] + wc * uv[2, 0]) % 1
            v = (wa * uv[0, 1] + wb * uv[1, 1] + wc * uv[2, 1]) % 1
            tx = np.minimum((u * texture.shape[1]).astype(int), texture.shape[1] - 1)
            ty = np.minimum((v * texture.shape[0]).astype(int), texture.shape[0] - 1)
            colors = texture[ty, tx].astype(np.float32)
        else:
            colors = np.full((len(rows), 3), 180, dtype=np.float32)
        lighting = (wa[:, None] * shades[0] + wb[:, None] * shades[1]
                    + wc[:, None] * shades[2]) / 128
        tone = np.clip(colors * lighting * 1.7 / 255, 0, 1)
        frame[y0 + rows, x0 + columns] = np.clip(255 * np.power(tone, .9), 0, 255).astype(np.uint8)
        pixels_drawn += len(rows)
    image = Image.fromarray(frame, "RGB")
    overlay = Image.new("RGBA", image.size)
    brush = ImageDraw.Draw(overlay)
    points = geometry["points"]
    for first, second, _ in geometry["edges"]:
        a, b = points[first], points[second]
        brush.line((16 + (a[0] - min_x) * scale, 16 + (a[1] - min_z) * scale,
                    16 + (b[0] - min_x) * scale, 16 + (b[1] - min_z) * scale),
                   fill=(90, 180, 222, 140), width=2)
    image = Image.alpha_composite(image.convert("RGBA"), overlay).convert("RGB")
    output = io.BytesIO()
    image.save(output, format="PNG", optimize=True)
    return output.getvalue(), {"minX": min_x, "minY": min_z, "scale": scale,
                               "coverage": float(np.mean(zbuffer > -np.inf)), "pixels": pixels_drawn,
                               "heightCap": cap}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("disc", type=pathlib.Path)
    parser.add_argument("collision", type=pathlib.Path)
    parser.add_argument("output", type=pathlib.Path)
    parser.add_argument("--areas", nargs="*")
    parser.add_argument("--cap", type=float)
    args = parser.parse_args()
    with zipfile.ZipFile(args.collision) as base:
        records = json.loads(base.read("maps/catalog.json"))
        geometry_by_key = {record["key"]: json.loads(base.read(f"maps/geometry/{record['key']}.json"))
                           for record in records}
        records_by_area = {}
        for record in records:
            area = pathlib.PurePosixPath(record["source"]).stem
            records_by_area.setdefault(area, []).append(record)
    catalog = {}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with args.disc.open("rb") as disc, zipfile.ZipFile(args.output, "w", zipfile.ZIP_DEFLATED) as package:
        descriptor = scene.disc_reader.read_extent(disc, 16, 2048)
        root = descriptor[156:190]
        root_lba = struct.unpack_from("<I", root, 2)[0]
        root_size = struct.unpack_from("<I", root, 10)[0]
        for path, lba, size, directory in scene.disc_reader.entries(disc, root_lba, root_size):
            if directory or not path.startswith("IMAGE/AREA/") or not path.endswith(".EMI"):
                continue
            area = pathlib.PurePosixPath(path).stem
            if area not in records_by_area or (args.areas and area not in args.areas):
                continue
            try:
                parts = scene.map_reader.sections(scene.disc_reader.read_extent(disc, lba, size))
                mesh = next(data for kind, address, _, data in parts
                            if (kind & 0xFFFF0000) == 0x00030000 and address == 0x01178000)
                texture_data = next(data for kind, address, _, data in parts
                                    if (kind & 0xFF000000) == 0x18000000 and address == 0xFFFFFFFF)
                groups = scene.read_groups(scene.decode_lz(mesh), apply_transforms=True)
                textures = scene.read_textures(texture_data)
                for record in records_by_area[area]:
                    key, bounds = record["key"], record["bounds"]
                    triangles = triangles_for_room(groups, bounds)
                    cap = args.cap if args.cap is not None else height_cap(triangles)
                    detected_roof = scene.roof_cap(groups, bounds)
                    if detected_roof is not None:
                        cap = min(cap, detected_roof)
                    if area == "T008":
                        cap = min(cap, 40)
                    image, metadata = render_topdown(triangles, textures, bounds, cap,
                                                     geometry_by_key[key])
                    metadata["usable"] = metadata["coverage"] >= .20
                    catalog[key] = metadata
                    if metadata["usable"]:
                        package.writestr(f"maps/topdown/{key}.png", image)
                    print(f"{key}: {len(triangles)} triangles, cap {cap}, {metadata['coverage']:.1%} covered", flush=True)
            except (ValueError, StopIteration, IndexError, struct.error) as error:
                print(f"Skipping {area}: {error}", flush=True)
        for record in records:
            catalog.setdefault(record["key"], {"usable": False})
        package.writestr("maps/topdown/catalog.json", json.dumps(catalog, separators=(",", ":")) + "\n")
    print(f"Rendered {sum(item['usable'] for item in catalog.values())} overhead maps to {args.output}")


if __name__ == "__main__":
    main()
