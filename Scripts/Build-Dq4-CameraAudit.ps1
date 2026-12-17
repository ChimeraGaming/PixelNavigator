$ErrorActionPreference='Stop'
$projectRoot=Split-Path $PSScriptRoot -Parent
Set-Location -LiteralPath $projectRoot
$taskRoot='build/dq4-ps1-053/camera-audit'
$taskJava='Tools/java/jdk-17.0.20.1+1/bin'
New-Item -ItemType Directory -Path "$taskRoot/classes","$taskRoot/dex","$taskRoot/ram" -Force | Out-Null
function Check([string]$step){if($LASTEXITCODE -ne 0){throw "$step failed"}}
$taskSources=@('DragonQuestIVState.java','DragonQuestIVWorldState.java','DragonQuestIVItemNames.java','DragonQuestIVAtlas.java','DragonQuestIVScene.java','DragonQuestIVScenePainter.java','DragonQuestIVCameraView.java','DragonQuestIVPickupList.java') | ForEach-Object { 'Android/source/com/chimeragaming/pixelnavigator/games/dragonquestiv/'+$_ }
$taskSources+=@('Scripts/tests/device/Dq4OffscreenAudit.java','Scripts/tests/device/Dq4CameraRenderAudit.java')
& "$taskJava/javac.exe" --release 8 -classpath 'Tools/android-platform/android-35/android.jar;build/about/classes;build/about/stubs' -d "$taskRoot/classes" @taskSources
Check 'Camera audit compilation'
& "$taskJava/jar.exe" cf "$taskRoot/audit.jar" -C "$taskRoot/classes" .
Check 'Camera audit archive'
& "$taskJava/java.exe" -cp Tools/android-build-tools/android-15/lib/d8.jar com.android.tools.r8.D8 --min-api 26 --lib Tools/android-platform/android-35/android.jar --output "$taskRoot/dex" "$taskRoot/audit.jar"
Check 'Camera audit DEX'
@'
from pathlib import Path
from zipfile import ZipFile,ZIP_DEFLATED
import json,struct,hashlib,shutil
w=Path('build/dq4-ps1-053');r=w/'camera-audit';native=w/'asset-pack';scenes=w/'asset-pack-3d-lighting';fields=json.loads((native/'maps/catalog.json').read_text())['fields'];names=set()
for i in range(9):shutil.copyfile(w/('test-emulator/eight-camera/camera-%02d-ram.bin'%i),r/('ram/camera-%02d.bin'%i))
shutil.copyfile(w/'test-emulator/step-stairs/new-room-ram.bin',r/'ram/village.bin')
for state in ('claimed-02','unclaimed-02'):shutil.copyfile(w/'item-audit'/(state+'-ram.bin'),r/'ram'/('pickup-'+state+'.bin'))
for path in (r/'ram').glob('*.bin'):
 b=path.read_bytes();m,c=(struct.unpack_from('<I',b,p)[0]&0x1fffff for p in (0xeb3e8,0xf7140));key=str(struct.unpack_from('<I',b,m)[0])+':'+hashlib.sha256(b[c:c+64]).hexdigest();names.add(fields[key]['geometry'])
catalog=json.loads((scenes/'maps/scenes/catalog.json').read_text())
largest=sorted(catalog,key=lambda key:catalog[key]['uncompressedBytes'],reverse=True)[:3]
names.update(largest)
with ZipFile(r/'fixtures.apk','w',ZIP_DEFLATED) as z:
 z.write(native/'maps/catalog.json','assets/games/dragon_quest_iv/maps/catalog.json')
 z.write(scenes/'maps/scenes/catalog.json','assets/games/dragon_quest_iv/maps/scenes/catalog.json')
 for key in names:z.write(scenes/catalog[key]['file'],'assets/games/dragon_quest_iv/'+catalog[key]['file'])
 for path in (native/'sprites').rglob('*'):
  if path.is_file():z.write(path,'assets/games/dragon_quest_iv/'+path.relative_to(native).as_posix())
 z.write('Assets/app-assets/shared/dragon_quest_iv/waiting.png','assets/shared/dragon_quest_iv/waiting.png')
 z.writestr('assets/largest-scenes.json',json.dumps([{'key':key,'file':catalog[key]['file']} for key in largest]))
print('Native camera fixtures ready:',len(names),'scenes')
'@ | & 'python' -X utf8 -
Check 'Camera fixture assets'
Write-Output "Offscreen camera audit: $taskRoot/dex/classes.dex"
