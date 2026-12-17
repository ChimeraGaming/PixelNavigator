$ErrorActionPreference='Stop'
$projectRoot=Split-Path $PSScriptRoot -Parent
Set-Location -LiteralPath $projectRoot
$taskRoot='build/dq4-ps1-053/world-render-audit'
$taskJava='Tools/java/jdk-17.0.20.1+1/bin'
New-Item -ItemType Directory -Path "$taskRoot/classes","$taskRoot/dex","$taskRoot/ram" -Force | Out-Null
function Check([string]$step){if($LASTEXITCODE -ne 0){throw "$step failed"}}
$taskSources=@('DragonQuestIVState.java','DragonQuestIVWorldState.java','DragonQuestIVItemNames.java','DragonQuestIVAtlas.java','DragonQuestIVScene.java','DragonQuestIVScenePainter.java','DragonQuestIVCameraView.java','DragonQuestIVPickupList.java') | ForEach-Object { 'Android/source/com/chimeragaming/pixelnavigator/games/dragonquestiv/'+$_ }
$taskSources+=@('Scripts/tests/device/Dq4OffscreenAudit.java','Scripts/tests/device/Dq4CameraRenderAudit.java','Scripts/tests/device/Dq4WorldRenderAudit.java')
& "$taskJava/javac.exe" -encoding UTF-8 --release 8 -classpath 'Tools/android-platform/android-35/android.jar;build/about/classes;build/about/stubs' -d "$taskRoot/classes" @taskSources
Check 'World GPU audit compilation'
& "$taskJava/jar.exe" cf "$taskRoot/audit.jar" -C "$taskRoot/classes" .
Check 'World GPU audit archive'
& "$taskJava/java.exe" -cp Tools/android-build-tools/android-15/lib/d8.jar com.android.tools.r8.D8 --min-api 26 --lib Tools/android-platform/android-35/android.jar --output "$taskRoot/dex" "$taskRoot/audit.jar"
Check 'World GPU audit DEX'
@"
from pathlib import Path
from zipfile import ZipFile,ZIP_DEFLATED
import json,struct,hashlib,shutil
w=Path('build/dq4-ps1-053');r=w/'world-render-audit';native=w/'asset-pack';scenes=w/'asset-pack-3d-lighting';world=w/'world-atlas/outputs'
for index in (1,2,3):shutil.copyfile(w/('world-atlas/world-%02d-ram.bin'%index),r/('ram/world-%02d.bin'%index))
for index in range(9):shutil.copyfile(w/('test-emulator/eight-camera/camera-%02d-ram.bin'%index),r/('ram/camera-%02d.bin'%index))
shutil.copyfile(w/'item-audit/unclaimed-02-ram.bin',r/'ram/cave.bin')
b=(r/'ram/cave.bin').read_bytes();m,c=(struct.unpack_from('<I',b,p)[0]&0x1fffff for p in (0xeb3e8,0xf7140));key=str(struct.unpack_from('<I',b,m)[0])+':'+hashlib.sha256(b[c:c+64]).hexdigest();field=json.loads((native/'maps/catalog.json').read_text(encoding='utf-8'))['fields'][key]['geometry'];catalog=json.loads((scenes/'maps/scenes/catalog.json').read_text(encoding='utf-8'))
with ZipFile(r/'fixtures.apk','w',ZIP_DEFLATED) as z:
 z.write(native/'maps/catalog.json','assets/games/dragon_quest_iv/maps/catalog.json')
 z.write(scenes/'maps/scenes/catalog.json','assets/games/dragon_quest_iv/maps/scenes/catalog.json')
 z.write(scenes/catalog[field]['file'],'assets/games/dragon_quest_iv/'+catalog[field]['file'])
 for path in (native/'sprites').rglob('*'):
  if path.is_file():z.write(path,'assets/games/dragon_quest_iv/'+path.relative_to(native).as_posix())
 for path in (world/'maps').rglob('*'):
  if path.is_file():z.write(path,'assets/games/dragon_quest_iv/'+path.relative_to(world).as_posix())
 z.write('Assets/app-assets/shared/dragon_quest_iv/waiting.png','assets/shared/dragon_quest_iv/waiting.png')
 z.writestr('assets/source-fingerprints.json',json.dumps({p.name:hashlib.sha256(p.read_bytes()).hexdigest() for p in Path('Android/source/com/chimeragaming/pixelnavigator/games/dragonquestiv').glob('*.java')}))
print('World and cave fixture assets ready')
"@ | & 'python' -X utf8 -
Check 'World fixture assets'
Write-Output "Private world GPU audit: $taskRoot/dex/classes.dex"
