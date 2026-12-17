"""Integrate the verified USA Bard's Tale profile and native companion."""
from pathlib import Path
import re,shutil
from PIL import Image
ROOT=Path(__file__).resolve().parents[1]
S=ROOT/'Android/smali_classes3/com/chimeragaming/pixelnavigator'
def block(text,identifier,end_marker):
 at=text.index('"'+identifier+'"');start=text.rfind('    new-instance v1,',0,at);end=text.index(end_marker,at)+len(end_marker);return text[start:end]
def main():
 p=S/'GameRegistry.smali';s=p.read_text()
 if '"bards_tale_nes"' not in s:
  s,n=re.subn(r'const/16 v0, 0x46(?=\s+new-array v0, v0, \[Lcom/chimeragaming/pixelnavigator/GameProfile;)', 'const/16 v0, 0x47',s,count=1);assert n==1
  template=block(s,'final_fantasy_iii_nes','    aput-object v1, v0, v2')
  new=template.replace('final_fantasy_iii_nes','bards_tale_nes').replace('final_fantasy','bards_tale').replace('Final Fantasy III (Japan) (En) (v1.3) (Chaos Rush).nes',"Bard's Tale, The (USA).nes").replace('Final Fantasy III',"The Bard's Tale").replace('English / Chaos Rush 1.3','USA').replace('TrackingSupport;->LIVE:','TrackingSupport;->PREVIEW:').replace('const/16 v2, 0x42','const/16 v2, 0x46')
  hook='    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf';assert s.count(hook)==1;s=s.replace(hook,new+'\n\n'+hook);p.write_text(s)
 p=S/'GameRomDownloadCatalog.smali';s=p.read_text()
 if '"bards_tale_nes"' not in s:
  s,n=re.subn(r'const/16 v0, 0x42(?=\s+new-array v0, v0, \[Lkotlin/Pair;)', 'const/16 v0, 0x43',s,count=1);assert n==1
  at=s.index('"final_fantasy_iii_nes"');start=s.rfind('    new-instance v1,',0,at);end=s.index('    aput-object v1, v0, v5',at)+len('    aput-object v1, v0, v5');new=s[start:end].replace('https://mega.nz/file/cxInHRAY#WV_1I0A7otQc7bb2_abf2XXSUQlgiMRAnwFEmKMtESE','https://mega.nz/file/88YxiZLK#RIqri_yAdw9gw1IfuJNKeskUNRQTKUb0uX15EX_Bm-0').replace('Final Fantasy III (Japan) (En) (v1.3) (Chaos Rush).nes',"Bard's Tale, The (USA).nes").replace('final_fantasy_iii_nes','bards_tale_nes').replace('const/16 v5, 0x3f','const/16 v5, 0x42')
  hook='    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf';assert s.count(hook)==1;s=s.replace(hook,new+'\n\n'+hook);p.write_text(s)
 p=S/'MainActivity.smali';s=p.read_text()
 if '.method private final showBardsTaleTracker()V' not in s:
  start=s.index('.method private final showFinalFantasyIIITracker()V');end=s.index('.end method',start)+len('.end method');new=s[start:end].replace('FinalFantasyIII','BardsTale').replace('finalfantasyiii','bardstale').replace('final_fantasy_iii_nes','bards_tale_nes');s+='\n\n'+new+'\n'
  hook='    :final_fantasy_iii_other\n';assert s.count(hook)==1;s=s.replace(hook,hook+'''
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;
    move-result-object v1
    const-string v2, "bards_tale_nes"
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :bards_tale_other
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/MainActivity;->showBardsTaleTracker()V
    return-void
    :bards_tale_other
''')
  ready='    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V';assert s.count(ready)==1;s=s.replace(ready,ready+'\n'+ready.replace('finalfantasyiii/FinalFantasyIII','bardstale/BardsTale'));p.write_text(s)
  original=S/'MainActivity$showFinalFantasyIIITracker$1.smali';target=S/'MainActivity$showBardsTaleTracker$1.smali';assert not target.exists();target.write_text(original.read_text().replace('FinalFantasyIII','BardsTale').replace('finalfantasyiii','bardstale'))
 p=ROOT/'Android/source/com/chimeragaming/pixelnavigator/ui/GameFamiliesHome.java';s=p.read_text();hook='new Family("mario", "Mario", "category_logo_super_mario"),';new='new Family("bards_tale", "The Bard\'s Tale", "category_logo_bards_tale"),'
 if new not in s:assert s.count(hook)==1;s=s.replace(hook,new+'\n            '+hook);p.write_text(s)
 p=ROOT/'Android/source/com/chimeragaming/pixelnavigator/ui/GameCoverView.java';s=p.read_text().replace('gameId.equals("final_fantasy_iii_nes") ?', '(gameId.equals("final_fantasy_iii_nes") || gameId.equals("bards_tale_nes")) ?').replace('if (gameId.equals("final_fantasy_iii_nes") && image instanceof ImageView)','if ((gameId.equals("final_fantasy_iii_nes") || gameId.equals("bards_tale_nes")) && image instanceof ImageView)');p.write_text(s)
 art=ROOT/'Assets/app-assets/shared/nes_box_art';art.mkdir(parents=True,exist_ok=True);shutil.copyfile(ROOT/'build/bards-tale-nes-053/reference-art/original-nes-front.jpg',art/'bards_tale_nes.jpg')
 image=Image.open(ROOT/'build/bards-tale-nes-053/private-boot/boot.png');image.crop((26,34,242,160)).save(ROOT/'Assets/android-res/drawable/category_logo_bards_tale.png')
 print('Bards Tale native maze preview, exact supplied download, original NES cover and native title logo integrated locally. No unrelated game data changed.')
if __name__=='__main__':main()
