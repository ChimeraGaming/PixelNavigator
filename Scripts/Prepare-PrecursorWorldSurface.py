"""Bake the continuous top-down terrain from the extracted native level geometry."""

import argparse
from collections import defaultdict
from functools import lru_cache
from io import BytesIO
import json
import math
from pathlib import Path
import struct
import sys
from zipfile import ZIP_STORED, ZipFile


def parse_args():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("tracking_zip", type=Path)
    parser.add_argument("native_source", type=Path, help="Original Jak 1 GLB export directory")
    parser.add_argument("renderer_source", type=Path, help="Directory with render_jak_atlas.py and render-deps")
    parser.add_argument("output", type=Path)
    parser.add_argument("--scene", action="append", help="Restrict a development bake to the selected scenes")
    parser.add_argument("--preview", type=Path)
    parser.add_argument("--liquids", type=Path, help="Directory with extracted native PNJ3 liquid meshes")
    parser.add_argument("--cell", type=int, default=512)
    parser.add_argument("--edge", type=int, default=1024)
    return parser.parse_args()


def generate(args):
    sys.path[:0] = [str(args.renderer_source), str(args.renderer_source / "render-deps")]
    import numpy as np
    from PIL import Image
    from render_jak_atlas import Renderer, Scene

    insets = {"jungleb", "sunken", "sunkenb", "finalboss"}
    with ZipFile(args.tracking_zip) as pack:
        definitions = json.loads(pack.read("maps/atlas.json"))["scenes"]
    definitions = [
        scene for scene in definitions
        if scene["id"] not in insets and (not args.scene or scene["id"] in args.scene)
    ]
    if not definitions or (args.scene and set(args.scene) != {scene["id"] for scene in definitions}):
        raise ValueError("The requested scenes must be on the common world plane")
    if args.cell < 128 or args.edge < 128:
        raise ValueError("Invalid terrain tile size")

    class LiquidScene:
        def __init__(self, path):
            data = path.read_bytes()
            magic, *_, texture_count, part_count = struct.unpack_from("<4s6fII", data)
            if magic != b"PNJ3":
                raise ValueError(f"Invalid native liquid mesh: {path}")
            position = struct.calcsize("<4s6fII")
            self.textures = []
            self.arrays = []
            self.materials = []
            self.draws = []
            for _ in range(texture_count):
                size, = struct.unpack_from("<I", data, position)
                position += 4
                self.textures.append(data[position:position + size])
                position += size
            for _ in range(part_count):
                count, indices, texture, wrap_s, wrap_t, blend, cutoff, *factor = struct.unpack_from(
                    "<IIiIII5f", data, position)
                position += struct.calcsize("<IIiIII5f")
                vertices = np.frombuffer(data, dtype="<f4", count=count * 9, offset=position).reshape(-1, 9)
                position += vertices.nbytes
                triangles = np.frombuffer(data, dtype="<u4", count=indices, offset=position)
                position += triangles.nbytes
                # The far-ocean plane fills an entire rectangular scene extent.
                # Preserve localized water and effects without putting that plane over neighbors.
                if count == 4 and indices == 6 and texture < 0 and (np.all(vertices[:, 1] == 0)
                                                                  or np.all(vertices[:, 1] == -1)):
                    continue
                material = len(self.materials)
                pbr = {"baseColorFactor": factor}
                if texture >= 0:
                    pbr["baseColorTexture"] = {"index": (texture, wrap_s, wrap_t)}
                self.materials.append({
                    "pbrMetallicRoughness": pbr, "alphaMode": "BLEND" if blend else "MASK" if cutoff else "OPAQUE",
                    "alphaCutoff": cutoff,
                })
                first = len(self.arrays)
                self.arrays.extend((vertices[:, :3], vertices[:, 3:5], vertices[:, 5:]))
                attrs = {"POSITION": first, "TEXCOORD_0": first + 1, "COLOR_0": first + 2}
                self.draws.append((np.eye(4), "liquid", "liquid", {"material": material, "attributes": attrs}, triangles))
            if position != len(data):
                raise ValueError(f"Unexpected native liquid mesh length: {path}")

        def array(self, index):
            return self.arrays[index]

        def load_texture(self, index):
            texture, wrap_s, wrap_t = index
            with Image.open(BytesIO(self.textures[texture])) as image:
                return image.convert("RGBA"), {"wrapS": wrap_s, "wrapT": wrap_t}

    class WorldScene:
        def __init__(self):
            self.scenes = []
            self.materials = []
            self.parts = []
            self.draws = []

        def add(self, level, definition):
            scene_index = len(self.scenes)
            self.scenes.append(level)
            offset = len(self.materials)
            for original in level.materials or [{}]:
                material = original.copy()
                pbr = original.get("pbrMetallicRoughness", {}).copy()
                texture = pbr.get("baseColorTexture")
                if texture:
                    pbr["baseColorTexture"] = {**texture, "index": (scene_index, texture["index"])}
                material["pbrMetallicRoughness"] = pbr
                self.materials.append(material)

            for matrix, group, name, primitive, indices in level.draws:
                if any(word in group or word in name for word in ("skydome", "skysphere", "horizon")):
                    continue
                if definition["id"] == "rolling":
                    # Basin's flat outer grass is above the adjacent canyon in the
                    # export, but the game draws those two areas independently.
                    # Keep the canyon and Rock Village routes visible in the stitch.
                    matrix = matrix.copy()
                    matrix[1, 3] -= 1000
                coords = level.array(primitive["attributes"]["POSITION"])[np.unique(indices)]
                coords = coords @ matrix[:3, :3].T + matrix[:3, 3]
                low, high = coords.min(axis=0), coords.max(axis=0)
                # Native scene bounds identify playable terrain. Keep a collar for scenery
                # and clip long backdrop polygons before they cover neighboring areas.
                x1, z1, x2, z2 = definition["boundsXZ"]
                domain = (x1 - 12, z1 - 12, x2 + 12, z2 + 12)
                left, top = max(low[0], domain[0]), max(low[2], domain[1])
                right, bottom = min(high[0], domain[2]), min(high[2], domain[3])
                if left >= right or top >= bottom:
                    continue
                remapped = {
                    **primitive,
                    "material": offset + primitive.get("material", 0),
                    "attributes": {key: (scene_index, val) for key, val in primitive["attributes"].items()},
                }
                self.parts.append(((left, top, right, bottom), float(low[1]), float(high[1]),
                                   (matrix, group, name, remapped, indices), domain))

        def array(self, index):
            scene, accessor = index
            return self.scenes[scene].array(accessor)

        @lru_cache(maxsize=192)
        def load_texture(self, index):
            scene, texture = index
            return self.scenes[scene].load_texture(texture)

    class ClippedContext:
        """Supply a source-level clip for each draw to the existing atlas renderer."""
        def __init__(self, original):
            self.original = original
            self.clips = iter(())

        def __getattr__(self, name):
            return getattr(self.original, name)

        @property
        def depth_func(self):
            return self.original.depth_func

        @depth_func.setter
        def depth_func(self, value):
            self.original.depth_func = value

        @property
        def blend_func(self):
            return self.original.blend_func

        @blend_func.setter
        def blend_func(self, value):
            self.original.blend_func = value

        def vertex_array(self, *values, **options):
            self.original.scissor = next(self.clips)
            return self.original.vertex_array(*values, **options)

    world = WorldScene()
    for scene in definitions:
        name = scene["id"]
        world.add(Scene(args.native_source / "levels" / name / (name + "-background.glb")), scene)
        if args.liquids and (liquid := args.liquids / (name + ".pnj3")).is_file():
            world.add(LiquidScene(liquid), scene)

    cells = defaultdict(list)
    cell = args.cell
    for part in world.parts:
        left, top, right, bottom = part[0]
        for row in range(int(top // cell), int(bottom // cell) + 1):
            for col in range(int(left // cell), int(right // cell) + 1):
                cells[col, row].append(part)
    if not cells:
        raise ValueError("No native terrain was found")

    renderer = Renderer()
    renderer.ctx = ClippedContext(renderer.ctx)
    covered = [scene["id"] for scene in definitions]
    tiles = []
    args.output.parent.mkdir(parents=True, exist_ok=True)
    preview_parts = []
    with ZipFile(args.output, "w", ZIP_STORED) as archive:
        for (col, row), parts in sorted(cells.items(), key=lambda item: (item[0][1], item[0][0])):
            left, top = col * cell, row * cell
            world.draws = [part[3] for part in parts]
            low = np.array((left, min(part[1] for part in parts) - 1, top), dtype=np.float32)
            high = np.array((left + cell, max(part[2] for part in parts) + 1, top + cell), dtype=np.float32)
            def scissor(domain):
                x1, z1, x2, z2 = domain
                pixels = args.edge / cell
                a = max(0, math.floor((x1 - left) * pixels))
                b = max(0, math.floor((z1 - top) * pixels))
                c = min(args.edge, math.ceil((x2 - left) * pixels))
                d = min(args.edge, math.ceil((z2 - top) * pixels))
                return a, args.edge - d, max(0, c - a), max(0, d - b)

            ordered = sorted(parts, key=lambda part: world.materials[part[3][3]["material"]].get("alphaMode") == "BLEND")
            renderer.ctx.clips = iter(scissor(part[4]) for part in ordered)
            renderer.ctx.original.scissor = None
            image, triangles, _ = renderer.render(world, low, high, args.edge)
            box = image.getchannel("A").getbbox()
            if box is None:
                continue
            image = image.crop(box)
            scale = cell / args.edge
            x1, z1, x2, z2 = box
            name = f"terrain-{col}-{row}"
            path = name + ".webp"
            bounds = [left + x1 * scale, top + z1 * scale, left + x2 * scale, top + z2 * scale]
            with BytesIO() as data:
                image.save(data, format="WEBP", quality=92, method=4)
                archive.writestr(path, data.getvalue())
            tiles.append({"id": name, "image": path, "boundsXZ": bounds})
            if args.preview:
                preview_parts.append((col * args.edge + x1, row * args.edge + z1, image))
            print(name, image.size, triangles, flush=True)
        archive.writestr("index.json", json.dumps({"covered": covered, "tiles": tiles}, separators=(",", ":")))

    if args.preview:
        x0 = min(x for x, _, _ in preview_parts)
        y0 = min(y for _, y, _ in preview_parts)
        width = max(x + image.width for x, _, image in preview_parts) - x0
        height = max(y + image.height for _, y, image in preview_parts) - y0
        background = Image.new("RGBA", (width, height), (2, 7, 17, 255))
        for x, y, image in preview_parts:
            background.alpha_composite(image, (x - x0, y - y0))
        background.thumbnail((1920, 1600), Image.Resampling.LANCZOS)
        background.save(args.preview)
    print(f"{len(covered)} scenes, {len(tiles)} tiles, {args.output.stat().st_size} bytes")


if __name__ == "__main__":
    generate(parse_args())
