"""Compare packaged battle poses with native frame UVs and texture selection."""
import importlib.util
import json
import struct
import zipfile
from pathlib import Path
from PIL import Image

root = Path(__file__).resolve().parent.parent
spec = importlib.util.spec_from_file_location('party', root / 'Scripts/Extract-Bof4-Party.py')
party = importlib.util.module_from_spec(spec)
spec.loader.exec_module(party)
ram = (root / 'build/issues/bof4/ryu-battle-ram.bin').read_bytes()
assets = root / 'Assets/app-assets/games/breath_of_fire_iv/battle_dex/party'
files = json.loads((root / 'build/issues/bof4/files.json').read_text())
apk = zipfile.ZipFile(root / 'Releases/PixelNavigator_0.4.2.apk')
total = 0
for index, name in enumerate(['ryu', 'nina', 'cray', 'scias', 'ursula', 'ershin', 'fou_lu']):
    bank = (root / f'build/issues/bof4/BPL{index:02}-bank.bin').read_bytes()
    source = next(f for f in files if f'/BPL{index:02}.EMI;' in f['name'])
    with (root / 'build/issues/bof4/game.iso').open('rb') as disc:
        disc.seek(source['lba'] * 2048)
        container = disc.read(source['size'])
    cursor, native_banks = 2048, []
    for chunk in range(struct.unpack_from('<I', container)[0]):
        size, address, _, flags = struct.unpack_from('<4I', container, 16 + chunk * 16)
        if flags & 65535 == 4:
            native_banks.append(container[cursor:cursor + size])
        cursor += (size + 2047) // 2048 * 2048
    assert bank in native_banks, name
    images, palette, animations, lookup = struct.unpack_from('<4I', bank)
    animation_id = 5 if name in ('nina', 'cray') else 0
    selected = bank[lookup + animation_id]
    assert selected == (1 if name == 'ryu' else 5 if name == 'cray' else 4 if name == 'nina' else 0), name
    page = images + party.u32(bank, images + selected * 4)
    raw, width, height = party.texture(bank, page)
    animation = animations + party.u32(bank, animations + animation_id * 4)
    table = animation + 2 + bank[animation + 1] * 2
    frame = table + struct.unpack_from('<H', bank, table)[0]
    if index < 3:
        loaded = ram.find(bank[:128])
        assert loaded >= 0, name
        assert ram[loaded + palette:loaded + palette + 36] == bank[palette:palette + 36], name
        assert ram[loaded + lookup + animation_id] == selected, name
        assert ram[loaded + frame:loaded + frame + 1 + bank[frame] * 7] == bank[frame:frame + 1 + bank[frame] * 7], name
        next_page = images + party.u32(bank, images + (selected + 1) * 4)
        assert ram[loaded + page:loaded + next_page] == bank[page:next_page], name
    pixels = {}
    for piece in range(bank[frame]):
        x, y, u, v, w, h, flags = struct.unpack_from('<bb5B', bank, frame + 1 + piece * 7)
        for dy in range(h):
            for dx in range(w):
                source = (v + dy) * width + u + dx
                color_index = (raw[source // 2] >> (4 * (source & 1))) & 15
                if color_index == 0:
                    continue
                color = struct.unpack_from('<H', bank, palette + 4 + color_index * 2)[0]
                rgba = tuple(((color >> shift) & 31) * 255 // 31 for shift in (0, 5, 10)) + (255,)
                target = (x + (w - 1 - dx if flags & 64 else dx), y + (h - 1 - dy if flags & 128 else dy))
                pixels[target] = rgba
    left = min(x for x, y in pixels)
    top = min(y for x, y in pixels)
    right = max(x for x, y in pixels) + 1
    bottom = max(y for x, y in pixels) + 1
    image = Image.open(assets / (name + '.png')).convert('RGBA')
    assert apk.read('assets/games/breath_of_fire_iv/battle_dex/party/' + name + '.png') == (assets / (name + '.png')).read_bytes(), name
    assert image.size == (right - left, bottom - top), name
    for y in range(image.height):
        for x in range(image.width):
            assert image.getpixel((x, y)) == pixels.get((left + x, top + y), (0, 0, 0, 0)), (name, x, y)
            total += 1
    print(f'PASS: {name}, native texture sheet {selected}, {image.width} x {image.height}')
apk.close()
print(f'PASS: {total} packaged party pixel cases and release APK assets; original disc banks and loaded Ryu, Nina and Cray textures.')
