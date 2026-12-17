"""Read-only CPU and emulator presentation samples for the connected Thor."""
import argparse
import json
import os
import statistics
import subprocess
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
parser = argparse.ArgumentParser()
parser.add_argument("--serial", default=os.environ.get("ANDROID_SERIAL"))
parser.add_argument("--label", required=True)
args = parser.parse_args()
if not args.serial:
    parser.error("Set ANDROID_SERIAL or pass --serial before sampling a device.")


def shell(*command):
    return subprocess.check_output(
        [str(ROOT / "Tools/platform-tools/adb.exe"), "-s", args.serial, "shell", *command],
        text=True, encoding="utf-8",
    ).strip()


def process(package):
    pid = shell("pidof", package).split()[0]
    fields = shell("cat", f"/proc/{pid}/stat").rsplit(") ", 1)[1].split()
    return int(pid), int(fields[11]) + int(fields[12]), int(fields[7])


packages = ["com.chimeragaming.pixelnavigator", "com.retroarch"]
ticks = int(shell("getconf", "CLK_TCK"))
initial = {package: process(package) for package in packages}
start = time.monotonic()
time.sleep(6)
final = {package: process(package) for package in packages}
elapsed = time.monotonic() - start
result = {"elapsed_seconds": round(elapsed, 3), "processes": {}}
for package in packages:
    old, new = initial[package], final[package]
    if old[0] != new[0]:
        raise RuntimeError(f"{package} restarted during the sample")
    result["processes"][package] = {
        "pid": new[0],
        "cpu_percent_of_one_core": round(100 * (new[1] - old[1]) / ticks / elapsed, 1),
        "minor_faults": new[2] - old[2],
    }

layers = shell("dumpsys", "SurfaceFlinger", "--list").splitlines()
layers = [layer for layer in layers if layer.startswith("com.retroarch/com.retroarch.")]
if layers:
    lines = shell("dumpsys", "SurfaceFlinger", "--latency", layers[-1]).splitlines()[1:]
    presented = sorted({int(line.split()[1]) for line in lines if len(line.split()) == 3
                        and 0 < int(line.split()[1]) < 9_000_000_000_000_000_000})
    gaps = sorted((later - earlier) / 1_000_000 for earlier, later in zip(presented, presented[1:]))
    if gaps:
        result["emulator_presentations"] = {
            "intervals": len(gaps), "median_ms": round(statistics.median(gaps), 2),
            "p95_ms": round(gaps[int((len(gaps) - 1) * .95)], 2),
            "max_ms": round(gaps[-1], 2),
            "over_25_ms": sum(gap > 25 for gap in gaps),
        }

output = ROOT / "build/tests/unbound-load" / f"{args.label}.json"
output.parent.mkdir(parents=True, exist_ok=True)
output.write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
print(json.dumps(result, indent=2))
