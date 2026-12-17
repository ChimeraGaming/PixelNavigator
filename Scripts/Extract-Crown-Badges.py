"""Recover Crown Beta 1 v9's ten original trainer-card badge pictures."""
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
TABLE = 0x1BCF0C4
PALETTE = 0x1B881A8
FLAGS = [0x820, 0x821, 0x822, 0x823, 0x824, 0x825, 0x826, 0x827, 0x969, 0x96A]


def recover(rom_path, package_path):
    rom = rom_path.read_bytes()
    if hashlib.md5(rom).hexdigest() != '2f344190e3c288fea360fa3e13f2c614':
        raise ValueError('Only the verified Crown Beta 1 v9 cartridge is supported')
    for at, value in [(0x124D0A8, 0x08000000 + PALETTE), (0x124D0BC, 0x08000000 + TABLE)]:
        if struct.unpack_from('<I', rom, at)[0] != value:
            raise ValueError('Native badge loader differs from the verified cartridge')
    graphics = SourceFileLoader('crown_badge_graphics', str(ROOT/'Scripts/extract_unbound_menu_assets.py')).load_module()
    colors = graphics.colors(rom[PALETTE:PALETTE+32])
    sheet = Image.new('RGBA', (320, 32))
    records = []
    for index, expected_flag in enumerate(FLAGS):
        tag, flag, pointer = struct.unpack_from('<HHI', rom, TABLE+index*8)
        if flag != expected_flag or tag != 0xFFF0+index:
            raise ValueError('Native badge identity differs from the verified table')
        at = pointer-0x08000000
        pixels = graphics.decompress(rom, at)
        if len(pixels) != 512:
            raise ValueError('Expected original 32 by 32 badge picture')
        sheet.paste(graphics.sprite(pixels, colors, 32, 32), (index*32, 0))
        records.append({'id': index, 'flag': flag, 'spriteTag': tag, 'graphics': at,
                        'graphicsSha256': hashlib.sha256(pixels).hexdigest()})
    buffer = io.BytesIO()
    sheet.save(buffer, format='PNG', optimize=True)
    replacements = {'hud/badges.png': buffer.getvalue(), 'hud/badges-extraction.json':
                    json.dumps({'romMd5': hashlib.md5(rom).hexdigest(), 'table': TABLE,
                                'palette': PALETTE, 'width': 32, 'height': 32,
                                'records': records}, indent=2).encode()}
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
            raise ValueError('Crown package integrity check failed')
        for name, digest in unchanged.items():
            if hashlib.sha256(output.read(name)).hexdigest() != digest:
                raise ValueError('Unrelated Crown entry changed')
        for name in ['hud/badges.png', 'hud/badges-extraction.json']:
            target = ROOT/'Assets/app-assets/games/pokemon_crown'/name
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_bytes(output.read(name))
    temporary.replace(package_path)
    print(json.dumps({'badges': len(records), 'flags': FLAGS, 'unchangedEntries': len(unchanged),
                      'packageSha256': hashlib.sha256(package_path.read_bytes()).hexdigest()}))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--rom', type=Path, required=True)
    parser.add_argument('--package', type=Path, required=True)
    args = parser.parse_args()
    recover(args.rom, args.package)
