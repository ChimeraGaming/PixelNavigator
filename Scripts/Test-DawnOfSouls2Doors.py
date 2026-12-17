"""Verify FF2 door patches and execute all native interactive door changes offline."""
import argparse
import importlib.util
import json
import struct
import sys
from pathlib import Path
from PIL import Image, ImageChops

spec = importlib.util.spec_from_file_location("doors", Path(__file__).with_name("Extract-DawnOfSouls2Doors.py"))
doors = importlib.util.module_from_spec(spec)
spec.loader.exec_module(doors)
parser = argparse.ArgumentParser()
parser.add_argument("rom", type=Path)
parser.add_argument("terrain", type=Path)
parser.add_argument("art", type=Path)
parser.add_argument("capture", type=Path, help="Native capture prefix without suffix")
parser.add_argument("--report", type=Path)
args = parser.parse_args()
rom = args.rom.read_bytes()
catalog = json.loads((args.art / "catalog.json").read_text())
assert catalog["opaque"]
count = 0
foreground_count = 0
for map_id in range(1, 393):
    layers = [(args.terrain / f"ff2_{map_id:03d}-layer{layer}.bin").read_bytes() for layer in range(3)]
    expected = doors.placements(layers)
    actual = catalog["maps"].get(str(map_id), [])
    assert len(expected) == len(actual)
    for placement, patch in zip(expected, actual):
        assert all(patch[key] == value for key, value in placement.items())
        assert patch["cellKey"] == (patch["layer"] << 12) | (patch["tileY"] * 48 + patch["tileX"])
        compound = patch["closedTile"] in (8, 12)
        height = 32 if compound else 16
        images = []
        for state in (["closed", "opened", "reclosed"] if "reclosed" in patch else ["closed", "opened"]):
            frame = patch[state]
            assert (frame["offsetX"], frame["offsetY"], frame["width"], frame["height"]) == (-8, -24 if compound else -8, 16, height)
            path = (args.art / frame["file"]).resolve()
            assert path.is_relative_to(args.art.resolve())
            image = Image.open(path)
            assert image.mode == "RGBA" and image.size == (16, height)
            assert image.getchannel("A").getextrema() == (255, 255)
            images.append(image.convert("RGB"))
        assert ImageChops.difference(images[0], images[1]).getbbox()
        terrain = Image.open(args.terrain / f"ff2_{map_id:03d}.png").convert("RGB")
        x, y = patch["tileX"] * 16, patch["tileY"] * 16
        assert not ImageChops.difference(images[0], terrain.crop((x, y + 16 - height, x + 16, y + 16))).getbbox()
        if "foregroundFrames" in patch:
            assert map_id == 96 and patch["layer"] == 1 and (patch["tileX"], patch["tileY"]) == (7, 16)
            for state, frame in patch["foregroundFrames"].items():
                image = Image.open(args.art / frame["file"])
                assert image.mode == "RGBA" and image.size == (16, height)
                assert image.getchannel("A").getextrema() == ((0, 255) if state == "opened" else (255, 255))
                foreground_count += 1
        count += 1
assert count == 251 and len(catalog["maps"]) == 74 and foreground_count == 2

sys.path.insert(0, str(Path.home() / "OneDrive/Documents/GitHub/PixelNavigator/tools/pylibs"))
from unicorn import Uc, UC_ARCH_ARM, UC_MODE_THUMB, UC_HOOK_INTR
from unicorn.arm_const import UC_CPU_ARM_TI925T, UC_ARM_REG_R0, UC_ARM_REG_R1, UC_ARM_REG_R3, UC_ARM_REG_R6, UC_ARM_REG_R7, UC_ARM_REG_R9, UC_ARM_REG_SP, UC_ARM_REG_LR, UC_ARM_REG_PC
machine = Uc(UC_ARCH_ARM, UC_MODE_THUMB)
machine.ctl_set_cpu_model(UC_CPU_ARM_TI925T)
machine.mem_map(0x08000000, len(rom))
machine.mem_write(0x08000000, rom)
machine.mem_map(0x02000000, 0x40000)
machine.mem_map(0x03000000, 0x10000)
ram = Path(str(args.capture) + "-ewram.bin").read_bytes()
iwram = Path(str(args.capture) + "-iwram.bin").read_bytes()
machine.mem_write(0x02000000, ram)
machine.mem_write(0x03000000, iwram)
base = struct.unpack_from("<I", ram, 0x99C)[0]
game = struct.unpack_from("<I", ram, base - 0x02000000 + 0x139C)[0]
field = struct.unpack_from("<I", ram, game - 0x02000000 + 0xC4)[0]


def bios_division(cpu, interrupt, unused):
    # The original tile-property getter invokes GBA BIOS Div through SWI 6.
    pc = cpu.reg_read(UC_ARM_REG_PC)
    assert interrupt == 2 and bytes(cpu.mem_read(pc - 2, 2)) == b"\x06\xdf"
    numerator, denominator = cpu.reg_read(UC_ARM_REG_R0), cpu.reg_read(UC_ARM_REG_R1)
    assert 0 <= numerator < 48 and denominator == 48
    cpu.reg_write(UC_ARM_REG_R0, 0)
    cpu.reg_write(UC_ARM_REG_R1, numerator)
    cpu.reg_write(UC_ARM_REG_R3, 0)


machine.hook_add(UC_HOOK_INTR, bios_division)
machine.mem_write(game + 0x9C, b"\x00")
machine.mem_write(field + 0x14DB4, b"\x00")
checked = 0
closed_checks = 0
for map_id, placements in catalog["maps"].items():
    layers = [(args.terrain / f"ff2_{int(map_id):03d}-layer{layer}.bin").read_bytes() for layer in range(3)]
    baseline = b"".join(layers)
    for patch in placements:
        machine.mem_write(field + 0x4D70, baseline)
        machine.mem_write(base + 0xA84 + 0x25, bytes([patch["tileX"]]))
        machine.mem_write(base + 0xA84 + 0x27, bytes([patch["tileY"]]))
        for register, value in ((UC_ARM_REG_R0, base), (UC_ARM_REG_SP, 0x03007E00), (UC_ARM_REG_LR, 0x03007F01)):
            machine.reg_write(register, value)
        machine.emu_start(0x080D5D85, 0x03007F00, count=50000)
        assert machine.reg_read(UC_ARM_REG_PC) == 0x03007F00
        assert machine.reg_read(UC_ARM_REG_R0) == 1
        expected = bytearray(baseline)
        at = patch["layer"] * 0x1200 + (patch["tileY"] * 48 + patch["tileX"]) * 2
        struct.pack_into("<H", expected, at, patch["openTile"])
        if patch["closedTile"] in (8, 12):
            struct.pack_into("<H", expected, at - 96, patch["openTile"] + 1)
        assert bytes(machine.mem_read(field + 0x4D70, len(baseline))) == expected, f"Native door change differs on map {map_id}, cell {patch['cellKey']}"
        checked += 1
        for register, value in ((UC_ARM_REG_R0, patch["openTile"]), (UC_ARM_REG_R6, patch["tileY"]),
                                (UC_ARM_REG_R7, patch["tileX"]), (UC_ARM_REG_R9, patch["layer"]),
                                (UC_ARM_REG_SP, 0x03007E00)):
            machine.reg_write(register, value)
        # Execute the original closing branch and stop before movement state changes.
        machine.emu_start(0x080D9F9D, 0x080DA064, count=50000)
        assert machine.reg_read(UC_ARM_REG_PC) == 0x080DA064
        expected = bytearray(baseline)
        if patch["closedTile"] in (8, 12):
            struct.pack_into("<H", expected, at - 96, patch["closedTile"] + 1)
        assert bytes(machine.mem_read(field + 0x4D70, len(baseline))) == expected, f"Native door closing differs on map {map_id}, cell {patch['cellKey']}"
        closed_checks += 1
assert checked == closed_checks == 251
report = {"placements": count, "maps": 74, "opaquePatches": count * 2 + 2, "reclosedUpperVariants": 2, "dynamicForegroundPatches": foreground_count,
          "baseCropMatches": count, "distinctStatePairs": count,
          "nativeOriginalDoorRoutineChecks": checked, "nativeOriginalCloseBranchChecks": closed_checks,
          "nativeDoorRoutine": "080d5d84", "nativeCloseBranch": "080d9f9c"}
if args.report:
    args.report.parent.mkdir(parents=True, exist_ok=True)
    args.report.write_text(json.dumps(report, indent=2) + "\n")
print(json.dumps(report))
