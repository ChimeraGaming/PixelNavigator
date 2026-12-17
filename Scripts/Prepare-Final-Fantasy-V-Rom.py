"""Prepare the verified FFV USA Ian 1.21 copy and repair its expanded treasure table."""
import os
from pathlib import Path
import argparse
import hashlib
import json
import struct
import zlib

ROOT = Path(__file__).resolve().parents[1]
SOURCE_SHA256 = '55c5f8222759b556c562fc6f72f54ac01128e077e3dde25035be1158ff704374'
PATCH_SHA256 = 'f293b256a44aeec7b998b98317c6792b4e2cfe010db14a5973720650ca923139'
IAN_SHA256 = 'f3c7b533c0121e1747657a62079cd2b8322401326e81b776f49e1e49ca23f75c'
INDEX = 0x141BB8
TABLE = 0x142000
MAPS = 547
RECORDS = 337
REWARD_IDS = {58, 77, 98, 126, 134, 137, 244}
LOST_IDS = {333, 334, 335, 336}


def digest(data):
    return {
        'bytes': len(data),
        'md5': hashlib.md5(data).hexdigest(),
        'sha1': hashlib.sha1(data).hexdigest(),
        'sha256': hashlib.sha256(data).hexdigest(),
        'crc32': f'{zlib.crc32(data):08x}',
    }


def apply_ips(original, patch):
    if patch[:5] != b'PATCH':
        raise ValueError('Invalid author IPS header')
    output = bytearray(original)
    at = 5
    records = 0
    while patch[at:at + 3] != b'EOF':
        if at + 5 > len(patch):
            raise ValueError('Truncated IPS record')
        offset = int.from_bytes(patch[at:at + 3], 'big')
        count = int.from_bytes(patch[at + 3:at + 5], 'big')
        at += 5
        if count:
            replacement = patch[at:at + count]
            if len(replacement) != count:
                raise ValueError('Truncated IPS payload')
            at += count
        else:
            if at + 3 > len(patch):
                raise ValueError('Truncated IPS repeat')
            count = int.from_bytes(patch[at:at + 2], 'big')
            replacement = bytes([patch[at + 2]]) * count
            at += 3
        if count <= 0 or offset + count > len(original):
            raise ValueError('IPS write is outside the supplied cartridge')
        output[offset:offset + count] = replacement
        records += 1
    if at + 3 != len(patch) or records != 106:
        raise ValueError('Unexpected author IPS record count or trailer')
    return bytes(output)


def chest(rom, index):
    return rom[TABLE + index * 8:TABLE + (index + 1) * 8]


def count(indexes, area):
    # Native 080AF8DC/080AF92C/080AFC44 uses an unsigned start < end loop.
    return max(0, indexes[area + 1] - indexes[area])


def repair_treasures(original, official):
    clean = struct.unpack_from('<548H', original, INDEX)
    authored = struct.unpack_from('<548H', official, INDEX)
    if max(clean) != RECORDS or max(authored) != RECORDS + 4:
        raise ValueError('Unexpected treasure index table')
    duplicates = [(100, 102), (101, 103), (104, 106), (105, 107)]
    for first, second in duplicates:
        if chest(official, first) != chest(official, second):
            raise ValueError('Expected duplicate expansion differs')
    values = {}
    references = []
    lost = set()
    for area in range(MAPS):
        if count(clean, area) != count(authored, area):
            raise ValueError('Author patch changed map treasure count')
        for ordinal in range(count(clean, area)):
            old = clean[area] + ordinal
            new = authored[area] + ordinal
            if new >= RECORDS:
                lost.add(old)
                continue
            value = chest(official, new)
            if value[:2] != chest(original, old)[:2]:
                raise ValueError('Author changed a treasure coordinate')
            if old in values and values[old] != value:
                raise ValueError('Conflicting changes to a shared treasure')
            values[old] = value
            references.append((area, ordinal, old, new))
    if lost != LOST_IDS or set(values) != set(range(RECORDS)) - LOST_IDS:
        raise ValueError('Unexpected missing late-game treasures')
    changes = {key for key, value in values.items() if value != chest(original, key)}
    if changes != REWARD_IDS:
        raise ValueError('Unexpected author reward changes')
    fixed = bytearray(official)
    fixed[INDEX:TABLE] = original[INDEX:TABLE]
    fixed[TABLE:TABLE + RECORDS * 8] = original[TABLE:TABLE + RECORDS * 8]
    for key in sorted(REWARD_IDS):
        fixed[TABLE + key * 8:TABLE + (key + 1) * 8] = values[key]
    # Every author byte outside the treasure index/data region remains identical.
    end = TABLE + RECORDS * 8
    assert fixed[:INDEX] == official[:INDEX] and fixed[end:] == official[end:]
    repaired = struct.unpack_from('<548H', fixed, INDEX)
    assert repaired == clean
    for area in range(MAPS):
        assert count(repaired, area) == count(authored, area)
    for area, ordinal, old, new in references:
        assert repaired[area] + ordinal == old
        assert chest(fixed, old) == chest(official, new)
    for key in range(RECORDS):
        assert chest(fixed, key)[:2] == chest(original, key)[:2]
        if key not in REWARD_IDS:
            assert chest(fixed, key) == chest(original, key)
    proof = {
        'nativeIteration': '080AF8DC..080AFC44 reads map indexes directly and loops while start < end',
        'nativeChestFlag': '080DAAC8 reads SaveData+0x6AC+(nativeIndex>>3), mask 1<<(nativeIndex&7)',
        'allMapCountsPreserved': MAPS,
        'allOriginalCoordinatesPreserved': RECORDS,
        'allOtherIanBytesUnchanged': True,
        'nativeFlagIdsRestoredToOriginal': True,
        'sharedReferences': {'216/218': [100, 101], '227/235': [102, 103]},
        'removedExactDuplicatePairs': duplicates,
        'restoredLateTreasureIds': sorted(LOST_IDS),
        'restoredLateMapIds': [538, 539, 540],
        'authoredRewardRecords': [
            {'nativeIndex': key, 'original': chest(original, key).hex(), 'authoredAndFixed': values[key].hex()}
            for key in sorted(REWARD_IDS)
        ],
        'repairRegion': {'start': INDEX, 'endExclusive': end},
        'repairChangedBytes': sum(a != b for a, b in zip(official, fixed)),
    }
    return bytes(fixed), proof


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--source', type=Path, default=Path(os.environ.get("PIXELNAVIGATOR_ROM_DIR", ROOT / "build/inputs")) / 'Final Fantasy V Advance (USA).gba')
    parser.add_argument('--patch', type=Path, default=ROOT / 'build/ff5-advance/patch-research/author' / "Ian's Balance Patch 1.21.ips")
    args = parser.parse_args()
    original = args.source.read_bytes()
    patch = args.patch.read_bytes()
    if digest(original)['sha256'] != SOURCE_SHA256 or digest(patch)['sha256'] != PATCH_SHA256:
        raise ValueError('Source ROM or author patch does not match the verified release')
    official = apply_ips(original, patch)
    if digest(official)['sha256'] != IAN_SHA256:
        raise ValueError('Author patch output differs from the verified Ian 1.21 copy')
    fixed, proof = repair_treasures(original, official)
    directory = ROOT / 'build/ff5-advance/roms'
    directory.mkdir(parents=True, exist_ok=True)
    author_file = directory / 'Final Fantasy V Advance (USA) - Ians Balance Hack v1.21.gba'
    target = directory / 'Final Fantasy V Advance (USA) - Ians Balance Hack v1.21 + Treasure Table Fix.gba'
    if args.source.resolve() in (author_file.resolve(), target.resolve()):
        raise ValueError('Cannot overwrite the supplied ROM')
    if author_file.exists():
        if author_file.read_bytes() != official:
            raise ValueError('Existing official Ian copy changed')
    else:
        author_file.write_bytes(official)
    target.write_bytes(fixed)
    assert args.source.read_bytes() == original
    record = {
        'version': 'Ians Balance Hack v1.21 + Treasure Table Fix',
        'source': digest(original), 'patch': digest(patch),
        'officialIan': digest(official), 'patched': digest(fixed),
        'output': str(target), 'originalUnchanged': True,
        'officialIanPreserved': str(author_file), 'treasureRepair': proof,
        'authorEntry': 'https://neoromhacking.net/hackpage.php?id=7037',
        'supportedHashes': 'https://retroachievements.org/game/764/hashes',
        'retroAchievementsSupported': False,
        'extraChanges': 'Only the verified treasure table repair; no sound, color or font patch stacked.',
    }
    (directory / 'compatibility-treasure-fix.json').write_text(json.dumps(record, indent=2) + '\n')
    print(target)
    print(json.dumps(record['patched'], indent=2))
    print('Preserved all 7 authored rewards, all 547 map counts, all 337 coordinates, native flag IDs, and every other Ian byte.')


if __name__ == '__main__':
    main()
