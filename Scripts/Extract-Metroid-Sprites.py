"""Extract original Fusion OAM frames, animation tables and sprite definitions."""
import argparse
import base64
import hashlib
import json
import re
import struct
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
parser = argparse.ArgumentParser()
parser.add_argument('rom', type=Path)
parser.add_argument('info', type=Path, help='mf-zm-info json/mf directory')
parser.add_argument('source', type=Path, help='mf decompilation directory')
args = parser.parse_args()
rom = args.rom.read_bytes()
assert rom[0xac:0xb0] == b'AMTE' and rom[0xbc] == 0
data = json.loads((args.info / 'data.json').read_text())
by_name = {entry['name']: entry for entry in data}

def address(entry):
    value = entry.get('addr', {}).get('U')
    return value if isinstance(value, int) else None

def frame(pointer):
    offset = pointer - 0x08000000
    assert 0 <= offset < len(rom) - 2, hex(pointer)
    count = struct.unpack_from('<H', rom, offset)[0] & 255
    assert count <= 128, (hex(pointer), count)
    return [list(struct.unpack_from('<HHH', rom, offset + 2 + index * 6)) for index in range(count)]

frames = {}
animations = {}
for entry in data:
    offset = address(entry)
    if offset is None:
        continue
    if entry.get('cat') == 'oam_frame':
        frames[str(offset + 0x08000000)] = frame(offset + 0x08000000)
    elif entry['type'] == 'const u16' and entry['name'].startswith('sArmCannonOam_'):
        # One retail crouching frame lacks its OAM header and is not drawn by the game.
        count = struct.unpack_from('<H', rom, offset)[0] & 255
        frames[str(offset + 0x08000000)] = frame(offset + 0x08000000) if count <= 128 else []
    elif entry['type'] == 'const struct SamusAnimData':
        for index in range(entry.get('count', 1)):
            pointer = struct.unpack_from('<I', rom, offset + index * 16 + 8)[0]
            if pointer:
                frames[str(pointer)] = frame(pointer)
    elif entry['type'] == 'const struct FrameData':
        count = entry.get('count', 1)
        if not isinstance(count, int):
            continue
        pointers = []
        for index in range(count):
            pointer, duration = struct.unpack_from('<II', rom, offset + index * 8)
            if not pointer or not duration:
                break
            frames[str(pointer)] = frame(pointer)
            pointers.append(pointer)
        animations[str(offset + 0x08000000)] = pointers
# The empty body pose is used while Samus is temporarily hidden.
frames[str(address(by_name['sSamusOam_Empty']) + 0x08000000)] = []

def definitions(enum_name, prefix, stats_name, stride):
    header = (args.source / 'include/constants/sprite.h').read_text()
    body = header.split('enum ' + enum_name + ' {', 1)[1].split('};', 1)[0]
    names = re.findall(r'\b' + prefix + r'([A-Z0-9_]+)\s*,', body)
    offset = address(by_name[stats_name])
    result = []
    for index, name in enumerate(names):
        hp, damage, reduction, weakness = struct.unpack_from('<4H', rom, offset + index * stride)
        result.append(dict(name=name.replace('_', ' ').title(), maxHp=hp, damage=damage, weakness=weakness))
    return result

graphics = {}
for entry in data:
    offset = address(entry)
    count = entry.get('count')
    if offset is not None and isinstance(count, int) and entry['type'] == 'const u8' and entry['name'].startswith(('sSamusGfx_', 'sArmCannonGfx_')):
        graphics[str(offset + 0x08000000)] = base64.b64encode(rom[offset:offset + count]).decode('ascii')
particle_source = (args.source / 'src/particle.c').read_text()
particle_header = (args.source / 'include/constants/particle.h').read_text()
particle_names = re.findall(r'\bPE_[A-Z0-9_a-z]+\s*,', particle_header.split('enum ParticleId {')[1].split('};')[0])
particles = {}
for index, name in enumerate(particle_names):
    name = name.strip(' ,\n')
    match = re.search(r'\[' + name + r'\]\s*=\s*(\w+)', particle_source)
    if not match:
        continue
    body = particle_source.split('void ' + match[1] + '(void)', 1)[1].split('\nvoid ', 1)[0]
    tables = list(dict.fromkeys(re.findall(r'ParticleUpdateAnimation\((\w+)\)', body)))
    particles[str(index)] = [address(by_name[table]) + 0x08000000 for table in tables]
package = ROOT / 'Maps/GBA/metroid/metroid_fusion/usa/metroid_fusion_maps_usa_part01.zip'
with zipfile.ZipFile(package) as archive:
    contents = {name: archive.read(name) for name in archive.namelist()}
rooms = json.loads(contents['rooms/manifest.json'])['rooms']
palettes = {}
common = address(by_name['sCommonTilesPal'])
tilesets = address(by_name['sTilesetEntries'])
for room in rooms:
    pointer = struct.unpack_from('<I', rom, tilesets + room['tileset'] * 20 + 4)[0] - 0x08000000
    assert 0 <= pointer <= len(rom) - 448
    palette = bytearray(512)
    palette[64:] = rom[pointer:pointer + 448]
    palette[:96] = rom[common:common + 96]
    palette[:2] = b'\x00\x00'
    palettes[f'{room["area"]}:{room["room"]}'] = base64.b64encode(palette).decode('ascii')
catalog = dict(format=1, romSha256=hashlib.sha256(rom).hexdigest(), frames=frames, animations=animations,
               roomPalettes=palettes,
               samusGraphics=graphics, particles=particles,
               primary=definitions('PrimarySpriteId', 'PSPRITE_', 'sPrimarySpriteStats', 14),
               secondary=definitions('SecondarySpriteId', 'SSPRITE_', 'sSecondarySpriteStats', 8))
target = ROOT / 'Assets/app-assets/games/metroid_fusion/sprites/catalog.json'
target.parent.mkdir(parents=True, exist_ok=True)
target.write_text(json.dumps(catalog, separators=(',', ':')), encoding='utf-8')
contents['sprites/catalog.json'] = target.read_bytes()
replacement = package.with_suffix('.tmp')
with zipfile.ZipFile(replacement, 'w', zipfile.ZIP_DEFLATED, compresslevel=9) as archive:
    for name, content in contents.items():
        archive.writestr(name, content)
with zipfile.ZipFile(replacement) as archive:
    assert archive.testzip() is None
replacement.replace(package)
manifest = ROOT / 'Scripts/bundled-maps.json'
groups = json.loads(manifest.read_text(encoding='utf-8-sig'))
next(group for group in groups if group['game'] == 'metroid_fusion')['entries'] = sorted(contents)
manifest.write_text(json.dumps(groups, separators=(',', ':')), encoding='utf-8')
print(f'{len(frames)} original OAM frames, {len(animations)} animation tables, {len(catalog["primary"])} primary and {len(catalog["secondary"])} secondary sprite definitions packaged')
