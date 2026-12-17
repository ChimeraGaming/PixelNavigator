"""Check TRE's variable-backed overworld graphics against its ROM and app config."""

import hashlib
import json
import re
import struct
import os
from pathlib import Path
from zipfile import ZipFile


ROOT = Path(__file__).resolve().parents[2]
ROM_ARCHIVE = Path(os.environ.get("PIXELNAVIGATOR_ROM_DIR", ROOT / "build/inputs")) / 'TRE Johto Release April 30, 2025.zip'
ROM_NAME = "TRE Johto Release April 30, 2025.gba"
ROM_SHA256 = "560c746d5b9b123dae25879979a120a1985cbb032e329b336ddfac4e83b6a6b1"
MAP_PACKAGE = (ROOT / "Maps/GBA/pokemon/pokemon_team_rocket_edition_dragonsden/"
               "johto-2025-04-30/pokemon_team_rocket_edition_dragonsden_maps_johto-2025-04-30.zip")
ART_PACKAGE = (ROOT / "Maps/GBA/pokemon/pokemon_team_rocket_edition_dragonsden/"
               "johto-2025-04-30/pokemon_team_rocket_edition_dragonsden_game_assets_part02.zip")
CONFIG = (ROOT / "Android/smali_classes14/com/chimeragaming/pixelnavigator/games/"
          "generic/FireRedGameConfigs.smali")


def half(data, at):
    return struct.unpack_from("<H", data, at)[0]


def word(data, at):
    return struct.unpack_from("<I", data, at)[0]


def main():
    with ZipFile(ROM_ARCHIVE) as source:
        rom = source.read(ROM_NAME)
    assert len(rom) == 0x2000000 and hashlib.sha256(rom).hexdigest() == ROM_SHA256

    # TRE's graphics resolver compares IDs to 542, then looks up variables
    # 0x4010 + (graphics ID - 543). These values vary with the save and story.
    assert rom[0xC46BC:0xC46D0] == bytes.fromhex(
        "00 b5 00 04 01 0c 0a 48 81 42 06 d9 08 1c 1f 38 00 06 00 0e")
    assert word(rom, 0xC46EC) == 542
    assert word(rom, 0xD39F0) == 0x40100000
    assert word(rom, 0xD3950) == 0x0300524C
    assert word(rom, 0xD3954) == 0xFFFF9F6C
    alias_start = word(rom, 0xC46EC) + 1
    variable_offset = 0x4010 * 2 + struct.unpack_from("<i", rom, 0xD3954)[0]
    assert alias_start == 543 and variable_offset == 0x1F8C

    with ZipFile(MAP_PACKAGE) as source:
        objects = json.loads(source.read("battle_dex/map_objects.json"))
    authored = [event for events in objects.values() for event in events]
    aliases = [event for event in authored if event["graphicsId"] >= alias_start]
    alias_count = max(event["graphicsId"] for event in aliases) - alias_start + 1
    assert alias_count == 16 and len(aliases) == 574

    # Fixed graphics have original ROM art; variable-backed IDs are resolved
    # from RAM at runtime rather than assigned a made-up previsit character.
    with ZipFile(ART_PACKAGE) as source:
        index = json.loads(source.read("overworld_sprites/index.json"))
        assert source.testzip() is None
    assert max(map(int, index)) == 541 and "542" not in index
    missing = {event["graphicsId"] for event in authored
               if event["graphicsId"] < alias_start
               and str(event["graphicsId"]) not in index}
    assert not missing, f"Authored fixed sprites without art: {sorted(missing)}"

    text = CONFIG.read_text(encoding="utf-8")
    section = text.rsplit(":tre_scene_layout_ready", 1)[0].rsplit(
        "const-wide/32 v3, 0x2038314", 1)[1]
    assert re.search(r"const/16 v47, 0x21f\b", section)
    assert re.search(r"const-wide/16 v48, 0x1f8c\b", section)
    assert re.search(r"const/16 v50, 0x10\b", section)
    print(f"TRE dynamic graphics: {len(aliases)} authored aliases, "
          f"IDs {alias_start}-{alias_start + alias_count - 1}; "
          "all fixed authored sprites have ROM artwork")


if __name__ == "__main__":
    main()
