"""Package referenced native DQ4 images for the existing downloadable asset store."""

import hashlib
import json
from pathlib import Path
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED

ROOT = Path(__file__).resolve().parents[1]
WORK = ROOT / 'build/dq4-ps1-053'
SOURCE = WORK / 'asset-pack'
DEST = ROOT / 'Maps/PS1/dragon_quest/dragon_quest_iv/english_v1_3'


def sha(data):
    return hashlib.sha256(data).hexdigest()


def read(path):
    return json.loads(path.read_text(encoding='utf-8'))


def save(path, data):
    path.write_text(json.dumps(data, ensure_ascii=False, separators=(',', ':')), encoding='utf-8')


def main():
    terrain = read(SOURCE / 'maps/terrain/catalog.json')
    sprites = read(SOURCE / 'sprites/catalog.json')['sprites']
    names = {'maps/catalog.json', 'maps/terrain/catalog.json', 'sprites/catalog.json'}
    expected = {}
    for entry in terrain.values():
        for image in entry.get('tiles', [entry]):
            names.add(image['file'])
            expected[image['file']] = image['sha256']
    for entry in sprites.values():
        names.add(entry['file'])
    parts, pending, size = [], [], 0
    manifest = {}
    for name in sorted(names):
        path = SOURCE / name
        if not path.resolve().is_relative_to(SOURCE.resolve()) or path.suffix not in ('.json', '.png'):
            raise ValueError('Only referenced native images and catalogs may be packaged')
        data = path.read_bytes()
        digest = sha(data)
        if name in expected and digest != expected[name]:
            raise ValueError('Native image hash mismatch: ' + name)
        if pending and size + len(data) > 35_000_000:
            parts.append(pending)
            pending, size = [], 0
        pending.append((name, path))
        size += len(data)
        manifest[name] = {'bytes': len(data), 'sha256': digest}
    if pending:
        parts.append(pending)
    DEST.mkdir(parents=True, exist_ok=True)
    shards = []
    seen = set()
    for index, files in enumerate(parts, 1):
        name = f'dragon_quest_iv_native_part{index:02d}.zip'
        temporary = WORK / name
        with ZipFile(temporary, 'w') as archive:
            for entry, path in files:
                info = ZipInfo(entry, (2026, 1, 1, 0, 0, 0))
                info.compress_type = ZIP_DEFLATED
                archive.writestr(info, path.read_bytes(), compresslevel=6)
        data = temporary.read_bytes()
        if len(data) >= 50_000_000:
            raise ValueError('Map shard exceeds 50 MB')
        target = DEST / name
        if target.exists():
            if sha(target.read_bytes()) != sha(data):
                raise ValueError('Preserve existing map package: ' + name)
            temporary.unlink()
        else:
            temporary.replace(target)
        with ZipFile(target) as archive:
            for item in archive.infolist():
                if item.filename in seen or item.filename not in manifest:
                    raise ValueError('Unexpected/repeated packaged file')
                seen.add(item.filename)
                if sha(archive.read(item)) != manifest[item.filename]['sha256']:
                    raise ValueError('ZIP round trip mismatch')
        shards.append({'name': name, 'url': 'https://raw.githubusercontent.com/ChimeraGaming/PixelNavigator/main/' + target.relative_to(ROOT).as_posix(),
                       'sha256': sha(data), 'bytes': len(data)})
    assert seen == names
    pack = {'gameId': 'dragon_quest_iv', 'displayName': 'Dragon Quest IV', 'version': 'English v1.3',
            'installVersion': 'english-v1.3-r1', 'installedBytes': sum(x['bytes'] for x in manifest.values()), 'shards': shards}
    registry_path = ROOT / 'Assets/app-assets/game_asset_packs.json'
    registry = read(registry_path)
    existing = next((x for x in registry['packs'] if x['gameId'] == pack['gameId']), None)
    if existing and existing != pack:
        raise ValueError('Preserve existing DQ4 registry entry')
    if not existing:
        registry['packs'].append(pack)
        save(registry_path, registry)
    for filename in ('on-demand-map-packs.json', 'download-only-game-packs.json'):
        path = ROOT / 'Scripts' / filename
        games = read(path)
        if pack['gameId'] not in games:
            games.append(pack['gameId'])
            save(path, sorted(games))
    save(WORK / 'asset-file-manifest.json', manifest)
    report = {'passed': True, 'files': len(manifest), 'terrainAssets': len(terrain), 'spriteSheets': len(sprites),
              'installedBytes': pack['installedBytes'], 'downloadBytes': sum(x['bytes'] for x in shards), 'shards': len(shards),
              'allZipContentsHashVerified': True, 'romOrTranslatedTextIncluded': False,
              'remoteUploadPending': True, 'unrenderedGeometryMapIds': [78, 990]}
    save(WORK / 'asset-package-verification.json', report)
    print(json.dumps(report))


if __name__ == '__main__':
    main()
