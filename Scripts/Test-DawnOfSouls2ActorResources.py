"""Exercise original FF2 lead/late-party resource selectors and catalog coverage offline."""
import argparse
import importlib.util
import json
import struct
import sys
from pathlib import Path
from PIL import Image

spec = importlib.util.spec_from_file_location("sprites", Path(__file__).with_name("Extract-DawnOfSoulsSprites.py"))
sprites = importlib.util.module_from_spec(spec)
spec.loader.exec_module(sprites)
parser = argparse.ArgumentParser()
parser.add_argument("rom", type=Path)
parser.add_argument("sprites", type=Path)
parser.add_argument("ewram", type=Path)
parser.add_argument("--report", type=Path)
args = parser.parse_args()
rom = args.rom.read_bytes()
ram = args.ewram.read_bytes()
catalog = json.loads((args.sprites / "catalog.json").read_text())["sprites"]
sys.path.insert(0, str(Path.home() / "OneDrive/Documents/GitHub/PixelNavigator/tools/pylibs"))
from unicorn import Uc, UC_ARCH_ARM, UC_MODE_THUMB
from unicorn.arm_const import UC_CPU_ARM_TI925T, UC_ARM_REG_R0, UC_ARM_REG_R1, UC_ARM_REG_R2, UC_ARM_REG_R3, UC_ARM_REG_R6, UC_ARM_REG_R7, UC_ARM_REG_R8, UC_ARM_REG_R9, UC_ARM_REG_R10, UC_ARM_REG_SP, UC_ARM_REG_LR, UC_ARM_REG_PC
u = Uc(UC_ARCH_ARM, UC_MODE_THUMB)
u.ctl_set_cpu_model(UC_CPU_ARM_TI925T)
u.mem_map(0x08000000, 0x1000000)
u.mem_write(0x08000000, rom)
u.mem_map(0x02000000, 0x40000)
u.mem_write(0x02000000, ram)
word = lambda at: struct.unpack_from("<I", ram, at)[0]
allocation = word(0x1F1C) - 0x02000000
field = word(allocation + 16)
party = word(field - 0x02000000 + 0x1562C)
global_state = word(field - 0x02000000 + 0x15628)


def call(function, first=0, second=0, third=0):
    for register, value in ((UC_ARM_REG_R0, first), (UC_ARM_REG_R1, second), (UC_ARM_REG_R2, third),
                            (UC_ARM_REG_SP, 0x0203F000), (UC_ARM_REG_LR, 0x08000001)):
        u.reg_write(register, value)
    u.emu_start(function | 1, 0x08000000, count=50000)
    assert u.reg_read(UC_ARM_REG_PC) == 0x08000000
    return u.reg_read(UC_ARM_REG_R0)


shapes = [struct.unpack_from("<I", rom, 0x243398 + index * 4)[0] for index in range(100)]
graphics = [struct.unpack_from("<I", rom, 0x243208 + index * 4)[0] for index in range(100)]
assert len(set(shapes)) == len(set(graphics)) == 100
shape_ids = {shape: index for index, shape in enumerate(shapes)}
getter_cases = frame_cases = 0
overrides = []
images = set()
blank_frames = set()
for slot in (0, 1, 19, 20, 23):
    for requested in range(99):
        shape = call(0x080E619C, field, slot, requested)
        graphic = call(0x080E6148, field, slot, requested)
        effective = shape_ids[shape]
        assert graphic == graphics[effective]
        if effective != requested:
            assert requested == 45 and effective == 97 and slot in (0, 20, 23)
            overrides.append({"slot": slot, "logicalId": requested, "visualId": effective})
        native_frames = sprites.frame_offsets(rom, shape - 0x08000000)
        u.mem_write(0x0203E008, struct.pack("<I", shape))
        for index, expected in enumerate(native_frames):
            address = call(0x08014C74, 0x0203E000, index)
            assert address == expected + 0x08000000
            key = f"{address:08x}"
            for sprite_id in {requested, effective}:
                frame = catalog[str(sprite_id)]["frames"][key]
                filename = frame["file"]
                if filename not in images:
                    image = Image.open(args.sprites / filename)
                    assert image.mode == "RGBA" and image.size == (frame["width"], frame["height"])
                    pieces = sprites.frame_pieces(rom, expected)
                    assert all(piece["paletteBank"] == 0 for piece in pieces)
                    if pieces:
                        assert frame["offsetX"] == min(piece["x"] for piece in pieces)
                        assert frame["offsetY"] == min(piece["y"] for piece in pieces)
                    else:
                        assert image.size == (1, 1) and image.getchannel("A").getextrema() == (0, 0)
                        assert frame["offsetX"] == frame["offsetY"] == 0
                        blank_frames.add((sprite_id, key))
                    images.add(filename)
            frame_cases += 1
        getter_cases += 1
assert len(overrides) == 3
assert shapes[97] == struct.unpack_from("<I", rom, 0x25A2A8 + 8)[0]
assert graphics[97] == struct.unpack_from("<I", rom, 0x25A2A8 + 4)[0]

lead_cases = 0
selected_ids = set()
for active in range(4):
    for nibble in range(16):
        for index in range(4):
            u.mem_write(global_state + 0x10 + index * 0x80,
                        bytes([0xF0 | nibble, 0 if index == active else 0xFF]))
        u.reg_write(UC_ARM_REG_R9, field)
        u.reg_write(UC_ARM_REG_R6, party + 0x44)
        u.reg_write(UC_ARM_REG_SP, 0x0203F000)
        u.emu_start(0x080E2569, 0x080E25D2, count=50000)
        assert u.reg_read(UC_ARM_REG_PC) == 0x080E25D2
        selected = struct.unpack("<H", u.mem_read(party + 0x44, 2))[0]
        assert selected == (45 if nibble == 10 else nibble)
        assert catalog[str(selected)]["frames"]
        selected_ids.add(selected)
        lead_cases += 1

late_cases = 0
special_ids = list(rom[0x2595F0:0x2595F4])
assert special_ids == [3, 10, 4, 7]
for special in (0, 1):
    u.mem_write(global_state + 0x1394, bytes([special]))
    for member in range(4):
        for nibble in range(16):
            u.mem_write(global_state + 0x10 + member * 0x80, bytes([0xE0 | nibble, 0]))
            wanted = special_ids[member] if special else nibble
            expected = 45 if wanted == 10 else wanted
            u.reg_write(UC_ARM_REG_R9, field)
            u.reg_write(UC_ARM_REG_R8, member)
            u.reg_write(UC_ARM_REG_R6, party + 0x44 + (20 + member) * 0x34)
            u.reg_write(UC_ARM_REG_SP, 0x0203F000)
            end = 0x080E28E0 if wanted == 15 else 0x080E28A8
            u.emu_start(0x080E2875, end, count=50000)
            assert u.reg_read(UC_ARM_REG_PC) == end
            selected = u.reg_read(UC_ARM_REG_R7)
            assert selected == expected
            if selected != 15:
                assert catalog[str(selected)]["frames"]
            late_cases += 1

palette_cases = 0
palette_bases = {}
for slot in (0, 20, 21, 22, 23):
    for selected in sorted(selected_ids | set(special_ids)):
        at = party + 0x44 + slot * 0x34
        u.mem_write(at, struct.pack("<H", selected))
        u.reg_write(UC_ARM_REG_R8, at)
        u.reg_write(UC_ARM_REG_R10, slot)
        u.reg_write(UC_ARM_REG_SP, 0x0203F000)
        u.emu_start(0x080E2B43, 0x080E2B80, count=50000)
        assert u.reg_read(UC_ARM_REG_PC) == 0x080E2B80
        bank = u.mem_read(at + 0x2F, 1)[0]
        expected = rom[0x25A29D + selected] + 8 if selected <= 8 else 15
        assert bank == expected and 0 <= bank <= 15
        palette_bases[str(selected)] = bank
        palette_cases += 1
replacement_cases = published_writes = 0
for mode in (0, 1):
    u.mem_write(field + 0x14DB4, bytes([mode]))
    for slot in (0, 6, 20, 23):
        actor = party + 0x44 + slot * 0x34
        for selected in (0, 1, 8, 45, 81, 82, 83, 84, 86):
            for requested in (0, 7, 15, 255):
                # Execute the original replacement-palette decision before allocation.
                u.mem_write(actor + 0x2F, b"\x08")
                for register, value in ((UC_ARM_REG_R0, field), (UC_ARM_REG_R1, slot),
                                        (UC_ARM_REG_R2, selected), (UC_ARM_REG_R3, requested),
                                        (UC_ARM_REG_SP, 0x0203F000), (UC_ARM_REG_LR, 0x08000001)):
                    u.reg_write(register, value)
                u.emu_start(0x080E4089, 0x080E40F2, count=50000)
                assert u.reg_read(UC_ARM_REG_PC) == 0x080E40F2
                actual = struct.unpack("<I", u.mem_read(u.reg_read(UC_ARM_REG_SP), 4))[0]
                wanted = (8 if mode else rom[0x25A29D + selected] + 8) if selected <= 8 else 15 if selected == 45 else 0 if requested == 255 else requested
                assert actual == wanted
                assert u.mem_read(actor + 0x2F, 1)[0] == 8
                replacement_cases += 1
                # The original normal/world store branches publish palette in B809,
                # while the logical actor field remains the previous resource's bank.
                scratch = 0x0203E600
                u.mem_write(scratch, struct.pack("<I", actual))
                u.reg_write(UC_ARM_REG_SP, scratch)
                u.reg_write(UC_ARM_REG_R7, field)
                u.reg_write(UC_ARM_REG_R10, slot)
                u.reg_write(UC_ARM_REG_R8, actor)
                start, end = (0x080E4183, 0x080E4192) if not mode else (0x080E437D, 0x080E4396)
                u.emu_start(start, end, count=50000)
                assert u.reg_read(UC_ARM_REG_PC) == end
                assert u.mem_read(field + 0xB809 + slot * 16, 1)[0] == actual
                assert u.mem_read(actor + 0x2F, 1)[0] == 8
                published_writes += 1

signature_cases = 0
for padding in (bytes.fromhex("ffffff"), bytes(3), bytes.fromhex("748340"), bytes.fromhex("333333"), bytes.fromhex("222222")):
    address = 0x0203D800
    u.mem_write(address, b"\x5a" + padding + bytes(4))
    call(0x08014AE8, address)
    actual = bytes(u.mem_read(address, 8))
    assert actual[:4] == b"\x00" + padding
    assert struct.unpack_from("<I", actual, 4)[0] == 0x08EDC468
    signature_cases += 1

report = {"nativeGetterContexts": getter_cases, "nativeFrameLookups": frame_cases,
          "uniqueVerifiedFrameImages": len(images), "authoredBlankFrames": sorted(blank_frames), "slot45Overrides": overrides,
          "nativeLeadSelectionCases": lead_cases, "nativeLatePartySelectionCases": late_cases,
          "specialPartySelectors": special_ids, "nativePaletteAssignments": palette_cases,
          "paletteBasesByResource": palette_bases,
          "effectiveResourceShapeMappingUnique": True,
          "nativeReplacementPaletteDecisions": replacement_cases,
          "nativePublishedPaletteWrites": published_writes,
          "replacementUpdatesDrawRecordNotLogicalPalette": True, "unselectedReservedResource": 99,
          "nativeSignatureConstructorCases": signature_cases, "signaturePaddingPreserved": True,
          "scope": "Original ROM calls and disposable copied RAM only; no live input or original save writes"}
if args.report:
    args.report.parent.mkdir(parents=True, exist_ok=True)
    args.report.write_text(json.dumps(report, indent=2) + "\n")
print(json.dumps(report))
