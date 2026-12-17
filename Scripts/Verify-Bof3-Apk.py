"""Check that the signed APK contains the exact verified BOF3 map packages."""
import hashlib,json,re,struct,zipfile
from pathlib import Path

apk=Path('Releases/PixelNavigator_0.4.3.apk')
bundle=next(b for b in json.loads(Path('Scripts/bundled-maps.json').read_text(encoding='utf-8-sig')) if b['game']=='breath_of_fire_iii')
prefix='assets/games/breath_of_fire_iii/'
checked=0
with zipfile.ZipFile(apk) as packaged:
    assert packaged.testzip() is None,'APK CRC failure'
    expected=set(bundle['entries']);found=set()
    for source in bundle['archives']:
        with zipfile.ZipFile(source) as original:
            for name in original.namelist():
                if name not in expected:continue
                assert hashlib.sha256(original.read(name)).digest()==hashlib.sha256(packaged.read(prefix+name)).digest(),name
                found.add(name);checked+=1
    assert found==expected,sorted(expected-found)
    rendering={name[len(prefix):] for name in packaged.namelist() if name.startswith(prefix+'maps/rendering/') and not name.endswith('/')}
    assert rendering=={name for name in expected if name.startswith('maps/rendering/')},'Stale rendering files in APK'
    catalog=json.loads(packaged.read(prefix+'maps/rendering/catalog.json'))
    assert {a['id'] for a in catalog['areas']}==set(range(200))
    pickups=json.loads(packaged.read(prefix+'items/live_pickups.json'))
    assert packaged.read(prefix+'items/live_pickups.json')==Path('Assets/app-assets/games/breath_of_fire_iii/items/live_pickups.json').read_bytes()
    assert set(pickups['areas'])==set(map(str,range(200)))
    pickup_banks=0
    for area in range(200):
        bank=json.loads(packaged.read(prefix+f'maps/rendering/sprites/{area:03}.json'))
        assert set(pickups['areas'][str(area)])=={key for key,pose in bank.items() if pose['key']==79},area
        pickup_banks+=bool(pickups['areas'][str(area)])
    for pose in [pickups['sprite']]+list(pickups['items'].values()):
        assert packaged.getinfo(prefix+'maps/'+pose['file']).file_size>0
    pending={}
    for area in catalog['areas']:
        count=area['cols']*area['rows'];grid=packaged.read(prefix+f"maps/rendering/{area['id']:03}.bin")
        assert grid[:4]==b'B3RM' and len(grid)==8+count*7
        labels=set(struct.unpack_from('<'+str(count)+'H',grid,8+count*4))
        omitted=labels-{r['id'] for r in area['rooms']}
        assert omitted==set(area['unrenderedRooms']),area['id']
        if omitted:pending[str(area['id'])]=sorted(omitted)
        geometry=packaged.read(prefix+f"maps/rendering/geometry/{area['id']:03}.bin")
        assert geometry[:4]==b'B3G1',area['id']
    native=json.loads(Path('build/issues/bof3/native-enemies.json').read_text())
    enemies=json.loads(packaged.read(prefix+'battle_dex/enemies.json'))['enemies']
    normalize=lambda name:re.sub('[^a-z0-9]+','_',name.lower()).strip('_')
    by_key={e['key']:e for e in enemies}
    for name in native:
        entry=by_key[normalize(name)]
        assert packaged.getinfo(prefix+'battle_dex/enemies/'+entry['sprite']).file_size>0,name
    dex=b''.join(packaged.read(n) for n in packaged.namelist() if re.fullmatch(r'classes\d*\.dex',n))
    for name in (b'Bof3MapStyle;',b'Bof3NativeMap;',b'Bof3Geometry;',b'Bof3NativeBattle;',b'Bof3Pickups;',b'UpdateApkChooser;'):
        assert name in dex,name
    assert b'Collision Map' in dex and b'3D Rendering Map' in dex
frozen={
    'PixelNavigator_0.4.2.apk':'0e99dc99fd3e2a86586df09de378a5144674234b252af064aa94d38a297f1505',
    'PixelNavigator_0.4.2-retroarch-test.apk':'0ac5b99f9237a958f65a949f416bf5d752d041b2b77d805c5354ed958ef5be94'
}
for file,digest in frozen.items():assert hashlib.sha256((Path('Releases')/file).read_bytes()).hexdigest()==digest,file
report=dict(apk=apk.as_posix(),bytes=apk.stat().st_size,sha256=hashlib.sha256(apk.read_bytes()).hexdigest(),
            verifiedMapEntries=checked,areas=200,rooms=sum(len(a['rooms']) for a in catalog['areas']),
            unrenderedRooms=pending,nativeEnemyNames=len(native),pickupBanks=pickup_banks,groundItemSprites=len(pickups['items']),frozenApksPreserved=True)
Path('build/issues/bof3/apk-audit.json').write_text(json.dumps(report,indent=2)+'\n')
print(report)
