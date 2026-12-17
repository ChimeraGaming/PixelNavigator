"""Route app game-asset reads through the installed game ZIP fallback."""

import re
import sys
import time
from pathlib import Path


root = Path(sys.argv[1]).resolve()
excluded = {
    "GameAssetOpener.smali",
    "WaterBlueBundledMaps.smali",
    "CrystalAssets.smali",
    "Bof1GbaAssets.smali",
}
pattern = re.compile(
    r"invoke-virtual(?P<range>/range)?(?P<registers>\s+\{[^}]+\},\s+)"
    r"Landroid/content/res/AssetManager;->open\(Ljava/lang/String;\)Ljava/io/InputStream;"
)
replacement = (
    r"invoke-static\g<range>\g<registers>"
    r"Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open"
    r"(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;"
)
changed = 0
for path in root.glob("smali_classes*/com/chimeragaming/pixelnavigator/**/*.smali"):
    if path.name in excluded or "assets" in path.relative_to(root).parts:
        continue
    original = path.read_text(encoding="utf-8")
    patched, count = pattern.subn(replacement, original)
    if count:
        for attempt in range(5):
            try:
                path.write_text(patched, encoding="utf-8")
                break
            except PermissionError:
                if attempt == 4:
                    raise
                time.sleep(0.25)
        changed += count
if changed < 70:
    raise SystemExit(f"Only {changed} game asset opens were patched; expected at least 70")
print(f"Patched {changed} app asset opens for installed game ZIPs.")
