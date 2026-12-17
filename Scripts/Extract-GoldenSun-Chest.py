"""Save the original chest OBJ frames from captured Golden Sun gameplay."""
from pathlib import Path
from PIL import Image

root = Path(__file__).resolve().parents[1]
output = root / "Assets/app-assets/games/golden_sun"
for name, capture in (
    ("chest_closed.png", "closed-chest/gs-closed-chest"),
    ("chest_open.png", "chest-after/gs-chest-after"),
):
    source = root / "build/golden-sun" / capture
    vram = (source / "0-vram.bin").read_bytes()[0x10000:]
    palette = (source / "0-pal.bin").read_bytes()[0x200:]
    tile = 292
    pixels = []
    for y in range(32):
        for x in range(32):
            index = vram[tile * 32 + ((y // 8) * 4 + x // 8) * 64 + (y % 8) * 8 + x % 8]
            color = palette[index * 2] | palette[index * 2 + 1] << 8
            pixels.append(((color & 31) * 255 // 31, ((color >> 5) & 31) * 255 // 31,
                           ((color >> 10) & 31) * 255 // 31, 255 if index else 0))
    image = Image.new("RGBA", (32, 32))
    image.putdata(pixels)
    image.save(output / name)
