#!/usr/bin/env python3
"""Extract the verified Breath of Fire II GBA field-actor graphics inputs.

The input is the user's Fresh Fire + Sound Restoration European ROM. Only the
native 4bpp OBJ pages and pose records used by the first field-actor pool are
copied; no emulated screenshots or guessed artwork are generated.
"""
from __future__ import annotations

import argparse
import hashlib
from pathlib import Path

ENHANCED_SHA1 = "757428a67be550cd749493b9077a2ea1e0ab9b55"
OBJ_PAGES_AT = 0x2D6AB4
OBJ_PAGE_BYTES = 0x300
NORMAL_RESOURCE_IDS = 128
POSES_AT = 0x2AFD44
POSE_BYTES = 0x20000
WORLD_ICON_AT = 0x2FB194
WORLD_ICON_BYTES = 16 * 32
SLOT_TABLE_AT = 0x130D16
SLOT_TABLE = (0xB0, 0xC8, 0x140, 0x158, 0x170, 0x188, 0x110, 0x128, 0xE0, 0xF8)


def save(path: Path, content: bytes) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    if not path.exists() or path.read_bytes() != content:
        path.write_bytes(content)
    print(f"{path}: {len(content)} bytes SHA256 {hashlib.sha256(content).hexdigest()}")


def main() -> None:
    root = Path(__file__).resolve().parents[1]
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rom", type=Path, default=root / "build/bof2-enhanced/finished/Breath_of_Fire_II_Fresh_Fire_Sound_Europe.gba")
    parser.add_argument("--output", type=Path, default=root / "Assets/app-assets/games/breath_of_fire_ii_gba/actors")
    args = parser.parse_args()
    rom = args.rom.read_bytes()
    sha1 = hashlib.sha1(rom).hexdigest()
    if sha1 != ENHANCED_SHA1:
        raise SystemExit(f"Unexpected BOF2 ROM SHA1 {sha1}; expected {ENHANCED_SHA1}")
    slots = tuple(int.from_bytes(rom[SLOT_TABLE_AT + 2*i:SLOT_TABLE_AT + 2*i + 2], "little") for i in range(len(SLOT_TABLE)))
    if slots != SLOT_TABLE:
        raise SystemExit(f"Unexpected native OBJ slot table: {slots!r}")
    pages_end = OBJ_PAGES_AT + NORMAL_RESOURCE_IDS * OBJ_PAGE_BYTES
    poses_end = POSES_AT + POSE_BYTES
    if max(pages_end, poses_end, WORLD_ICON_AT + WORLD_ICON_BYTES) > len(rom):
        raise SystemExit("ROM is too short for actor resources")
    save(args.output / "pages.4bpp", rom[OBJ_PAGES_AT:pages_end])
    save(args.output / "poses.bin", rom[POSES_AT:poses_end])
    # Shared slot 0x1A0 prop graphics; native tiles 832-847 match these bytes.
    save(args.output / 'world_icons.4bpp', rom[WORLD_ICON_AT:WORLD_ICON_AT + WORLD_ICON_BYTES])


if __name__ == "__main__":
    main()