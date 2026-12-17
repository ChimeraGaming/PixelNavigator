"""Extract selected original battle poses from BPLAYER sprite banks."""
import argparse
import struct
from pathlib import Path
from PIL import Image


def u32(data, at):
    return struct.unpack_from('<I', data, at)[0]


def texture(data, at):
    width, height = struct.unpack_from('<HH', data, at)
    size = u32(data, at + 8)
    assert size == width * height * 2
    ring = bytearray(512)
    write = 494
    pos = at + 12
    out = bytearray()
    while len(out) < size:
        flags = data[pos]
        pos += 1
        for bit in range(8):
            if flags & (1 << bit):
                values = bytes([data[pos]])
                pos += 1
                for value in values:
                    out.append(value)
                    ring[write] = value
                    write = (write + 1) & 511
            else:
                a, b = data[pos:pos + 2]
                pos += 2
                ref = (a | ((b & 0xf0) << 4)) & 511
                for index in range((b & 15) + 3):
                    value = ring[(ref + index) & 511]
                    out.append(value)
                    ring[write] = value
                    write = (write + 1) & 511
            if len(out) >= size:
                break
    return bytes(out[:size]), width * 4, height


def first_pose(data, animation=0):
    images, palettes, animations, texture_lookup = struct.unpack_from('<4I', data)
    image_id = data[texture_lookup + animation]
    assert image_id < u32(data, images) // 4
    page = images + u32(data, images + image_id * 4)
    pixels, width, height = texture(data, page)
    colors = []
    for index in range(16):
        color = struct.unpack_from('<H', data, palettes + 4 + index * 2)[0]
        colors.append(((color & 31) * 255 // 31, ((color >> 5) & 31) * 255 // 31,
                       ((color >> 10) & 31) * 255 // 31, 255 if index else 0))
    atlas = Image.new('RGBA', (width, height))
    atlas.putdata([colors[(pixels[i // 2] >> (4 * (i & 1))) & 15] for i in range(width * height)])
    assert animation < u32(data, animations) // 4
    anim = animations + u32(data, animations + animation * 4)
    frames = anim + 2 + data[anim + 1] * 2
    frame = frames + struct.unpack_from('<H', data, frames)[0]
    image = Image.new('RGBA', (128, 128))
    for index in range(data[frame]):
        x, y, u, v, w, h, flags = struct.unpack_from('<bb5B', data, frame + 1 + index * 7)
        assert u + w <= width and v + h <= height
        piece = atlas.crop((u, v, u + w, v + h))
        if flags & 64:
            piece = piece.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
        if flags & 128:
            piece = piece.transpose(Image.Transpose.FLIP_TOP_BOTTOM)
        image.alpha_composite(piece, (64 + x, 96 + y))
    bounds = image.getbbox()
    assert bounds and bounds[2] - bounds[0] > 15 and bounds[3] - bounds[1] > 20
    return image.crop(bounds)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--banks', type=Path, required=True)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    for index, name in enumerate(['ryu', 'nina', 'cray', 'scias', 'ursula', 'ershin', 'fou_lu']):
        # Nina and Cray use their original standing ready poses.
        animation = 5 if name in ('nina', 'cray') else 0
        image = first_pose((args.banks / f'BPL{index:02}-bank.bin').read_bytes(), animation)
        image.save(args.output / f'{name}.png')
        print(name, image.size)


if __name__ == '__main__':
    main()
