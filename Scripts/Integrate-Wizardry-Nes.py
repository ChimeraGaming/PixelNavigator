"""Register the verified Wizardry NES preview with existing NES launch and downloads."""
from pathlib import Path
import re,json,hashlib,zipfile,shutil
from PIL import Image
ROOT=Path(__file__).resolve().parents[1];S=ROOT/'Android/smali_classes3/com/chimeragaming/pixelnavigator';ID='wizardry_proving_grounds_nes';TITLE='Wizardry: Proving Grounds of the Mad Overlord';FILE='Wizardry - Proving Grounds of the Mad Overlord (USA).nes'
def block(s,id,ending):
 at=s.index('"'+id+'"');start=s.rfind('    new-instance v1,',0,at);end=s.index(ending,at)+len(ending);return s[start:end]
def main():
 p=S/'GameRegistry.smali';s=p.read_text()
 if '"'+ID+'"' not in s:
  s,n=re.subn(r'const/16 v0, 0x48(?=\s+new-array v0, v0, \[Lcom/chimeragaming/pixelnavigator/GameProfile;)','const/16 v0, 0x49',s,count=1);assert n==1
  new=block(s,'might_and_magic_nes','    aput-object v1, v0, v2').replace('might_and_magic_nes',ID).replace('Might & Magic: Secret of the Inner Sanctum',TITLE).replace('Might & Magic - Secret of the Inner Sanctum (USA).nes',FILE).replace('might_magic','wizardry').replace('const/16 v2, 0x47','const/16 v2, 0x48');hook='    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf';assert s.count(hook)==1;s=s.replace(hook,new+'\n\n'+hook);p.write_text(s)
 p=S/'GameRomDownloadCatalog.smali';s=p.read_text()
 if '"'+ID+'"' not in s:
  s,n=re.subn(r'const/16 v0, 0x44(?=\s+new-array v0, v0, \[Lkotlin/Pair;)','const/16 v0, 0x45',s,count=1);assert n==1
  new=block(s,'might_and_magic_nes','    aput-object v1, v0, v5').replace('might_and_magic_nes',ID).replace('Might & Magic - Secret of the Inner Sanctum (USA).nes',FILE).replace('https://mega.nz/file/Y05yVS4Y#fk24S81Vam1brz0BqpPS8POdqNaGFK1WdGlqy2dxrMU','https://mega.nz/file/90oRVYqL#NcZNVHCys-MKzDMwfxjJkIfgJ2hzALROS6E6f0xjrtk').replace('const/16 v5, 0x43','const/16 v5, 0x44');hook='    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf';assert s.count(hook)==1;s=s.replace(hook,new+'\n\n'+hook);p.write_text(s)
 p=S/'MainActivity.smali';s=p.read_text()
 if '.method private final showWizardryTracker()V' not in s:
  at=s.index('.method private final showMightMagicTracker()V');end=s.index('.end method',at)+len('.end method');s+='\n\n'+s[at:end].replace('MightMagic','Wizardry').replace('mightmagic','wizardry').replace('might_and_magic_nes',ID)+'\n'
  hook='    :might_magic_other\n';assert s.count(hook)==1;s=s.replace(hook,hook+'''
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;
    move-result-object v1
    const-string v2, "wizardry_proving_grounds_nes"
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :wizardry_other
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/MainActivity;->showWizardryTracker()V
    return-void
    :wizardry_other
''');hook='    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V';assert s.count(hook)==1;s=s.replace(hook,hook+'\n'+hook.replace('mightmagic/MightMagic','wizardry/Wizardry'));p.write_text(s)
  p=S/'MainActivity$showWizardryTracker$1.smali';assert not p.exists();p.write_text((S/'MainActivity$showMightMagicTracker$1.smali').read_text().replace('MightMagic','Wizardry').replace('mightmagic','wizardry'))
 p=ROOT/'Android/source/com/chimeragaming/pixelnavigator/ui/GameFamiliesHome.java';s=p.read_text();hook='new Family("zelda",';idx=s.index(hook)
 if 'new Family("wizardry",' not in s:s=s[:idx]+'new Family("wizardry", "Wizardry", "category_logo_wizardry"),\n            '+s[idx:];p.write_text(s)
 p=ROOT/'Android/source/com/chimeragaming/pixelnavigator/ui/GameCoverView.java';s=p.read_text().replace('gameId.equals("might_and_magic_nes"))','gameId.equals("might_and_magic_nes") || gameId.equals("wizardry_proving_grounds_nes"))');p.write_text(s)
 p=ROOT/'Scripts/Compile-Helpers.ps1';s=p.read_text()
 if 'games/wizardry' not in s:s+='''
$wizardryTarget = Join-Path $projectRoot 'Android/smali_classes18/com/chimeragaming/pixelnavigator/games/wizardry'
New-Item -ItemType Directory -Path $wizardryTarget -Force | Out-Null
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/wizardry" -Filter '*.smali' | Copy-Item -Destination $wizardryTarget -Force
''';p.write_text(s)
 art=ROOT/'Assets/app-assets/shared/nes_box_art';shutil.copyfile(ROOT/'build/wizardry-nes-053/reference-art/original-nes-front.jpg',art/(ID+'.jpg'))
 im=Image.open(ROOT/'build/wizardry-nes-053/native-session1/native-title.png').convert('RGBA');logo=im.crop((38,52,236,96));pixels=list(logo.getdata());logo.putdata([(r,g,b,0 if max(r,g,b)==0 else a)for r,g,b,a in pixels]);logo.save(ROOT/'Assets/android-res/drawable/category_logo_wizardry.png');waiting=ROOT/'Assets/app-assets/shared'/ID;waiting.mkdir(exist_ok=True);im.crop((32,44,240,176)).save(waiting/'waiting.png')
 maps=ROOT/'Maps/NES/wizardry/wizardry_proving_grounds/usa-r1';maps.mkdir(parents=True,exist_ok=True);zpath=maps/'wizardry_proving_grounds_native_maps_r1.zip';stage=ROOT/'build/wizardry-nes-053/native-maps';files=['catalog.json','mazes.bin']
 if not zpath.exists():
  with zipfile.ZipFile(zpath,'w',zipfile.ZIP_DEFLATED,compresslevel=9)as z:
   for name in files:z.write(stage/name,'maps/'+name)
 with zipfile.ZipFile(zpath)as z:
  for name in files:assert z.read('maps/'+name)==(stage/name).read_bytes()
 p=ROOT/'Assets/app-assets/game_asset_packs.json';packs=json.loads(p.read_text());new=dict(gameId=ID,displayName=TITLE,version='USA',installVersion='usa-r1',mapFolder='wizardry_proving_grounds',installedBytes=sum((stage/n).stat().st_size for n in files),shards=[dict(name=zpath.name,url='https://raw.githubusercontent.com/ChimeraGaming/PixelNavigator/main/'+zpath.relative_to(ROOT).as_posix(),sha256=hashlib.sha256(zpath.read_bytes()).hexdigest(),bytes=zpath.stat().st_size)])
 old=next((p for p in packs['packs']if p['gameId']==ID),None)
 if old is None:packs['packs'].append(new);p.write_text(json.dumps(packs,separators=(',',':'))+'\n')
 else:assert old==new
 p=ROOT/'Scripts/on-demand-map-packs.json';demand=json.loads(p.read_text())
 if ID not in demand:demand.append(ID);demand.sort();p.write_text(json.dumps(demand,separators=(',',':'))+'\n')
 p=ROOT/'README.md';s=p.read_text()
 if '| Wizardry: Proving Grounds of the Mad Overlord |' not in s:
  rows=[x for x in s.splitlines()if '| The Bard' in x];assert len(rows)==1;s=s.replace(rows[0],rows[0]+'\n| Wizardry: Proving Grounds of the Mad Overlord | Preview | N/A |');p.write_text(s)
 p=ROOT/'Android/AndroidManifest.xml';s=p.read_text();assert 'android:versionCode="467"' in s or 'android:versionCode="468"' in s;s=s.replace('android:versionCode="467"','android:versionCode="468"');p.write_text(s)
 print(json.dumps(dict(profile=ID,versionCode=468,pack=new,remoteMapDownloadVerified=False,originalCoverAspectPreserved=True)))
if __name__=='__main__':main()
