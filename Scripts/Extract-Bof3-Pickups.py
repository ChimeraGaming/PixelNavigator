"""Catalog the original item-sack frames in every recovered USA sprite bank."""
import json
from pathlib import Path

root = Path('build/issues/bof3/rebuilt/maps')
areas = {}
poses = {}
items = {}
static = json.loads(Path('Assets/app-assets/games/breath_of_fire_iii/items/map_items.json').read_text())
for area in range(200):
    sprites = json.loads((root/f'rendering/sprites/{area:03}.json').read_text())
    bags = {key: value for key, value in sprites.items() if value['key'] == 79}
    areas[str(area)] = sorted(bags)
    for pose in bags.values():
        assert (root/pose['file']).is_file()
        poses[pose['file']] = pose
    for item in static.get(f'{area:03}', []):
        if item['container'] != 'sack':
            continue
        pose = next(value for value in sprites.values() if value['key'] == item['objectKey'])
        assert (root/pose['file']).is_file()
        items[f"{area}:{item['x']}:{item['y']}:{item['name']}"] = pose
assert len(poses) == 1, 'Review any new sack art before sharing one bitmap'
sprite = next(iter(poses.values()))
catalog = dict(schema=1, descriptor=79, sprite=sprite, areas=areas, items=items)
Path('Assets/app-assets/games/breath_of_fire_iii/items/live_pickups.json').write_text(
    json.dumps(catalog, separators=(',', ':'))+'\n')
report = dict(areasAudited=200, bagBanks=sum(bool(v) for v in areas.values()),
              bagFrames=sum(map(len, areas.values())), catalogedGroundItems=len(items), originalSprite=sprite['file'])
Path('build/issues/bof3/bags-1005/catalog-audit.json').write_text(json.dumps(report, indent=2)+'\n')
print(report)
