"""Stage the NES FFIII profile and its existing library integration hooks."""
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]
SMALI = ROOT / "Android/smali_classes3/com/chimeragaming/pixelnavigator"


def edit(path, change):
    text = path.read_text(encoding="utf-8")
    updated = change(text)
    if updated != text:
        path.write_text(updated, encoding="utf-8", newline="\n")


def registry(text):
    if '"final_fantasy_iii_nes"' in text:
        return text
    text = text.replace("const/16 v0, 0x42\n\n    new-array", "const/16 v0, 0x43\n\n    new-array", 1)
    block = text[text.index("    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;", text.index('"final_fantasy_vi_advance"')):text.index("    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf")]
    assert block.count('"dragon_warrior_iii"') == 1
    block = block.replace('"dragon_warrior_iii"', '"final_fantasy_iii_nes"').replace('"game_boy"', '"nes"')
    block = block.replace('"Dragon Warrior III"', '"Final Fantasy III"').replace('"USA / Game Boy Color"', '"English / Chaos Rush 1.3"')
    block = block.replace('"/storage/emulated/0/ROMs/gb/Dragon Warrior III (USA).gbc"', '"/storage/emulated/0/ROMs/nes/Final Fantasy III (Japan) (En) (v1.3) (Chaos Rush).nes"')
    block = block.replace('"dragon_quest"', '"final_fantasy"').replace("const/16 v2, 0x41", "const/16 v2, 0x42")
    target = "    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf"
    return text.replace(target, block + target, 1)


def catalog(text):
    if '"final_fantasy_iii_nes"' in text:
        return text
    text, count = re.subn(r"const/16 v0, 0x3f(?=\s+new-array)", "const/16 v0, 0x40", text, count=1)
    assert count == 1
    start = text.rindex("    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;")
    end = text.index("    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf", start)
    block = text[start:end]
    block = block.replace("https://mega.nz/file/0pJjnQBZ#GaqwruAOs5lRufuZhNmVBKNQcJy_Jz-8CN9m5WvHlgM", "https://mega.nz/file/cxInHRAY#WV_1I0A7otQc7bb2_abf2XXSUQlgiMRAnwFEmKMtESE")
    block = block.replace('"Breath of Fire (USA).gba"', '"Final Fantasy III (Japan) (En) (v1.3) (Chaos Rush).nes"')
    block = block.replace('"breath_of_fire_gba"', '"final_fantasy_iii_nes"').replace("const/16 v5, 0x3e", "const/16 v5, 0x3f")
    return text[:end] + block + text[end:]


def main_activity(text):
    if "showFinalFantasyIIITracker()V" not in text:
        start = text.index(".method private final showDragonWarriorIIITracker()V")
        end = text.index(".end method", start) + len(".end method")
        block = text[start:end].replace("DragonWarriorIII", "FinalFantasyIII").replace("dragonwarrioriii", "finalfantasyiii").replace("dragon_warrior_iii", "final_fantasy_iii_nes")
        text += "\n\n" + block + "\n"
        hook = "    :dragon_warrior_iii_other\n"
        replacement = hook + '''
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;
    move-result-object v1
    const-string v2, "final_fantasy_iii_nes"
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :final_fantasy_iii_other
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/MainActivity;->showFinalFantasyIIITracker()V
    return-void
    :final_fantasy_iii_other
'''
        assert text.count(hook) == 1
        text = text.replace(hook, replacement, 1)
    if "FinalFantasyIIIMods;->showBeforeLaunch" not in text:
        hook = '.method private final launchGame(Lcom/chimeragaming/pixelnavigator/GameProfile;)V\n    .locals 2\n'
        assert text.count(hook) == 1
        text = text.replace(hook, hook + '''    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyIIIMods;->showBeforeLaunch(Landroid/app/Activity;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :ffiii_mod_launch_continue
    return-void
    :ffiii_mod_launch_continue
''', 1)
    ready = "    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V\n"
    if "finalfantasyiii/FinalFantasyIIITrackingView;->configureReadiness" not in text:
        assert text.count(ready) == 1
        text = text.replace(ready, ready + ready.replace("dragonwarrioriii/DragonWarriorIII", "finalfantasyiii/FinalFantasyIII"), 1)
    if 'const-string v6, "nes"\n' not in text[text.index(".method private final showGames("):text.index(".method private final showGames(")+13000]:
        hook = "    :family_system\n    if-nez v2, :cond_3"
        assert text.count(hook) == 1
        text = text.replace("    if-eqz v3, :cond_3\n\n" + hook, '''    if-nez v3, :family_system
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/SystemProfile;->getId()Ljava/lang/String;
    move-result-object v3
    const-string v6, "nes"
    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :cond_3

''' + hook, 1)
    settings_start = text.index(".method private final showSettings()V")
    before, settings = text[:settings_start], text[settings_start:]
    if 'const-string v15, "nes"' not in settings:
        hook = "    const/4 v13, 0x4\n\n    new-array v14, v13, [Ljava/lang/String;"
        assert settings.count(hook) == 1
        settings = settings.replace(hook, hook.replace("0x4", "0x5"), 1)
        hook = "    invoke-static {v14}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;"
        settings = settings.replace(hook, '''    const-string v15, "nes"
    const/16 v16, 0x4
    aput-object v15, v14, v16

''' + hook, 1)
    return before + settings


def main():
    edit(SMALI / "GameRegistry.smali", registry)
    edit(SMALI / "GameRomDownloadCatalog.smali", catalog)
    edit(SMALI / "MainActivity.smali", main_activity)
    original = SMALI / "MainActivity$showDragonWarriorIIITracker$1.smali"
    target = SMALI / "MainActivity$showFinalFantasyIIITracker$1.smali"
    target.write_text(original.read_text().replace("DragonWarriorIII", "FinalFantasyIII").replace("dragonwarrioriii", "finalfantasyiii"), encoding="utf-8", newline="\n")
    cover = ROOT / "Assets/app-assets/shared/nes_box_art/final_fantasy_iii_nes.png"
    waiting = ROOT / "Assets/app-assets/shared/final_fantasy_iii_nes/waiting.png"
    if not cover.is_file() or not waiting.is_file():
        raise FileNotFoundError("Supply the existing Final Fantasy III cover and waiting artwork before integration")
    edit(ROOT / "Assets/android-res/values/public.xml", lambda text: text if 'name="system_nes"' in text else text.replace("</resources>", '    <public type="drawable" name="system_nes" id="0x7f0700d6" />\n</resources>'))
    edit(ROOT / "Android/smali_classes2/com/chimeragaming/pixelnavigator/R$drawable.smali", lambda text: text if " system_nes:I" in text else text + "\n.field public static final system_nes:I = 0x7f0700d6\n")
    print("NES FFIII profile, download, tracker hooks, native cover and splash staged in source.")


if __name__ == "__main__":
    main()
