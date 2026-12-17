"""Extract native Breath of Fire II GBA field resources from the Europe ROM."""
import argparse
import hashlib
import json
import struct
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CLEAN_SHA1 = '307798ca71bda7f6b313ff1c18880f22c5a81711'
ENHANCED_SHA1 = '757428a67be550cd749493b9077a2ea1e0ab9b55'
RESOURCE_BASE = 0x199318
RESOURCE_DIRECTORY = 0x20D4D8
RESOURCE_COUNT = 256
AREA_GRAPHICS = 0x20DAD8
AREA_GRAPHICS_OFFSETS = 0x211D38
AREA_DESCRIPTORS = 0x21C338
AREA_DESCRIPTOR_END = 0x21E738
LAYOUT_TABLE = 0x21ED64
PALETTE_CHUNKS = 0x212338
PALETTE_CHUNK_END = 0x21C338
PALETTE_INDEX = 0x23D444
PALETTE_END = 0x243544
AREA_COUNT = 768
GROUP_POINTERS = 0x1322E0
GROUP_POINTER_BASE = 0x074B9944


def half(data, offset):
    return struct.unpack_from('<H', data, offset)[0]


def decode_layout_stream(rom, theme):
    """Decode the game's ROM-backed layout stream into 16-bit metatile IDs.

    The stream uses two one-byte sentinels, then 16-byte blocks encoded as a
    default byte plus a big-endian 16-bit explicit-value mask. The layout
    loader at ROM 0x1D29C expands three MSB-first bitplanes into high bytes.
    """
    at = LAYOUT_TABLE + theme * 5
    encoded = int.from_bytes(rom[at:at + 3], 'little')
    length = half(rom, at + 3)
    if not length:
        return b''
    bank_pointer = ((encoded | 0xC00000) - 0xC00000) & 0xFFFFFFFF
    cursor = 0x132D64 + bank_pointer
    literal_marker, bank_marker = rom[cursor:cursor + 2]
    cursor += 2
    decoded = bytearray()
    while len(decoded) < length:
        value = rom[cursor]
        cursor += 1
        if value == literal_marker:
            decoded.extend(rom[cursor:cursor + 16])
            cursor += 16
        elif value == bank_marker:
            bank_pointer = (bank_pointer & 0xFFFF0000) + 0x10000
            cursor = 0x132D64 + bank_pointer
        else:
            mask = int.from_bytes(rom[cursor:cursor + 2], 'big')
            cursor += 2
            for bit in range(15, -1, -1):
                if mask & (1 << bit):
                    decoded.append(rom[cursor])
                    cursor += 1
                else:
                    decoded.append(value)
        if cursor >= len(rom) or len(decoded) > length:
            raise ValueError('Invalid BOF2 compressed layout stream %d' % theme)
    count = half(decoded, 0)
    if count > 8192 or count < 1:
        raise ValueError('Invalid BOF2 layout metatile count %d' % count)
    plane_size = (count + 7) // 8
    plane_start = 2 + count
    planes = [decoded[plane_start + i * plane_size:
                      plane_start + (i + 1) * plane_size] for i in range(3)]
    if any(len(plane) != plane_size for plane in planes):
        raise ValueError('Truncated BOF2 layout bitplanes')
    output = bytearray(count * 2)
    for i in range(count):
        bit = 7 - (i & 7)
        output[i * 2] = decoded[2 + i]
        output[i * 2 + 1] = sum(((planes[p][i >> 3] >> bit) & 1) << (2 - p)
                                for p in range(3))
    return bytes(output)


def decode_group_tile_high(rom, stream_offset):
    """Decode the two high tile-ID bitplanes at ROM group stream start.

    The field loader stores a pointer two bytes after the stream's length
    header in IWRAM 0x03004C90. This returns the matching EWRAM 0x0202D740
    byte array; the low tile-ID bytes remain in ROM after the header.
    """
    count = half(rom, stream_offset) * 4
    low_start = stream_offset + 2
    plane_size = (count + 7) // 8
    plane_start = low_start + count
    first = rom[plane_start:plane_start + plane_size]
    second = rom[plane_start + plane_size:plane_start + plane_size * 2]
    if len(first) != plane_size or len(second) != plane_size:
        raise ValueError('Truncated BOF2 tile-ID bitplanes')
    high = bytearray(count)
    for i in range(count):
        bit = 7 - (i & 7)
        high[i] = (((first[i >> 3] >> bit) & 1) << 1 |
                   ((second[i >> 3] >> bit) & 1))
    return rom[low_start:low_start + count], bytes(high)


def decode_area_overlay(rom, descriptor_at, orientation=0):
    """Decode the area's authored 16x16 block-index tables and write mask.

    Returns (four 256-byte pages, authored mask, stream cursor, flags).
    The first two pages feed BG2/BG3; later pages are left for game effects.
    """
    flags = rom[descriptor_at]
    cursor = descriptor_at + (1 if flags & 0x08 else 2 + (1 if flags & 0x02 else 0)) + 3
    if flags & 0x20:
        count = rom[cursor]
        cursor += 1 + count
    pages = bytearray(0x400)
    authored = bytearray(0x400)
    if flags & 0x08:
        raw_fill = rom[cursor]
        pages[0] = raw_fill & 0x7F
        authored[0] = 1
        cursor += 1
        if flags & 0x10:
            pages[0x10] = rom[cursor] & 0x7F
            authored[0x10] = 1
            cursor += 1
        return pages, authored, cursor, flags, raw_fill
    groups, height, raw_fill = rom[cursor:cursor + 3]
    cursor += 3
    if groups > 16 or height > 16:
        raise ValueError('Unsupported BOF2 sparse descriptor at 0x%X' %
                         descriptor_at)

    def sparse(target):
        nonlocal cursor
        pages[target:target + 256] = bytes([raw_fill & 0x7F]) * 256
        start = 0 if orientation & 1 else 17
        for row in range(height):
            for group in range(groups):
                mask = rom[cursor]
                cursor += 1
                for bit in range(8):
                    if mask & (0x80 >> bit):
                        pos = target + start + row * 16 + group * 8 + bit
                        if pos >= target + 256:
                            raise ValueError('BOF2 sparse descriptor exceeds page')
                        pages[pos] = rom[cursor]
                        authored[pos] = 1
                        cursor += 1

    sparse(0)
    if flags & 0x02:
        if flags & 0x04:
            pages[0x100] = rom[cursor]
            authored[0x100] = 1
            cursor += 1
        else:
            sparse(0x100)
    return pages, authored, cursor, flags, raw_fill

def group_index_from_descriptor(rom, descriptor_at):
    """Return graphics group from the descriptor cursor logic at 0x801CCFC."""
    flags = rom[descriptor_at]
    offset = (1 if flags & 0x08 else 2) + (1 if flags & 0x02 else 0)
    return rom[descriptor_at + offset] & 0x0F


def group_pointers(rom, group):
    """ROM offsets for packed low tile IDs, 2x2 tiledefs, and attributes."""
    at = GROUP_POINTERS + group * 9
    result = []
    for field in range(3):
        encoded = int.from_bytes(rom[at + field*3:at + field*3 + 3], 'little')
        address = GROUP_POINTER_BASE + encoded
        if not 0x08000000 <= address < 0x0A000000:
            raise ValueError('Invalid BOF2 graphics group pointer %d' % group)
        result.append(address - 0x08000000)
    return tuple(result)

def gba_tile_entry(rom_entry):
    """Convert native ROM tile flags to GBA BG screen-entry flags."""
    return ((rom_entry & 0x03FF) |
            (((rom_entry >> 14) & 1) << 10) |
            (((rom_entry >> 15) & 1) << 11) |
            (((rom_entry >> 10) & 7) << 12))

def extract(rom_path, destination):
    rom = rom_path.read_bytes()
    sha1 = hashlib.sha1(rom).hexdigest()
    if sha1 not in (CLEAN_SHA1, ENHANCED_SHA1):
        raise ValueError('Expected verified Breath of Fire II Europe AB2P revision 0 ROM')
    if rom[0xA0:0xA4] != b'BOF2' or rom[0xAC:0xB0] != b'AB2P' or rom[0xBC] != 0:
        raise ValueError('Unexpected GBA header')
    enhanced = sha1 == ENHANCED_SHA1

    resources = []
    for resource_id in range(RESOURCE_COUNT):
        at = RESOURCE_DIRECTORY + resource_id * 6
        offset = int.from_bytes(rom[at:at + 3], 'little')
        flags = rom[at + 3]
        size = half(rom, at + 4)
        if flags != 0 or RESOURCE_BASE + offset + size > RESOURCE_DIRECTORY:
            raise ValueError('Invalid field-graphics resource %d' % resource_id)
        resources.append(dict(id=resource_id, offset=offset, size=size))
    populated = sorted((entry['offset'], entry['size']) for entry in resources if entry['size'])
    cursor = 0
    for offset, size in populated:
        if offset != cursor:
            raise ValueError('Field-graphics bank has a gap or overlap')
        cursor += size
    if cursor != RESOURCE_DIRECTORY - RESOURCE_BASE:
        raise ValueError('Field-graphics bank has unexpected length')

    areas = []
    used_resources = set()
    for area_id in range(AREA_COUNT):
        descriptor_offset = half(rom, AREA_DESCRIPTORS + area_id * 2)
        if descriptor_offset == 0:
            continue
        descriptor_at = AREA_DESCRIPTORS + descriptor_offset
        if not AREA_DESCRIPTORS + AREA_COUNT * 2 <= descriptor_at < AREA_DESCRIPTOR_END:
            raise ValueError('Invalid area descriptor %d' % area_id)
        graphics_offset = half(rom, AREA_GRAPHICS_OFFSETS + area_id * 2)
        at = AREA_GRAPHICS + graphics_offset
        assignments = []
        for _ in range(64):
            resource_id = half(rom, at)
            placement = rom[at + 2]
            at += 3
            if resource_id >= RESOURCE_COUNT:
                raise ValueError('Invalid graphics resource in area %d' % area_id)
            slot = placement & 0x7F
            size = resources[resource_id]['size']
            if slot * 512 + size > 0x8000:
                raise ValueError('Graphics exceed BG bank in area %d' % area_id)
            assignments.append(dict(resource=resource_id, vramOffset=slot * 512))
            used_resources.add(resource_id)
            if placement & 0x80:
                break
        else:
            raise ValueError('Unterminated graphics list in area %d' % area_id)
        descriptor = rom[descriptor_at:descriptor_at + 3]
        areas.append(dict(id=area_id, descriptorOffset=descriptor_offset,
                          flags=descriptor[0], widthByte=descriptor[1], heightByte=descriptor[2],
                          paletteId=rom[descriptor_at + 5],
                          graphics=assignments))
    if len(areas) != 466 or len(used_resources) != 243:
        raise ValueError('Unexpected Europe area/resource count')

    catalog = dict(schema=1, game='breath_of_fire_ii_gba', code='AB2P', revision=0,
                   romSha1=sha1, enhanced=enhanced, areaSlots=AREA_COUNT,
                   graphicsFormat='raw GBA 4bpp tiles',
                   graphicsVramBase='06004000', graphicsSlotBytes=512,
                   layoutTableRomOffset='0x21ED64', layoutEwramBase='02029740',
                   layoutCompression='native 16-byte mask and RLE blocks',
                   resources=resources, areas=areas,
                   renderingStatus='Native field graphics and descriptors; map raster reconstruction pending')
    payloads = {
        'maps/catalog.json': json.dumps(catalog, separators=(',', ':')).encode('utf-8'),
        'maps/descriptors.bin': rom[AREA_DESCRIPTORS:AREA_DESCRIPTOR_END],
        'layouts/compressed_and_index.bin': rom[LAYOUT_TABLE:PALETTE_INDEX],
        'graphics/resources.4bpp': rom[RESOURCE_BASE:RESOURCE_DIRECTORY],
        'graphics/directory.bin': rom[RESOURCE_DIRECTORY:RESOURCE_DIRECTORY + RESOURCE_COUNT * 6],
        'graphics/area_assignments.bin': rom[AREA_GRAPHICS:AREA_GRAPHICS_OFFSETS],
        'graphics/area_offsets.bin': rom[AREA_GRAPHICS_OFFSETS:AREA_GRAPHICS_OFFSETS + AREA_COUNT * 2],
        'palettes/chunks.555': rom[PALETTE_CHUNKS:PALETTE_CHUNK_END],
        'palettes/index_and_records.bin': rom[PALETTE_INDEX:PALETTE_END],
    }
    destination.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(destination, 'w', zipfile.ZIP_DEFLATED, compresslevel=9) as archive:
        for name, data in payloads.items():
            archive.writestr(name, data)
    print('Extracted %d areas, %d resources, %d bytes to %s' %
          (len(areas), len(used_resources), destination.stat().st_size, destination))


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('rom', type=Path)
    parser.add_argument('--output', type=Path, default=ROOT /
                        'Maps/GBA/breath_of_fire/breath_of_fire_ii/europe/breath_of_fire_ii_gba_maps_europe.zip')
    args = parser.parse_args()
    extract(args.rom, args.output)
