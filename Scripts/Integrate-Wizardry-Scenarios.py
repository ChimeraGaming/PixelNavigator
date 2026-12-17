"""Stage the two supplied scenarios without replacing delivered builds or existing map packages."""
from pathlib import Path
import json,re,shutil,zipfile,hashlib
from PIL import Image
ROOT=Path(__file__).resolve().parents[1];P=ROOT/'build/wizardry-scenarios-053';S=ROOT/'Android/smali_classes3/com/chimeragaming/pixelnavigator'
GAMES=[(2,'wizardry_knight_of_diamonds_nes','Wizardry: Knight of Diamonds','USA','Wizardry - Knight of Diamonds - The Second Scenario (USA).nes','KnightDiamonds',2082),(3,'wizardry_legacy_of_llylgamyn_nes','Wizardry: Legacy of Llylgamyn','English menu translation v1.1','Wizardry III - Legacy of Llylgamyn (Japan) [T-En by MrRichard999 v1.1].nes','LegacyLlylgamyn',6281)]

def block(s,id,ending):
 at=s.index('"'+id+'"');start=s.rfind('    new-instance v1,',0,at);end=s.index(ending,at)+len(ending);return s[start:end]
def expand(s,kind):
 pattern=r'(const/16 v0, )0x([0-9a-f]+)(?=\s+new-array v0, v0, '+re.escape(kind)+')';m=re.search(pattern,s);assert m;old=int(m.group(2),16);return s[:m.start(2)]+format(old+2,'x')+s[m.end(2):],old

def main():
 proof=[]
 p=S/'GameRegistry.smali';s=p.read_text();assert all('"'+g[1]+'"'not in s for g in GAMES);s,size=expand(s,'[Lcom/chimeragaming/pixelnavigator/GameProfile;');template=block(s,'wizardry_proving_grounds_nes','    aput-object v1, v0, v2');hook='    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf';assert s.count(hook)==1
 blocks=[]
 for offset,(n,id,title,variant,file,method,ra)in enumerate(GAMES):
  t=template.replace('wizardry_proving_grounds_nes',id).replace('Wizardry: Proving Grounds of the Mad Overlord',title).replace('Wizardry - Proving Grounds of the Mad Overlord (USA).nes',file).replace('const-string v7, "USA"','const-string v7, "'+variant+'"').replace('TrackingSupport;->LIVE:','TrackingSupport;->PREVIEW:');t=re.sub(r'const/16 v2, 0x[0-9a-f]+(?=\s+aput-object v1, v0, v2)','const/16 v2, '+hex(size+offset),t);blocks.append(t)
 s=s.replace(hook,'\n\n'.join(blocks)+'\n\n'+hook);p.write_text(s)
 p=S/'GameRomDownloadCatalog.smali';s=p.read_text();s,size=expand(s,'[Lkotlin/Pair;');template=block(s,'wizardry_proving_grounds_nes','    aput-object v1, v0, v5');oldurl='https://mega.nz/file/90oRVYqL#NcZNVHCys-MKzDMwfxjJkIfgJ2hzALROS6E6f0xjrtk';assert oldurl in template;blocks=[]
 for offset,(n,id,title,variant,file,method,ra)in enumerate(GAMES):
  source=json.loads((P/f'scenario-{n}/download-verification.json').read_text())['sourceUrl'];t=template.replace('wizardry_proving_grounds_nes',id).replace('Wizardry - Proving Grounds of the Mad Overlord (USA).nes',file).replace(oldurl,source);t=re.sub(r'const/16 v5, 0x[0-9a-f]+(?=\s+aput-object v1, v0, v5)','const/16 v5, '+hex(size+offset),t);blocks.append(t)
 hook='    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf';assert s.count(hook)==1;s=s.replace(hook,'\n\n'.join(blocks)+'\n\n'+hook);p.write_text(s)
 p=S/'MainActivity.smali';s=p.read_text();at=s.index('.method private final showWizardryTracker()V');end=s.index('.end method',at)+len('.end method');template=s[at:end];hook='    :wizardry_other\n';assert s.count(hook)==1;routes=[]
 for n,id,title,variant,file,method,ra in GAMES:
  callback='showWizardry'+method+'Tracker';t=template.replace('showWizardryTracker',callback).replace('WizardryTrackingView','WizardryScenarioTrackingView').replace('wizardry_proving_grounds_nes',id);old='    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;-><init>(Landroid/content/Context;)V';new='    const-string v2, "'+id+'"\n'+old.replace('{v0, v1}','{v0, v1, v2}').replace('(Landroid/content/Context;)','(Landroid/content/Context;Ljava/lang/String;)');assert old in t;t=t.replace(old,new);s+='\n\n'+t+'\n';callbackFile=S/(f'MainActivity${callback}$1.smali');assert not callbackFile.exists();callbackFile.write_text((S/'MainActivity$showWizardryTracker$1.smali').read_text().replace('showWizardryTracker',callback).replace('WizardryTrackingView','WizardryScenarioTrackingView'))
  label='wizardry_scenario_'+str(n)+'_other';routes.append('    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;\n    move-result-object v1\n    const-string v2, "{id}"\n    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n    move-result v1\n    if-eqz v1, :{label}\n    invoke-direct {{p0}}, Lcom/chimeragaming/pixelnavigator/MainActivity;->{callback}()V\n    return-void\n    :{label}\n'.replace('{id}',id).replace('{label}',label).replace('{callback}',callback).replace('{{p0}}','{p0}'))
 s=s.replace(hook,hook+'\n'.join(routes));hook='    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryTrackingView;->configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V';assert hook in s;s=s.replace(hook,hook+'\n'+hook.replace('WizardryTrackingView','WizardryScenarioTrackingView'));p.write_text(s)
 p=ROOT/'Android/source/com/chimeragaming/pixelnavigator/ui/GameCoverView.java';s=p.read_text().replace('gameId.equals("wizardry_proving_grounds_nes")','gameId.startsWith("wizardry_")');s=s.replace(' || gameId.startsWith("wizardry_")) options.inSampleSize = 2;', ' || gameId.equals("wizardry_proving_grounds_nes")) options.inSampleSize = 2;');p.write_text(s)
 p=ROOT/'Android/source/com/chimeragaming/pixelnavigator/ui/WizardryDisplaySetup.java';s=p.read_text().replace('!"wizardry_proving_grounds_nes".equals(game.getClass().getMethod("getId").invoke(game))','!((String)game.getClass().getMethod("getId").invoke(game)).startsWith("wizardry_")');p.write_text(s)
 p=ROOT/'Android/source/com/chimeragaming/pixelnavigator/ui/LibraryOrder.java';s=p.read_text();hook='    private static String gameSortName(String id, String name) {';assert hook in s;s=s.replace(hook,hook+'\n        if ("wizardry_proving_grounds_nes".equals(id)) return "Wizardry 1";\n        if ("wizardry_knight_of_diamonds_nes".equals(id)) return "Wizardry 2";\n        if ("wizardry_legacy_of_llylgamyn_nes".equals(id)) return "Wizardry 3";');p.write_text(s)
 p=ROOT/'Assets/app-assets/game_asset_packs.json';packs=json.loads(p.read_text());raFile=ROOT/'Assets/app-assets/retroachievements_games.json';achievements=json.loads(raFile.read_text());demandPath=ROOT/'Scripts/on-demand-map-packs.json';demand=json.loads(demandPath.read_text())
 for n,id,title,variant,file,method,ra in GAMES:
  private=P/f'scenario-{n}';front=next((private/'reference-art').glob('original-front.*'));destination=ROOT/'Assets/app-assets/shared/nes_box_art'/(id+front.suffix);assert not destination.exists();shutil.copyfile(front,destination);waiting=ROOT/'Assets/app-assets/shared'/id;waiting.mkdir();im=Image.open(private/'native-session-1/title-a.png'if n==2 else private/'native-session-1/native-title.png').convert('RGBA');im.crop((30,30,240,164)).save(waiting/'waiting.png')
  folder=ROOT/'Maps/NES/wizardry'/id.removesuffix('_nes')/('usa-r1'if n==2 else'english-menu-1.1-r1');folder.mkdir(parents=True,exist_ok=True);zpath=folder/(id.removesuffix('_nes')+'_native_maps_battle_r1.zip');assert not zpath.exists();files={'maps/catalog.json':private/'native-maps/catalog.json','maps/mazes.bin':private/'native-maps/mazes.bin','maps/items.json':private/'native-items.json','battle/enemies.json':private/'native-enemy-art/enemies.json'}
  enemy=json.loads((private/'native-enemy-art/enemies.json').read_text());
  for e in enemy['enemies']:
   for art in e['art']:
    if art.get('file'):files['battle/'+art['file']]=private/'native-enemy-art'/art['file']
  with zipfile.ZipFile(zpath,'w',zipfile.ZIP_DEFLATED,compresslevel=9)as z:
   for name,source in sorted(files.items()):z.write(source,name)
  with zipfile.ZipFile(zpath)as z:
   for name,source in files.items():assert z.read(name)==source.read_bytes()
  pack=dict(gameId=id,displayName=title,version=variant,installVersion=folder.name,mapFolder=id.removesuffix('_nes'),installedBytes=sum(f.stat().st_size for f in files.values()),shards=[dict(name=zpath.name,url='https://raw.githubusercontent.com/ChimeraGaming/PixelNavigator/main/'+zpath.relative_to(ROOT).as_posix(),sha256=hashlib.sha256(zpath.read_bytes()).hexdigest(),bytes=zpath.stat().st_size)])
  assert all(p['gameId']!=id for p in packs['packs']);packs['packs'].append(pack);demand.append(id);achievements['games'][id]=dict(gameId=ra,consoleId=7,title=title,status='published',suppliedRomSupported=n==2)
  proof.append(dict(id=id,scenario=n,pack=pack,files=len(files),fileHashes={name:hashlib.sha256(source.read_bytes()).hexdigest()for name,source in files.items()},romLinkSupplied=True,publicMapDownloadVerified=False,suppliedRomRaCompatible=n==2))
 p.write_text(json.dumps(packs,separators=(',',':'))+'\n');raFile.write_text(json.dumps(achievements,separators=(',',':'))+'\n');demandPath.write_text(json.dumps(sorted(set(demand)),separators=(',',':'))+'\n')
 p=ROOT/'README.md';s=p.read_text();hook='| Wizardry: Proving Grounds of the Mad Overlord |';line=next(x for x in s.splitlines()if x.startswith(hook));s=s.replace(line,line+'\n| Wizardry: Knight of Diamonds | Preview | N/A |\n| Wizardry: Legacy of Llylgamyn | Preview | N/A |');p.write_text(s)
 p=ROOT/'Android/AndroidManifest.xml';s=p.read_text();assert 'android:versionCode="485"'in s;p.write_text(s.replace('android:versionCode="485"','android:versionCode="486"'))
 (P/'integration-staging.json').write_text(json.dumps(dict(versionCode=486,games=proof,ready=False),indent=2)+'\n');print(json.dumps([dict(id=p['id'],files=p['files'],installedBytes=p['pack']['installedBytes'])for p in proof]))
if __name__=='__main__':main()
