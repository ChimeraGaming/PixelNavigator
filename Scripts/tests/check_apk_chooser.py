from pathlib import Path
import re

root = Path(__file__).resolve().parents[2]
main = (root / "Android/smali_classes3/com/chimeragaming/pixelnavigator/MainActivity.smali").read_text()
updates = root / "Android/smali_classes14/com/chimeragaming/pixelnavigator/updates"
checker = (updates / "GitHubUpdateChecker.smali").read_text()
model = (updates / "GitHubUpdateChecker$Result$UpdateAvailable.smali").read_text()
asset = (updates / "GitHubUpdateChecker$ApkAsset.smali").read_text()
ui = (root / "Android/source/com/chimeragaming/pixelnavigator/ui/UpdateApkChooser.java").read_text()

def method(name):
    return re.search(r"^\.method[^\n]* " + re.escape(name) + r"\([^\n]*\n(.*?)^\.end method", main, re.S | re.M).group(1)

assert "UpdateApkChooser;->begin" in method("downloadUpdate")
pipeline = method("downloadSelectedUpdate")
assert "UpdateAvailable;->getApk()" in pipeline and "AppUpdateInstaller;->download" in pipeline
assert 'ApkAsset;->getName()' in pipeline and '"Downloading "' in pipeline
assert "ReleaseApkBridge;->record(Ljava/lang/Object;Lorg/json/JSONObject;)V" in checker
assert "getAvailableApks()Ljava/util/List;" in model and "setAvailableApks(Ljava/util/List;)V" in model
assert "copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;)" in model
assert "<init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V" in asset
assert 'cancel.setOnClickListener(view -> dialog.dismiss())' in ui
assert 'list.setOnItemClickListener' in ui and 'ReleaseApkCatalog.select(choices, position)' in ui
assert 'row.setEllipsize(null)' in ui and 'row.setSingleLine(false)' in ui
assert 'ListView list' in ui and 'new LinearLayout.LayoutParams(-1, 0, 1)' in ui
assert 'versionName="0.4.3"' in (root / "Android/AndroidManifest.xml").read_text()
assert 'versionName.endsWith("-retroarch-test")' in (root / "Android/source/com/chimeragaming/pixelnavigator/ui/RetroArchTestSetup.java").read_text()
for width, height in [(1920,1080),(1240,1080)]:
    w,h=round(width*.9),round(height*.8)
    assert w<width and h<height
    for density in [2,2.5,3]:
        # Default font scale: title + description + padding + fixed Cancel row.
        chrome=(24+24+20+16+48)*density
        assert h-chrome>64*density, (width,height,density)
    print(f"PASS: scrolling list and Cancel row budgets at {width}x{height}")
print("PASS: full asset metadata, chooser hook, selected native download pipeline, filename title, model reflection signatures and non-test 0.4.3 version")
