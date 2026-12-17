"""Extract original idle directions and identifying palettes for field party banks."""
import argparse
import json
import struct
from pathlib import Path
from PIL import Image


def word(data, at):
    return struct.unpack_from('<I', data, at)[0]


def decompress(data):
    target = word(data, 0)
    pos, out = 6, bytearray()
    while pos < len(data):
        token = data[pos]
        pos += 1
        if token == 255:
            break
        if token & 16:
            length = 32 - (token & 31)
            if length == 16:
                length += data[pos]
                pos += 1
            out.extend(data[pos:pos + length])
            pos += length
        else:
            offset = ((token & 224) << 3 | data[pos]) - 2048
            pos += 1
            length = (token & 15) + 3
            if token & 15 == 15:
                length += data[pos]
                pos += 1
            for _ in range(length):
                out.append(out[len(out) + offset])
    assert len(out) == target
    return bytes(out)


def idle(bank, direction):
    images, palette, animations, _ = struct.unpack_from('<4I', bank)
    at = images + word(bank, images)
    width, height, flags = struct.unpack_from('<HHI', bank, at)
    assert flags == 0
    raw = bank[at + 8:at + 8 + width * height * 2]
    colors = []
    for index, color in enumerate(struct.unpack_from('<16H', bank, palette + 4)):
        colors.append(((color & 31) * 255 // 31, ((color >> 5) & 31) * 255 // 31,
                       ((color >> 10) & 31) * 255 // 31, 255 if index else 0))
    atlas = Image.new('RGBA', (width * 4, height))
    atlas.putdata([colors[(raw[i // 2] >> (4 * (i & 1))) & 15] for i in range(width * 4 * height)])
    a = animations + word(bank, animations + min(direction, 8 - direction) * 4)
    frames = a + 2 + bank[a + 1] * 2
    frame = frames + struct.unpack_from('<H', bank, frames)[0]
    image = Image.new('RGBA', (128, 128))
    for index in range(bank[frame]):
        x, y, u, v, w, h, flags = struct.unpack_from('<bb5B', bank, frame + 1 + index * 7)
        assert u + w <= atlas.width and v + h <= atlas.height
        image.alpha_composite(atlas.crop((u, v, u + w, v + h)), (64 + x, 96 + y))
    image = image.crop(image.getbbox())
    if direction > 4:
        image = image.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
    return image


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--iso', type=Path, required=True)
    parser.add_argument('--files', type=Path, required=True)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    files = json.loads(args.files.read_text())
    args.output.mkdir(parents=True, exist_ok=True)
    palettes = {}
    groups = {'012': ['ryu', 'nina', 'cray'], '034': ['ryu', 'scias', 'ursula'],
              '025': ['ryu', 'cray', 'ershin'], '6FF': ['fou_lu']}
    with args.iso.open('rb') as iso:
        for group, names in groups.items():
            entry = next(f for f in files if f'/PL{group}.EMI;' in f['name'])
            iso.seek(entry['lba'] * 2048)
            emi = iso.read(entry['size'])
            cursor = 2048
            for index in range(word(emi, 0)):
                size, dest, first, flags = struct.unpack_from('<4I', emi, 16 + index * 16)
                payload = emi[cursor:cursor + size]
                cursor += (size + 2047) // 2048 * 2048
                if dest != 0x80083800:
                    continue
                decoded = decompress(payload) if flags & 65535 == 1 else payload
                assert word(decoded, 0) // 4 == len(names)
                for bank_index, name in enumerate(names):
                    if name in palettes:
                        continue
                    base = word(decoded, bank_index * 4)
                    bank = decoded[base:]
                    palette = word(bank, 4)
                    palettes[name] = bank[palette + 4:palette + 36].hex()
                    for direction in range(8):
                        idle(bank, direction).save(args.output / f'player_{name}_{direction}.png')
                    print(name, f'PL{group}', palettes[name])
    assert len(palettes) == 7
    (args.output / 'party-palettes.json').write_text(json.dumps(palettes, indent=2) + '\n')


if __name__ == '__main__':
    main()
