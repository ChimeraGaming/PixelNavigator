"""Package corrected native maps with the preserved BattleDex assets."""
import argparse
import hashlib
import io
import json
import re
import struct
import zipfile
from pathlib import Path
from PIL import Image
from extract_crystal_awakening import palettes
from crystal_menu_assets import menu_assets
from sprite_alpha import transparent_edges


def encounter_tables(rom, source):
    map_ids = {}
    group = number = 0
    for line in (source / "constants/map_constants.asm").read_text().splitlines():
        if re.match(r'\s*newgroup ', line):
            group += 1
            number = 0
        match = re.match(r'\s*map_const (\w+),', line)
        if match:
            number += 1
            map_ids[match[1]] = (group, number)
    symbols = re.findall(r'^\s*const (\w+)', (source / "constants/pokemon_constants.asm").read_text(), re.M)[:251]
    species_ids = {name: index for index, name in enumerate(symbols, 1)}
    catalog, origins = {}, []
    for region in ["johto", "kanto"]:
        for surface in ["grass", "water"]:
            text = (source / f"data/wild/{region}_{surface}.asm").read_text()
            records = re.findall(r'def_' + surface + r'_wildmons (\w+)\s*(.*?)end_' + surface + r'_wildmons', text, re.S)
            signature = bytearray()
            for map_name, body in records[:2]:
                signature.extend(map_ids[map_name])
                for line in body.splitlines():
                    line = line.split(";")[0].strip()
                    if not line.startswith("db "):
                        continue
                    for value in line[3:].split(","):
                        value = value.strip()
                        signature.append(species_ids[value] if value in species_ids else int(value.split()[0]) * 256 // 100 if "percent" in value else int(value))
            position = rom.find(signature)
            assert position >= 0 and rom.find(signature, position+1) < 0, f"Cannot locate {region} {surface} encounters"
            start = position
            size = 47 if surface == "grass" else 9
            count = 0
            while rom[position] != 255:
                group, number = rom[position:position+2]
                key = f"{group}:{number}"
                assert (group, number) in map_ids.values() and count < 256
                entry = {}
                rates = 3 if surface == "grass" else 1
                entry["rates"] = list(rom[position+2:position+2+rates])
                entry["times"] = []
                weights = [30, 30, 20, 10, 5, 4, 1] if surface == "grass" else [60, 30, 10]
                for time in range(rates):
                    slots = []
                    for slot, chance in enumerate(weights):
                        at = position+2+rates+(time*len(weights)+slot)*2
                        level, species = rom[at:at+2]
                        assert 1 <= level <= 100 and 1 <= species <= 251
                        slots.append({"id": species, "level": level, "chance": chance})
                    entry["times"].append(slots)
                catalog.setdefault(key, {})[surface] = entry
                position += size
                count += 1
            origins.append({"region": region, "surface": surface, "romOffset": start, "count": count,
                            "sha256": hashlib.sha256(rom[start:position+1]).hexdigest()})
    permissions = re.findall(r'^\s*db ([^;\n]+)', (source / "data/collision/collision_permissions.asm").read_text(), re.M)
    assert len(permissions) == 256
    fish = (source / 'data/wild/fish.asm').read_text()
    def fish_number(value):
        value = value.strip()
        if value in species_ids:
            return species_ids[value]
        return eval(value.replace('percent', '* 255 // 100'), {'__builtins__': {}}, {})
    timed = bytearray()
    for line in fish.split('TimeFishGroups:', 1)[1].splitlines():
        match = re.match(r'\s*db ([^;]+)', line)
        if match:
            timed.extend(fish_number(value) for value in match[1].split(','))
    timed_at = rom.find(timed)
    assert timed_at >= 0 and rom.find(timed, timed_at+1) < 0
    rods = {}
    for label, body in re.findall(r'^\.(\w+):\s*(.*?)(?=^\.\w+:|^TimeFishGroups:)', fish, re.S | re.M):
        raw = bytearray()
        for line in body.splitlines():
            match = re.match(r'\s*db ([^;]+)', line)
            if match:
                values = match[1].replace('time_group ', '0,').split(',')
                raw.extend(fish_number(value) for value in values)
        if raw:
            assert len(raw) in (9,12) and raw[-3] == 255
            location = rom.find(raw)
            assert location >= 0, label
            rods[label] = bytes(raw)
    definitions = re.findall(r'fishgroup ([^,]+),\s*\.(\w+),\s*\.(\w+),\s*\.(\w+)', fish)
    for label in re.findall(r'^\.(\w+):', fish, re.M):
        if label not in rods:
            rest = fish.split('.'+label+':', 1)[1]
            alias = re.search(r'^\.(\w+):\s*\n\s*db', rest, re.M)
            assert alias and alias[1] in rods, label
            rods[label] = rods[alias[1]]
    signature = bytearray()
    # The first two pointers uniquely identify the actual fishing table, including shared rod tables.
    for chance, old, good, super_ in definitions[:2]:
        signature.append(fish_number(chance))
        for label in (old,good,super_):
            location = rom.find(rods[label])
            signature.extend(struct.pack('<H', 0x4000+location%0x4000))
    at = rom.find(signature)
    assert at >= 0 and rom.find(signature, at+1) < 0, 'Fishing group table not unique'
    bank = at // 0x4000
    fishing = {}
    for group, definition in enumerate(definitions, 1):
        entry = {'bite': rom[at+(group-1)*7], 'rods': []}
        for rod in range(3):
            pointer_ = struct.unpack_from('<H',rom,at+(group-1)*7+1+rod*2)[0]
            pos = bank*0x4000+pointer_-0x4000
            expected = rods[definition[rod+1]]
            assert rom[pos:pos+len(expected)] == expected
            times = []
            for night in range(2):
                previous, slots = -1, []
                for offset in range(0,len(expected),3):
                    threshold,id_,level = rom[pos+offset:pos+offset+3]
                    if id_ == 0:
                        id_,level = rom[timed_at+level*4+night*2:timed_at+level*4+night*2+2]
                    assert 1 <= id_ <= 251 and 1 <= level <= 100
                    slots.append({'id':id_,'level':level,'chance':(threshold-previous)*100/256})
                    previous = threshold
                assert previous == 255
                times.append(slots)
            entry['rods'].append(times)
        fishing[str(group)] = entry
    origins.append({'surface':'fishing','romOffset':at,'timeOffset':timed_at,'count':len(fishing)})
    swarm_code = list(re.finditer(rb'\xe5\x21..\xcb\x56\xe1\x28.\x7a\xfe\x0b\x28.\xfe\x0c\x28.', rom, re.S))
    assert len(swarm_code) == 1
    at = swarm_code[0].start()
    daily_flags = struct.unpack_from('<H', rom, at+2)[0]
    assert rom[at+23:at+24] == b'\xfa'
    swarm_flag = struct.unpack_from('<H', rom, at+24)[0]
    return {"maps": catalog, "fishing": fishing, "sources": origins, "waterTiles": ["WATER_TILE" in value for value in permissions],
            "dailyFlags": daily_flags, "fishingSwarm": swarm_flag}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("decoded", type=Path)
    parser.add_argument("source", type=Path)
    parser.add_argument("package", type=Path)
    parser.add_argument("--rom", type=Path, required=True)
    args = parser.parse_args()
    with zipfile.ZipFile(args.package) as original:
        preserved = {name: original.read(name) for name in original.namelist() if name.startswith("battle_dex/")}
    for name, data in list(preserved.items()):
        if name.endswith('.png'):
            converted = io.BytesIO()
            transparent_edges(Image.open(io.BytesIO(data))).save(converted, format='PNG')
            preserved[name] = converted.getvalue()
    names = re.findall(r'db "([^"]+)"', (args.source / "data/pokemon/names.asm").read_text().split("assert_table_length NUM_POKEMON")[0])
    files = re.findall(r'INCLUDE "([^"]+)"', (args.source / "data/pokemon/base_stats.asm").read_text())
    types = {name: index for index, name in enumerate([
        "NORMAL", "FIGHTING", "FLYING", "POISON", "GROUND", "ROCK", "BUG", "GHOST", "STEEL",
        "UNKNOWN", "FIRE", "WATER", "GRASS", "ELECTRIC", "PSYCHIC_TYPE", "ICE", "DRAGON", "DARK"])}
    assert len(names) == len(files) == 251
    species = []
    for index, (name, file) in enumerate(zip(names, files), 1):
        stats = (args.source / file).read_text()
        pair = re.search(r'db\s+(\w+),\s*(\w+)\s*; type', stats)
        assert pair is not None, file
        species.append({"id": index, "nationalDex": index, "name": name.rstrip("@").title(),
                        "type1": types[pair[1]], "type2": types[pair[2]]})
    preserved["battle_dex/species.json"] = json.dumps(species).encode()
    rom = args.rom.read_bytes()
    menu_assets(rom, args.source, args.decoded)
    native = json.loads((args.decoded / 'menus/native.json').read_text(encoding='utf-8'))
    dex_files = re.findall(r'INCLUDE "(data/pokemon/dex_entries/[^\"]+)"', (args.source / 'data/pokemon/dex_entries.asm').read_text())
    assert len(dex_files) == 251
    chars = native['characters']
    for mon, file in zip(species, dex_files):
        text = (args.source / file).read_text()
        category = re.search(r'db "([^"]+)"', text)[1]
        height, weight = map(int, re.search(r'dw (\d+), (\d+)', text).groups())
        lines = re.findall(r'^\s*(db|next|page)\s+"([^"]+)"', text, re.M)[1:]
        encoded = bytearray(chars[c] for c in category)+struct.pack('<HH',height,weight)
        for command, line in lines:
            if command != 'db':
                encoded.append(chars['<NEXT>' if command == 'next' else '@'])
            while line:
                symbol = next((s for s in sorted(chars, key=len, reverse=True) if line.startswith(s)), None)
                assert symbol is not None, line
                encoded.append(chars[symbol])
                line = line[len(symbol):]
        assert rom.find(encoded) >= 0, file
        mon.update(category=category.rstrip('@').title(),
                   height=round((height//100*12+height%100)*0.254),
                   weight=round(weight*0.45359237),
                   description=' '.join(line.replace('@','').replace('#','POKé') for _, line in lines),
                   abilities=[])
    preserved['battle_dex/species.json'] = json.dumps(species).encode()
    for file in (args.decoded / 'battle_dex').rglob('*.png'):
        preserved[file.relative_to(args.decoded).as_posix()] = file.read_bytes()
    assert hashlib.sha256(rom).hexdigest() == json.loads((args.decoded / "maps/runtime.json").read_text())["romSha256"]
    (args.decoded / "maps/encounters.json").write_text(json.dumps(encounter_tables(rom, args.source), separators=(",", ":")))
    palette_line = next(line for line in (args.source / "gfx/sgb/predef.pal").read_text().splitlines() if "; PREDEFPAL_CGB_BADGE" in line)
    channels = [int(value) for value in re.findall(r'\d+', palette_line.split(";")[0])]
    palette_bytes = b"".join(struct.pack("<H", channels[i] | channels[i+1] << 5 | channels[i+2] << 10) for i in range(0, 12, 3))
    assert rom.find(palette_bytes) >= 0, "Badge palette does not match the ROM"
    badge_colors = [tuple(channel * 255 // 31 for channel in channels[i:i+3]) for i in range(0, 12, 3)]
    badge_sheet = Image.new("RGBA", (256, 16))
    badge_sources = []
    for region, name in enumerate(["johto_badges", "kanto_badges"]):
        original_badges = Image.open(args.source / f"gfx/trainer_card/{name}.png").convert("L")
        raw = bytearray()
        for ty in range(original_badges.height // 8):
            for tx in range(2):
                for y in range(8):
                    values = [3 - original_badges.getpixel((tx*8+x, ty*8+y)) // 85 for x in range(8)]
                    raw.extend((sum((value & 1) << (7-x) for x, value in enumerate(values)),
                                sum((value >> 1) << (7-x) for x, value in enumerate(values))))
        location = rom.find(raw)
        assert location >= 0, f"{name} does not match the ROM"
        badge_sources.append({"region": name.split("_")[0], "romOffset": location, "bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest()})
        for badge in range(8):
            for y in range(16):
                for x in range(16):
                    shade = 3 - original_badges.getpixel((x, badge*16+y)) // 85
                    badge_sheet.putpixel(((region*8+badge)*16+x, y), (*badge_colors[shade], 255) if shade else (0, 0, 0, 0))
    (args.decoded / "hud").mkdir(exist_ok=True)
    badge_sheet.save(args.decoded / "hud/badges.png")
    (args.decoded / "hud/badges.json").write_text(json.dumps({"count": 16, "cellWidth": 16, "height": 16,
        "order": ["Zephyr", "Hive", "Plain", "Fog", "Mineral", "Storm", "Glacier", "Rising", "Boulder", "Cascade", "Thunder", "Rainbow", "Soul", "Marsh", "Volcano", "Earth"], "sources": badge_sources}, indent=2))
    manifest = {"gameId": "pokemon_crystal_awakening", "version": "1.2.8", "schema": 2,
                "renderedMaps": 408, "battleDexSprites": 251, "shinyBattleDexSprites": 251,
                "source": "https://github.com/FrenchOrange/pokezelda",
                "romSha256": json.loads((args.decoded / "maps/runtime.json").read_text())["romSha256"]}
    temporary = args.package.with_suffix(".new.zip")
    with zipfile.ZipFile(temporary, "w", zipfile.ZIP_DEFLATED, compresslevel=9) as archive:
        for name, data in sorted(preserved.items()):
            archive.writestr(name, data)
        for file in sorted(args.decoded.rglob("*")):
            if file.is_file():
                name = file.relative_to(args.decoded).as_posix()
                if name not in preserved:
                    archive.write(file, name)
        archive.writestr("manifest.json", json.dumps(manifest, indent=2))
    temporary.replace(args.package)
    registry = Path("Scripts/bundled-maps.json")
    groups = json.loads(registry.read_text())
    groups = [group for group in groups if group["game"] != "pokemon_crystal_awakening"]
    with zipfile.ZipFile(args.package) as archive:
        groups.append({"game": "pokemon_crystal_awakening", "archives": [args.package.as_posix()],
                       "entries": sorted(archive.namelist())})
    registry.write_text(json.dumps(groups, indent=2))
    print(f"Packaged {args.package.stat().st_size} bytes, SHA256 {hashlib.sha256(args.package.read_bytes()).hexdigest()}")


if __name__ == "__main__":
    main()
