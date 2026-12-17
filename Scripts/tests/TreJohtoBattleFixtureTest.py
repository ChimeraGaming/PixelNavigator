"""Check the supplied TRE Johto ROM's live battle RAM against its native art."""

from __future__ import annotations

import argparse
import json
import struct
import zipfile
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
DEFAULT_CAPTURE = ROOT / "build" / "tre-battle"
ASSETS = (
    ROOT
    / "Maps/GBA/pokemon/pokemon_team_rocket_edition_dragonsden"
    / "johto-2025-04-30"
    / "pokemon_team_rocket_edition_dragonsden_game_assets_part01.zip"
)
EWRAM_START = 0x02024BB8
IWRAM_START = 0x03003700
BATTLE_MONS = 0x02024C50
BATTLE_MON_SIZE = 0x5C


def capture(folder: Path, phase: str) -> tuple[bytes, bytes]:
    ewram = (
        (folder / f"{phase}-02024BB8.bin").read_bytes()
        + (folder / f"{phase}-02024DB8.bin").read_bytes()
    )
    iwram = (folder / f"{phase}-03003700.bin").read_bytes()
    assert len(ewram) >= BATTLE_MONS + 4 * BATTLE_MON_SIZE - EWRAM_START
    assert len(iwram) >= 0x1A
    return ewram, iwram


def u8(ewram: bytes, address: int) -> int:
    return ewram[address - EWRAM_START]


def u16(ewram: bytes, address: int) -> int:
    return struct.unpack_from("<H", ewram, address - EWRAM_START)[0]


def battle_mon(ewram: bytes, slot: int) -> dict[str, int]:
    base = BATTLE_MONS + slot * BATTLE_MON_SIZE
    return {
        "species": u16(ewram, base),
        "type1": u8(ewram, base + 0x22),
        "type2": u8(ewram, base + 0x23),
        "hp": u16(ewram, base + 0x2A),
        "level": u8(ewram, base + 0x2C),
        "max_hp": u16(ewram, base + 0x2E),
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=DEFAULT_CAPTURE)
    parser.add_argument("--opponent", help="Expected visible opponent species name")
    args = parser.parse_args()

    before, before_main = capture(args.capture, "before")
    during, during_main = capture(args.capture, "during")
    after, after_main = capture(args.capture, "after")
    before_flag, during_flag, after_flag = (
        state[0x19] for state in (before_main, during_main, after_main)
    )
    assert before_flag & 2 == 0, f"Overworld has battle bit: {before_flag:#x}"
    assert during_flag & 2, f"Battle missing gMain battle bit: {during_flag:#x}"
    assert after_flag & 2 == 0, f"Battle bit remained after exit: {after_flag:#x}"
    assert u8(before, 0x02024C38) == 0, "Overworld has active battlers"
    count = u8(during, 0x02024C38)
    assert count in (2, 4), f"Unexpected live battler count: {count}"
    assert u8(after, 0x02024C38) == count, "Expected retained battlers after exit"
    assert battle_mon(after, 1)["species"] == battle_mon(during, 1)["species"], (
        "Expected a retained opponent to exercise the battle-state gate"
    )
    assert u8(during, 0x02024C42) == 0
    assert u8(during, 0x02024C43) == 1
    assert struct.unpack_from("<I", during, 0)[0] != 0, "Battle type flags are empty"

    with zipfile.ZipFile(ASSETS) as archive:
        species = {row["id"]: row for row in json.loads(archive.read("battle_dex/species.json"))}
        player = battle_mon(during, 0)
        assert player["species"] == 41, f"Expected current Zubat, got {player}"
        opponents = []
        for slot in (1, 3):
            if slot >= count:
                continue
            mon = battle_mon(during, slot)
            row = species.get(mon["species"])
            assert row is not None, f"Unknown ROM species in battler {slot}: {mon}"
            assert 1 <= mon["level"] <= 100, mon
            assert 0 <= mon["hp"] <= mon["max_hp"] <= 999, mon
            assert mon["max_hp"] > 0, mon
            assert (mon["type1"], mon["type2"]) == (row["type1"], row["type2"]), (mon, row)
            assert 1 <= row["nationalDex"] <= 955, row
            assert f"battle_dex/{mon['species']}.png" in archive.namelist()
            assert f"battle_dex/shiny/{mon['species']}.png" in archive.namelist()
            opponents.append((row["name"], row["nationalDex"], mon))
        assert opponents, "No opponent BattleMon decoded"
        if args.opponent:
            assert opponents[0][0].casefold() == args.opponent.casefold(), opponents

    print(f"PASS: before/during/after battle gate {before_flag:#x}/{during_flag:#x}/{after_flag:#x}")
    for name, number, mon in opponents:
        print(f"Opponent #{number} {name} Lv{mon['level']} HP {mon['hp']}/{mon['max_hp']}")


if __name__ == "__main__":
    main()
