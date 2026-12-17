"""Render confirmed Dragon Quarter office actors from original PS2 model data."""

import argparse
import io
import json
import pathlib
import struct
import zipfile
from importlib.machinery import SourceFileLoader

import numpy as np
from PIL import Image


HERE = pathlib.Path(__file__).parent
scene = SourceFileLoader("dragon_quarter_rendering", str(HERE / "Extract-DragonQuarter-Rendering.py")).load_module()
OFFICE_MODELS = (4, 8)


def model(bank, starts, index):
    start = starts[index]
    count = struct.unpack_from("<I", bank, start)[0]
    offsets = sorted(set(offset for offset in struct.unpack_from("<" + str(count) + "I", bank, start + 4)
                         if offset))
    atlas = None
    for offset, end in zip(offsets, offsets[1:]):
        side = {0x4440: 128, 0x10440: 256}.get(end - offset)
        if side is None:
            continue
        indexes = np.frombuffer(bank, dtype=np.uint8, count=side * side, offset=start + offset + 0x40)
        palette = np.frombuffer(bank, dtype=np.uint8, count=1024,
                                offset=start + end - 1024).reshape(256, 4)
        atlas = palette[indexes].reshape(side, side, 4)
        break
    if atlas is None:
        raise ValueError(f"Model {index} has no supported original texture atlas")
    geometry = next(offset for offset in offsets
                    if struct.unpack_from("<I", bank, start + offset)[0] == 0x34)
    vertex_count = struct.unpack_from("<I", bank, start + geometry + 0x60)[0]
    at = start + geometry + 0x70
    if not 500 <= vertex_count <= 10000 or at + vertex_count * 12 > len(bank):
        raise ValueError(f"Model {index} has incomplete geometry")
    vertices = np.frombuffer(bank, dtype="<i2", count=vertex_count * 4,
                             offset=at).reshape(-1, 4).astype(np.float32)
    coordinates = np.frombuffer(bank, dtype="<u2", count=vertex_count * 2,
                                offset=at + vertex_count * 8).reshape(-1, 2).astype(np.float32) / 65536
    return vertices, coordinates, atlas


def render(vertices, coordinates, atlas, overhead):
    xyz = vertices[:, :3]
    toward = xyz[:, 2]
    projected = (np.stack((xyz[:, 0], xyz[:, 2]), axis=1) if overhead else
                 np.stack((xyz[:, 0] + toward * .35,
                           xyz[:, 1].max() - xyz[:, 1] + toward * .5), axis=1))
    minimum, maximum = projected.min(axis=0), projected.max(axis=0)
    span = maximum - minimum
    if np.any(span <= 0):
        raise ValueError("Actor projection has no area")
    scale = min(480 / span)
    screen = (projected - minimum) * scale + 16
    width, height = np.ceil(span * scale + 32).astype(int)
    frame = np.zeros((height, width, 4), dtype=np.uint8)
    zbuffer = np.full((height, width), -np.inf, dtype=np.float32)
    triangles = 0
    for index in range(2, len(vertices)):
        if vertices[index, 3] != 0:
            continue
        points = screen[index - 2:index + 1]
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
        weights = np.stack((a[rows, columns], b[rows, columns], c[rows, columns]), axis=1)
        depth_values = (xyz[index - 2:index + 1, 1] if overhead else
                        toward[index - 2:index + 1] + xyz[index - 2:index + 1, 1] * .25)
        depth = weights @ depth_values
        visible = depth >= zbuffer[y0 + rows, x0 + columns]
        if not visible.any():
            continue
        rows, columns = rows[visible], columns[visible]
        weights, depth = weights[visible], depth[visible]
        uv = weights @ coordinates[index - 2:index + 1]
        tx = np.minimum((uv[:, 0] * atlas.shape[1]).astype(int), atlas.shape[1] - 1)
        ty = np.minimum((uv[:, 1] * atlas.shape[0]).astype(int), atlas.shape[0] - 1)
        colors = atlas[ty, tx].copy()
        colors[:, 3] = np.where(colors[:, 3] > 0, 255, 0)
        zbuffer[y0 + rows, x0 + columns] = depth
        frame[y0 + rows, x0 + columns] = colors
        triangles += 1
    if triangles < 500:
        raise ValueError("Actor model has too few visible triangles")
    image = Image.fromarray(frame)
    if overhead:
        image = image.transpose(Image.Transpose.ROTATE_270)
    bounds = image.getbbox()
    if bounds is None:
        raise ValueError("Actor model rendered empty")
    image = image.crop(bounds)
    output = io.BytesIO()
    image.save(output, format="PNG", optimize=True)
    return output.getvalue()


def extract(disc_path, output_path):
    with disc_path.open("rb") as disc:
        descriptor = scene.disc_reader.read_extent(disc, 16, 2048)
        root = descriptor[156:190]
        entries = scene.disc_reader.entries(disc, struct.unpack_from("<I", root, 2)[0],
                                            struct.unpack_from("<I", root, 10)[0])
        area = next((lba, size) for path, lba, size, directory in entries
                    if not directory and path == "IMAGE/AREA/T/T008.EMI")
        sections = scene.map_reader.sections(scene.disc_reader.read_extent(disc, *area))
        bank_address, compressed = next((address, data) for kind, address, _, data in sections
                                        if (kind & 0xFFFF0000) == 0x00030000 and address == 0x1620000)
    bank = scene.decode_lz(compressed)
    count = struct.unpack_from("<I", bank)[0]
    starts = struct.unpack_from("<" + str(count) + "I", bank, 4)
    catalog = []
    output_path.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(output_path, "w", compression=zipfile.ZIP_DEFLATED) as archive:
        for index in OFFICE_MODELS:
            vertices, uv, atlas = model(bank, starts, index)
            prefix = f"maps/actors/T008-{index:02d}"
            archive.writestr(prefix + "-3d.png", render(vertices, uv, atlas, False))
            archive.writestr(prefix + "-topdown.png", render(vertices, uv, atlas, True))
            catalog.append({"pointer": bank_address + starts[index], "area": "T008",
                            "model": index, "threeDimensional": prefix + "-3d.png",
                            "topdown": prefix + "-topdown.png"})
        archive.writestr("maps/actors/catalog.json", json.dumps(catalog, separators=(",", ":")) + "\n")
    print(f"Rendered {len(catalog)} original T008 actor models to {output_path}")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("disc", type=pathlib.Path)
    parser.add_argument("output", type=pathlib.Path)
    args = parser.parse_args()
    extract(args.disc, args.output)


if __name__ == "__main__":
    main()
