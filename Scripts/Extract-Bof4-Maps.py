"""Decode original EMI terrain, tiled GPU uploads and native polygon colors."""
import argparse
import json
import struct
from pathlib import Path
import numpy as np
from PIL import Image


def u16(b, at):
    return struct.unpack_from('<H', b, at)[0]


def u32(b, at):
    return struct.unpack_from('<I', b, at)[0]


def chunks(b):
    pos = 2048
    result = []
    for i in range(u32(b, 0)):
        size, address, _, flags = struct.unpack_from('<4I', b, 16 + i * 16)
        result.append((address, flags & 65535, b[pos:pos + size]))
        pos += (size + 2047) // 2048 * 2048
    assert pos <= len(b)
    return result


def untile(data, columns):
    assert columns and len(data) % 2048 == 0
    rows = (len(data) + columns * 2048 - 1) // (columns * 2048)
    data = data.ljust(rows * columns * 2048, b'\0')
    tiles = np.frombuffer(data, dtype='<u2').reshape(rows, columns, 32, 32)
    return tiles.transpose(0, 2, 1, 3).reshape(rows * 32, columns * 32)


def materials(parts):
    vram = np.zeros((512, 1024), dtype=np.uint16)
    palettes = None
    for address, flag, data in parts:
        if flag == 0 and address == 0x80036400:
            palettes = np.frombuffer(data, dtype='<u2')
        if flag != 3 or len(data) < 2048 or not ((address >> 8) & 255):
            continue
        words = untile(data, (address >> 8) & 255)
        x, y = ((address >> 24) & 255) * 32, ((address >> 16) & 255) * 32
        vram[y:y + words.shape[0], x:x + words.shape[1]] = words
    pages = {}
    for page in range(256):
        depth = (page >> 7) & 1
        x, y = (page & 15) * 64, (page & 16) * 16
        words = vram[y:y + 256, x:x + (128 if depth else 64)]
        bits = 8 if depth else 4
        shifts = np.arange(2 if depth else 4) * bits
        pages[page] = ((words[..., None] >> shifts) & ((1 << bits) - 1)).reshape(256, -1)
    assert palettes is not None
    return pages, palettes


def geometry(data, descriptor):
    unit = 1
    base = u32(data, 4 + descriptor * 4)
    width, height, rows, cells, extras, polygons = struct.unpack_from('<2H4I', data, base)
    result = []
    for y in range((height + unit - 1) // unit):
        row = base + rows + y * 4 * unit
        start, count, offset = data[row], data[row + 1], u16(data, row + 2)
        for x in range(count // unit):
            cell = base + cells + (offset // unit + x) * 16 * unit
            tag, first = u16(data, cell), u16(data, cell + 2)
            if tag & 1:
                cell_data = data[cell:cell + 16]
                xyz = np.array([[0, struct.unpack_from('<b', cell_data, 4)[0], 0], [16, struct.unpack_from('<b', cell_data, 5)[0], 0], [0, struct.unpack_from('<b', cell_data, 6)[0], 16], [16, struct.unpack_from('<b', cell_data, 7)[0], 16]], dtype=float)
                xyz[:, 0] += (start + x) * 16 - 4
                xyz[:, 2] += y * 16 - 4
                nibble = (cell_data[2] >> 4) & 3
                extent = [31, 15, 47, 63][nibble]
                uu, vv = ((cell_data[3] << 4) & 255), cell_data[3] & 240
                corners = [[uu, vv], [uu + extent, vv], [uu, vv + extent], [uu + extent, vv + extent]]
                rotation = (cell_data[0] >> 2) & 3
                ids = [[0, 1, 2, 3], [1, 3, 0, 2], [2, 0, 3, 1], [3, 2, 1, 0]][rotation]
                if cell_data[0] & 2:
                    ids = [ids[1], ids[0], ids[3], ids[2]]
                uv = np.array([corners[i] for i in ids], dtype=float)
                colors = np.array([u16(cell_data, 8 + v * 2) for v in range(4)], dtype=np.uint16)
                slot = cell_data[2] & 15
                texture, clut = data[0xe4 + slot], data[0x104 + slot]
                result.append((xyz, uv, colors, texture, ((clut & 15) - 2) * 16 + (clut >> 4), (cell_data[0] & 16) | (texture & 96)))
                reference = data[cell + 1] + ((data[cell + 2] & 0xc0) << 2)
                if reference == 1023:
                    count_polys = 0
                else:
                    count_polys, first = struct.unpack_from('<2H', data, base + extras + reference * 4)
            else:
                count_polys = tag >> 1
            for i in range(count_polys):
                at = base + polygons + (first + i) * 32
                assert at + 32 <= len(data)
                poly = data[at:at + 32]
                xyz = np.array([struct.unpack_from('<3b', poly, v * 4) for v in range(4)], dtype=float)
                xyz[:, 0] += (start // unit + x) * 16 * unit - 4
                xyz[:, 2] += y * 16 * unit - 4
                uv = np.array([struct.unpack_from('<2B', poly, 16 + v * 2) for v in range(4)], dtype=float)
                colors = np.array([u16(poly, 24 + v * 2) for v in range(4)], dtype=np.uint16)
                slot = poly[3]
                texture = data[0xe4 + slot]
                clut = data[0x104 + slot]
                result.append((xyz, uv, colors, texture, ((clut & 15) - 2) * 16 + (clut >> 4), (poly[7] & 24) | (texture & 96)))
    return result


def scenery(data, descriptor):
    scene = u32(data, 0xc4 + descriptor * 4)
    light = u32(data, 0x128)
    result = []
    for i in range(data[scene + 2]):
        obj = scene + 4 + i * 12
        model_id, light_id, orientation, _ = data[obj:obj + 4]
        if model_id >= data[1] or not (orientation & 0x20):
            continue
        base = u32(data, 0x24 + model_id * 4)
        location = np.array(struct.unpack_from('<3h', data, obj + 4), dtype=float)
        location[[0, 2]] -= 4
        color_at = light + u16(data, light + 4 + light_id * 2)
        for j in range(u16(data, base)):
            poly = data[base + 8 + j * 24:base + 8 + (j + 1) * 24]
            assert len(poly) == 24
            xyz = np.array([struct.unpack_from('<3b', poly, v * 4) for v in range(4)], dtype=float)
            rotation = orientation & 3
            x, z = xyz[:, 0].copy(), xyz[:, 2].copy()
            if rotation == 1: xyz[:, 0], xyz[:, 2] = z, -x
            elif rotation == 2: xyz[:, 0], xyz[:, 2] = -x, -z
            elif rotation == 3: xyz[:, 0], xyz[:, 2] = -z, x
            xyz += location
            uv = np.array([struct.unpack_from('<2B', poly, 16 + v * 2) for v in range(4)], dtype=float)
            colors = np.array([u16(data, color_at + j * 8 + v * 2) for v in range(4)], dtype=np.uint16)
            slot = poly[3]
            texture, clut = data[0xe4 + slot], data[0x104 + slot]
            result.append((xyz, uv, colors, texture, ((clut & 15) - 2) * 16 + (clut >> 4), (poly[7] & 24) | (texture & 96)))
    return result


def project(xyz, top=False):
    if top:
        return xyz[:, [0, 2]]
    return np.column_stack((xyz[:, 0] + xyz[:, 2], (xyz[:, 0] - xyz[:, 2]) * .7 - xyz[:, 1]))


def triangle(canvas, xy, uv, colors, texture, palette, blend):
    low = np.maximum(0, np.floor(xy.min(axis=0)).astype(int))
    high = np.minimum([canvas.shape[1] - 1, canvas.shape[0] - 1], np.ceil(xy.max(axis=0)).astype(int))
    if np.any(high < low):
        return
    determinant = np.linalg.det(np.column_stack((xy[1] - xy[0], xy[2] - xy[0])))
    if abs(determinant) < .001:
        return
    yy, xx = np.mgrid[low[1]:high[1] + 1, low[0]:high[0] + 1]
    delta = np.stack((xx + .5 - xy[0, 0], yy + .5 - xy[0, 1]), axis=-1)
    weights = delta @ np.linalg.inv(np.column_stack((xy[1] - xy[0], xy[2] - xy[0]))).T
    weights = np.concatenate((1 - weights.sum(axis=-1, keepdims=True), weights), axis=-1)
    inside = np.all(weights >= -.00001, axis=-1)
    coords = np.floor(weights @ uv).astype(int) & 255
    indexes = texture[coords[..., 1] % texture.shape[0], coords[..., 0] % texture.shape[1]]
    packed = palette[indexes]
    inside &= packed != 0
    rgb = np.stack(((packed & 31), (packed >> 5) & 31, (packed >> 10) & 31), axis=-1).astype(float) * (255 / 31)
    shade = weights @ colors
    rgb = np.clip(rgb * shade / 128, 0, 255)
    dest = canvas[low[1]:high[1] + 1, low[0]:high[0] + 1]
    if blend & 16:
        semi = inside & ((packed & 0x8000) != 0)
        mode = (blend >> 5) & 3
        mixed = (dest[..., :3] + rgb) / 2 if mode == 0 else dest[..., :3] + rgb if mode == 1 else dest[..., :3] - rgb if mode == 2 else dest[..., :3] + rgb / 4
        rgb[semi] = np.clip(mixed[semi], 0, 255)
    dest[..., :3][inside] = rgb[inside]
    dest[..., 3][inside] = 255


def render(polys, pages, palettes, top=False, size=1400):
    projected = [project(p[0], top) for p in polys]
    bounds = np.concatenate(projected)
    low, high = bounds.min(axis=0), bounds.max(axis=0)
    scale = min(10, (size - 48) / max(high - low))
    width, height = np.ceil((high - low) * scale + 48).astype(int)
    canvas = np.zeros((height, width, 4), dtype=float)
    order = sorted(range(len(polys)), key=lambda i: float(polys[i][0][:, 0].mean() - polys[i][0][:, 2].mean() + 1.4 * polys[i][0][:, 1].mean()))
    for i in order:
        xyz, uv, packed, page, flag, clut = polys[i]
        length = 256 if page & 128 else 16
        palette = palettes[flag * 16:flag * 16 + length]
        assert len(palette) == length, (flag, len(palettes))
        colors = np.stack((packed & 31, (packed >> 5) & 31, (packed >> 10) & 31), axis=-1).astype(float) * 8
        xy = (projected[i] - low) * scale + 24
        determinant = np.linalg.det(np.column_stack((xy[1] - xy[0], xy[2] - xy[0])))
        if not top and determinant > 0 and not (clut & 8):
            continue
        for ids in ([0, 1, 2], [1, 2, 3]) if len(xy) == 4 else ([0, 1, 2],):
            triangle(canvas, xy[ids], uv[ids], colors[ids], pages[page], palette, clut)
    return Image.fromarray(canvas.astype('uint8')), {'projectedMinX': float(low[0]), 'projectedMinY': float(low[1]), 'renderScale': scale, 'margin': 24}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--emi', type=Path, required=True)
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('--descriptor', type=int, default=0)
    parser.add_argument('--top', action='store_true')
    args = parser.parse_args()
    parts = chunks(args.emi.read_bytes())
    pages, palettes = materials(parts)
    model = next(data for address, flags, data in parts if address == 0x80069800)
    polys = geometry(model, args.descriptor) + scenery(model, args.descriptor)
    image, metadata = render(polys, pages, palettes, args.top)
    image.save(args.output)
    print(len(polys), len(pages), len(palettes), image.size, metadata)


if __name__ == '__main__':
    main()
