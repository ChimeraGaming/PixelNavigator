"""Clear an edge-connected white backdrop, preserving enclosed white details."""
from collections import deque


def transparent_edges(image):
    image = image.convert('RGBA')
    width, height = image.size
    pixels = image.load()
    queue = deque((x, y) for x in range(width) for y in (0, height - 1))
    queue.extend((x, y) for y in range(height) for x in (0, width - 1))
    seen = set()
    while queue:
        x, y = queue.popleft()
        if (x, y) in seen or not (0 <= x < width and 0 <= y < height):
            continue
        seen.add((x, y))
        color = pixels[x, y]
        if color[3] != 0 and color[:3] != (255, 255, 255):
            continue
        pixels[x, y] = (0, 0, 0, 0)
        queue.extend(((x-1, y), (x+1, y), (x, y-1), (x, y+1)))
    return image
