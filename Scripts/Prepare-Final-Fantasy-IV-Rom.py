"""Create the exact RetroAchievements-recognized FFIV Advance USA patch copy."""
import argparse
import hashlib
import json
from pathlib import Path
import zlib

ROOT = Path(__file__).resolve().parents[1]
SOURCE_SHA256 = "fdc7a48c4cf22746bf13c9a953d92d92f73e76218d0173495d4692c3d6c91abd"
PATCH_SHA256 = "f4152da092a34a74839a43214f6607539de3919398d483f20d1be3d6663db619"
TARGET_MD5 = "9f5913c0b6cd4f7bb243fe2e1f0cae77"
SUPPORTED_HASHES = "https://retroachievements.org/game/763/hashes"


def bps(source, patch):
    if patch[:4] != b"BPS1" or len(patch) < 16:
        raise ValueError("Invalid BPS patch")
    crc = lambda value: zlib.crc32(value) & 0xffffffff
    if crc(patch[:-4]) != int.from_bytes(patch[-4:], "little"):
        raise ValueError("BPS patch checksum differs")
    if crc(source) != int.from_bytes(patch[-12:-8], "little"):
        raise ValueError("BPS source checksum differs")
    cursor = 4
    def number():
        nonlocal cursor
        value, shift = 0, 1
        while True:
            if cursor >= len(patch) - 12:
                raise ValueError("Truncated BPS number")
            byte = patch[cursor]; cursor += 1
            value += (byte & 127) * shift
            if byte & 128:
                return value
            shift <<= 7
            value += shift
    source_size, target_size, metadata = number(), number(), number()
    if source_size != len(source) or target_size != len(source):
        raise ValueError("Unexpected FFIV cartridge size")
    cursor += metadata
    result = bytearray()
    source_relative = target_relative = 0
    while len(result) < target_size:
        command = number(); action, length = command & 3, (command >> 2) + 1
        if len(result) + length > target_size:
            raise ValueError("BPS output exceeds target")
        if action == 0:
            result.extend(source[len(result):len(result) + length])
        elif action == 1:
            if cursor + length > len(patch) - 12:
                raise ValueError("Truncated BPS literal")
            result.extend(patch[cursor:cursor + length]); cursor += length
        elif action == 2:
            relative = number(); source_relative += -(relative >> 1) if relative & 1 else relative >> 1
            if source_relative < 0 or source_relative + length > len(source):
                raise ValueError("Invalid BPS source copy")
            result.extend(source[source_relative:source_relative + length]); source_relative += length
        else:
            relative = number(); target_relative += -(relative >> 1) if relative & 1 else relative >> 1
            for _ in range(length):
                if not 0 <= target_relative < len(result):
                    raise ValueError("Invalid BPS target copy")
                result.append(result[target_relative]); target_relative += 1
    if cursor != len(patch) - 12 or crc(result) != int.from_bytes(patch[-8:-4], "little"):
        raise ValueError("BPS target checksum differs")
    return bytes(result)


def ips(source, patch):
    if patch[:5] != b"PATCH":
        raise ValueError("Invalid author IPS")
    result, cursor = bytearray(source), 5
    while patch[cursor:cursor + 3] != b"EOF":
        offset = int.from_bytes(patch[cursor:cursor + 3], "big"); cursor += 3
        size = int.from_bytes(patch[cursor:cursor + 2], "big"); cursor += 2
        if size:
            data = patch[cursor:cursor + size]; cursor += size
        else:
            size = int.from_bytes(patch[cursor:cursor + 2], "big"); cursor += 2
            data = patch[cursor:cursor + 1] * size; cursor += 1
        if offset + len(data) > len(result):
            raise ValueError("Author IPS exceeds FFIV cartridge")
        result[offset:offset + len(data)] = data
    return bytes(result)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("rom", type=Path)
    parser.add_argument("--output", type=Path, default=ROOT / "build/ff4-advance/roms/Final Fantasy IV Advance (USA) - Bit Improvement v1.0a.gba")
    args = parser.parse_args()
    source = args.rom.read_bytes()
    if hashlib.sha256(source).hexdigest() != SOURCE_SHA256:
        raise ValueError("Expected the verified original USA cartridge")
    research = ROOT / "build/ff4-advance/patch-research"
    patch = (research / "ra-ff4a-bit-improvement-v1.0a.bps").read_bytes()
    if hashlib.sha256(patch).hexdigest() != PATCH_SHA256:
        raise ValueError("Official compatibility patch differs")
    result = bps(source, patch)
    if hashlib.md5(result).hexdigest() != TARGET_MD5:
        raise ValueError("Finished ROM is not the registered RetroAchievements hash")
    if ips(source, (research / "ff4a_bit_improv_us.ips").read_bytes()) != result:
        raise ValueError("Official BPS and original author IPS results differ")
    output = args.output.resolve()
    if not output.is_relative_to((ROOT / "build/ff4-advance").resolve()):
        raise ValueError("Patched cartridge output must stay in the private FFIV build folder")
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_bytes(result)
    differences = [offset for offset, (old, new) in enumerate(zip(source, result)) if old != new]
    record = {"source": {"md5": hashlib.md5(source).hexdigest(), "sha256": SOURCE_SHA256},
              "patched": {"md5": TARGET_MD5, "sha256": hashlib.sha256(result).hexdigest(),
                          "bytes": len(result), "crc32": f"{zlib.crc32(result) & 0xffffffff:08x}"},
              "supportedHashes": SUPPORTED_HASHES, "patch": "Bit Improvement for FF4A v1.0a, Deathlike2",
              "patchesAgree": True, "changedBytes": len(differences), "changedOffsets": differences}
    (output.parent / "compatibility.json").write_text(json.dumps(record, indent=2) + "\n", encoding="utf-8")
    print(output)
    print(json.dumps(record, indent=2))


if __name__ == "__main__":
    main()
