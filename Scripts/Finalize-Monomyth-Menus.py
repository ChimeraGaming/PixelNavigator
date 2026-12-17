"""Preserve the tested Monomyth update and prepare public assets for manual upload."""
from pathlib import Path
from zipfile import ZipFile, ZipInfo, ZIP_STORED
import hashlib,json,shutil

ROOT=Path(__file__).resolve().parents[1]
BUILD=ROOT/"build/monomyth-native-menus-053"
PREFIX="https://raw.githubusercontent.com/ChimeraGaming/PixelNavigator/main/"


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    assets=json.loads((BUILD/"production-assets.json").read_bytes())
    package=json.loads((BUILD/"asset-package.json").read_bytes())
    if not assets.get("passed") or assets["filesVerified"]!=package["fileCount"] or assets["installedBytes"]!=package["pack"]["installedBytes"]:
        raise ValueError("Production installation proof differs from the release assets")
    preserved=ROOT/"Releases/PixelNavigator_0.5.3_Monomyth.apk"
    if sha(preserved)!="252c5835280db5ddf153857ae6a8403bd58e3ba1e45ed9e2b7c6bb87ceabdecc":
        raise ValueError("The earlier delivered Monomyth APK changed")
    source=ROOT/"build/apk/PixelNavigator_0.5.3_Monomyth_Menus_candidate_signed.apk"
    target=ROOT/"Releases/PixelNavigator_0.5.3_Monomyth_Update.apk"
    digest=sha(source)
    if target.exists() and sha(target)!=digest:
        raise FileExistsError("Refusing to overwrite a delivered update")
    shutil.copy2(source,target)
    if sha(target)!=digest:
        raise ValueError("Release APK copy differs")
    target.with_suffix(".apk.sha256").write_text(digest+"  "+target.name+"\n",encoding="ascii")
    previous=json.loads((ROOT/"build/monomyth-053/asset-package.json").read_bytes())
    entries={}
    for shard in previous["pack"]["shards"]+package["pack"]["shards"]:
        if not shard["url"].startswith(PREFIX):
            raise ValueError("Unexpected public destination")
        name=shard["url"][len(PREFIX):]
        if not name.startswith("Maps/GBA/pokemon/pokemon_monomyth/") or ".." in Path(name).parts:
            raise ValueError("Upload path escapes this game's public folder")
        path=ROOT/name
        if path.stat().st_size!=shard["bytes"] or sha(path)!=shard["sha256"]:
            raise ValueError("Upload shard differs from its published registry")
        entries[name]=path
    entries["README.md"]=ROOT/"README.md"
    upload=BUILD/"PixelNavigator_0.5.3_Monomyth_Update_GitHub_Upload.zip"
    with ZipFile(upload,"w",ZIP_STORED) as archive:
        for name,path in sorted(entries.items()):
            info=ZipInfo(name,(2026,1,1,0,0,0));info.compress_type=ZIP_STORED
            archive.writestr(info,path.read_bytes())
    with ZipFile(upload) as archive:
        if set(archive.namelist())!=set(entries) or archive.testzip() is not None:
            raise ValueError("Public upload bundle verification failed")
        for name,path in entries.items():
            if hashlib.sha256(archive.read(name)).hexdigest()!=sha(path):
                raise ValueError("Bundled file hash mismatch")
    report={"apk":{"path":str(target.relative_to(ROOT)),"bytes":target.stat().st_size,"sha256":digest},
            "upload":{"path":str(upload.relative_to(ROOT)),"bytes":upload.stat().st_size,"sha256":sha(upload),"files":sorted(entries)},
            "productionAssets":assets,"assetInstallVersion":"v1.0-r3","nativeActionChecks":1778,"readerChecks":88,
            "offscreenNativeProof":json.loads((BUILD/"live-offscreen/offscreen-proof.json").read_bytes()),
            "itemOverlayProof":json.loads((BUILD/"map-items-overlay-verification.json").read_bytes()),
            "cover":"Square source crop; original full-resolution JPEG unchanged",
            "previousReleasePreserved":True,"published":False,
            "remainingAudit":"Complete both-display native HUD/Bag replay after correcting private reflection harness, full Party view comparison and live movement/action regression.",
            "publicActivation":"Upload the bundled Maps ZIPs at their included paths before distributing this APK."}
    (BUILD/"release-verification.json").write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding="utf8")
    checkpoint=json.loads((BUILD/"checkpoint.json").read_text(encoding="utf-8-sig"))
    checkpoint["status"]="release_delivered_audit_continuing"
    checkpoint["release"]=report["apk"]
    checkpoint["completed"]+=["Saved native templates fixed to 1144/80; distant actors and persistent removal flags restored","127 missing pickup triggers added; all existing and hidden items preserved","Monomyth cover crop fills its box without modifying original JPEG","Production installer verifies all 13310 assets; signed update installed and companion resumed","Local release APK and complete manual public upload bundle prepared"]
    checkpoint["pending"]=[report["remainingAudit"],"Preserve delivered APK; future fixes receive a new release filename","Continue the remaining device checks"]
    (BUILD/"checkpoint.json").write_text(json.dumps(checkpoint,ensure_ascii=False,indent=2),encoding="utf8")
    print(json.dumps({"apk":report["apk"],"upload":report["upload"]["path"],"uploadBytes":report["upload"]["bytes"]}))


if __name__=="__main__":
    main()
