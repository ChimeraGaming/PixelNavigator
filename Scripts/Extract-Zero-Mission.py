"""Extract USA Rev0 Zero Mission rooms and native animation programs from the ROM."""
import argparse
import base64
import hashlib
import io
import json
import re
import struct
import sys
import zipfile
from pathlib import Path
import numpy as np
from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
parser = argparse.ArgumentParser()
parser.add_argument('rom', type=Path)
parser.add_argument('info', type=Path, help='mf-zm-info json/zm directory')
parser.add_argument('source', type=Path, help='Zero Mission decompilation directory')
parser.add_argument('--catalog-only', action='store_true')
args = parser.parse_args()
rom = args.rom.read_bytes()
assert hashlib.sha256(rom).hexdigest() == 'fc94f65380b65b870a30b9b04b39cca1dc63d6e46a4a373d3904adc0912ebc37'
sys.path.insert(0, str(args.info.parent.parent / 'tools'))
from compress import decomp_lz77, decomp_rle
data = json.loads((args.info / 'data.json').read_text())
entries = {e['name']: e for e in data}
enums = {e['name'].rstrip('_'): e['vals'] for e in json.loads((args.info / 'enums.json').read_text())}
def at(name): return entries[name]['addr']['U']
def pointer(offset): return struct.unpack_from('<I', rom, offset)[0] - 0x08000000
def b64(value): return base64.b64encode(value).decode('ascii')
frames, animations, graphics, particles = {}, {}, {}, {}
def frame(address):
    if 0x03000000 <= address < 0x03008000: return
    offset = address - 0x08000000
    assert 0 <= offset < len(rom) - 2, hex(address)
    count = struct.unpack_from('<H', rom, offset)[0] & 255
    assert count <= 128, (hex(address), count)
    frames[str(address)] = [list(struct.unpack_from('<3H', rom, offset + 2 + n * 6)) for n in range(count)]
for entry in data:
    offset = entry.get('addr', {}).get('U')
    if not isinstance(offset, int): continue
    address, kind, count = offset + 0x08000000, entry['type'], entry.get('count', 1)
    if entry.get('cat') == 'oam_frame' or (kind == 'const u16' and entry['name'].startswith(('sSamusOam_', 'sSamusArmCannonOam_', 'sArmCannonOam_'))):
        frame(address)
    elif kind in ('const struct SamusAnimationData', 'const struct SamusEffectAnimationData'):
        stride, field = (16, 8) if kind == 'const struct SamusAnimationData' else (12, 4)
        for n in range(count if isinstance(count, int) else 1):
            p = pointer(offset + n * stride + field) + 0x08000000
            if p != 0: frame(p)
    elif kind == 'const struct FrameData' and isinstance(count, int):
        pointers = []
        for n in range(count):
            p, duration = struct.unpack_from('<2I', rom, offset + n * 8)
            if not p or not duration: break
            frame(p); pointers.append(p)
        animations[str(address)] = pointers
    if kind == 'const u8' and isinstance(count, int) and entry['name'].startswith(('sSamusGfx_', 'sArmCannonGfx_', 'sScrew', 'sSpeedboost', 'sShinespark')):
        graphics[str(address)] = b64(rom[offset:offset + count])
def definitions(enum, stats):
    result = []
    for entry in enums[enum]:
        n, name = entry['val'], entry['name'].split('_', 1)[1]
        if n >= entries[stats]['count']: continue
        hp, damage, weakness = struct.unpack_from('<3H', rom, at(stats) + n * 18)
        item = (enum == 'PrimarySprite' and (name.endswith('_DROP') or name in ['MORPH_BALL', 'MULTIPLE_LARGE_ENERGY', 'CHARGE_BEAM', 'POWER_GRIP', 'GRAVITY_SUIT', 'SPACE_JUMP', 'PLASMA_BEAM'])) or (enum == 'SecondarySprite' and name == 'CHOZO_BALL')
        result.append(dict(name=name.replace('_', ' ').title(), maxHp=hp, damage=damage, weakness=weakness, item=item))
    return result
particle_source = (args.source / 'src/particle.c').read_text()
for entry in enums['ParticleEffectId']:
    match = re.search(r'\[' + entry['name'] + r'\]\s*=\s*(\w+)', particle_source)
    if not match: continue
    body = particle_source.split('void ' + match[1] + '(struct ParticleEffect*', 1)[-1].split('\nvoid ', 1)[0]
    tables = list(dict.fromkeys(re.findall(r'ParticleUpdateAnimation\(pParticle,\s*(\w+)\)', body)))
    particles[str(entry['val'])] = [at(name) + 0x08000000 for name in tables if name in entries]

contents, rooms, tilesets = {}, [], {}
package = ROOT / 'Maps/GBA/metroid/metroid_zero_mission/usa-rev0/metroid_zero_mission_maps_usa_rev0_part01.zip'
if args.catalog_only:
    with zipfile.ZipFile(package) as archive: contents = {name: archive.read(name) for name in archive.namelist()}
    rooms = json.loads(contents['rooms/manifest.json'])['rooms']
def png(name, image):
    out = io.BytesIO(); image.save(out, 'PNG'); contents[name] = out.getvalue()
def tile_image(gfx, pal, value, base=0x4000):
    offset = base + (value & 1023) * 32
    raw = np.frombuffer(gfx[offset:offset + 32], dtype=np.uint8).reshape(8, 4)
    colors = np.empty((8, 8), dtype=np.uint8)
    colors[:, ::2], colors[:, 1::2] = raw & 15, raw >> 4
    rgba = pal[((value >> 12) & 15) * 16 + colors].copy()
    rgba[colors == 0, 3] = 0
    if value & 0x400: rgba = rgba[:, ::-1]
    if value & 0x800: rgba = rgba[::-1]
    return Image.fromarray(rgba)
def tileset(n, mothership):
    key = f'{n}_{int(mothership)}'
    if key in tilesets: return tilesets[key]
    offset = at('sTilesetEntries') + n * 20
    gfx = bytearray(0x10000)
    block = decomp_lz77(rom, pointer(offset))[0]; gfx[0x5800:0x5800 + len(block)] = block
    common = 'sCommonTilesMothershipGfx' if mothership else 'sCommonTilesGfx'
    start = at(common); gfx[0x4800:0x5800] = rom[start:start + 0x1000]
    block = decomp_lz77(rom, pointer(offset + 8))[0]; gfx[0xfde0 - len(block):0xfde0] = block
    # Animated graphics are loaded separately from the compressed tileset.
    animated = at('sAnimatedTilesetEntries') + rom[offset + 16] * 48
    for slot in range(16):
        entry = at('sAnimatedGraphicsEntries') + rom[animated + slot * 3] * 8
        kind, _, count = rom[entry:entry + 3]
        phase = count - 1 if kind in (3, 6) else 0
        start = pointer(entry + 4) + phase * 128
        pixels = rom[start:start + 128]
        assert len(pixels) == 128
        gfx[0x4000 + slot * 128:0x4080 + slot * 128] = pixels
        if slot >= 12:
            target = 0xff60 - (15 - slot) * 128
            gfx[target:target + 128] = pixels
    for tank in range(4):
        start = at('sAnimatedTankGfx') + tank * 512
        target = 0x4820 + tank * 128
        gfx[target:target + 128] = rom[start:start + 128]
    rawpal = bytearray(512)
    start = pointer(offset + 4); rawpal[96:] = rom[start + 32:start + 448]
    start = at('sCommonTilesMotherShipPal' if mothership else 'sCommonTilesPal')
    rawpal[2:96] = rom[start + 2:start + 96]
    colors = np.frombuffer(rawpal, dtype='<u2').astype(np.uint32)
    pal = np.array([(colors & 31) * 255 // 31, (colors >> 5 & 31) * 255 // 31, (colors >> 10 & 31) * 255 // 31, np.full(256, 255)]).T.astype(np.uint8)
    start = pointer(offset + 12)
    values = np.frombuffer(rom[start + 2:start + 2 + 8192], dtype='<u2')
    atlas = Image.new('RGBA', (512, 512))
    for index in range(1024):
        for part in range(4): atlas.paste(tile_image(gfx, pal, int(values[index * 4 + part])), ((index % 32) * 16 + (part % 2) * 8, (index // 32) * 16 + (part // 2) * 8))
    png(f'tilesets/{key}.png', atlas)
    tilesets[key] = gfx, pal, atlas
    return tilesets[key]
def rle(address):
    width, height = rom[address:address + 2]
    block = decomp_rle(rom, address + 2)[0]
    assert len(block) == width * height * 2
    return width, height, block
def layer(block, width, height, atlas):
    image = Image.new('RGBA', (width * 16, height * 16))
    for index, (value,) in enumerate(struct.iter_unpack('<H', block)):
        assert value < 1024, value
        x, y = value % 32 * 16, value // 32 * 16
        image.paste(atlas.crop((x, y, x + 16, y + 16)), (index % width * 16, index // width * 16))
    return image
def backdrop(address, prop, gfx, pal):
    size = rom[address]; width = 64 if size & 1 else 32; height = 64 if size & 2 else 32
    values = np.frombuffer(decomp_lz77(rom, address + 4)[0], dtype='<u2')
    image = Image.new('RGBA', (width * 8, height * 8))
    for y in range(height):
        for x in range(width):
            index = (y // 32 * (width // 32) + x // 32) * 1024 + y % 32 * 32 + x % 32
            image.paste(tile_image(gfx, pal, int(values[index]), 0x8000), (x * 8, y * 8))
    return image
for area, name in ([] if args.catalog_only else enumerate(['Brinstar', 'Kraid', 'Norfair', 'Ridley', 'Tourian', 'Crateria', 'Chozodia'])):
    entry = entries[f's{name}RoomEntries']
    for room in range(entry['count']):
        offset = at(entry['name']) + room * 60
        ts = rom[offset]; bg = list(rom[offset + 1:offset + 5]); mothership = area == 6 and room >= 49
        # Door variants use the same authored foreground palettes; no live light/fade palette is applied.
        gfx, pal, atlas = tileset(ts, mothership)
        tileset(ts, not mothership)
        w, h, block = rle(pointer(offset + 12)); width, height = w * 16, h * 16
        underlay = Image.new('RGBA', (width, height), (0, 0, 0, 255))
        image = backdrop(pointer(offset + 24), bg[3], gfx, pal)
        for y in range(0, height, image.height):
            for x in range(0, width, image.width): underlay.alpha_composite(image, (x, y))
        if bg[2] & 16:
            bw, bh, bb = rle(pointer(offset + 16)); underlay.alpha_composite(layer(bb, bw, bh, atlas), (0, 0))
        image = underlay.copy(); image.alpha_composite(layer(block, w, h, atlas))
        overlay = Image.new('RGBA', (width, height))
        if bg[0] & 16:
            bw, bh, bb = rle(pointer(offset + 8)); overlay.alpha_composite(layer(bb, bw, bh, atlas)); image.alpha_composite(overlay)
        elif bg[0] & 64 and bg[0] != 0x45:
            front = backdrop(pointer(offset + 8), bg[0], gfx, pal)
            for y in range(0, height, front.height):
                for x in range(0, width, front.width): overlay.alpha_composite(front, (x, y))
            image.alpha_composite(overlay)
        key = f'{area}_{room}'
        png(f'rooms/{key}.png', image); png(f'rooms/{key}_under.png', underlay); png(f'rooms/{key}_over.png', overlay)
        contents[f'rooms/{key}.bin'] = block
        rooms.append(dict(area=area, room=room, name=name, width=width, height=height, tileset=f'{ts}_{int(mothership)}', mapX=rom[offset+53], mapY=rom[offset+54]))
    print(name, entry['count'], flush=True)
catalog = dict(game='metroid_zero_mission', sha256=hashlib.sha256(rom).hexdigest(), frames=frames, animations=animations, samusGraphics=graphics, particles=particles,
               shotTables={name: at(name) + 0x08000000 for name in ['sNormalBeamOam_Horizontal', 'sNormalBeamOam_Vertical', 'sNormalBeamOam_Diagonal']},
               primary=definitions('PrimarySprite', 'sPrimarySpriteStats'), secondary=definitions('SecondarySprite', 'sSecondarySpriteStats'))
contents['sprites/catalog.json'] = json.dumps(catalog, separators=(',', ':')).encode()
contents['rooms/manifest.json'] = json.dumps(dict(rooms=rooms), separators=(',', ':')).encode()
package = ROOT / 'Maps/GBA/metroid/metroid_zero_mission/usa-rev0/metroid_zero_mission_maps_usa_rev0_part01.zip'
package.parent.mkdir(parents=True, exist_ok=True)
with zipfile.ZipFile(package, 'w', zipfile.ZIP_DEFLATED, compresslevel=9) as archive:
    for name, value in contents.items(): archive.writestr(name, value)
groups_path = ROOT / 'Scripts/bundled-maps.json'
groups = json.loads(groups_path.read_text())
groups = [group for group in groups if group['game'] != 'metroid_zero_mission']
groups.append(dict(game='metroid_zero_mission', archives=[package.relative_to(ROOT).as_posix()], entries=list(contents)))
groups_path.write_text(json.dumps(groups, indent=2) + '\n')
print(f'{len(rooms)} rooms, {len(frames)} OAM frames, {len(animations)} animations, {len(graphics)} Samus graphics blocks; {package.stat().st_size} bytes')
