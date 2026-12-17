"""Bundle only the new public Monomyth maps and public README for manual upload."""
import hashlib
import json
from pathlib import Path
from zipfile import ZIP_STORED, ZipFile, ZipInfo

ROOT = Path(__file__).resolve().parents[1]
BUILD = ROOT / "build/monomyth-053"
PREFIX = "https://raw.githubusercontent.com/ChimeraGaming/PixelNavigator/main/"


def sha256(data):
    return hashlib.sha256(data).hexdigest()


def main():
    package = json.loads((BUILD / "asset-package.json").read_bytes())
    shards = package["pack"]["shards"]
    if len(shards) != 5:
        raise ValueError("Expected the five verified Monomyth map packages")
    entries = {}
    for shard in shards:
        url = shard["url"]
        if not url.startswith(PREFIX):
            raise ValueError("Unexpected public map destination")
        relative = url[len(PREFIX):]
        path = Path(relative)
        if path.is_absolute() or ".." in path.parts or not relative.startswith(
                "Maps/GBA/pokemon/pokemon_monomyth/v1.0/") or path.suffix != ".zip":
            raise ValueError("Upload path is outside the Monomyth map folder")
        data = (ROOT / path).read_bytes()
        if len(data) != shard["bytes"] or sha256(data) != shard["sha256"]:
            raise ValueError("Map package differs from the app's download registry")
        if len(data) >= 25 * 1024 * 1024:
            raise ValueError("A map package exceeds the individual web upload limit")
        entries[relative] = data
    entries["README.md"] = (ROOT / "README.md").read_bytes()
    target = BUILD / "PixelNavigator_0.5.3_Monomyth_GitHub_Upload.zip"
    with ZipFile(target, "w", compression=ZIP_STORED) as archive:
        for name, data in sorted(entries.items()):
            info = ZipInfo(name, (1980, 1, 1, 0, 0, 0))
            info.compress_type = ZIP_STORED
            archive.writestr(info, data)
    with ZipFile(target) as archive:
        if set(archive.namelist()) != set(entries):
            raise ValueError("Unexpected upload bundle contents")
        for name, data in entries.items():
            if sha256(archive.read(name)) != sha256(data):
                raise ValueError("Upload bundle verification failed")
    report = {"file": str(target.relative_to(ROOT)), "bytes": target.stat().st_size,
              "sha256": sha256(target.read_bytes()), "files": [
                  {"path": name, "bytes": len(data), "sha256": sha256(data)}
                  for name, data in sorted(entries.items())],
              "containsRom": False, "containsPrivateSource": False}
    (BUILD / "upload-bundle.json").write_text(json.dumps(report, indent=2), encoding="utf8")
    print(json.dumps({key: report[key] for key in ("file", "bytes", "sha256")}))


if __name__ == "__main__":
    main()
