"""Preserve Crystal Awakening's original item permissions in its menu metadata."""
import hashlib
import json
from pathlib import Path
import re
import shutil
import zipfile

ROOT = Path(__file__).resolve().parents[1]
ROM = ROOT / 'build/issues/crystal-game.gbc'
SOURCE = ROOT / 'build/crystal-awakening-reference/pokezelda-main'
PACK = ROOT / 'Maps/GBC/pokemon/pokemon_crystal_awakening/v1.2.8/pokemon_crystal_awakening_maps_v1.2.8.zip'


def item_attributes(rom, source):
    if hashlib.md5(rom).hexdigest() != '967a0b5b33089515033fe4000c80362f':
        raise ValueError('Unverified Crystal Awakening ROM')
    signature = bytes.fromhex('00000000400306b0040000400306')
    at = rom.find(signature)
    if at < 0 or rom.find(signature, at + 1) >= 0:
        raise ValueError('Original item attribute table is not unique')
    rows = re.findall(r'^\s*item_attribute (.+)$', (source / 'data/items/attributes.asm').read_text(), re.M)
    if len(rows) != 256:
        raise ValueError('Incomplete original item table')
    names = {'NO_LIMITS': 0, 'CANT_SELECT': 64, 'CANT_TOSS': 128,
             'ITEM': 1, 'KEY_ITEM': 2, 'BALL': 3, 'TM_HM': 4,
             'ITEMMENU_NOUSE': 0, 'ITEMMENU_CURRENT': 4, 'ITEMMENU_PARTY': 5, 'ITEMMENU_CLOSE': 6}
    result = []
    for index, row in enumerate(rows):
        fields = [field.strip() for field in row.split(';')[0].split(',')]
        permissions = 0
        for part in fields[3].split('|'):
            permissions |= names[part.strip()]
        expected = [permissions, names[fields[4]], (names[fields[5]] << 4) | names[fields[6]]]
        actual = list(rom[at + index * 7 + 4:at + index * 7 + 7])
        if expected != actual:
            raise ValueError('Original item permissions differ at ID ' + str(index + 1))
        result.append(actual)
    return result, {'romOffset': at, 'stride': 7, 'count': 256,
                    'sha256': hashlib.sha256(rom[at:at + 256 * 7]).hexdigest()}


def main():
    rows, origin = item_attributes(ROM.read_bytes(), SOURCE)
    backup = ROOT / 'build/checklist-work-20261007/backups/crystal-maps-before-bag-permissions.zip'
    backup.parent.mkdir(parents=True, exist_ok=True)
    if not backup.exists():
        shutil.copy2(PACK, backup)
    with zipfile.ZipFile(PACK) as archive:
        entries = [(entry, archive.read(entry.filename)) for entry in archive.infolist()]
    metadata = json.loads(dict((entry.filename, data) for entry, data in entries)['menus/native.json'])
    metadata['itemAttributes'] = rows
    metadata['itemAttributeSource'] = origin
    temporary = PACK.with_suffix('.updated.zip')
    with zipfile.ZipFile(temporary, 'w') as archive:
        for entry, data in entries:
            if entry.filename == 'menus/native.json':
                data = json.dumps(metadata, ensure_ascii=False).encode('utf-8')
            archive.writestr(entry, data)
    with zipfile.ZipFile(temporary) as archive:
        if archive.testzip() is not None:
            raise ValueError('Updated archive is corrupt')
        for entry, data in entries:
            if entry.filename != 'menus/native.json' and archive.read(entry.filename) != data:
                raise ValueError('Unrelated game asset changed: ' + entry.filename)
    temporary.replace(PACK)
    proof = {'romMd5': hashlib.md5(ROM.read_bytes()).hexdigest(), 'originalTable': origin,
             'verifiedSourceRows': len(rows), 'changedEntries': ['menus/native.json'],
             'unchangedEntries': len(entries) - 1, 'packageSha256': hashlib.sha256(PACK.read_bytes()).hexdigest(),
             'limits': 'Original item metadata only. Live menu and action verification is separate.'}
    (ROOT / 'build/checklist-work-20261007/crystal-bag-metadata-proof.json').write_text(json.dumps(proof, indent=2) + '\n')
    print(json.dumps(proof, indent=2))


if __name__ == '__main__':
    main()
