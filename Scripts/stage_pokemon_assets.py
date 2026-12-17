"""Keep original Pokemon assets in per-game archives below the APK entry limit."""
import json
import io
import sys
import zipfile
from pathlib import Path

root = Path(__file__).resolve().parents[1]
destination = Path(sys.argv[1]).resolve()
assert destination.is_relative_to((root/'build').resolve())
groups = {group['game']: group for group in json.loads((root/'Scripts/bundled-maps.json').read_text())}
games = set(groups) | {path.name for path in (root/'Assets/app-assets/games').iterdir() if path.is_dir()}

reference_pack = root/'Maps/GBA/pokemon/pokemon_heart_and_soul/v2.0.4/pokemon_heart_and_soul_game_assets_part01.zip'
with zipfile.ZipFile(reference_pack) as outer:
    with zipfile.ZipFile(io.BytesIO(outer.read('pokemon_assets.zip'))) as inner:
        standard_portraits = {
            name: inner.read(name)
            for name in inner.namelist()
            if name.startswith('battle_dex/') and name.endswith('.png')
            and name.removeprefix('battle_dex/').removesuffix('.png').isdigit()
        }
for game in sorted(games):
    if not (game.startswith('pokemon_') or game == 'mariomon') or game == 'pokemon_crystal_awakening':
        continue
    data = {}
    original = root/'Assets/app-assets/games'/game
    for directory in ('battle_dex', 'hud'):
        folder = original/directory
        if folder.exists():
            for file in folder.rglob('*'):
                if file.is_file():
                    data[file.relative_to(original).as_posix()] = file.read_bytes()
    group = groups.get(game)
    if group:
        pending = {entry for entry in group['entries'] if entry.startswith(('battle_dex/', 'hud/'))}
        for name in group['archives']:
            with zipfile.ZipFile(root/name) as archive:
                for entry in sorted(pending.intersection(archive.namelist())):
                    data[entry] = archive.read(entry)
                    pending.remove(entry)
                if game in ('pokemon_hearth', 'pokemon_lazarus', 'pokemon_water_blue', 'pokemon_sunset_edition'):
                    for entry in archive.namelist():
                        if entry.startswith(('overworld_sprites/', 'objects/sprites/')) and not entry.endswith('/'):
                            data[entry] = archive.read(entry)
        assert not pending, (game, sorted(pending))
    if game.startswith('pokemon_') and game not in ('pokemon_crystal_awakening', 'pokemon_heart_and_soul'):
        for name, content in standard_portraits.items():
            data.setdefault(name, content)
    if not data:
        continue
    game_root = destination/'games'/game
    game_root.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(game_root/'pokemon_assets.zip', 'w', zipfile.ZIP_DEFLATED, compresslevel=9) as archive:
        for name, content in sorted(data.items()):
            info = zipfile.ZipInfo(name, (2026, 1, 1, 0, 0, 0))
            info.compress_type = zipfile.ZIP_DEFLATED
            archive.writestr(info, content, compress_type=zipfile.ZIP_DEFLATED, compresslevel=9)
    for directory in ('battle_dex', 'hud'):
        folder = game_root/directory
        if folder.exists():
            for file in folder.rglob('*'):
                if file.is_file():
                    assert file.resolve().is_relative_to(game_root.resolve())
                    file.unlink()
print('Staged per-game Pokemon archives with original asset bytes.')
