"""Capture original Monomyth badge states in a private core, never on the device."""
from pathlib import Path
import ctypes as C
import importlib.util
import json
import struct
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
WORK = ROOT / "build/monomyth-native-menus-053/badge-research"
spec = importlib.util.spec_from_file_location("monomyth_replay", ROOT / "build/monomyth-053/Replay-Monomyth.py")
replay = importlib.util.module_from_spec(spec)
spec.loader.exec_module(replay)


def write_private(core, address, data):
    for region in core.regions:
        if region["start"] <= address and address + len(data) <= region["start"] + region["length"]:
            if not region["ptr"]:
                raise ValueError("Private memory is not backed")
            C.memmove(region["ptr"] + region["offset"] + address - region["start"], data, len(data))
            return
    raise ValueError("Private badge address is not mapped")


def main():
    core = replay.MonomythReplay(ROOT / "build/monomyth-053/emulator/mgba_libretro.dll",
                                ROOT / "build/monomyth-053/rom/monomyth_v1_0.gba", WORK / "earned")
    try:
        core.load_state(ROOT / "build/monomyth-053/emulator/item-menu/menu.state")
        save = struct.unpack("<I", core.read(0x03001240, 4))[0]
        if not 0x02000000 <= save < 0x0203C000:
            raise ValueError("Invalid private native SaveBlock1")
        for flag in range(0x887, 0x88F):
            address = save + 0x18C4 + flag // 8
            write_private(core, address, bytes([core.read(address, 1)[0] | (1 << (flag & 7))]))
        for _ in range(3):
            core.run(8, ["down"])
            core.run(20, [])
        core.run(8, ["a"])
        core.run(180, [])
        core.capture("all-badges-card")
        core.save_state(WORK / "earned/all-badges-card.state")
        vram = core.read(0x06000000, 0x18000)
        palette = core.read(0x05000060, 32)
        native = core.rgb()
        sheet = Image.new("RGBA", (128, 16))
        compared = 0
        for badge in range(8):
            for part in range(4):
                tx, ty = part % 2, part // 2
                entry_at = 0xF800 + ((15 + ty) * 32 + 4 + badge * 3 + tx) * 2
                entry = struct.unpack_from("<H", vram, entry_at)[0]
                tile = 0xC0 + badge * 2 + tx + ty * 16
                if entry != 0x3000 | tile:
                    raise ValueError("Original badge tile placement changed")
                for y in range(8):
                    for x in range(8):
                        packed = vram[tile * 32 + y * 4 + x // 2]
                        index = (packed >> ((x & 1) * 4)) & 15
                        if index == 0:
                            continue
                        color = struct.unpack_from("<H", palette, index * 2)[0]
                        rgb = tuple(((color >> shift) & 31) * 255 // 31 for shift in (0, 5, 10))
                        sx, sy = 32 + badge * 24 + tx * 8 + x, 120 + ty * 8 + y
                        if tuple(channel >> 3 for channel in rgb) != tuple(int(channel) >> 3 for channel in native[sy, sx]):
                            raise ValueError("Native badge pixels differ from original video")
                        sheet.putpixel((badge * 16 + tx * 8 + x, ty * 8 + y), rgb + (255,))
                        compared += 1
        target = ROOT / "build/monomyth-native-menus-053/stage/games/pokemon_monomyth/hud"
        target.mkdir(parents=True, exist_ok=True)
        sheet.save(target / "badges.png")
        (WORK / "badge-extraction.json").write_text(json.dumps({
            "romSha256": "9793a0142f5bbc778c9767c258f1e2f70df49efadbeba613eeb797c3fbf072db",
            "badges": 8, "dimensions": [128, 16], "source": "Original Trainer Card BG3 tiles C0-DF, palette bank3",
            "badgeFlags": list(range(0x887, 0x88F)), "nativeOpaquePixelsCompared": compared,
            "nativeRgb5Mismatches": 0, "privateEmulatorOnly": True
        }, indent=2), encoding="utf8")
    finally:
        core.finish()
    print(json.dumps({"privateEmulatorOnly": True, "flags": list(range(0x887, 0x88F)),
                      "capture": "build/monomyth-native-menus-053/badge-research/earned/all-badges-card.png"}))


if __name__ == "__main__":
    main()
