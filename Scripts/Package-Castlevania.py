import json
import zipfile
from pathlib import Path

root = Path(__file__).resolve().parent.parent
manifest = root / 'Scripts/bundled-maps.json'
groups = json.loads(manifest.read_text(encoding='utf-8-sig'))
for short, game, count in [('aria', 'castlevania_aria_of_sorrow', 356),
                           ('harmony', 'castlevania_harmony_of_dissonance', 485)]:
    source = root / 'build/imports' / short
    catalog = json.loads((source / 'maps/catalog.json').read_text(encoding='utf-8'))
    assert not catalog['failures'] and len(catalog['rooms']) == count
    assert len({room['pointer'] for room in catalog['rooms']}) == count
    entries = sorted(path.relative_to(source).as_posix() for folder in ['maps', 'sprites']
                     for path in (source / folder).rglob('*') if path.is_file()
                     and not (folder == 'maps' and path.name.startswith('enemy_')))
    assert all(Path(entry).suffix in ('.png', '.json') for entry in entries)
    target = root / 'Maps/GBA/castlevania' / game / 'usa-rev0' / (game + '_maps_usa-rev0.zip')
    target.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(target, 'w', zipfile.ZIP_DEFLATED, compresslevel=9) as archive:
        for entry in entries:
            archive.write(source / entry, entry)
    with zipfile.ZipFile(target) as archive:
        assert archive.testzip() is None
    group = next(group for group in groups if group['game'] == game)
    group['archives'] = [target.relative_to(root).as_posix()]
    group['entries'] = entries
    print(game, count, 'rooms;', len(entries), 'packaged map, icon and catalog files')
manifest.write_text(json.dumps(groups, separators=(',', ':')), encoding='utf-8')
