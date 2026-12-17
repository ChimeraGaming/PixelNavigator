"""Verify the completed local checks before copying the Monomyth APK deliverable."""
import hashlib
import json
import shutil
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
BUILD = ROOT / "build/monomyth-053"


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def proof(relative):
    data = json.loads((BUILD / relative).read_bytes())
    if data.get("passed") is not True:
        raise ValueError(f"Required verification has not passed: {relative}")
    return data


def main():
    native = proof("native-final/report.json")
    motion = proof("timing/production-held-pass.json")
    resume = proof("live/native-resume-proof.json")
    setup = {name: proof(f"device-setup-final/{name}.json") for name in
             ("catalog", "download", "assets", "launch-0", "launch-4")}
    dex = {str(display): proof(f"dex-ui-final/display{display}/report.json")
           for display in (0, 4)}
    themes = []
    for theme in ("systems", "families", "clean", "list", "list_clean"):
        for display in (0, 4):
            result = proof(f"themes/final/{theme}-{display}/report.json")
            if result.get("gameCards") != 68 or result.get("menus") != 68:
                raise ValueError("Theme did not cover every library entry and menu")
            themes.append({key: result[key] for key in
                           ("theme", "display", "checks", "gameCards", "menus")})
    if {row["display"] for row in native["displays"]} != {0, 4}:
        raise ValueError("Native replay must cover both actual Thor displays")
    if motion["distinctPlayerPositions"] < 4:
        raise ValueError("Live motion proof does not include continuous movement")
    if setup["assets"]["filesVerified"] != 11620:
        raise ValueError("Incomplete production asset installer verification")
    for baseline in json.loads((BUILD / "baseline/releases.json").read_bytes()):
        if digest(Path(baseline["Path"])) != baseline["Hash"].lower():
            raise ValueError("A preserved historical release changed")
    upload = json.loads((BUILD / "upload-bundle.json").read_bytes())
    upload_path = ROOT / upload["file"]
    if digest(upload_path) != upload["sha256"]:
        raise ValueError("Upload bundle changed after verification")
    source = ROOT / "build/apk/PixelNavigator_0.5.3_Monomyth_candidate_signed.apk"
    target = ROOT / "Releases/PixelNavigator_0.5.3_Monomyth.apk"
    apk_hash = digest(source)
    if target.exists() and digest(target) != apk_hash:
        raise FileExistsError("Refusing to replace a different delivered APK")
    shutil.copy2(source, target)
    if digest(target) != apk_hash:
        raise ValueError("Delivered APK copy differs from the tested candidate")
    target.with_suffix(".apk.sha256").write_text(
        f"{apk_hash}  {target.name}\n", encoding="ascii")
    report = {
        "game": "Pokémon Monomyth", "version": "v1.0", "appVersion": "0.5.3",
        "releaseReadyLocally": True,
        "apk": {"path": str(target.relative_to(ROOT)), "bytes": target.stat().st_size,
                "sha256": apk_hash},
        "nativeReplayChecks": native["checks"], "nativeReplayDisplays": native["displays"],
        "actualDexUiChecks": {display: result["checks"] for display, result in dex.items()},
        "liveMotion": {key: motion[key] for key in
                       ("distinctPlayerPositions", "sampleIntervals", "drawSampleAge")},
        "productionInstaller": setup["assets"], "productionLaunches": {
            display: setup[f"launch-{display}"] for display in ("0", "4")},
        "nativeSaveResume": resume, "themes": themes,
        "uploadBundle": upload,
        "publicDownloadActivation": "Upload the five Maps ZIPs at their existing paths before distributing this APK.",
        "retroachievements": "Unverified for Monomyth v1.0.",
        "unsupportedOptionalFeature": "Shiny starter selection is unavailable.",
        "existingCatalogPlaceholders": ["zelda_classic_nes", "zelda_ii_classic_nes",
                                        "zelda_a_link_to_the_past_four_swords"],
        "sharedReaderRegression": "Passed existing independent party, action and menu checks. The pre-existing Elite Redux Bag rejection assertion also fails with Monomyth disabled.",
        "historicalReleasesPreserved": True,
    }
    (BUILD / "release-verification.json").write_text(
        json.dumps(report, indent=2, ensure_ascii=False), encoding="utf8")
    print(json.dumps(report["apk"]))


if __name__ == "__main__":
    main()
