"""Preserve the cartridge's menu font, pack graphics, icons and descriptions."""
import json
import re
import struct
from pathlib import Path
from PIL import Image
from extract_crystal_awakening import palettes, decompress, pointer
from sprite_alpha import transparent_edges
from crystal_bag_metadata import item_attributes


def raw_tiles(path, bits=2):
    image = Image.open(path).convert('L')
    data = bytearray()
    for ty in range(image.height // 8):
        for tx in range(image.width // 8):
            for y in range(8):
                values = [3 - image.getpixel((tx*8+x, ty*8+y)) // 85 for x in range(8)]
                if bits == 1:
                    data.append(sum(bool(v) << (7-x) for x, v in enumerate(values)))
                else:
                    data.extend((sum((v & 1) << (7-x) for x, v in enumerate(values)),
                                 sum((v >> 1) << (7-x) for x, v in enumerate(values))))
    return bytes(data)


def menu_assets(rom, source, output):
    folder = output / 'menus'
    folder.mkdir(exist_ok=True)
    origins = []
    frames = b''.join(raw_tiles(source / f'gfx/frames/{i}.png', 1) for i in range(1, 10))
    at = rom.find(frames)
    assert at >= 0 and len(frames) == 432
    (folder / 'frames.bin').write_bytes(frames)
    origins.append({'name': 'frames', 'romOffset': at, 'bytes': len(frames)})
    frame_loaders = list(re.finditer(rb'\xfa..\xe6\x0f\x01\x30\x00\x21..\xcd..\x54\x5d\x21\xa0\x8b', rom, re.S))
    frame_addresses = {struct.unpack_from('<H', rom, m.start()+1)[0] for m in frame_loaders}
    assert frame_addresses == {0xcfce}
    held_icons = b''.join(raw_tiles(source / f'gfx/stats/{name}.png') for name in ('mail', 'item'))
    held_at = rom.find(held_icons)
    assert held_at >= 0 and len(held_icons) == 32
    (folder / 'held_icons.bin').write_bytes(held_icons)
    origins.append({'name': 'held_icons', 'romOffset': held_at, 'bytes': len(held_icons)})
    for name, path, bits in [('font', 'font/font.png', 1), ('font_extra', 'font/font_battle_extra.png', 2), ('pack', 'pack/pack.png', 2),
                             ('pack_f', 'pack/pack_f.png', 2), ('pack_menu', 'pack/pack_menu.png', 2),
                             ('stats_tiles', 'stats/stats_tiles.png', 2),
                             ('hp_exp_border', 'battle/hp_exp_bar_border.png', 1),
                             ('enemy_hp_border', 'battle/enemy_hp_bar_border.png', 1),
                             ('exp_bar', 'battle/expbar.png', 2)]:
        data = raw_tiles(source / 'gfx' / path, bits)
        at = rom.find(data)
        assert at >= 0, f'Original {name} graphics differ from cartridge'
        (folder / f'{name}.bin').write_bytes(data)
        origins.append({'name': name, 'romOffset': at, 'bytes': len(data)})
    signature = bytes.fromhex('57cb379216005f21')
    instruction = rom.find(signature)
    assert instruction >= 0 and rom.find(signature, instruction+1) < 0
    pointer = struct.unpack_from('<H', rom, instruction+len(signature))[0]
    position = instruction//0x4000*0x4000 + pointer-0x4000
    labels = rom[position:position+60]
    assert len(labels) == 60 and max(labels) < 0x28
    (folder / 'pack_labels.bin').write_bytes(labels)
    origins.append({'name': 'pack_labels', 'romOffset': position, 'bytes': 60})
    chars = dict((symbol, int(value, 16)) for symbol, value in
                 re.findall(r'charmap "([^"]+)",\s*\$([0-9a-f]+)', (source / 'charmap.asm').read_text()))
    text = (source / 'data/items/descriptions.asm').read_text()
    labels = re.findall(r'^\s*dw (\w+)', text, re.M)
    descriptions = {}
    for number, label in enumerate(labels, 1):
        match = re.search(r'^' + label + r':\s*(.*?)(?=^\w+:|\Z)', text, re.S | re.M)
        if match:
            lines = re.findall(r'(?:db|next)\s+"([^"]+)"', match[1])
            encoded = bytearray()
            for index, line in enumerate(lines):
                if index:
                    encoded.append(0x4e)
                while line:
                    symbol = next((s for s in sorted(chars, key=len, reverse=True) if line.startswith(s)), None)
                    assert symbol is not None, line
                    encoded.append(chars[symbol])
                    line = line[len(symbol):]
            assert rom.find(encoded) >= 0, f'Description {label} differs from cartridge'
            descriptions[str(number)] = '\n'.join(lines).replace('@', '').replace('#', 'POKé')
    move_text = (source / 'data/moves/descriptions.asm').read_text()
    move_labels = re.findall(r'^\s*dw (\w+)', move_text, re.M)
    move_symbols = re.findall(r'^\s*const (\w+)', (source / 'constants/move_constants.asm').read_text(), re.M)
    move_descriptions = {}
    for number, label in enumerate(move_labels, 1):
        start = re.search(r'^'+label+r':\s*', move_text, re.M).end()
        rest = move_text[start:]
        while re.match(r'^\w+:', rest):
            rest = re.sub(r'^\w+:\s*', '', rest, count=1)
        body = re.split(r'^\w+:', rest, maxsplit=1, flags=re.M)[0]
        lines = re.findall(r'(?:db|next)\s+"([^"]+)"', body)
        encoded = bytearray()
        for index, line in enumerate(lines):
            if index:
                encoded.append(0x4e)
            while line:
                symbol = next((s for s in sorted(chars, key=len, reverse=True) if line.startswith(s)), None)
                assert symbol is not None, line
                encoded.append(chars[symbol])
                line = line[len(symbol):]
        assert encoded and rom.find(encoded) >= 0, f'Move description {label} differs from cartridge'
        move_descriptions[str(number)] = '\n'.join(lines).replace('@', '').replace('#', 'POKé')
    tm_symbols = re.findall(r'^\s*add_(?:tm|hm) (\w+)', (source / 'constants/item_constants.asm').read_text(), re.M)
    assert len(tm_symbols) == 57
    tm_moves = [move_symbols.index(symbol) for symbol in tm_symbols]
    assert rom.find(bytes(tm_moves)) >= 0, 'TM and HM moves differ from cartridge'
    for index, move in enumerate(tm_moves):
        item = 0xbf+index+(index>=4)+(index>=28)
        descriptions[str(item)] = move_descriptions[str(move)]
    icon_symbols = re.findall(r'^\s*db ICON_(\w+)', (source / 'data/pokemon/menu_icons.asm').read_text(), re.M)[:251]
    icon_pals = re.findall(r'^\s*icon_pals (\w+),\s*(\w+)', (source / 'data/pokemon/menu_icon_pals.asm').read_text(), re.M)[:251]
    palette_names = ['RED','BLUE','GREEN','BROWN','PINK','DUMMY1','DUMMY2','DUMMY3']
    icon_colors = palettes(source / 'gfx/stats/party_menu_ob.pal')
    starts = [rom.find(raw_tiles(source / f'gfx/icons/{name}.png')) for name in ['bulbasaur','ivysaur','venusaur','charmander']]
    signature = b''.join(struct.pack('<H',0x4000+pos%0x4000) for pos in starts)
    pointer_table = rom.find(signature)-2
    assert pointer_table >= 0 and rom.find(signature,pointer_table+3) < 0
    labels = re.findall(r'^\s*dw (\w+)',(source / 'data/icon_pointers.asm').read_text(),re.M)
    icon_files = dict(re.findall(r'(\w+)::\s*INCBIN "gfx/icons/([^".]+)\.2bpp"',(source / 'gfx/icons.asm').read_text()))
    index_by_name = {icon_files[label].upper(): index for index,label in enumerate(labels) if label in icon_files}
    banks = [starts[0]//0x4000,rom.find(raw_tiles(source / 'gfx/icons/magikarp.png'))//0x4000]
    (folder / 'icons').mkdir(exist_ok=True)
    (folder / 'icons/shiny').mkdir(exist_ok=True)
    (folder / 'icons/frame2/shiny').mkdir(parents=True,exist_ok=True)
    for number, name in enumerate(icon_symbols, 1):
        path = source / f'gfx/icons/{name.lower()}.png'
        if path.exists():
            index = index_by_name.get(name)
            if index is None:
                raw = raw_tiles(path)
                assert rom.find(raw) >= 0, name
            else:
                address = struct.unpack_from('<H',rom,pointer_table+index*2)[0]
                bank = banks[index >= index_by_name['MAGIKARP']]
                position = bank*0x4000+address-0x4000
                raw = rom[position:position+128]
            assert len(raw) == 128
            for frame in range(2):
                for shiny in range(2):
                    colors = icon_colors[palette_names.index(icon_pals[number-1][shiny])*4:][:4]
                    image = Image.new('RGBA',(16,16))
                    for y in range(16):
                        for x in range(16):
                            at=frame*64+((y//8)*2+x//8)*16+(y%8)*2
                            shade=(raw[at]>>(7-x%8)&1)|(raw[at+1]>>(7-x%8)&1)<<1
                            image.putpixel((x,y), (*colors[shade],255) if shade else (0,0,0,0))
                    image.save(folder / f'icons/{"frame2/" if frame else ""}{"shiny/" if shiny else ""}{number}.png')
    move_names = re.findall(r'^\s*li "([^"]+)"', (source / 'data/moves/names.asm').read_text(), re.M)
    assert len(move_names) == 253
    for name in move_names:
        encoded = bytes(chars[c] for c in name)+b'\x50'
        assert rom.find(encoded) >= 0, f'Move name {name} differs from cartridge'
    summary = summary_assets(rom, source, folder)
    attributes, attribute_origin = item_attributes(rom, source)
    metadata = {'characters': chars, 'descriptions': descriptions,
        'moveNames': move_names, 'moveDescriptions': move_descriptions, 'tmMoves': tm_moves,
        'itemAttributes': attributes, 'itemAttributeSource': attribute_origin,
        'packColors': palettes(source / 'gfx/pack/pack.pal'),
        'femalePackColors': palettes(source / 'gfx/pack/pack_f.pal'), 'textboxFrame': frame_addresses.pop(), 'sources': origins, **summary}
    from crystal_party_metadata import assets as party_assets
    for name, data in party_assets(rom, metadata).items():
        destination = output / name
        destination.parent.mkdir(parents=True, exist_ok=True)
        destination.write_bytes(data)
    (folder / 'native.json').write_text(json.dumps(metadata, ensure_ascii=False))


def summary_assets(rom, source, folder):
    # Native dba_pic pointers use PICS_FIX ($36). Confirm the first frame against source.
    table = 0x120000
    entries = re.findall(r'^\s*(?:dba_pic (\w+)|dbw -1, -1)', (source/'data/pokemon/pic_pointers.asm').read_text(), re.M)
    labels = entries[:502:2]
    assert len(labels) == 251
    (folder/'front').mkdir(exist_ok=True)
    (folder/'front/shiny').mkdir(exist_ok=True)
    (folder.parent/'battle_dex/shiny').mkdir(parents=True,exist_ok=True)
    dummy = b''.join(struct.pack('<H', r | g << 5 | b << 10) for r,g,b in [(30,22,17),(16,14,19)]*2)
    palette_table = rom.find(dummy)
    assert palette_table >= 0 and rom.find(dummy, palette_table+1) < 0
    base_signature = bytes([1,45,49,49,45,65,65,22,3,45,64,0,0,31,100,20,5])
    base_table = rom.find(base_signature)
    assert base_table >= 0 and rom.find(base_signature, base_table+1) < 0
    mapping = dict(re.findall(r'(\w+):+\s*INCBIN "gfx/pokemon/([^/]+)/front\.(?:animated\.)?2bpp\.lz"',(source/'gfx/pics.asm').read_text()))
    base_data = []
    front_colors = []
    source_differences = []
    for number, label in enumerate(labels, 1):
        if number==201:label='UnownAFrontpic'
        name = mapping[label]
        path = source/f'gfx/pokemon/{name}/front.png'
        image = Image.open(path)
        base = rom[base_table+(number-1)*32:base_table+number*32]
        size = base[17]&15
        assert size in (5,6,7) and base[17]>>4 == size
        bank, address = struct.unpack_from('<BH', rom, 0x124000 if number==201 else table+(number-1)*6)
        raw = decompress(rom, pointer(bank+0x36, address))
        # Source PNGs include colored palettes. Compare their indexed pattern,
        # rather than quantizing their luminance to the four hardware shades.
        source_pixels = image.convert('RGB')
        source_shades = {}
        for y in range(size*8):
            for x in range(size*8):
                at = ((x//8)*size+y//8)*16+(y%8)*2
                shade = (raw[at]>>(7-x%8)&1)|(raw[at+1]>>(7-x%8)&1)<<1
                source_shades.setdefault(source_pixels.getpixel((x,y)),set()).add(shade)
        if not all(len(value)==1 for value in source_shades.values()) or source_shades.get((255,255,255)) != {0} or source_shades.get((0,0,0)) != {3}:
            source_differences.append(label)
        shiny = palettes(source/f'gfx/pokemon/{"unown" if number==201 else name}/shiny.pal')
        native_palettes=[]
        for variant in range(2):
            at = palette_table + number*8 + variant*4
            words = struct.unpack_from('<HH', rom, at)
            middle = [tuple(((color >> shift)&31)*255//31 for shift in (0,5,10)) for color in words]
            if variant and middle != shiny:
                source_differences.append(label+'Palette')
            palette = [(255,255,255), *middle, (0,0,0)]
            native_palettes.append(palette)
            pic = Image.new('RGBA',(56,56),(0,0,0,0))
            for y in range(size*8):
                for x in range(size*8):
                    at=((x//8)*size+y//8)*16+(y%8)*2
                    shade=(raw[at]>>(7-x%8)&1)|(raw[at+1]>>(7-x%8)&1)<<1
                    pic.putpixel((x+(7-size)//2*8,y+(7-size)*8),(*palette[shade],255))
            pic = transparent_edges(pic)
            pic.save(folder.parent/f'battle_dex/{"shiny/" if variant else ""}{number}.png')
            if number != 201:
                pic = pic.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
            pic.save(folder/f'front/{"shiny/" if variant else ""}{number}.png')
        assert base[0] == number and base[22] < 6
        base_data.append({'types':list(base[7:9]), 'gender':base[13], 'growth':base[22]})
        front_colors.append(native_palettes)
    moves = rom.find(bytes.fromhex('01002800ff230002003201ff1900'))
    assert moves>=0 and rom.find(bytes.fromhex('01002800ff230002003201ff1900'),moves+1)<0
    pp = [rom[moves+i*7+5] for i in range(253)]
    expected = [int(line.split(',')[5]) for line in (source/'data/moves/moves.asm').read_text().splitlines() if re.match(r'\s*move \w',line)]
    assert pp == expected
    names = re.findall(r'^\s*db "([^"]+)"', (source/'data/pokemon/names.asm').read_text(), re.M)[:251]
    assert len(names)==251
    chars = dict((symbol,int(value,16)) for symbol,value in re.findall(r'charmap "([^"]+)",\s*\$([0-9a-f]+)',(source/'charmap.asm').read_text()))
    encoded = b''.join(bytes(chars[c] for c in name) for name in names)
    assert rom.find(encoded)>=0
    auto_matches = list(re.finditer(rb'\xea(..)\x7d\xea(..)\x7c\xea(..)\xaf\xea(..)\xaf\xe0(.)\xe0(.)\xe0(.)\x3e\xff\xea(..)\xc9',rom))
    assert len(auto_matches)==1
    groups=auto_matches[0].groups()
    bank_at,address_at,address_high,length_at=map(lambda data:struct.unpack('<H',data)[0],groups[:4])
    input_at=struct.unpack('<H',groups[7])[0]
    assert address_high==address_at+1 and bank_at==address_at+2 and length_at==address_at+3 and input_at==address_at-1
    pause_matches=list(re.finditer(rb'\xfa(..)\xe6.\xc0\xfa(..)\xa7\xc0\x3e\x20\xe0\x00',rom))
    assert len(pause_matches)==1
    disable_at,pause_at=[struct.unpack('<H',data)[0] for data in pause_matches[0].groups()]
    streams={}
    for button in (1,2,4,8,16,32,64,128):
        stream=bytes([button,0,255])
        at=rom.find(stream,0x4000)
        assert at>=0 and at%0x4000<0x3ffe
        streams[str(button)]={'bank':at//0x4000,'address':0x4000+at%0x4000}
    attr_matches=list(re.finditer(rb'\x21(..)\x11\x00\x98\x06\x12\x3e\x01\xe0\x4f',rom))
    assert len(attr_matches)==1
    attr_at=struct.unpack('<H',attr_matches[0].group(1))[0]
    pocket_matches=list(re.finditer(rb'\x3e\x03\xea(..)\xcd(..)\xcd(..)\xaf\xe0.',rom))
    pocket_at=struct.unpack('<H',pocket_matches[0].group(1))[0]
    assert len(pocket_matches)==2 and all(struct.unpack('<H',m.group(1))[0]==pocket_at for m in pocket_matches)
    palette_signature=bytes.fromhex('f070f53e05e0702180d03e80e0680e69')
    assert rom.count(palette_signature)==1
    scratch_matches=list(re.finditer(rb'\x3e(.)\xe0\x70\x78\x11(..)\xcd(..)',rom))
    assert len(scratch_matches)==1 and scratch_matches[0].group(1)==b'\x06' and scratch_matches[0].group(2)==b'\x00\xd0'
    assert rom.count(bytes.fromhex('1101a00e31f09d47'))==2
    repel_matches=list(re.finditer(rb'\xfa(..)\xa7\x21..\xc2..\x78\xea(..)\xfa(..)\xea(..)\xc3..',rom))
    assert len(repel_matches)==1
    repel_read,repel_effect,cur_item,repel_type=[struct.unpack('<H',g)[0] for g in repel_matches[0].groups()]
    assert repel_read==repel_effect==0xdca3 and repel_type==0xdca0
    map_matches=list(re.finditer(rb'\xaf\xea(..)\xfa(..)\x21..\xef\xfa(..)\xfe\x03\x20.\xc9',rom))
    assert len(map_matches)==1
    map_fields=[struct.unpack('<H',g)[0] for g in map_matches[0].groups()]
    assert len(set(map_fields))==1 and map_fields[0]==0xd432
    return {'displayColorSpace':'DISPLAY_P3', 'displayColors':[[int(word),*rgb] for word,rgb in json.loads((Path(__file__).parent/'data/crystal_display_colors.json').read_text()).items()],'movePP':pp, 'speciesNames':[name.replace('@','') for name in names], 'baseData':base_data, 'frontColors':front_colors, 'partyObjectColors':palettes(source/'gfx/stats/party_menu_ob.pal'), 'statsColors':palettes(source/'gfx/stats/stats.pal'), 'pageColors':palettes(source/'gfx/stats/pages.pal'),
            'nativeInput':{'type':input_at,'address':address_at,'disable':disable_at,'paused':pause_at,'attributeMap':attr_at,'pocket':pocket_at,'streams':streams,'signatureOffset':auto_matches[0].start(),'palettes':0x5080,'paddedFront':0xa001,'animationTiles':0x6000},
            'moveData':[{'power':rom[moves+i*7+2],'type':rom[moves+i*7+3]} for i in range(253)],
            'nativeActions':{'mapStatus':map_fields[0],'scriptMode':map_fields[0]+5,'scriptRunning':map_fields[0]+6,'repelEffect':repel_effect,'repelType':repel_type,'repelSignatureOffset':repel_matches[0].start(),'mapSignatureOffset':map_matches[0].start()},
            'summarySources':{'picPointers':table,'palettes':palette_table,'baseData':base_table,'moves':moves,'sourceDifferences':source_differences}}
