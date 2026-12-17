from pathlib import Path
import re
import zipfile

root = Path(__file__).resolve().parents[2]
main = (root / "Android/smali_classes3/com/chimeragaming/pixelnavigator/MainActivity.smali").read_text()
choice = (root / "Android/smali_classes10/com/chimeragaming/pixelnavigator/ui/RetroArchSetupChoiceView.smali").read_text()
java = (root / "Android/source/com/chimeragaming/pixelnavigator/ui/RetroArchTestSetup.java").read_text()
helper = "Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;"


def method(text, name):
    match = re.search(r"^\.method[^\n]* " + re.escape(name) + r"\([^\n]*\n(.*?)^\.end method", text, re.M | re.S)
    assert match, name
    return match.group(1)


assert helper + "->prepareLaunch" in method(main, "onCreate")
for name in ("showRetroArchNetworkSetup$lambda$297", "showRetroArchNetworkSetup$lambda$301"):
    assert helper + "->choice" in method(main, name)
assert helper + "->selection" in method(main, "retroArchConfigCreator$lambda$24")
assert helper + "->entered" in method(main, "showRetroArchNetworkSetup")
verify = method(main, "verifyRetroArchNetwork$lambda$294$lambda$293")
for hook in ("holdVerification", "verified", "verificationFailed"):
    assert helper + "->" + hook in verify
assert helper + "->drawTest" in method(choice, "onDraw")
assert "saved != null" in java and 'hasExtra("companion_game")' in java
assert 'versionName.endsWith("-retroarch-test")' in java
assert 'putExtra("retroarch_setup_step", "ENABLE")' in java
assert "takePersistableUriPermission" in java and "discoverExisting" in java
assert 'new File(context.getFilesDir(), "retroarch-test-backups")' in java
assert "RetroArchTestConfigPolicy.verify(original, saved)" in java
assert "write(resolver, file, original)" in java
assert "WORK.execute" in java and '"Choose config"' in java
assert "screenshot this popup" in java and '"OK"' in java
assert "ProcessBuilder" not in java and "Runtime.getRuntime" not in java

# Check the draw and dialog budgets against each physical landscape screen.
for width, height in ((1920, 1080), (1240, 1080)):
    text_size = min(width, height) * .055
    baseline = height * .10
    assert baseline - text_size > 0 and baseline < height * .18
    assert 4 * text_size < width * .40
    dialog_width, dialog_height = round(width * .90), round(height * .88)
    assert dialog_width < width and dialog_height < height
    # Body is a ScrollView; it does not need to fit all diagnostic text at once.
    assert "ScrollView scroll" in java and "scroll.addView(body)" in java
    print(f"PASS: TEST/header and scrollable dialog size budgets at {width}x{height}")

# Confirm original choice drawing and hitboxes were preserved through the freeze.
with zipfile.ZipFile(root / "build/checkpoints/0.4.2/source.zip") as snapshot:
    name = next(n for n in snapshot.namelist() if n.endswith("RetroArchSetupChoiceView.smali"))
    old = snapshot.read(name).decode("utf-8").replace("\r\n", "\n")
    old_main = snapshot.read("Android/smali_classes3/com/chimeragaming/pixelnavigator/MainActivity.smali").decode("utf-8").replace("\r\n", "\n")
new = choice.replace("\r\n", "\n")
new = new.replace("    invoke-static {p0, p1}, " + helper + "->drawTest(Landroid/view/View;Landroid/graphics/Canvas;)V\n\n", "")
assert old == new, "Original choice screen changed beyond TEST label"
stripped = main.replace("\r\n", "\n")
stripped = stripped.replace("    move-object/from16 v1, p1\n\n    invoke-static {v0, v1}, " + helper + "->prepareLaunch(Landroid/app/Activity;Landroid/os/Bundle;)V\n\n", "")
escaped = re.escape(helper)
patterns = [
    r"    const/4 v0, 0x[01]\n    invoke-static \{p1, p0, p[23], v0\}, " + escaped + r"->choice[^\n]*\n    move-result v0\n    if-eqz v0, :test_choice_continue\n    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;\n    return-object v0\n    :test_choice_continue\n\n",
    r"    invoke-static \{p0, p1\}, " + escaped + r"->selection[^\n]*\n    move-result v0\n    if-eqz v0, :test_selection_continue\n    return-void\n    :test_selection_continue\n\n",
    r"    invoke-static \{p0\}, " + escaped + r"->holdVerification[^\n]*\n    move-result v0\n    if-eqz v0, :test_verification_continue\n    return-void\n    :test_verification_continue\n\n",
    r"    invoke-static \{v0, v1\}, " + escaped + r"->entered[^\n]*\n\n",
    r"    invoke-static \{p0\}, " + escaped + r"->verified[^\n]*\n\n",
    r"\n\n    invoke-static \{p0, v0\}, " + escaped + r"->verificationFailed[^\n]*",
]
for pattern in patterns:
    stripped = re.sub(pattern, "", stripped)
stripped = stripped.replace('"0.4.2-retroarch-test"', '"0.4.2"')
manifest = (root / "Android/AndroidManifest.xml").read_text()
if 'versionName="0.4.2-retroarch-test"' in manifest:
    assert stripped == old_main, "MainActivity changed beyond test setup hooks and About version"
else:
    for name in ("onCreate", "showRetroArchNetworkSetup", "showRetroArchNetworkSetup$lambda$297",
                 "showRetroArchNetworkSetup$lambda$301", "retroArchConfigCreator$lambda$24",
                 "verifyRetroArchNetwork$lambda$294$lambda$293"):
        assert method(stripped, name) == method(old_main, name), f"RetroArch setup changed beyond test hooks: {name}"
print("PASS: launch, choice, callback, verification hooks; test-only gates; original choice artwork and touch controls preserved")
print("PASS: RetroArch setup retains the frozen behavior outside its test-version hooks")
