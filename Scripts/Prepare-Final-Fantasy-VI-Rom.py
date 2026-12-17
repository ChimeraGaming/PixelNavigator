"""Prepare only the published RetroAchievements-compatible FFVI Advance sound variants."""
from pathlib import Path
import argparse
import hashlib
import json
import struct
import zipfile
import zlib

ROOT = Path(__file__).resolve().parents[1]
BASE_MD5 = "7f6bf3b4d84f113aa454136e5b53fd77"
ARCHIVE_SHA256 = "377956aea354ebf73c83912660a6258901051df7556d8abe8d9419fead788f8b"
VARIANTS = {
    "sound": ("Final Fantasy VI Advance (Europe) (Sound Restoration) (v2.1) (Bregalad).bps", "65c1ce9257960895ab5f81d4e9699fe7", "Final Fantasy VI Advance (Europe) - Sound Restoration v2.1.gba"),
    "orchestra": ("Final Fantasy VI Advance (Europe) (Sound Restoration + Orchestra) (v2.1) (Bregalad).bps", "c37ad70c9f64c40bf5be5118112f8fb8", "Final Fantasy VI Advance (Europe) - Sound Restoration + Orchestra v2.1.gba"),
}


def hashes(data):
    return {"bytes": len(data), "md5": hashlib.md5(data).hexdigest(), "sha1": hashlib.sha1(data).hexdigest(), "sha256": hashlib.sha256(data).hexdigest(), "crc32": f"{zlib.crc32(data):08x}"}


def apply_bps(source, patch):
    if len(patch) < 19 or patch[:4] != b"BPS1":
        raise ValueError("Invalid BPS header")
    source_crc, target_crc, patch_crc = struct.unpack("<III", patch[-12:])
    if zlib.crc32(patch[:-4]) != patch_crc or zlib.crc32(source) != source_crc:
        raise ValueError("BPS patch or source checksum differs")
    at = 4
    def number():
        nonlocal at
        result, shift = 0, 1
        while True:
            if at >= len(patch) - 12:
                raise ValueError("Truncated BPS variable")
            value = patch[at]
            at += 1
            result += (value & 127) * shift
            if value & 128:
                return result
            shift <<= 7
            result += shift
    source_size, target_size, metadata_size = number(), number(), number()
    if source_size != len(source) or target_size != 0x1000000:
        raise ValueError("Unexpected BPS source or target size")
    at += metadata_size
    if at > len(patch) - 12:
        raise ValueError("Truncated BPS metadata")
    output = bytearray()
    source_relative = target_relative = 0
    while len(output) < target_size:
        command = number()
        mode, count = command & 3, (command >> 2) + 1
        if len(output) + count > target_size:
            raise ValueError("BPS command exceeds output")
        if mode == 0:
            start = len(output)
            if start + count > len(source):
                raise ValueError("BPS source read exceeds input")
            output.extend(source[start:start + count])
        elif mode == 1:
            if at + count > len(patch) - 12:
                raise ValueError("BPS literal exceeds patch")
            output.extend(patch[at:at + count])
            at += count
        else:
            offset = number()
            delta = -(offset >> 1) if offset & 1 else offset >> 1
            if mode == 2:
                source_relative += delta
                if source_relative < 0 or source_relative + count > len(source):
                    raise ValueError("BPS source copy exceeds input")
                output.extend(source[source_relative:source_relative + count])
                source_relative += count
            else:
                target_relative += delta
                for _ in range(count):
                    if target_relative < 0 or target_relative >= len(output):
                        raise ValueError("BPS target copy exceeds prepared output")
                    output.append(output[target_relative])
                    target_relative += 1
    if at != len(patch) - 12 or zlib.crc32(output) != target_crc:
        raise ValueError("BPS output checksum or command length differs")
    return bytes(output)


def prepare(source_path, archive_path, output_dir, variants):
    source = source_path.read_bytes()
    source_hashes = hashes(source)
    if source_hashes["md5"] != BASE_MD5 or len(source) != 0x1000000 or source[0xac:0xb0] != b"BZ6P":
        raise ValueError("RetroAchievements requires the Europe (En,Fr,De,Es,It) base: 16 MiB, BZ6P, MD5 " + BASE_MD5 + ". The USA BZ6E cartridge cannot use these compatibility patches.")
    archive_data = archive_path.read_bytes()
    if hashlib.sha256(archive_data).hexdigest() != ARCHIVE_SHA256:
        raise ValueError("Official compatibility archive SHA256 differs")
    prepared = []
    with zipfile.ZipFile(archive_path) as archive:
        if archive.testzip() is not None:
            raise ValueError("Compatibility archive is damaged")
        for variant in variants:
            patch_name, expected_md5, filename = VARIANTS[variant]
            patch = archive.read(patch_name)
            output = apply_bps(source, patch)
            result = hashes(output)
            if result["md5"] != expected_md5:
                raise ValueError("Patched ROM is not the listed RetroAchievements version")
            destination = output_dir / filename
            if destination.exists() and destination.read_bytes() != output:
                raise ValueError("Refusing to replace an existing different ROM: " + str(destination))
            prepared.append((destination, output, dict(result, variant=variant, filename=filename, patch=patch_name, patchSha256=hashlib.sha256(patch).hexdigest())))
    if source_path.read_bytes() != source:
        raise ValueError("Original input changed during preparation")
    output_dir.mkdir(parents=True, exist_ok=True)
    results = []
    for destination, output, result in prepared:
        if not destination.exists():
            with destination.open("xb") as stream:
                stream.write(output)
        results.append(result)
    proof = {"source": dict(source_hashes, path=str(source_path)), "originalUnchanged": True, "retroAchievementsHashes": "https://retroachievements.org/game/765/hashes", "officialCompatibilityArchive": "https://github.com/RetroAchievements/RAPatches/raw/main/GBA/Fix/765-FFVI-SoundRestoration.zip", "archiveSha256": ARCHIVE_SHA256, "outputs": results, "otherRequestedModsApplied": False}
    (output_dir / "compatibility.json").write_text(json.dumps(proof, indent=2) + "\n", encoding="utf-8")
    return proof


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source", required=True, type=Path)
    parser.add_argument("--patch-archive", type=Path, default=ROOT / "build/ff6-advance/patch-research/ra-sound-restoration.zip")
    parser.add_argument("--output-dir", type=Path, default=ROOT / "build/ff6-advance/roms")
    parser.add_argument("--variant", choices=("sound", "orchestra", "both"), default="sound")
    args = parser.parse_args()
    variants = list(VARIANTS) if args.variant == "both" else [args.variant]
    try:
        print(json.dumps(prepare(args.source, args.patch_archive, args.output_dir, variants), indent=2))
    except (ValueError, OSError, zipfile.BadZipFile) as error:
        parser.exit(1, str(error) + "\n")


if __name__ == "__main__":
    main()
