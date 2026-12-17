"""Add original Golden Sun world-map art to its existing map archive."""
from pathlib import Path
import os
import shutil
import zipfile

root=Path(__file__).resolve().parents[1]
source=root/'build/golden-sun'
public=root/'Maps/GBA/golden_sun/golden_sun/usa/golden_sun_maps.zip'
bundled=root/'Assets/app-assets/games/golden_sun/resources.zip'
files={'world/terrain.png':source/'world-landmass.png','world/landmarks.json':source/'world-markers.json',
       'world/icons/player.png':source/'world-icons/player.png'}
for icon in (source/'world-icons').glob('[0-9]*.png'):
    files[f'world/icons/{icon.name}']=icon
if len(files)<40 or any(not path.is_file() for path in files.values()):
    raise ValueError('Golden Sun world art is incomplete')

temporary=public.with_suffix('.zip.tmp')
with zipfile.ZipFile(public) as original,zipfile.ZipFile(temporary,'w',zipfile.ZIP_DEFLATED) as output:
    for entry in original.infolist():
        if entry.filename.startswith('world/'):continue
        output.writestr(entry,original.read(entry))
    for name,path in sorted(files.items()):output.write(path,name)
with zipfile.ZipFile(temporary) as check:
    for name,path in files.items():
        if check.read(name)!=path.read_bytes():raise ValueError(f'World asset mismatch: {name}')
os.replace(temporary,public)
shutil.copyfile(public,bundled)
print(f'Added {len(files)} world assets to both Golden Sun archives')
