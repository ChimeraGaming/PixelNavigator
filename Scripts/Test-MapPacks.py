"""Validate public map paths, download metadata and bundled map references."""
import hashlib
import json
import zipfile
from pathlib import Path, PurePosixPath

ROOT = Path(__file__).resolve().parent.parent


def series_for(game):
    if game.startswith('pokemon_') or game == 'mariomon':
        return 'pokemon'
    for prefix, series in (
        ('final_fantasy_', 'final_fantasy'),
        ('dragon_warrior_', 'dragon_quest'),
        ('dragon_quest_', 'dragon_quest'),
        ('super_mario_', 'mario'),
        ('oracle_of_', 'zelda'),
        ('a_link_to_the_past', 'zelda'),
        ('pool_of_radiance', 'advanced_dungeons_dragons'),
        ('swords_and_serpents', 'swords_serpents'),
        ('wizardry_', 'wizardry'),
        ('dragon_wars', 'dragon_wars'),
        ('jak_', 'jak_and_daxter'),
    ):
        if game.startswith(prefix):
            return series
    for series in ('dragon_ball_z', 'castlevania', 'breath_of_fire',
                   'golden_sun', 'mega_man', 'metroid', 'kingdom_hearts', 'zelda'):
        if game == series or game.startswith(series + '_'):
            return series
    raise ValueError('Unknown game series: ' + game)


def validate_path(relative, game=None, map_folders=None):
    parts = PurePosixPath(relative).parts
    assert len(parts) == 6 and parts[0] == 'Maps', relative
    assert '..' not in parts and '\\' not in relative, relative
    assert parts[2] == series_for(parts[3]), relative
    expected = (map_folders or {}).get(game, game)
    assert expected is None or parts[3] == expected, relative
    assert parts[5].endswith('.zip'), relative
    path = ROOT / relative
    assert path.is_file(), relative
    return path


def main():
    packs = json.loads((ROOT / 'Assets/app-assets/game_asset_packs.json').read_text(encoding='utf-8-sig'))
    base = 'https://raw.githubusercontent.com/ChimeraGaming/PixelNavigator/' + packs['branch'] + '/'
    map_folders = {pack['gameId']: pack.get('mapFolder', pack['gameId'])
                   for pack in packs['packs']}
    archives = {}
    digests = {}
    for path in sorted((ROOT / 'Maps').rglob('*.zip')):
        relative = path.relative_to(ROOT).as_posix()
        validate_path(relative)
        with path.open('rb') as source:
            digests[relative] = hashlib.file_digest(source, 'sha256').hexdigest()
        with zipfile.ZipFile(path) as archive:
            assert archive.testzip() is None, relative
            entries = {entry.filename: entry.file_size for entry in archive.infolist()}
            assert len(entries) == len(archive.infolist()), 'Duplicate ZIP entries: ' + relative
            for entry in entries:
                assert not entry.startswith('/') and '\\' not in entry and '..' not in PurePosixPath(entry).parts, entry
            archives[relative] = entries

    for pack in packs['packs']:
        installed = 0
        for shard in pack['shards']:
            assert shard['url'].startswith(base), shard['url']
            relative = shard['url'][len(base):]
            path = validate_path(relative, pack['gameId'], map_folders)
            assert path.name == shard['name'], relative
            assert path.stat().st_size == shard['bytes'], relative
            assert digests[relative] == shard['sha256'], relative
            installed += sum(archives[relative].values())
        assert installed == pack['installedBytes'], pack['gameId']

    bundles = json.loads((ROOT / 'Scripts/bundled-maps.json').read_text(encoding='utf-8-sig'))
    for bundle in bundles:
        available = set()
        for relative in bundle['archives']:
            validate_path(relative, bundle['game'], map_folders)
            available.update(archives[relative])
        assert set(bundle['entries']) <= available, 'Missing bundled entries: ' + bundle['game']
    print(f"Validated {len(archives)} ZIPs, {len(packs['packs'])} download packs and {len(bundles)} bundled map groups")


if __name__ == '__main__':
    main()
