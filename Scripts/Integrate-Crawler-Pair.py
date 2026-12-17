"""Integrate the verified crawler pair after their native behavior and display gates pass."""
from pathlib import Path
import json,re,hashlib,shutil,zipfile
ROOT=Path(__file__).resolve().parents[1];S=ROOT/'Android/smali_classes3/com/chimeragaming/pixelnavigator';GAMES=[dict(folder='swords-serpents-nes-053',id='swords_and_serpents_nes',title='Swords and Serpents',file='Swords and Serpents (USA).nes',category='swords_serpents',family='Swords and Serpents',namespace='swordsserpents',view='SwordsSerpentsTrackingView',method='showSwordsSerpentsTracker',ra=2003,version='usa-r1'),dict(folder='pool-radiance-nes-053',id='pool_of_radiance_nes',title='Pool of Radiance',file='AD&D Pool of Radiance (U).nes',category='advanced_dungeons_dragons',family='Advanced Dungeons & Dragons',namespace='poolradiance',view='PoolRadianceTrackingView',method='showPoolRadianceTracker',ra=1523,version='usa-r1')]
def block(s,id,end):
 at=s.index('"'+id+'"');start=s.rfind('    new-instance v1,',0,at);finish=s.index(end,at)+len(end);return s[start:finish]
def expand(s,kind):
 m=re.search(r'(const/16 v0, )0x([0-9a-f]+)(?=\s+new-array v0, v0, '+re.escape(kind)+')',s);assert m;old=int(m.group(2),16);return s[:m.start(2)]+format(old+2,'x')+s[m.end(2):],old

def main():
 for g in GAMES:
  folder=ROOT/'build'/g['folder'];proof=json.loads((folder/'full-integration-gates.json').read_text());assert proof['passed']and proof['nativeCoverageCompleteForIntegration']and proof['noPreview'],g['id']
 p=S/'GameRegistry.smali';s=p.read_text();assert all('"'+g['id']+'"'not in s for g in GAMES);s,size=expand(s,'[Lcom/chimeragaming/pixelnavigator/GameProfile;');template=block(s,'wizardry_proving_grounds_nes','    aput-object v1, v0, v2');blocks=[]
 for offset,g in enumerate(GAMES):
  t=template.replace('wizardry_proving_grounds_nes',g['id']).replace('Wizardry: Proving Grounds of the Mad Overlord',g['title']).replace('Wizardry - Proving Grounds of the Mad Overlord (USA).nes',g['file']).replace('const-string v11, "wizardry"','const-string v11, "'+g['category']+'"').replace('TrackingSupport;->PREVIEW:','TrackingSupport;->LIVE:');t=re.sub(r'const/16 v2, 0x[0-9a-f]+(?=\s+aput-object v1, v0, v2)','const/16 v2, '+hex(size+offset),t);blocks.append(t)
 hook='    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf';assert s.count(hook)==1;s=s.replace(hook,'\n\n'.join(blocks)+'\n\n'+hook);p.write_text(s)
 p=S/'GameRomDownloadCatalog.smali';s=p.read_text();s,size=expand(s,'[Lkotlin/Pair;');template=block(s,'wizardry_proving_grounds_nes','    aput-object v1, v0, v5');url='https://mega.nz/file/90oRVYqL#NcZNVHCys-MKzDMwfxjJkIfgJ2hzALROS6E6f0xjrtk';assert url in template;blocks=[]
 for offset,g in enumerate(GAMES):
  source=json.loads((ROOT/'build'/g['folder']/'download-verification.json').read_text())['sourceUrl'];t=template.replace('wizardry_proving_grounds_nes',g['id']).replace('Wizardry - Proving Grounds of the Mad Overlord (USA).nes',g['file']).replace(url,source);t=re.sub(r'const/16 v5, 0x[0-9a-f]+(?=\s+aput-object v1, v0, v5)','const/16 v5, '+hex(size+offset),t);blocks.append(t)
 hook='    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf';assert s.count(hook)==1;p.write_text(s.replace(hook,'\n\n'.join(blocks)+'\n\n'+hook))
 p=S/'MainActivity.smali';s=p.read_text();at=s.index('.method private final showWizardryTracker()V');end=s.index('.end method',at)+len('.end method');template=s[at:end];routes=[];readiness=[]
 for g in GAMES:
  old='games/wizardry/WizardryTrackingView';new='games/'+g['namespace']+'/'+g['view'];t=template.replace('showWizardryTracker',g['method']).replace(old,new).replace('wizardry_proving_grounds_nes',g['id']);s+='\n\n'+t+'\n';dest=S/('MainActivity$'+g['method']+'$1.smali');assert not dest.exists();dest.write_text((S/'MainActivity$showWizardryTracker$1.smali').read_text().replace('showWizardryTracker',g['method']).replace(old,new));label=g['id']+'_other';routes.append('''    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;
    move-result-object v1
    const-string v2, "ID"
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :LABEL
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/MainActivity;->METHOD()V
    return-void
    :LABEL
'''.replace('ID',g['id']).replace('LABEL',label).replace('METHOD',g['method']));readiness.append('    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/'+new+';->configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V')
 hook='    :wizardry_other\n';assert s.count(hook)==1;s=s.replace(hook,hook+'\n'.join(routes));hook='    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryTrackingView;->configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V';assert s.count(hook)==1;p.write_text(s.replace(hook,hook+'\n'+'\n'.join(readiness)))
 p=ROOT/'Android/source/com/chimeragaming/pixelnavigator/ui/GameCoverView.java';s=p.read_text();needle='gameId.startsWith("wizardry_")';s=s.replace(needle,'('+needle+' || gameId.equals("swords_and_serpents_nes") || gameId.equals("pool_of_radiance_nes"))');p.write_text(s)
 p=ROOT/'Android/source/com/chimeragaming/pixelnavigator/ui/GameFamiliesHome.java';s=p.read_text();hook='    private static final Family[] FAMILIES = {';assert hook in s;s=s.replace(hook,hook+'\n'+''.join('            new Family("'+g['category']+'", "'+g['family']+'", "category_logo_'+g['category']+'"),\n'for g in GAMES));needle='return "bards_tale".equals(id) || "might_magic".equals(id) || "wizardry".equals(id);';assert needle in s;s=s.replace(needle,needle[:-1]+' || "swords_serpents".equals(id) || "advanced_dungeons_dragons".equals(id);');p.write_text(s)
 p=ROOT/'Android/source/com/chimeragaming/pixelnavigator/ui/RetroAchievementsView.java';s=p.read_text();hook='    private static final Map<String,Integer> VERIFIED=new LinkedHashMap<>();';assert hook in s;s=s.replace('        VERIFIED.put("wizardry_proving_grounds_nes",2081);','        VERIFIED.put("swords_and_serpents_nes",2003);VERIFIED.put("pool_of_radiance_nes",1523);\n        VERIFIED.put("wizardry_proving_grounds_nes",2081);');p.write_text(s)
 p=ROOT/'Scripts/Compile-Helpers.ps1';s=p.read_text();hook="$wizardryTarget = Join-Path $projectRoot 'Android/smali_classes18/com/chimeragaming/pixelnavigator/games/wizardry'";assert hook in s;inserts=[]
 for g in GAMES:inserts.append('$'+g['namespace']+'Target = Join-Path $projectRoot \'Android/smali_classes18/com/chimeragaming/pixelnavigator/games/'+g['namespace']+'\'\nNew-Item -ItemType Directory -Path $'+g['namespace']+'Target -Force | Out-Null\nGet-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/'+g['namespace']+'" -Filter \'*.smali\' | Copy-Item -Destination $'+g['namespace']+'Target -Force\n')
 p.write_text(s.replace(hook,'\n'.join(inserts)+'\n'+hook))
 finish_assets()

def finish_assets():
 packsPath=ROOT/'Assets/app-assets/game_asset_packs.json';packs=json.loads(packsPath.read_text());raPath=ROOT/'Assets/app-assets/retroachievements_games.json';ra=json.loads(raPath.read_text());demandPath=ROOT/'Scripts/on-demand-map-packs.json';demand=json.loads(demandPath.read_text());delivery=[]
 for g in GAMES:
  f=ROOT/'build'/g['folder'];candidate=f/'asset-candidate';shutil.copyfile(candidate/'boxart.png',ROOT/'Assets/app-assets/shared/nes_box_art'/(g['id']+'.png'));shared=ROOT/'Assets/app-assets/shared'/g['id'];shared.mkdir(exist_ok=True);shutil.copyfile(candidate/'waiting.png',shared/'waiting.png');shutil.copyfile(candidate/'family.png',ROOT/'Assets/android-res/drawable'/('category_logo_'+g['category']+'.png'));folder=ROOT/'Maps/NES'/g['category']/g['id'].removesuffix('_nes')/g['version'];folder.mkdir(parents=True,exist_ok=True);packFile=folder/(g['id'].removesuffix('_nes')+'_native_maps_battle_r1.zip');assert not packFile.exists();files={p.relative_to(candidate).as_posix():p for sub in('maps','battle','world')if(candidate/sub).exists()for p in(candidate/sub).rglob('*')if p.is_file()}
  with zipfile.ZipFile(packFile,'w',zipfile.ZIP_DEFLATED,compresslevel=9)as z:
   for name,source in sorted(files.items()):z.write(source,name)
  with zipfile.ZipFile(packFile)as z:
   for name,source in files.items():assert z.read(name)==source.read_bytes()
  pack=dict(gameId=g['id'],displayName=g['title'],version='USA',installVersion=g['version'],mapFolder=g['id'].removesuffix('_nes'),installedBytes=sum(p.stat().st_size for p in files.values()),shards=[dict(name=packFile.name,url='https://raw.githubusercontent.com/ChimeraGaming/PixelNavigator/main/'+packFile.relative_to(ROOT).as_posix(),sha256=hashlib.sha256(packFile.read_bytes()).hexdigest(),bytes=packFile.stat().st_size)]);assert all(p['gameId']!=g['id']for p in packs['packs']);packs['packs'].append(pack);demand.append(g['id']);ra['games'][g['id']]=dict(gameId=g['ra'],consoleId=7,title=g['title'],status='published',suppliedRomSupported=True);delivery.append(dict(gameId=g['id'],pack=pack,files=len(files),fileHashes={n:hashlib.sha256(p.read_bytes()).hexdigest()for n,p in files.items()},publicMapDownloadVerified=False,noCartridgeCodeInPack=True))
 packsPath.write_text(json.dumps(packs,separators=(',',':'))+'\n');raPath.write_text(json.dumps(ra,separators=(',',':'))+'\n');demandPath.write_text(json.dumps(sorted(set(demand)),separators=(',',':'))+'\n')
 p=ROOT/'README.md';s=p.read_text();hook=next(l for l in s.splitlines()if l.startswith('| Might & Magic: Secret of the Inner Sanctum |'));s=s.replace(hook,hook+'\n| Swords and Serpents | ✓ | N/A |\n| Pool of Radiance | ✓ | N/A |');p.write_text(s)
 p=ROOT/'Android/AndroidManifest.xml';s=p.read_text();assert 'android:versionCode="491"'in s and 'android:versionName="0.5.3"'in s;p.write_text(s.replace('android:versionCode="491"','android:versionCode="492"'));(ROOT/'build/crawler-pair-053').mkdir(exist_ok=True);(ROOT/'build/crawler-pair-053/integration-staging.json').write_text(json.dumps(dict(versionCode=492,games=delivery,ready=False),indent=2)+'\n');print(json.dumps([dict(id=x['gameId'],files=x['files'],bytes=x['pack']['installedBytes'])for x in delivery]))
if __name__=='__main__':
 import sys
 if '--resume-assets'in sys.argv:finish_assets()
 else:main()
