"""Audit every registered Pokemon game's packaged pictures and native menu coverage."""
import argparse
import hashlib
import io
import json
import zipfile
from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parents[2]
parser = argparse.ArgumentParser()
parser.add_argument('--device', type=Path, default=ROOT/'build/pokemon-audit.json')
parser.add_argument('--output', type=Path, default=ROOT/'Releases/PixelNavigator_0.4.3_Pokemon_Audit.md')
args = parser.parse_args()
apk = ROOT/'Releases/PixelNavigator_0.4.3.apk'
games = json.loads(args.device.read_text(encoding='utf-8'))
rows = []
with zipfile.ZipFile(apk) as archive:
    entries = set(archive.namelist())
    for game in games:
        prefix = 'assets/games/'+game['id']+'/'
        packed_path = prefix+'pokemon_assets.zip'
        packed = zipfile.ZipFile(io.BytesIO(archive.read(packed_path))) if packed_path in entries else None
        own = {name[len(prefix):]:archive.read(name) for name in entries if name.startswith(prefix+'battle_dex/') and name.endswith('.png') and name.rsplit('/',1)[1][:-4].isdigit()}
        if packed:
            own.update({name:packed.read(name) for name in packed.namelist() if name.startswith('battle_dex/') and name.endswith('.png') and name.rsplit('/',1)[1][:-4].isdigit()})
        corrupt = []
        opaque = 0
        for name, data in own.items():
            try:
                image = Image.open(io.BytesIO(data)).convert('RGBA')
                image.load()
                if not any(color[3] == 0 for color in image.getdata()):
                    opaque += 1
            except Exception:
                corrupt.append(name)
        missing = game['missingPictures']
        missing_text = str(len(missing)) if missing else '0'
        if not game['entries']:
            missing_text = 'No catalog'
        rows.append(f"| {game['name']} | {game['version']} | {game['entries']} | {len(own)} | {missing_text} | {len(corrupt)} | {'Original' if game['nativeMenus'] else 'Shared layout'} |")
        game.update(ownPictures=len(own),corruptPictures=corrupt,opaquePictures=opaque)
report = '''# Pokemon audit, 0.4.3

This audit covers all 28 Pokemon-category profiles registered in the installed main app. It checks the production Dex catalog, every available normal/shiny portrait, content controls, touch-only HUD navigation and layout at 1240 x 1080 and 1920 x 1080. Pictures are decoded from the APK, not just counted by filename. Missing counts are per normal/shiny variant returned by the production catalog; reserved species, forms and deliberate catalog exclusions need ROM-specific confirmation.

Recovered Dex/HUD assets are bundled from each game's existing original asset ZIP. Crystal's 251 normal and shiny portraits were rebuilt from its verified cartridge data, correcting older species-to-picture assignments. No artwork or shiny palettes from a different game were substituted.

| Game | Profile version | Dex entries | Own packaged pictures | Missing variants | Corrupt pictures | Bag/Party appearance |
| --- | --- | ---: | ---: | --- | ---: | --- |
'''+ '\n'.join(rows)+'''

## Feature parity gaps

- Crystal Awakening has original independent Bag/Party screens, three summary pages, original textbox frames, touch/swipe/controller controls and guarded field actions. Healing/status items, revives, repels, move/PP reordering, held items and party switching are supported. Mail, other item effects, portrait animation and some native dialogs remain pending.
- GBA games currently use shared Bag/Party layouts and read-only RAM readers. Their original menu graphics and independent item/move actions have not been implemented or verified per ROM. They do not yet match their own games' menus exactly.
- A nonzero missing-picture count or absent catalog is an open gap. This audit does not establish correct species/palette/frame identity for every GBA portrait without comparing it with that exact ROM revision.
- Map, caught flags, badges, encounters and shiny-starter behavior are not proven by a Dex asset/UI check. Crystal's captured-state tests cover those features. Each GBA title still needs a separate captured/live RAM audit for its current ROM revision, including field, menus, battle, inventory, party and encounter transitions.
- No cartridges were switched, game inputs sent or live items consumed by the all-game audit. It cannot stand in for a full gameplay audit. The current Crystal game and save remain preserved.

## Validation

The Crystal production replay checks menu borders, three summaries, move/PP values, item no-effect behavior, stale-record rejection, interrupted-write rollback, battle/script guards, complete Dex, grass/fishing and map retention. The all-game probe is Scripts/tests/device/PokemonAuditProbe.java; the asset check is Scripts/tests/audit_pokemon_assets.py. Full variant IDs are recorded in the companion JSON report.

'''
report += f"APK: {apk.stat().st_size:,} bytes, SHA256 `{hashlib.sha256(apk.read_bytes()).hexdigest()}`.\n"
args.output.write_text(report,encoding='utf-8')
args.output.with_suffix('.json').write_text(json.dumps(games,indent=2,ensure_ascii=False),encoding='utf-8')
print(f'Audited {len(games)} games; {sum(len(g["corruptPictures"]) for g in games)} corrupt pictures; {sum(len(g["missingPictures"]) for g in games)} missing variants.')
print(args.output)
