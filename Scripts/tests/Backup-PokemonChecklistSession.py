"""Back up current Thor progress before a checklist testing session."""
import argparse
import datetime
import hashlib
import json
import os
from pathlib import Path
import shlex
import subprocess

ROOT = Path(__file__).resolve().parents[2]
ADB = ROOT / 'Tools/platform-tools/adb.exe'
DEVICE = os.environ.get('ANDROID_SERIAL')
CONFIG = '/storage/emulated/0/Android/data/com.retroarch/files/retroarch.cfg'


def adb(*args):
    result = subprocess.run([str(ADB), '-s', DEVICE, *args], capture_output=True,
                            encoding='utf-8', errors='replace', check=True)
    return result.stdout.strip()


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    global DEVICE
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--serial', default=DEVICE)
    DEVICE = parser.parse_args().serial
    if not DEVICE:
        parser.error('Set ANDROID_SERIAL or pass --serial before backing up a device.')
    stamp = datetime.datetime.now(datetime.timezone.utc).strftime('%Y%m%dT%H%M%SZ')
    folder = ROOT / 'build/checklist-work-20261007/backups' / stamp
    folder.mkdir(parents=True, exist_ok=False)
    package = adb('shell', 'dumpsys package com.chimeragaming.pixelnavigator')
    manifest = {'createdUtc': stamp, 'device': DEVICE, 'files': [],
                'app': [line.strip() for line in package.splitlines()
                        if 'versionName=' in line or 'versionCode=' in line],
                'scope': 'Disk saves, states, RTC and emulator configuration. No live state is implied.'}
    for kind in ('saves', 'states'):
        remote = '/storage/emulated/0/RetroArch/' + kind
        listing = adb('shell', 'find ' + shlex.quote(remote) + ' -type f').splitlines()
        adb('pull', remote, str(folder))
        for name in sorted(listing):
            if not name.startswith(remote + '/') or '..' in Path(name).parts:
                raise ValueError('Unexpected backup path')
            local = folder / kind / name[len(remote) + 1:]
            recorded = adb('shell', 'sha256sum ' + shlex.quote(name)).split()[0]
            actual = sha(local)
            if actual != recorded:
                raise ValueError('Device file changed during backup: ' + name)
            manifest['files'].append({'remote': name, 'local': local.relative_to(ROOT).as_posix(),
                                      'bytes': local.stat().st_size, 'sha256': actual})
    adb('pull', CONFIG, str(folder / 'retroarch.cfg'))
    config_sha = sha(folder / 'retroarch.cfg')
    if config_sha != adb('shell', 'sha256sum ' + shlex.quote(CONFIG)).split()[0]:
        raise ValueError('Configuration changed during backup')
    manifest['files'].append({'remote': CONFIG, 'local': (folder / 'retroarch.cfg').relative_to(ROOT).as_posix(),
                              'bytes': (folder / 'retroarch.cfg').stat().st_size, 'sha256': config_sha})
    manifest['protectedFiles'] = {name: sha(ROOT / name) for name in (
        'Tools/signing/PixelNavigator.jks', 'Releases/PixelNavigator_0.4.2.apk',
        'Releases/PixelNavigator_0.4.2-retroarch-test.apk',
        'Maps/GBC/pokemon/pokemon_crystal_awakening/v1.2.8/pokemon_crystal_awakening_maps_v1.2.8.zip')}
    (folder / 'manifest.json').write_text(json.dumps(manifest, indent=2) + '\n', encoding='utf-8')
    print(json.dumps({'manifest': str(folder / 'manifest.json'), 'verifiedFiles': len(manifest['files']),
                      'app': manifest['app']}, indent=2))


if __name__ == '__main__':
    main()
