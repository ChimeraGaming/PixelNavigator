"""Verify TRE Johto badge flags against ROM scripts and a read-only RAM fixture.

The positive case modifies a local copy of two captured bytes. It never writes
to RetroArch or to the game's save.
"""

from __future__ import annotations

import argparse
import hashlib
import re
import struct
import zipfile
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
GAME_ID = "pokemon_team_rocket_edition_dragonsden"
ROM_SHA1 = "126ec4b5a50d2ba9f15921d59a3b718f04a169b3"
FIRST_BADGE_FLAG = 0x867
FLAGS_OFFSET = 0x1CA8
# The live SaveBlock1 pointer was 0x02026604, and its badge bytes at
# 0x020283B8-B9 read 01 00 before any badge award.
LIVE_BADGE_BYTES = bytes.fromhex("01 00")


def read_badges(flag_bytes: bytes) -> list[bool]:
    """Use Gen3BadgeReader's byte-index and bit-index mapping."""
    base = FIRST_BADGE_FLAG // 8
    return [
        bool(flag_bytes[(flag // 8) - base] & (1 << (flag % 8)))
        for flag in range(FIRST_BADGE_FLAG, FIRST_BADGE_FLAG + 8)
    ]


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rom-zip", type=Path, required=True)
    args = parser.parse_args()

    with zipfile.ZipFile(args.rom_zip) as archive:
        names = [name for name in archive.namelist() if name.lower().endswith(".gba")]
        assert len(names) == 1, names
        rom = archive.read(names[0])
    assert hashlib.sha1(rom).hexdigest() == ROM_SHA1
    assert struct.unpack_from("<I", rom, 0x150)[0] == FLAGS_OFFSET

    # One compiled event script awards all eight flags in order using Gen3
    # setflag (0x29), providing a cartridge-native positive reference.
    award_script = b"".join(
        bytes((0x29, flag & 0xFF, flag >> 8))
        for flag in range(FIRST_BADGE_FLAG, FIRST_BADGE_FLAG + 8)
    )
    assert rom[0x2DB5FF : 0x2DB5FF + len(award_script)] == award_script

    configs = (
        ROOT / "Android/smali_classes14/com/chimeragaming/pixelnavigator/"
        "games/generic/FireRedGameConfigs.smali"
    ).read_text(encoding="utf-8")
    tre = configs.rsplit(f'const-string v11, "{GAME_ID}"', 1)[1].split(
        "\n    :tre_emerald_scene_ready", 1
    )[0]
    assert "const-wide/16 v14, 0x1ca8" in tre
    assert "const/16 v16, 0x867" in tre
    mask = int(re.search(r"const v53, 0x([0-9a-f]+)", tre).group(1), 16)
    assert mask & (1 << 10) == 0, "Constructor mask would replace firstBadgeFlag"
    assert mask & (1 << 11), "Constructor should derive eight flags from firstBadgeFlag"

    assert read_badges(LIVE_BADGE_BYTES) == [False] * 8
    positive = bytearray(LIVE_BADGE_BYTES)
    positive[0] |= 0x80  # flag 0x867 is bit 7 of its byte
    assert read_badges(positive) == [True] + [False] * 7
    positive[1] |= 0x7F  # flags 0x868-0x86E occupy bits 0-6
    assert read_badges(positive) == [True] * 8
    print("PASS: ROM award flags 0x867-0x86E; live-zero and cloned positive fixtures")


if __name__ == "__main__":
    main()
