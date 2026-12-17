"""Recover the complete native Mariomon Anniversary trainer-card star."""
import argparse
import hashlib
import io
import json
import struct
from importlib.machinery import SourceFileLoader
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]


def recover(rom_path, package_path):
    rom = rom_path.read_bytes()
    if hashlib.md5(rom).hexdigest() != '0b1ea12c364366c69b0393e74bff864a':
        raise ValueError('Only the verified Mariomon v1.5.1 Anniversary ROM is supported')
    if struct.unpack_from('<IHH', rom, 0x3E57A8) != (0x083E561C, 512, 10):
        raise ValueError('Native star sprite sheet identity changed')
    if struct.unpack_from('<IH', rom, 0x3E57B0) != (0x083E50BC, 5):
        raise ValueError('Native star palette identity changed')
    graphics = SourceFileLoader('mariomon_star_graphics', str(ROOT/'Scripts/extract_unbound_menu_assets.py')).load_module()
    tiles = graphics.decompress(rom, 0x3E561C)
    if len(tiles) != 512:
        raise ValueError('Expected four original 16 by 16 animation frames')
    palette = graphics.colors(rom[0x3E50BC:0x3E50DC])
    star = graphics.sprite(tiles, palette, 16, 16)
    strip = Image.new('RGBA', (128, 16))
    for index in range(8):
        strip.paste(star, (index*16, 0))
    buffer = io.BytesIO()
    strip.save(buffer, format='PNG', optimize=True)
    report = {'romMd5': hashlib.md5(rom).hexdigest(), 'graphics': 0x3E561C,
              'palette': 0x3E50BC, 'frameBytes': 128, 'frames': 4,
              'displayedFrame': 0, 'cellWidth': 16, 'count': 8,
              'transparentIndex': 0, 'flags': list(range(0x867, 0x86F)),
              'graphicsSha256': hashlib.sha256(tiles).hexdigest()}
    replacements = {'hud/badges.png': buffer.getvalue(),
                    'hud/badges-extraction.json': json.dumps(report, indent=2).encode()}
    temporary = package_path.with_suffix('.zip.tmp')
    unchanged = {}
    with ZipFile(package_path) as source, ZipFile(temporary, 'w', ZIP_DEFLATED, compresslevel=6) as output:
        for info in source.infolist():
            data = replacements.pop(info.filename, None)
            if data is None:
                data = source.read(info.filename)
                unchanged[info.filename] = hashlib.sha256(data).hexdigest()
            output.writestr(info, data)
        for name, data in replacements.items():
            output.writestr(name, data)
    with ZipFile(temporary) as output:
        if output.testzip() is not None:
            raise ValueError('Mariomon package integrity check failed')
        for name, digest in unchanged.items():
            if hashlib.sha256(output.read(name)).hexdigest() != digest:
                raise ValueError('An unrelated Mariomon entry changed')
        for name in ['hud/badges.png', 'hud/badges-extraction.json']:
            target = ROOT/'Assets/app-assets/games/mariomon'/name
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_bytes(output.read(name))
    temporary.replace(package_path)
    print(json.dumps({'stars': 8, 'completeFrame': '16x16', 'unchangedEntries': len(unchanged)}))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--rom', type=Path, required=True)
    parser.add_argument('--package', type=Path, required=True)
    args = parser.parse_args()
    recover(args.rom, args.package)
