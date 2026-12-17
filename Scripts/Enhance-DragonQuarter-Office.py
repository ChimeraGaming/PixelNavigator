"""Render T008 with original scene placements and visible office furniture."""

import argparse
import io
import json
import math
import pathlib
import struct
import zipfile
from importlib.machinery import SourceFileLoader

import numpy as np
from PIL import Image


HERE = pathlib.Path(__file__).parent
scene = SourceFileLoader("dragon_quarter_rendering", str(HERE / "Extract-DragonQuarter-Rendering.py")).load_module()
overhead = SourceFileLoader("dragon_quarter_topdown", str(HERE / "Extract-DragonQuarter-Topdown.py")).load_module()
AREA = "T008"
ROOM = "T008-05"
OFFICE_CEILING = 30
WALL_MATERIALS = (8, 16, 17)


def hide_near_wall(world, material, triangle_index):
    if material not in WALL_MATERIALS:
        return False
    normal = np.cross(world[1] - world[0], world[2] - world[0])
    length = np.linalg.norm(normal)
    if length < 1 or abs(normal[1]) / length > .15:
        return False
    if np.ptp(world[:, 1]) < 6 or max(np.ptp(world[:, 0]), np.ptp(world[:, 2])) < 5:
        return False
    facing = (normal[0] - normal[2]) / (length * math.sqrt(2))
    facing *= 1 if triangle_index % 2 == 0 else -1
    return facing < -.35


def office_section(disc):
    descriptor = scene.disc_reader.read_extent(disc, 16, 2048)
    root = descriptor[156:190]
    entries = scene.disc_reader.entries(disc, struct.unpack_from("<I", root, 2)[0],
                                         struct.unpack_from("<I", root, 10)[0])
    lba, size = next((lba, size) for path, lba, size, directory in entries
                     if not directory and path == "IMAGE/AREA/T/T008.EMI")
    return scene.map_reader.sections(scene.disc_reader.read_extent(disc, lba, size))


def enhance(disc_path, package_path, output_path):
    if output_path.resolve() == package_path.resolve():
        raise ValueError("Output must be a separate staging file")
    with disc_path.open("rb") as disc:
        sections = office_section(disc)
    mesh = next(chunk for _, address, _, chunk in sections if address == 0x1178000)
    texture = next(chunk for kind, address, _, chunk in sections
                   if (kind & 0xff000000) == 0x18000000 and address == 0xffffffff)
    groups = scene.read_groups(scene.decode_lz(mesh), apply_transforms=True)
    textures = scene.read_textures(texture)
    with zipfile.ZipFile(package_path) as package:
        records = json.loads(package.read("maps/catalog.json"))
        bounds = next(record["bounds"] for record in records if record["key"] == ROOM)
        geometry = json.loads(package.read(f"maps/geometry/{ROOM}.json"))
        rendering_catalog = json.loads(package.read("maps/rendering/catalog.json"))
        topdown_catalog = json.loads(package.read("maps/topdown/catalog.json"))
        room_triangles = overhead.triangles_for_room(groups, bounds)
        plan_png, plan = overhead.render_topdown(room_triangles, textures, bounds,
                                                  OFFICE_CEILING, geometry)
        plan_image = Image.open(io.BytesIO(plan_png)).transpose(Image.Transpose.ROTATE_270)
        stream = io.BytesIO()
        plan_image.save(stream, format="PNG", optimize=True)
        plan_png = stream.getvalue()
        plan.update({"usable": plan["coverage"] >= .20, "rotated": True,
                     "width": plan_image.width, "height": plan_image.height})
        views = []
        view_images = {}
        for index in range(4):
            angle = math.radians(-135 + index * 90)
            forward_x, forward_z = math.cos(angle), math.sin(angle)
            right_x, right_z = -forward_z, forward_x
            factor = math.sqrt(.5)
            if index == 0:
                oriented = [(material, [[point[2], point[1], -point[0]] for point in points],
                             coordinates, shades) for material, points, coordinates, shades in groups]
            else:
                oriented = []
                for material, points, coordinates, shades in groups:
                    rotated = []
                    for x, elevation, z in points:
                        new_x = -factor * ((right_x + forward_x) * x + (right_z + forward_z) * z)
                        new_z = -factor * ((right_x - forward_x) * x + (right_z - forward_z) * z)
                        rotated.append([new_x, elevation, new_z])
                    oriented.append((material, rotated, coordinates, shades))
            picture, perspective = scene.render_textured(oriented, textures, None, OFFICE_CEILING,
                                                         omit_triangle=hide_near_wall)
            image_name = AREA if index == 0 else f"{AREA}-angle-{index}"
            perspective.update({"usable": True, "textured": True, "roofCap": OFFICE_CEILING,
                                "actorLift": 20, "mirrored": True, "nearWallsHidden": True,
                                "image": image_name, "alignment": 1.0, "viewIndex": index})
            if index == 0:
                perspective["viewYaw"] = "left"
            else:
                perspective["viewForwardX"] = forward_x
                perspective["viewForwardZ"] = forward_z
            views.append(perspective)
            view_images[f"maps/rendering/{image_name}.png"] = picture
        if not plan["usable"] or any(view["triangles"] < 1000 for view in views):
            raise ValueError("Office reconstruction has insufficient original geometry")
        rendering_catalog[AREA] = dict(views[0], views=views)
        topdown_catalog[ROOM] = plan
        replacements = {
            f"maps/topdown/{ROOM}.png": plan_png,
            "maps/rendering/catalog.json": (json.dumps(rendering_catalog, separators=(",", ":")) + "\n").encode(),
            "maps/topdown/catalog.json": (json.dumps(topdown_catalog, separators=(",", ":")) + "\n").encode(),
        }
        output_path.parent.mkdir(parents=True, exist_ok=True)
        with zipfile.ZipFile(output_path, "w") as output:
            for item in package.infolist():
                if item.is_dir():
                    continue
                data = replacements.pop(item.filename, None)
                if item.filename in view_images:
                    data = view_images.pop(item.filename)
                output.writestr(item, package.read(item) if data is None else data)
            if replacements:
                raise ValueError(f"Missing office package entries: {sorted(replacements)}")
            for name, data in view_images.items():
                output.writestr(name, data, compress_type=zipfile.ZIP_DEFLATED)
    print(f"Rendered {len(groups)} placed office meshes; {len(room_triangles)} overhead triangles")
    print(f"Top down coverage {plan['coverage']:.1%}; 3D {len(views)} camera views")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("disc", type=pathlib.Path)
    parser.add_argument("package", type=pathlib.Path)
    parser.add_argument("output", type=pathlib.Path)
    args = parser.parse_args()
    enhance(args.disc, args.package, args.output)


if __name__ == "__main__":
    main()
