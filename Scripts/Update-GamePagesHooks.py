from pathlib import Path
import re

root = Path(__file__).resolve().parent.parent
path = root / 'Android/smali_classes10/com/chimeragaming/pixelnavigator/ui/CompanionHudView.smali'
source = path.read_text(encoding='utf-8')
hud = 'Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;'
pages = 'Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;'
if '.field private gamePages:' not in source:
    source = source.replace('# instance fields', '# instance fields\n.field private gamePages:' + pages, 1)
if '->install(Landroid/view/View;)V' not in source:
    start = source.index('.method public constructor <init>')
    end = source.index('.end method', start)
    constructor = source[start:end]
    constructor = constructor.replace('    return-void', f'    invoke-static {{v0}}, {pages}->install(Landroid/view/View;)V\n\n    return-void', 1)
    source = source[:start] + constructor + source[end:]
source = re.sub(r'\.method private final drawNavigation\(Landroid/graphics/Canvas;\)V.*?\.end method',
    f'.method private final drawNavigation(Landroid/graphics/Canvas;)V\n    .locals 0\n    invoke-static {{p1, p0}}, {pages}->drawNavigation(Landroid/graphics/Canvas;Landroid/view/View;)V\n    return-void\n.end method', source, count=1, flags=re.S)
if '->geometry(Landroid/view/View;)V' not in source:
    marker = '    :castlevania_geometry_done\n'
    assert marker in source
    source = source.replace(marker, marker + f'    invoke-static {{p0}}, {pages}->geometry(Landroid/view/View;)V\n', 1)
if '.method public dispatchTouchEvent(' not in source:
    source += f'''\n.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    invoke-static {{p0, p1}}, {pages}->touch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :native_touch
    const/4 v0, 0x1
    return v0
    :native_touch
    invoke-super {{p0, p1}}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    return v0
.end method
'''
path.write_text(source, encoding='utf-8')
print('Shared Bag, Party, Map, Dex navigation hooks installed.')
