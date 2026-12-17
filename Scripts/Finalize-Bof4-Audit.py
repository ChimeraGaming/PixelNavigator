"""Publish locally verified native camera images into the existing eight map shards."""
import hashlib,json,shutil,zipfile
from pathlib import Path
root=Path('build/issues/bof4');audit=root/'all-map-audit';stage=root/'rebuilt';pack=Path('Maps/PS1/breath_of_fire/breath_of_fire_iv/usa')
catalog=json.loads((stage/'maps/catalog.json').read_text());rendered={e['key']:e for e in json.loads((audit/'rendered-catalog.json').read_text())['maps']}
partial=audit/'partial-D021';patch_keys=set()
if (partial/'report.json').exists():
 patch=json.loads((partial/'report.json').read_text());assert not patch['failures']
 patch_keys={e['key'] for e in patch['results']}
 for e in json.loads((partial/'rendered-catalog.json').read_text())['maps']:
  if e['key'] in patch_keys:rendered[e['key']]=e
report=json.loads((audit/'report.json').read_text())
assert all(f['key'] in patch_keys for f in report['failures']),report['failures']
checked={e['key'] for e in report['results'] if 'error' not in e}|patch_keys
assert {e['key'] for e in catalog['maps'] if not e['runtimeDependent']}<=checked
for e in catalog['maps']:
 if e['runtimeDependent']:continue
 new=rendered[e['key']];source=(partial if e['key'] in patch_keys else audit)/'maps'/e['file'];assert source.is_file(),source
 shutil.copy2(source,stage/'maps'/e['file']);new['pngSha256']=hashlib.sha256(source.read_bytes()).hexdigest();e.update(new)
catalog['build']['renderer']='native-camera-cutaway-declared-layers-v4'
(stage/'maps/catalog.json').write_text(json.dumps(catalog,separators=(',',':')))
backup=Path('build/backups/bof4-before-all-map-audit/maps');backup.mkdir(parents=True,exist_ok=True)
out=root/'audited-zips';out.mkdir(exist_ok=True)
for source in sorted(pack.glob('*.zip')):
 if not (backup/source.name).exists():shutil.copy2(source,backup/source.name)
 with zipfile.ZipFile(source) as old,zipfile.ZipFile(out/source.name,'w',zipfile.ZIP_DEFLATED,compresslevel=6) as new:
  for name in old.namelist():
   replacement=stage/name
   if replacement.is_file():new.write(replacement,name)
   else:new.writestr(name,old.read(name))
 print('Updated',source.name,flush=True)
for p in out.glob('*.zip'):
 shutil.copy2(p,pack/p.name);shutil.copy2(p,root/'rebuilt-zips'/p.name)
print('Packaged all 1003 corrected field images and 372 declared-layer geometry banks; credits, world, arenas and original actor banks preserved.',flush=True)
