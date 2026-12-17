"""Render Dragon Quarter's original room meshes and vertex colors from the USA disc."""

import argparse
import io
import json
import math
import pathlib
import struct
import zipfile
from functools import lru_cache
from importlib.machinery import SourceFileLoader

import numpy as np
from PIL import Image, ImageDraw


HERE = pathlib.Path(__file__).parent
disc_reader = SourceFileLoader("dragon_quarter_disc", str(HERE / "Inspect-DragonQuarter-Disc.py")).load_module()
map_reader = SourceFileLoader("dragon_quarter_maps", str(HERE / "Extract-DragonQuarter-Maps.py")).load_module()


def decode_lz(data):
    ring = bytearray(512)
    position = 0
    output = bytearray()
    at = 0
    while at < len(data):
        flags = data[at]
        at += 1
        for bit in range(7, -1, -1):
            if at >= len(data):
                return bytes(output)
            if flags & (1 << bit):
                if at + 1 >= len(data):
                    return bytes(output)
                offset, count = data[at:at + 2]
                at += 2
                for index in range(count):
                    value = ring[(position + offset + index) & 511]
                    ring[(position + 256 + index) & 511] = value
                    output.append(value)
                position = (position + count) & 511
            else:
                value = data[at]
                at += 1
                ring[(position + 256) & 511] = value
                output.append(value)
                position = (position + 1) & 511
            if len(output) > 32 * 1024 * 1024:
                raise ValueError("Expanded room data is unexpectedly large")
    return bytes(output)


def project(point):
    x, height, z = point
    return (2.4 * (x + z), 1.35 * (x - z) - 2.0 * height)


def read_groups(data, apply_transforms=False):
    if len(data) < 32 or struct.unpack_from("<I", data)[0] != 5:
        raise ValueError("Unknown room mesh header")
    scene = struct.unpack_from("<I", data, 4)[0]
    header, trailer = struct.unpack_from("<II", data, scene + 8)
    at = scene + header
    end = scene + trailer
    if not 0x20 <= at < end <= len(data) + 0x20:
        raise ValueError("Invalid room mesh extents")
    groups = []
    starts = []
    while at < end:
        if at + 0x30 > len(data):
            raise ValueError("Truncated room mesh group")
        starts.append(at - (scene + header))
        material = struct.unpack_from("<I", data, at + 4)[0]
        count = struct.unpack_from("<I", data, at + 0x20)[0]
        start = at + 0x30
        uv = start + count * 12
        colors = uv + count * 8
        next_at = colors + count * 4
        if not 3 <= count <= 10000 or next_at > len(data):
            raise ValueError("Invalid room mesh vertex count")
        points = [struct.unpack_from("<3f", data, start + i * 12) for i in range(count)]
        coordinates = [struct.unpack_from("<2f", data, uv + i * 8) for i in range(count)]
        shades = [data[colors + i * 4:colors + i * 4 + 4] for i in range(count)]
        groups.append((material, points, coordinates, shades))
        at = next_at
    if at != end or not groups:
        raise ValueError("Room mesh groups did not fill their section")
    if apply_transforms:
        by_offset = {offset: group for offset, group in zip(starts, groups)}
        placed = []
        first_record = scene + 0x20
        for record in range(first_record, scene + header - 0x7f, 0x80):
            offset = struct.unpack_from("<I", data, record + 0x38)[0]
            group = by_offset.get(offset)
            if group is None:
                continue
            transform = np.frombuffer(data, dtype="<f4", count=16, offset=record + 0x40).reshape(4, 4)
            if not np.isfinite(transform).all():
                continue
            material, points, coordinates, shades = group
            source = np.asarray(points, dtype=np.float32)
            world = source @ transform[:3, :3] + transform[3, :3]
            world[np.all(source == 0, axis=1)] = 0
            placed.append((material, world.tolist(), coordinates, shades))
        if not placed:
            raise ValueError("Room placement table did not match its geometry")
        return placed
    return groups


def roof_cap(groups, bounds):
    if bounds is None:
        return None
    levels = {}
    for _, points, _, shades in groups:
        points = np.asarray(points, dtype=np.float32)
        for index in range(2, len(points)):
            if shades[index][3] & 1:
                continue
            world = points[index - 2:index + 1]
            if not np.isfinite(world).all() or np.ptp(world[:, 1]) > 1.5:
                continue
            center_x, _, center_z = world.mean(axis=0)
            if not (bounds[0] - 15 <= center_x <= bounds[2] + 15
                    and bounds[1] - 15 <= center_z <= bounds[3] + 15):
                continue
            projected = world[:, (0, 2)]
            first, second = projected[1] - projected[0], projected[2] - projected[0]
            area = abs(first[0] * second[1] - first[1] * second[0]) / 2
            if area < 1:
                continue
            level = round(float(world[:, 1].mean()) / 2) * 2
            levels[level] = levels.get(level, 0) + area
    lower = [(level, area) for level, area in levels.items() if level <= 20]
    if not lower:
        return None
    floor, floor_area = max(lower, key=lambda item: item[1])
    room_area = (bounds[2] - bounds[0]) * (bounds[3] - bounds[1])
    candidates = [level for level, area in levels.items()
                  if level >= max(30, floor + 25)
                  and area >= max(15000, room_area * .25)
                  and area >= floor_area * .6]
    return min(candidates) - 3 if candidates else None


def render(groups, bounds=None, roof_cap=None):
    points = [point for _, group, _, _ in groups for point in group
              if point != (0.0, 0.0, 0.0) and all(math.isfinite(value) for value in point)]
    if not points:
        raise ValueError("Room mesh has no finite vertices")
    triangles = []
    for _, group, _, shades in groups:
        group_triangles = []
        group_area = 0.0
        for index in range(2, len(group)):
            if shades[index][3] & 1:
                continue
            triangle = group[index - 2:index + 1]
            if any(point == (0.0, 0.0, 0.0) or not all(math.isfinite(value) for value in point)
                   for point in triangle):
                continue
            if roof_cap is not None and max(point[1] for point in triangle) - min(point[1] for point in triangle) <= 1.5 \
                    and sum(point[1] for point in triangle) / 3 >= roof_cap:
                continue
            if all(not any(shade[:3]) for shade in shades[index - 2:index + 1]):
                continue
            if bounds is not None:
                center_x = sum(point[0] for point in triangle) / 3
                center_z = sum(point[2] for point in triangle) / 3
                if not (bounds[0] - 35 <= center_x <= bounds[2] + 35
                        and bounds[1] - 35 <= center_z <= bounds[3] + 35):
                    continue
            a, b, c = [project(point) for point in triangle]
            signed_area = (b[0] - a[0]) * (c[1] - a[1]) - (c[0] - a[0]) * (b[1] - a[1])
            if abs(signed_area) < 0.01:
                continue
            group_area += abs(signed_area) * 0.5
            depth = sum((point[0] - point[2]) * 0.5 + point[1] * 0.3 for point in triangle) / 3
            color = tuple(max(19, min(255, round(sum(shade[channel] for shade in shades[index - 2:index + 1]) * 2 / 3)))
                          for channel in range(3))
            group_triangles.append((depth, (a, b, c), color))
        average_shade = sum(sum(shade[:3]) for shade in shades) / (3 * len(shades))
        if group_area < 100000 or average_shade < 75:
            triangles.extend(group_triangles)
    if len(triangles) < 100:
        raise ValueError("Room has too little visible original mesh to render")
    projected = [point for _, triangle, _ in triangles for point in triangle]
    min_x = min(x for x, _ in projected)
    max_x = max(x for x, _ in projected)
    min_y = min(y for _, y in projected)
    max_y = max(y for _, y in projected)
    if max_x - min_x < 1 or max_y - min_y < 1:
        raise ValueError("Room mesh bounds are empty")
    scale = min(2048 / (max_x - min_x), 2048 / (max_y - min_y))
    width = math.ceil((max_x - min_x) * scale) + 32
    height = math.ceil((max_y - min_y) * scale) + 32
    image = Image.new("RGB", (width, height), (2, 7, 17))
    brush = ImageDraw.Draw(image)
    luminances = sorted(max(color) for _, _, color in triangles[::32])
    exposure = min(3.5, max(1.0, 150.0 / max(1, luminances[int(len(luminances) * 0.9)])))
    for _, triangle, color in sorted(triangles, key=lambda record: record[0]):
        brush.polygon([(16 + (x - min_x) * scale, 16 + (y - min_y) * scale) for x, y in triangle],
                      fill=tuple(min(255, round(channel * exposure)) for channel in color))
    output = io.BytesIO()
    image.save(output, format="PNG", optimize=True)
    metadata = {"width": width, "height": height, "minX": min_x, "minY": min_y,
                "scale": scale, "vertices": len(points), "triangles": len(triangles),
                "worldBounds": [min(point[0] for point in points), min(point[2] for point in points),
                                max(point[0] for point in points), max(point[2] for point in points)]}
    return output.getvalue(), metadata


BLOCK4 = [
    0, 2, 8, 10, 1, 3, 9, 11, 4, 6, 12, 14, 5, 7, 13, 15,
    16, 18, 24, 26, 17, 19, 25, 27, 20, 22, 28, 30, 21, 23, 29, 31,
]
BLOCK8 = [
    0, 1, 4, 5, 16, 17, 20, 21, 2, 3, 6, 7, 18, 19, 22, 23,
    8, 9, 12, 13, 24, 25, 28, 29, 10, 11, 14, 15, 26, 27, 30, 31,
]
BASE_WORDS = [0, 1, 4, 5, 8, 9, 12, 13]
NEXT_WORDS = [2, 3, 6, 7, 10, 11, 14, 15]
SWAPPED_BASE = BASE_WORDS[4:] + BASE_WORDS[:4]
SWAPPED_NEXT = NEXT_WORDS[4:] + NEXT_WORDS[:4]
WORDS4 = [[BASE_WORDS * 4, NEXT_WORDS * 4, SWAPPED_BASE * 4, SWAPPED_NEXT * 4],
          [SWAPPED_BASE * 4, SWAPPED_NEXT * 4, BASE_WORDS * 4, NEXT_WORDS * 4]]
WORDS8 = [[BASE_WORDS * 2, NEXT_WORDS * 2, SWAPPED_BASE * 2, SWAPPED_NEXT * 2],
          [SWAPPED_BASE * 2, SWAPPED_NEXT * 2, BASE_WORDS * 2, NEXT_WORDS * 2]]


@lru_cache(maxsize=64)
def direct_offsets(width, height, bits):
    offsets = np.empty(width * height, dtype=np.int32)
    upper = np.zeros(width * height, dtype=np.bool_)
    page_width, page_height = (128, 128) if bits == 4 else (128, 64)
    block_width = 32 if bits == 4 else 16
    blocks_across = 4 if bits == 4 else 8
    blocks = BLOCK4 if bits == 4 else BLOCK8
    words = WORDS4 if bits == 4 else WORDS8
    pages_across = max(1, (width + page_width - 1) // page_width)
    for y in range(height):
        for x in range(width):
            page = (y // page_height) * pages_across + x // page_width
            local_x, local_y = x % page_width, y % page_height
            block = blocks[(local_y // 16) * blocks_across + local_x // block_width]
            column = local_y % 16 // 4
            word = words[column & 1][local_y & 3][local_x % block_width]
            slot = (local_y & 3) // 2 + (x // 8 % (4 if bits == 4 else 2)) * 2
            offset = page * 8192 + block * 256 + column * 64 + word * 4
            position = y * width + x
            if bits == 4:
                offsets[position] = offset + (slot >> 1)
                upper[position] = bool(slot & 1)
            else:
                offsets[position] = offset + slot
    return offsets, upper


def direct_texels(data, width, height, bits):
    offsets, upper = direct_offsets(width, height, bits)
    values = np.frombuffer(data, dtype=np.uint8)[offsets]
    if bits == 4:
        values = np.where(upper, values >> 4, values & 15).astype(np.uint8)
    return values.tobytes()


def uploaded_texels(data, width, height, bits):
    if bits == 4:
        expanded = bytearray(width * height)
        for index, value in enumerate(data[:width * height // 2]):
            expanded[index * 2] = value & 15
            expanded[index * 2 + 1] = value >> 4
        data = expanded
    pixels = bytearray(width * height)
    for y in range(height):
        for x in range(width):
            block = (y & ~15) * width + (x & ~15) * 2
            swap = ((y + 2) >> 2 & 1) * 4
            row = (((y & ~3) >> 1) + (y & 1)) & 7
            column = row * width * 2 + ((x + swap) & 7) * 4
            offset = (y >> 1 & 1) + ((x >> 2) & 2)
            pixels[y * width + x] = data[block + column + offset]
    return pixels


def read_textures(data):
    if len(data) < 32:
        raise ValueError("Room texture section is too short")
    count = struct.unpack_from("<I", data)[0] >> 8
    if count < 2 or count > 512 or count & 1 or 16 + count * 16 > len(data):
        raise ValueError("Invalid room texture table")
    entries = [struct.unpack_from("<IHHI", data, 16 + index * 16) for index in range(count)]
    textures = []
    for index in range(0, count, 2):
        kind, width, height, start = entries[index]
        palette_start = entries[index + 1][3]
        bits = {0x1401: 4, 0x1301: 8}.get(kind)
        if bits is None or width < 16 or height < 16 or start >= palette_start:
            raise ValueError("Unsupported room texture")
        if palette_start + 512 > len(data):
            raise ValueError("Truncated room texture palette")
        raw = data[start:palette_start]
        try:
            indices = direct_texels(raw, width, height, bits)
        except IndexError:
            indices = uploaded_texels(raw, width, height, bits)
        indices = np.frombuffer(indices, dtype=np.uint8)
        if bits == 8:
            indices = (indices & 0xe7) | ((indices & 8) << 1) | ((indices & 16) >> 1)
        palette = struct.unpack_from("<256H", data, palette_start)
        colors = np.asarray([((word & 31) * 255 // 31, ((word >> 5) & 31) * 255 // 31,
                              ((word >> 10) & 31) * 255 // 31) for word in palette], dtype=np.uint8)
        textures.append(colors[indices].reshape((height, width, 3)))
    return textures


def render_textured(groups, textures, bounds=None, roof_cap=None,
                    plane_y_scale=1.35, height_scale=2.0, omit_triangle=None,
                    material_debug=False, stable_group_filter=False):
    triangles = []
    vertices = sum(len(group) for _, group, _, _ in groups)
    for material, group, coordinates, shades in groups:
        group = np.asarray(group, dtype=np.float32)
        coordinates = np.asarray(coordinates, dtype=np.float32)
        shades = np.asarray([list(shade) for shade in shades], dtype=np.uint8)
        group_triangles = []
        group_area = 0.0
        original_group_area = 0.0
        for index in range(2, len(group)):
            if shades[index, 3] & 1:
                continue
            world = group[index - 2:index + 1]
            if not np.isfinite(world).all() or np.any(np.all(world == 0, axis=1)):
                continue
            if roof_cap is not None and np.ptp(world[:, 1]) <= 8 and world[:, 1].mean() >= roof_cap:
                continue
            if not np.any(shades[index - 2:index + 1, :3]):
                continue
            center_x, _, center_z = world.mean(axis=0)
            if bounds is not None and not (bounds[0] - 35 <= center_x <= bounds[2] + 35
                                           and bounds[1] - 35 <= center_z <= bounds[3] + 35):
                continue
            projected = np.stack((2.4 * (world[:, 0] + world[:, 2]),
                                  plane_y_scale * (world[:, 0] - world[:, 2])
                                  - height_scale * world[:, 1]), axis=1)
            edge1, edge2 = projected[1] - projected[0], projected[2] - projected[0]
            signed_area = edge1[0] * edge2[1] - edge1[1] * edge2[0]
            if abs(signed_area) < .01:
                continue
            original_group_area += abs(signed_area) / 2
            if omit_triangle is not None and omit_triangle(world, material, index):
                continue
            group_area += abs(signed_area) / 2
            group_triangles.append((projected, coordinates[index - 2:index + 1],
                                    shades[index - 2:index + 1, :3], material, world))
        filter_area = original_group_area if stable_group_filter else group_area
        if filter_area < 100000 or np.mean(shades[:, :3]) < 75:
            triangles.extend(group_triangles)
    if len(triangles) < 100:
        raise ValueError("Room has too little visible original mesh to render")
    projected = np.concatenate([triangle[0] for triangle in triangles])
    minimum, maximum = projected.min(axis=0), projected.max(axis=0)
    span = maximum - minimum
    if np.any(span < 1):
        raise ValueError("Room mesh bounds are empty")
    scale = min(2048 / span[0], 2048 / span[1])
    width, height = (np.ceil(span * scale).astype(int) + 32).tolist()
    frame = np.empty((height, width, 3), dtype=np.uint8)
    frame[:] = (2, 7, 17)
    zbuffer = np.full((height, width), -np.inf, dtype=np.float32)
    for points, uv, shades, material, world in triangles:
        screen = (points - minimum) * scale + 16
        x0, y0 = np.maximum(np.floor(screen.min(axis=0)).astype(int), 0)
        x1, y1 = np.minimum(np.ceil(screen.max(axis=0)).astype(int) + 1, [width, height])
        if x1 <= x0 or y1 <= y0:
            continue
        xx, yy = np.meshgrid(np.arange(x0, x1) + .5, np.arange(y0, y1) + .5)
        denominator = ((screen[1, 1] - screen[2, 1]) * (screen[0, 0] - screen[2, 0])
                       + (screen[2, 0] - screen[1, 0]) * (screen[0, 1] - screen[2, 1]))
        if abs(denominator) < .01:
            continue
        a = ((screen[1, 1] - screen[2, 1]) * (xx - screen[2, 0])
             + (screen[2, 0] - screen[1, 0]) * (yy - screen[2, 1])) / denominator
        b = ((screen[2, 1] - screen[0, 1]) * (xx - screen[2, 0])
             + (screen[0, 0] - screen[2, 0]) * (yy - screen[2, 1])) / denominator
        c = 1 - a - b
        rows, columns = np.nonzero((a >= 0) & (b >= 0) & (c >= 0))
        if not len(rows):
            continue
        wa, wb, wc = a[rows, columns], b[rows, columns], c[rows, columns]
        vertex_depth = world[:, 0] - world[:, 2] + plane_y_scale * world[:, 1]
        depth = wa * vertex_depth[0] + wb * vertex_depth[1] + wc * vertex_depth[2]
        visible = depth >= zbuffer[y0 + rows, x0 + columns]
        if not visible.any():
            continue
        rows, columns = rows[visible], columns[visible]
        wa, wb, wc = wa[visible], wb[visible], wc[visible]
        zbuffer[y0 + rows, x0 + columns] = depth[visible]
        if material_debug:
            frame[y0 + rows, x0 + columns] = (material, 0, 0)
            continue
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
    output = io.BytesIO()
    Image.fromarray(frame, "RGB").save(output, format="PNG", optimize=True)
    metadata = {"width": width, "height": height, "minX": float(minimum[0]),
                "minY": float(minimum[1]), "scale": float(scale),
                "vertices": vertices, "triangles": len(triangles),
                "worldBounds": [float(min(triangle[4][:, 0].min() for triangle in triangles)),
                                float(min(triangle[4][:, 2].min() for triangle in triangles)),
                                float(max(triangle[4][:, 0].max() for triangle in triangles)),
                                float(max(triangle[4][:, 2].max() for triangle in triangles))],
                "planeYScale": plane_y_scale, "heightScale": height_scale}
    return output.getvalue(), metadata


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("disc", type=pathlib.Path)
    parser.add_argument("output", type=pathlib.Path)
    parser.add_argument("--areas", nargs="*")
    parser.add_argument("--catalog", type=pathlib.Path)
    args = parser.parse_args()
    wanted = set(args.areas) if args.areas else None
    area_bounds = {}
    if args.catalog:
        with zipfile.ZipFile(args.catalog) as source:
            entries = json.loads(source.read("maps/catalog.json"))
        catalog_areas = {pathlib.PurePosixPath(entry["source"]).stem for entry in entries}
        wanted = catalog_areas if wanted is None else wanted & catalog_areas
        for entry in entries:
            area = pathlib.PurePosixPath(entry["source"]).stem
            bounds = entry["bounds"]
            if area in area_bounds:
                previous = area_bounds[area]
                area_bounds[area] = [min(previous[0], bounds[0]), min(previous[1], bounds[1]),
                                     max(previous[2], bounds[2]), max(previous[3], bounds[3])]
            else:
                area_bounds[area] = bounds
    catalog = {}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with args.disc.open("rb") as disc, zipfile.ZipFile(args.output, "w", zipfile.ZIP_DEFLATED) as package:
        descriptor = disc_reader.read_extent(disc, 16, 2048)
        if descriptor[:7] != b"\x01CD001\x01":
            raise ValueError("ISO 9660 primary volume descriptor not found")
        root = descriptor[156:190]
        root_lba = struct.unpack_from("<I", root, 2)[0]
        root_size = struct.unpack_from("<I", root, 10)[0]
        for path, lba, size, directory in disc_reader.entries(disc, root_lba, root_size):
            if directory or not path.startswith("IMAGE/AREA/") or not path.endswith(".EMI"):
                continue
            area = pathlib.PurePosixPath(path).stem
            if wanted is not None and area not in wanted:
                continue
            try:
                parts = map_reader.sections(disc_reader.read_extent(disc, lba, size))
                compressed = next(data for kind, address, _, data in parts
                                  if (kind & 0xFFFF0000) == 0x00030000 and address == 0x01178000)
                groups = read_groups(decode_lz(compressed), apply_transforms=True)
                cap = 40 if area == "T008" else roof_cap(groups, area_bounds.get(area))
                try:
                    texture_data = next(data for kind, address, _, data in parts
                                        if (kind & 0xFF000000) == 0x18000000 and address == 0xFFFFFFFF)
                    textures = read_textures(texture_data)
                    try:
                        image, metadata = render_textured(groups, textures, area_bounds.get(area), cap)
                    except ValueError:
                        image, metadata = render_textured(groups, textures, roof_cap=cap)
                    metadata["textured"] = True
                except (ValueError, StopIteration, IndexError) as texture_error:
                    print(f"Untextured fallback for {area}: {texture_error}", flush=True)
                    try:
                        image, metadata = render(groups, area_bounds.get(area), cap)
                    except ValueError:
                        image, metadata = render(groups, roof_cap=cap)
                    metadata["textured"] = False
            except (ValueError, StopIteration, struct.error) as error:
                print(f"Skipping {area}: {error}", flush=True)
                continue
            package.writestr(f"maps/rendering/{area}.png", image)
            metadata["roofCap"] = cap
            catalog[area] = metadata
            print(f"{area}: {len(groups)} groups, {metadata['triangles']} triangles, {len(image)} bytes", flush=True)
        package.writestr("maps/rendering/catalog.json", json.dumps(catalog, separators=(",", ":")) + "\n")
    print(f"Rendered {len(catalog)} original 3D areas to {args.output}")


if __name__ == "__main__":
    main()
