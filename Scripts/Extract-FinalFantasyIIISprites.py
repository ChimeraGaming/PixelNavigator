"""Extract original FFIII field sprite data from the supported Chaos Rush 1.3 ROM."""
import argparse
import hashlib
import json
from pathlib import Path
import struct

parser = argparse.ArgumentParser()
parser.add_argument("--rom", type=Path, required=True)
parser.add_argument("--output", type=Path, required=True)
args = parser.parse_args()
rom = args.rom.read_bytes()
if len(rom) != 524304 or rom[:4] != b"NES\x1a":
    raise SystemExit("Expected the 512 KiB FFIII iNES cartridge.")
prg = rom[16:]
if hashlib.md5(prg).hexdigest() != "14c569e7d65c8f8a2a967f6bbaa5a52c":
    raise SystemExit("Only the verified Chaos Rush 1.3 build is supported.")
sections = [
    ("characters", 0x1c000, 0x4000),
    ("npcHalf", 0x14000, 0xc00),
    ("npcQuarter", 0x1a800, 0x1000),
    ("npcGraphics", 0x1400, 0x200),
    ("npcAnimation", 0x7741a, 0x100),
    ("layouts", 0x7dc1a, 0xee),
    ("vehicles", 0x16000, 0x2000),
]
out = bytearray(b"PNFF3A1\0")
out.extend(struct.pack(">I", len(sections)))
report = []
for name, offset, length in sections:
    data = prg[offset:offset + length]
    if len(data) != length:
        raise SystemExit("Sprite source range is outside the cartridge.")
    out.extend(struct.pack(">I", length))
    out.extend(data)
    report.append({"name": name, "prgOffset": offset, "length": length,
                   "sha256": hashlib.sha256(data).hexdigest()})
args.output.mkdir(parents=True, exist_ok=True)
target = args.output / "games/final_fantasy_iii_nes/actors/actor-data.bin"
target.parent.mkdir(parents=True, exist_ok=True)
target.write_bytes(out)
result = {"schema": 1, "sourceSha256": hashlib.sha256(rom).hexdigest(),
          "raMd5": hashlib.md5(prg).hexdigest(), "sections": report,
          "bytes": len(out), "sha256": hashlib.sha256(out).hexdigest(),
          "source": "Native loaders 3E/DD0F-DFCF; layouts 3E/DC1A-DD06 and 3B/B41A-B519.",
          "asset": "games/final_fantasy_iii_nes/actors/actor-data.bin"}
(args.output / "sprite-extraction.json").write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
print(json.dumps({"asset": str(target), "bytes": len(out), "sha256": result["sha256"]}))
