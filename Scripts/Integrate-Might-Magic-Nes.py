"""Integrate the verified USA Might and Magic native maze preview."""
from pathlib import Path
import re
ROOT=Path(__file__).resolve().parents[1];S=ROOT/'Android/smali_classes3/com/chimeragaming/pixelnavigator'
def native_block(s,identifier,ending):
 at=s.index('"'+identifier+'"');start=s.rfind('    new-instance v1,',0,at);end=s.index(ending,at)+len(ending);return s[start:end]
def main():
 p=S/'GameRegistry.smali';s=p.read_text()
 if '"might_and_magic_nes"' not in s:
  s,n=re.subn(r'const/16 v0, 0x47(?=\s+new-array v0, v0, \[Lcom/chimeragaming/pixelnavigator/GameProfile;)', 'const/16 v0, 0x48',s,count=1);assert n==1
  new=native_block(s,'bards_tale_nes','    aput-object v1, v0, v2').replace('bards_tale_nes','might_and_magic_nes').replace('bards_tale','might_magic').replace("Bard's Tale, The (USA).nes",'Might & Magic - Secret of the Inner Sanctum (USA).nes').replace("The Bard's Tale",'Might & Magic: Secret of the Inner Sanctum').replace('const/16 v2, 0x46','const/16 v2, 0x47')
  hook='    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf';assert s.count(hook)==1;s=s.replace(hook,new+'\n\n'+hook);p.write_text(s)
 p=S/'GameRomDownloadCatalog.smali';s=p.read_text()
 if '"might_and_magic_nes"' not in s:
  s,n=re.subn(r'const/16 v0, 0x43(?=\s+new-array v0, v0, \[Lkotlin/Pair;)', 'const/16 v0, 0x44',s,count=1);assert n==1
  new=native_block(s,'bards_tale_nes','    aput-object v1, v0, v5').replace('bards_tale_nes','might_and_magic_nes').replace("Bard's Tale, The (USA).nes",'Might & Magic - Secret of the Inner Sanctum (USA).nes').replace('https://mega.nz/file/88YxiZLK#RIqri_yAdw9gw1IfuJNKeskUNRQTKUb0uX15EX_Bm-0','https://mega.nz/file/Y05yVS4Y#fk24S81Vam1brz0BqpPS8POdqNaGFK1WdGlqy2dxrMU').replace('const/16 v5, 0x42','const/16 v5, 0x43')
  hook='    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf';assert s.count(hook)==1;s=s.replace(hook,new+'\n\n'+hook);p.write_text(s)
 p=S/'MainActivity.smali';s=p.read_text()
 if '.method private final showMightMagicTracker()V' not in s:
  start=s.index('.method private final showBardsTaleTracker()V');end=s.index('.end method',start)+len('.end method');new=s[start:end].replace('BardsTale','MightMagic').replace('bardstale','mightmagic').replace('bards_tale_nes','might_and_magic_nes');s+='\n\n'+new+'\n'
  hook='    :bards_tale_other\n';assert s.count(hook)==1;s=s.replace(hook,hook+'''
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;
    move-result-object v1
    const-string v2, "might_and_magic_nes"
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :might_magic_other
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/MainActivity;->showMightMagicTracker()V
    return-void
    :might_magic_other
''')
  ready='    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V';assert s.count(ready)==1;s=s.replace(ready,ready+'\n'+ready.replace('bardstale/BardsTale','mightmagic/MightMagic'));p.write_text(s)
  p=S/'MainActivity$showMightMagicTracker$1.smali';assert not p.exists();p.write_text((S/'MainActivity$showBardsTaleTracker$1.smali').read_text().replace('BardsTale','MightMagic').replace('bardstale','mightmagic'))
 p=ROOT/'Android/source/com/chimeragaming/pixelnavigator/ui/GameFamiliesHome.java';s=p.read_text();hook='new Family("bards_tale", "The Bard\'s Tale", "category_logo_bards_tale"),';new='new Family("might_magic", "Might & Magic", "category_logo_might_magic"),'
 if new not in s:assert s.count(hook)==1;s=s.replace(hook,hook+'\n            '+new);p.write_text(s)
 p=ROOT/'Android/source/com/chimeragaming/pixelnavigator/ui/GameCoverView.java';s=p.read_text().replace('gameId.equals("bards_tale_nes"))','gameId.equals("bards_tale_nes") || gameId.equals("might_and_magic_nes"))');p.write_text(s)
 p=ROOT/'Scripts/Compile-Helpers.ps1';s=p.read_text()
 if 'games/mightmagic' not in s:s+='''
$mightMagicTarget = Join-Path $projectRoot 'Android/smali_classes18/com/chimeragaming/pixelnavigator/games/mightmagic'
New-Item -ItemType Directory -Path $mightMagicTarget -Force | Out-Null
Get-ChildItem -LiteralPath "$decoded/smali/com/chimeragaming/pixelnavigator/games/mightmagic" -Filter '*.smali' | Copy-Item -Destination $mightMagicTarget -Force
''';p.write_text(s)
 print('Exact supplied USA ROM, original NES artwork, own family and native maze preview registered locally.')
if __name__=='__main__':main()
