"""Extract the April 2025 TRE Johto backpack from a native game capture."""

import argparse
from pathlib import Path

from PIL import Image


STRIPES = {(87, 128, 246), (200, 111, 247)}


def extract(screenshot: Path) -> Image.Image:
    image = Image.open(screenshot).convert("RGB")
    if image.size != (1240, 1080):
        raise ValueError("Expected the Thor bottom-screen capture at 1240 x 1080")

    native = image.crop((0, 126, 1240, 953)).resize((240, 160), Image.Resampling.NEAREST)
    if native.getpixel((100, 35)) not in STRIPES or native.getpixel((100, 80)) not in STRIPES:
        raise ValueError("The native TRE Bag background does not match this capture")

    backpack = native.crop((43, 34, 91, 98)).convert("RGBA")
    for y in range(backpack.height):
        for x in range(backpack.width):
            red, green, blue, _ = backpack.getpixel((x, y))
            # The emulator's touch D-pad covers the lower two left-edge pixels.
            obscured = x < 2 and 46 <= y <= 61
            if obscured or (red, green, blue) in STRIPES:
                backpack.putpixel((x, y), (0, 0, 0, 0))
    return backpack


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("screenshot", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    picture = extract(args.screenshot)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    picture.save(args.output)
    print(f"Extracted native TRE Johto backpack: {picture.width} x {picture.height}")


if __name__ == "__main__":
    main()
