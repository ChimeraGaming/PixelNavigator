"""Make camera-side walls transparent in the available Dragon Quarter 3D maps."""

import argparse
import io
import json
import math
import pathlib
import struct
import zipfile
from collections import defaultdict
from importlib.machinery import SourceFileLoader

import numpy as np
from PIL import Image, ImageDraw


HERE = pathlib.Path(__file__).parent
scene = SourceFileLoader("dragon_quarter_rendering", str(HERE / "Extract-DragonQuarter-Rendering.py")).load_module()
MAP_ROOT = "maps/rendering/"
FLOOR_FIRST_CAPS = {
    "T001": 125, "T002": 140, "T005": 145, "T009": 55,
    "T016": -20, "T023": 35, "T027": 60, "T030": 150,
    "X001": 35, "X006": 35, "X011": 35, "X023": 25,
    "X038": 60, "X060": -20, "X068": 35, "X075": 35,
}


def disc_areas(disc):
    descriptor = scene.disc_reader.read_extent(disc, 16, 2048)
    root = descriptor[156:190]
    entries = scene.disc_reader.entries(disc, struct.unpack_from("<I", root, 2)[0],
                                        struct.unpack_from("<I", root, 10)[0])
    return {pathlib.PurePosixPath(path).stem: (lba, size) for path, lba, size, directory in entries
            if not directory and path.startswith("IMAGE/AREA/") and path.endswith(".EMI")}


def room_assets(disc, extent):
    sections = scene.map_reader.sections(scene.disc_reader.read_extent(disc, *extent))
    mesh = next(data for kind, address, _, data in sections
                if (kind & 0xffff0000) == 0x00030000 and address == 0x1178000)
    texture = next(data for kind, address, _, data in sections
                   if (kind & 0xff000000) == 0x18000000 and address == 0xffffffff)
    return scene.read_groups(scene.decode_lz(mesh), apply_transforms=True), scene.read_textures(texture)


def wall_materials(groups):
    counts = defaultdict(lambda: [0, 0.0])
    for material, points, _, shades in groups:
        points = np.asarray(points, dtype=np.float32)
        for index in range(2, len(points)):
            if shades[index][3] & 1:
                continue
            world = points[index - 2:index + 1]
            if not np.isfinite(world).all() or np.any(np.all(world == 0, axis=1)):
                continue
            span = np.ptp(world, axis=0)
            if span[1] < 6 or max(span[0], span[2]) < 5:
                continue
            normal = np.cross(world[1] - world[0], world[2] - world[0])
            length = float(np.linalg.norm(normal))
            if length >= 1 and abs(normal[1]) / length < .15:
                counts[material][0] += 1
                counts[material][1] += length / 2
    return {material for material, (count, area) in counts.items()
            if count >= 20 and area >= 2000}


def wall_filter(materials):
    def omit(world, material, index):
        if material not in materials:
            return False
        span = np.ptp(world, axis=0)
        if span[1] < 6 or max(span[0], span[2]) < 5:
            return False
        normal = np.cross(world[1] - world[0], world[2] - world[0])
        length = float(np.linalg.norm(normal))
        if length < 1 or abs(normal[1]) / length > .15:
            return False
        facing = (normal[0] - normal[2]) / (length * math.sqrt(2))
        facing *= 1 if index % 2 == 0 else -1
        return facing > .35
    return omit


def broad_wall_filter(materials):
    def omit(world, material, index):
        if material not in materials:
            return False
        span = np.ptp(world, axis=0)
        if span[1] < 15 or max(span[0], span[2]) < 15:
            return False
        normal = np.cross(world[1] - world[0], world[2] - world[0])
        length = float(np.linalg.norm(normal))
        return length >= 100 and abs(normal[1]) / length < .15
    return omit


def combined_bounds(records):
    return [min(record["bounds"][0] for record in records),
            min(record["bounds"][1] for record in records),
            max(record["bounds"][2] for record in records),
            max(record["bounds"][3] for record in records)]


def preview(before, after, label):
    result = Image.new("RGB", (640, 270), (2, 7, 17))
    brush = ImageDraw.Draw(result)
    for position, source in ((0, before), (320, after)):
        image = Image.open(io.BytesIO(source)).convert("RGB")
        image.thumbnail((312, 238), Image.Resampling.LANCZOS)
        result.paste(image, (position + (320 - image.width) // 2, 25 + (238 - image.height) // 2))
    brush.text((8, 5), label + " original", fill=(230, 236, 238))
    brush.text((328, 5), label + " cutaway", fill=(230, 236, 238))
    return result


def camera_matrix(index):
    if index == 0:
        return np.asarray([[0, 1], [-1, 0]], dtype=np.float64)
    angle = math.radians(-135 + index * 90)
    forward_x, forward_z = math.cos(angle), math.sin(angle)
    right_x, right_z = -forward_z, forward_x
    factor = math.sqrt(.5)
    return np.asarray([[-factor * (right_x + forward_x), -factor * (right_z + forward_z)],
                       [-factor * (right_x - forward_x), -factor * (right_z - forward_z)]])


def t007_views(groups, textures, bounds):
    # This oversized cliff lies in front of the walkable corridor. The other
    # cliff instance and the small rocks on the rail remain in the scene.
    hidden_groups = {259, 262, 363, 364, 371, 372, 384, 385}
    hidden_groups.update(range(35, 41))
    groups = [group for index, group in enumerate(groups)
              if index not in hidden_groups]
    materials = {1, 3, 7, 9, 13, 15}
    results = []
    for index in range(4):
        matrix = camera_matrix(index)
        inverse = np.linalg.inv(matrix)
        oriented = []
        for material, points, coordinates, shades in groups:
            rotated = []
            for x, elevation, z in points:
                new_x, new_z = matrix @ np.asarray([x, z])
                rotated.append((new_x, elevation, new_z))
            oriented.append((material, rotated, coordinates, shades))

        def omit(world, material, triangle_index):
            original = inverse @ world[:, (0, 2)].mean(axis=0)
            if not (bounds[0] - 35 <= original[0] <= bounds[2] + 35
                    and bounds[1] - 35 <= original[1] <= bounds[3] + 35):
                return True
            if material not in materials:
                return False
            span = np.ptp(world, axis=0)
            if span[1] < 6 or max(span[0], span[2]) < 5:
                return False
            normal = np.cross(world[1] - world[0], world[2] - world[0])
            length = float(np.linalg.norm(normal))
            if length < 1 or abs(normal[1]) / length > .15:
                return False
            facing = (normal[0] - normal[2]) / (length * math.sqrt(2))
            facing *= 1 if triangle_index % 2 == 0 else -1
            return facing < -.35 if index == 1 else facing > .35

        picture, metadata = scene.render_textured(oriented, textures, None, 117,
                                                   omit_triangle=omit)
        image_name = "T007" if index == 0 else f"T007-angle-{index}"
        metadata.update({"usable": True, "textured": True, "roofCap": 117,
                         "mirrored": True, "nearWallsHidden": True,
                         "image": image_name, "alignment": 1.0,
                         "viewIndex": index})
        if index == 0:
            metadata["viewYaw"] = "left"
        else:
            angle = math.radians(-135 + index * 90)
            metadata["viewForwardX"] = math.cos(angle)
            metadata["viewForwardZ"] = math.sin(angle)
        results.append((picture, metadata))
    return results


def stage_t007(disc_path, package_path, output_path):
    if output_path.resolve() == package_path.resolve():
        raise ValueError("Output must be a separate staging file")
    with zipfile.ZipFile(package_path) as package, disc_path.open("rb") as disc:
        catalog = json.loads(package.read("maps/rendering/catalog.json"))
        records = json.loads(package.read("maps/catalog.json"))
        bounds = combined_bounds([record for record in records
                                  if record["key"].startswith("T007-")])
        groups, textures = room_assets(disc, disc_areas(disc)["T007"])
        views = t007_views(groups, textures, bounds)
        if any(metadata["triangles"] < 1000 for _, metadata in views):
            raise ValueError("T007 cutaway has insufficient scene geometry")
        catalog["T007"] = dict(views[0][1], views=[metadata for _, metadata in views])
        replacements = {"maps/rendering/catalog.json":
                        (json.dumps(catalog, separators=(",", ":")) + "\n").encode()}
        additions = {MAP_ROOT + metadata["image"] + ".png": picture
                     for picture, metadata in views}
        output_path.parent.mkdir(parents=True, exist_ok=True)
        with zipfile.ZipFile(output_path, "w") as output:
            for item in package.infolist():
                if item.is_dir():
                    continue
                name = item.filename
                data = replacements.pop(name, None)
                if name in additions:
                    data = additions.pop(name)
                output.writestr(item, package.read(item) if data is None else data)
            if replacements:
                raise ValueError(f"Missing catalog entry: {sorted(replacements)}")
            for name, data in additions.items():
                output.writestr(name, data, compress_type=zipfile.ZIP_DEFLATED)
    print("Staged T007 with four camera views")


def stage_floor_first(package_path, output_path, review_dir, t005_dir):
    if output_path.resolve() == package_path.resolve():
        raise ValueError("Output must be a separate staging file")
    with zipfile.ZipFile(package_path) as package:
        catalog = json.loads(package.read("maps/rendering/catalog.json"))
        rooms = json.loads(package.read("maps/catalog.json"))
        report = {item["area"]: item for item in
                  json.loads((review_dir / "report.json").read_text())}
        report["T005"] = json.loads((t005_dir / "report.json").read_text())[0]
        replacements = {}
        for area in FLOOR_FIRST_CAPS:
            item = report[area]
            if "error" in item:
                raise ValueError(f"{area}: {item['error']}")
            folder = t005_dir if area == "T005" else review_dir
            data = (folder / f"{area}.png").read_bytes()
            image = Image.open(io.BytesIO(data)).convert("RGB")
            metadata = item["metadata"]
            if image.size != (metadata["width"], metadata["height"]):
                raise ValueError(f"{area}: image dimensions differ from metadata")
            room = combined_bounds([record for record in rooms
                                    if record["key"].startswith(area + "-")])
            world = metadata["worldBounds"]
            overlap_x = max(0, min(world[2], room[2]) - max(world[0], room[0]))
            overlap_z = max(0, min(world[3], room[3]) - max(world[1], room[1]))
            alignment = min(overlap_x / max(1, room[2] - room[0]),
                            overlap_z / max(1, room[3] - room[1]))
            if alignment < .25 or metadata["triangles"] < 500:
                raise ValueError(f"{area}: cutaway geometry is incomplete")
            catalog[area].update(metadata)
            catalog[area].update({"image": area, "alignment": alignment,
                                  "roofCap": item["roofCap"],
                                  "nearWallsHidden": True})
            replacements[MAP_ROOT + area + ".png"] = data
        replacements["maps/rendering/catalog.json"] = (
            json.dumps(catalog, separators=(",", ":")) + "\n").encode()
        output_path.parent.mkdir(parents=True, exist_ok=True)
        with zipfile.ZipFile(output_path, "w") as output:
            for entry in package.infolist():
                if entry.is_dir():
                    continue
                data = replacements.pop(entry.filename, None)
                output.writestr(entry, package.read(entry) if data is None else data)
        if replacements:
            raise ValueError(f"Missing package entries: {sorted(replacements)}")
    print("Staged floor-first cutaways for", len(FLOOR_FIRST_CAPS), "indoor areas")


def enhance(disc_path, package_path, output_dir, floor_first=False, selected_areas=None):
    output_dir.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(package_path) as package:
        renderings = json.loads(package.read("maps/rendering/catalog.json"))
        records = json.loads(package.read("maps/catalog.json"))
        if floor_first:
            areas = sorted(FLOOR_FIRST_CAPS)
        else:
            areas = sorted(area for area, info in renderings.items()
                           if info.get("usable") and area != "T008")
        if selected_areas:
            areas = [area for area in areas if area in selected_areas]
        thumbnails = []
        report = []
        with disc_path.open("rb") as disc:
            extents = disc_areas(disc)
            for area in areas:
                try:
                    groups, textures = room_assets(disc, extents[area])
                    if floor_first and area == "T005":
                        groups = [group for group in groups if group[0] != 1]
                    materials = wall_materials(groups)
                    related = [record for record in records if record["key"].startswith(area + "-")]
                    bounds = combined_bounds(related)
                    current = renderings[area]
                    cap = FLOOR_FIRST_CAPS[area] if floor_first else current.get("roofCap")
                    omit = broad_wall_filter(materials) if floor_first else wall_filter(materials)
                    picture, metadata = scene.render_textured(
                        groups, textures, bounds, cap,
                        omit_triangle=omit,
                        stable_group_filter=True)
                    old = package.read(MAP_ROOT + current.get("image", area) + ".png")
                    (output_dir / (area + ".png")).write_bytes(picture)
                    thumbnails.append(preview(old, picture, area))
                    report.append({"area": area, "materials": sorted(materials),
                                   "roofCap": cap,
                                   "oldTriangles": current["triangles"],
                                   "newTriangles": metadata["triangles"],
                                   "width": metadata["width"], "height": metadata["height"],
                                   "metadata": metadata})
                    print(area, len(materials), current["triangles"], metadata["triangles"], flush=True)
                except (ValueError, StopIteration, KeyError, IndexError) as error:
                    report.append({"area": area, "error": str(error)})
                    print(area, "ERROR", error, flush=True)
        columns = 2
        rows = math.ceil(len(thumbnails) / columns)
        sheet = Image.new("RGB", (columns * 640, rows * 270), (2, 7, 17))
        for index, tile in enumerate(thumbnails):
            sheet.paste(tile, ((index % columns) * 640, (index // columns) * 270))
        sheet.save(output_dir / "contact.png", optimize=True)
        (output_dir / "report.json").write_text(json.dumps(report, indent=2) + "\n")
    print("Rendered", len(thumbnails), "of", len(areas), "available areas")


def review_missing(disc_path, package_path, output_dir):
    output_dir.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(package_path) as package:
        renderings = json.loads(package.read("maps/rendering/catalog.json"))
        records = json.loads(package.read("maps/catalog.json"))
    areas = sorted(area for area, info in renderings.items() if not info.get("usable"))
    report = []
    thumbnails = []
    with disc_path.open("rb") as disc:
        extents = disc_areas(disc)
        for area in areas:
            try:
                groups, textures = room_assets(disc, extents[area])
                related = [record for record in records
                           if record["key"].startswith(area + "-")]
                bounds = combined_bounds(related)
                cap = scene.roof_cap(groups, bounds)
                picture, metadata = scene.render_textured(
                    groups, textures, bounds, cap,
                    omit_triangle=broad_wall_filter(wall_materials(groups)),
                    stable_group_filter=True)
                pixels = np.asarray(Image.open(io.BytesIO(picture)).convert("RGB"))
                brightness = pixels.max(axis=2)
                coverage = float(np.mean(brightness > 35))
                detail = float(np.mean(brightness > 70))
                world = metadata["worldBounds"]
                overlap_x = max(0, min(world[2], bounds[2]) - max(world[0], bounds[0]))
                overlap_z = max(0, min(world[3], bounds[3]) - max(world[1], bounds[1]))
                alignment = min(overlap_x / max(1, bounds[2] - bounds[0]),
                                overlap_z / max(1, bounds[3] - bounds[1]))
                passed = coverage >= .06 and detail >= .01 and alignment >= .25
                item = {"area": area, "passed": passed, "roofCap": cap,
                        "coverage": coverage, "detail": detail,
                        "alignment": alignment, "metadata": metadata}
                if passed:
                    (output_dir / f"{area}.png").write_bytes(picture)
                    thumbnail = Image.open(io.BytesIO(picture)).convert("RGB")
                    thumbnail.thumbnail((310, 240), Image.Resampling.LANCZOS)
                    thumbnails.append((area, thumbnail.copy()))
                report.append(item)
                print(area, "PASS" if passed else "skip", round(alignment, 2),
                      round(coverage, 2), round(detail, 2), flush=True)
            except (ValueError, StopIteration, KeyError, IndexError) as error:
                report.append({"area": area, "passed": False, "error": str(error)})
                print(area, "ERROR", error, flush=True)
    for page in range(math.ceil(len(thumbnails) / 24)):
        sheet = Image.new("RGB", (1280, 1620), (2, 7, 17))
        brush = ImageDraw.Draw(sheet)
        for index, (area, image) in enumerate(thumbnails[page * 24:(page + 1) * 24]):
            x, y = (index % 4) * 320, (index // 4) * 270
            sheet.paste(image, (x + (320 - image.width) // 2,
                                y + 20 + (240 - image.height) // 2))
            brush.text((x + 8, y + 4), area, fill="white")
        sheet.save(output_dir / f"contact-{page + 1:02}.png", optimize=True)
    (output_dir / "report.json").write_text(json.dumps(report, indent=2) + "\n")
    print("Geometry candidates requiring visual review:", len(thumbnails), "of", len(areas))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("disc", type=pathlib.Path)
    parser.add_argument("package", type=pathlib.Path)
    parser.add_argument("output_dir", type=pathlib.Path)
    parser.add_argument("--stage-t007", action="store_true")
    parser.add_argument("--stage-floor-first", action="store_true")
    parser.add_argument("--floor-first-review", action="store_true")
    parser.add_argument("--review-missing", action="store_true")
    parser.add_argument("--areas", nargs="*")
    parser.add_argument("--review-dir", type=pathlib.Path)
    parser.add_argument("--t005-dir", type=pathlib.Path)
    args = parser.parse_args()
    if args.stage_t007:
        stage_t007(args.disc, args.package, args.output_dir)
    elif args.stage_floor_first:
        if not args.review_dir or not args.t005_dir:
            parser.error("--stage-floor-first needs --review-dir and --t005-dir")
        stage_floor_first(args.package, args.output_dir, args.review_dir, args.t005_dir)
    elif args.review_missing:
        review_missing(args.disc, args.package, args.output_dir)
    else:
        enhance(args.disc, args.package, args.output_dir,
                args.floor_first_review, set(args.areas) if args.areas else None)


if __name__ == "__main__":
    main()
