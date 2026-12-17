"""Extract original Dragon Quarter area collision outlines from the USA disc."""

import argparse
import hashlib
import io
import json
import math
import pathlib
import struct
import zipfile

from PIL import Image, ImageDraw

from importlib.machinery import SourceFileLoader

disc_reader = SourceFileLoader(
    "dragon_quarter_disc", str(pathlib.Path(__file__).with_name("Inspect-DragonQuarter-Disc.py"))
).load_module()


def sections(emi):
    count = struct.unpack_from("<I", emi)[0]
    if count > 256:
        return []
    offset = 2048
    result = []
    for index in range(count):
        size, kind, address, flags = struct.unpack_from("<4I", emi, 16 + index * 16)
        if offset + size > len(emi):
            return []
        result.append((kind, address, flags, emi[offset:offset + size]))
        offset += (size + 2047) // 2048 * 2048
    return result


def collision(data):
    if len(data) < 24:
        return None
    count = struct.unpack_from("<I", data)[0]
    if count < 4 or count > 100000 or 4 + count * 8 + 4 > len(data):
        return None
    points = [struct.unpack_from("<2f", data, 4 + index * 8) for index in range(count)]
    if not all(math.isfinite(x) and math.isfinite(y) and abs(x) < 100000 and abs(y) < 100000 for x, y in points):
        return None
    edge_start = 4 + count * 8
    edge_count = struct.unpack_from("<I", data, edge_start)[0]
    if edge_count < 3 or edge_count > 100000 or edge_start + 4 + edge_count * 8 > len(data):
        return None
    edges = [struct.unpack_from("<HHI", data, edge_start + 4 + index * 8) for index in range(edge_count)]
    if not all(a < count and b < count and a != b for a, b, _ in edges):
        return None
    if not 0.25 < max(x for x, _ in points) - min(x for x, _ in points) < 10000:
        return None
    return points, edges


def render(points, edges):
    min_x = min(x for x, _ in points)
    max_x = max(x for x, _ in points)
    min_y = min(y for _, y in points)
    max_y = max(y for _, y in points)
    scale = min(5, 1800 / max(max_x - min_x, max_y - min_y))
    width = max(64, math.ceil((max_x - min_x) * scale + 32))
    height = max(64, math.ceil((max_y - min_y) * scale + 32))
    image = Image.new("RGBA", (width, height), (0, 0, 0, 0))
    draw = ImageDraw.Draw(image)
    for first, second, _ in edges:
        a, b = points[first], points[second]
        draw.line((16 + (a[0] - min_x) * scale, 16 + (a[1] - min_y) * scale,
                   16 + (b[0] - min_x) * scale, 16 + (b[1] - min_y) * scale),
                  fill=(95, 190, 245, 255), width=3)
    buffer = io.BytesIO()
    image.save(buffer, format="PNG")
    return buffer.getvalue()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("disc", type=pathlib.Path)
    parser.add_argument("output", type=pathlib.Path)
    args = parser.parse_args()
    records = []
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with args.disc.open("rb") as disc, zipfile.ZipFile(args.output, "w", zipfile.ZIP_DEFLATED) as package:
        descriptor = disc_reader.read_extent(disc, 16, 2048)
        root = descriptor[156:190]
        root_lba = struct.unpack_from("<I", root, 2)[0]
        root_size = struct.unpack_from("<I", root, 10)[0]
        for path, lba, size, directory in disc_reader.entries(disc, root_lba, root_size):
            if directory or not path.startswith("IMAGE/AREA/") or not path.endswith(".EMI"):
                continue
            name = pathlib.PurePosixPath(path).stem
            found = []
            for index, (kind, address, flags, data) in enumerate(sections(disc_reader.read_extent(disc, lba, size))):
                result = collision(data)
                if result is None:
                    continue
                points, edges = result
                found.append((index, address, data, points, edges))
            for index, address, data, points, edges in found:
                key = f"{name}-{index:02d}"
                package.writestr(f"maps/collision/{key}.png", render(points, edges))
                package.writestr(
                    f"maps/geometry/{key}.json",
                    json.dumps({"points": points, "edges": edges}, separators=(",", ":")) + "\n",
                )
                records.append({"key": key, "source": path, "section": index,
                                "address": address,
                                "probeSignature": hashlib.sha256(data[:64]).hexdigest(),
                                "signature": hashlib.sha256(data[:1024]).hexdigest(),
                                "points": len(points), "edges": len(edges),
                                "bounds": [min(x for x, _ in points), min(y for _, y in points),
                                           max(x for x, _ in points), max(y for _, y in points)]})
        package.writestr("maps/catalog.json", json.dumps(records, indent=2) + "\n")
    print(f"Extracted {len(records)} original collision outlines to {args.output}")


if __name__ == "__main__":
    main()
