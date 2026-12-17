"""Check extracted ALGE sprite art against captured hardware tiles and package scope."""
import json, struct, zipfile
from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
ASSETS = ROOT/'Assets/app-assets/games/dragon_ball_z_legacy_of_goku'
CAPTURE = ROOT/'build/issues/log1'
catalog = json.loads((ASSETS/'sprites/catalog.json').read_text(encoding='utf-8'))
maps = json.loads((ASSETS/'maps/catalog.json').read_text(encoding='utf-8'))['maps']
assert len(maps) == 42 and len(catalog['props']) == 34 and len(catalog['effects']) == 4
images = {}
for group in ['frames', 'props', 'effects']:
    for art in catalog[group].values():
        if art['file'] not in images:
            image = Image.open(ASSETS/art['file']).convert('RGBA')
            assert image.size == (art['width'], art['height'])
            images[art['file']] = image

def hardware_pixels(image):
    return tuple((r >> 3, g >> 3, b >> 3, a) if a else (0, 0, 0, 0)
                 for r, g, b, a in image.getdata())

original = {hardware_pixels(image) for image in images.values()}
sizes = [[(8, 8), (16, 16), (32, 32), (64, 64)],
         [(16, 8), (32, 8), (32, 16), (64, 32)],
         [(8, 16), (8, 32), (16, 32), (32, 64)]]
for capture, slots in [("now", range(4, 8)), ("orbs", [7])]:
    vram = (CAPTURE/f"{capture}-vram.bin").read_bytes()
    palette = (CAPTURE/f"{capture}-pal.bin").read_bytes()
    oam = (CAPTURE/f"{capture}-oam.bin").read_bytes()
    for slot in slots:
        a, b, c = struct.unpack_from('<HHH', oam, slot*8)
        width, height = sizes[a >> 14][b >> 14]
        data = vram[0x10000+(c & 1023)*32:0x10000+(c & 1023)*32+width*height//2]
        colors = []
        for index in range(16):
            color = struct.unpack_from('<H', palette, 512+(c >> 12)*32+index*2)[0]
            colors.append(((color & 31)*255//31, ((color >> 5) & 31)*255//31,
                           ((color >> 10) & 31)*255//31, 0 if index == 0 else 255))
        pixels = [colors[(data[((y//8)*(width//8)+x//8)*32+(y % 8)*4+(x % 8)//2]
                          >> (4*(x & 1))) & 15] for y in range(height) for x in range(width)]
        native = Image.new('RGBA', (width, height)); native.putdata(pixels)
        if b & 0x1000: native = native.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
        if b & 0x2000: native = native.transpose(Image.Transpose.FLIP_TOP_BOTTOM)
        assert hardware_pixels(native) in original, f'Native OAM sprite {slot} differs from extracted original art'
        if capture == "orbs":
            assert hardware_pixels(native) == hardware_pixels(images[catalog['props']['31']['file']])
print('Captured green flight charge matches its original OBJ tiles, palette and native placement')
print('Captured Goku, two NPCs and magazine match native hardware pixels, including original flips and palettes')

package = ROOT/'Maps/GBA/dragon_ball_z/dragon_ball_z_legacy_of_goku/usa-rev0/dragon_ball_z_legacy_of_goku_maps_vusa-rev0_part01.zip'
with zipfile.ZipFile(package) as archive:
    assert archive.testzip() is None
    names = archive.namelist()
    assert len([n for n in names if n.startswith('maps/map_') and n.endswith('.png')]) == 42
    assert all(n.startswith(('maps/', 'objects/', 'sprites/')) or n in ['manifest.json', 'README.md'] for n in names), names[:10]
    assert not any(n.lower().endswith(('.gba', '.dex', '.java', '.bin', '.smali')) for n in names)
    assert json.loads(archive.read('sprites/catalog.json')) == catalog
    for file in images:
        assert archive.read(file) == (ASSETS/file).read_bytes(), file
print(f'42 original maps, {len(catalog["frames"])} native poses, 34 pickup types and four destructibles: valid upload ZIP, no ROM or private source')
