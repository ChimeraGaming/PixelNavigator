"""Create six-member test parties using Monomyth's party factory."""
from pathlib import Path
import importlib.util
import json
import struct

ROOT = Path(__file__).resolve().parents[1]
spec = importlib.util.spec_from_file_location("native_decoder", ROOT / "Scripts/Monomyth-Native-Decode.py")
native = importlib.util.module_from_spec(spec)
spec.loader.exec_module(native)
OUT = ROOT / "build/monomyth-native-menus-053/hud-fixtures"


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    rom = (ROOT / "build/monomyth-053/rom/monomyth_v1_0.gba").read_bytes()
    capture = ROOT / "build/monomyth-053/emulator/wake/opening-scene"
    ewram = capture.with_name(capture.name + "-ewram.bin").read_bytes()
    iwram = capture.with_name(capture.name + "-iwram.bin").read_bytes()
    decoder = native.NativeDecoder(rom, iwram)
    uc, reg = decoder.uc, decoder.reg
    uc.mem_write(0x02000000, ewram)
    uc.mem_write(0x03000000, iwram)
    uc.ctl_remove_cache(0x03000000, 0x03008000)
    stop, record, value, stack = 0x0203FF00, 0x02001000, 0x02001100, 0x03007D00

    def call(address, *args, extra=()):
        uc.reg_write(reg.UC_ARM_REG_SP, stack)
        if extra:
            uc.mem_write(stack, struct.pack("<" + "I" * len(extra), *extra))
        for register, argument in zip((reg.UC_ARM_REG_R0, reg.UC_ARM_REG_R1,
                                      reg.UC_ARM_REG_R2, reg.UC_ARM_REG_R3), args):
            uc.reg_write(register, argument)
        uc.reg_write(reg.UC_ARM_REG_LR, stop | 1)
        uc.emu_start(address | 1, stop, count=2000000)
        if uc.reg_read(reg.UC_ARM_REG_PC) != stop:
            raise RuntimeError("Original creature function exceeded its bound")
        return uc.reg_read(reg.UC_ARM_REG_R0)

    def set_data(field, number):
        uc.mem_write(value, struct.pack("<I", number))
        call(0x08057F9C, record, field, value)

    records, expected = [], []
    for slot, species in enumerate((176, 173, 194, 173, 338, 341)):
        uc.mem_write(record, bytes(100))
        call(0x08058288, record, species, 5 + slot, 0x20, extra=(0, 0, 3, 0))
        set_data(0x5D, 1)
        set_data(0x5E, 1)
        if slot == 1:
            pid = struct.unpack("<I", bytes(uc.mem_read(record, 4)))[0]
            coat = (pid ^ (pid >> 8) ^ (pid >> 16) ^ (pid >> 24)) & 15
            set_data(92, 1 if coat == 0 else 14 if coat == 15 else coat)
        if slot == 2:
            set_data(12, 32)
            set_data(57, 10)
        if slot == 3:
            set_data(57, 0)
        if slot == 4:
            set_data(55, 8)
        raw = bytes(uc.mem_read(record, 100))
        actual = call(0x080576F0, record, 11, 0)
        if actual != species or raw[84] != 5 + slot or struct.unpack_from("<H", raw, 88)[0] == 0:
            raise ValueError("Original factory record identity or stats mismatch")
        pid, ot = struct.unpack_from("<II", raw)
        fields = {str(field): call(0x080576F0, record, field, 0)
                  for field in (11, 56, 57, 58, 59, 60, 61, 62, 63, 12, 25, 32, 38, 92, 93, 94, 45, 46, 65)}
        records.append(raw)
        expected.append({"slot": slot, "species": species, "personality": pid, "otId": ot,
                         "level": raw[84], "hp": struct.unpack_from("<H", raw, 86)[0],
                         "maxHp": struct.unpack_from("<H", raw, 88)[0], "nativeFields": fields,
                         "nativeShiny": bool(call(0x0805D2D4, ot, pid, species, fields["92"]))})
    result = bytearray(ewram)
    result[0x25905] = 6
    result[0x25908:0x25908 + 600] = b"".join(records)
    (OUT / "six-party-ewram.bin").write_bytes(result)
    (OUT / "six-party-iwram.bin").write_bytes(iwram)
    (OUT / "six-party-records.bin").write_bytes(b"".join(records))
    set_data(45, 1)
    egg = bytes(uc.mem_read(record, 100))
    egg_species = call(0x080576F0, record, 65, 0)
    if call(0x080576F0, record, 45, 0) != 1 or egg_species != 405:
        raise ValueError("Original Egg species semantics changed")
    with_egg = result.copy()
    with_egg[0x25908 + 500:0x25908 + 600] = egg
    (OUT / "six-party-with-egg-ewram.bin").write_bytes(with_egg)
    (OUT / "native-egg-record.bin").write_bytes(egg)
    for suffix in ("io", "palette", "vram", "oam"):
        (OUT / ("six-party-" + suffix + ".bin")).write_bytes(
            capture.with_name(capture.name + "-" + suffix + ".bin").read_bytes())
    report = {"privateOnly": True, "nativeFactory": "08058288", "nativeSetter": "08057F9C",
              "nativeGetter": "080576F0", "partyCount": 6, "party": expected,
              "nativeEggDisplaySpecies": egg_species}
    (OUT / "six-party.json").write_text(json.dumps(report, indent=2), encoding="utf8")
    print(json.dumps(report))


if __name__ == "__main__":
    main()
