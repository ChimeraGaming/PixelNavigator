"""Recover Crown Beta 1 v9's own creature catalog and original portraits."""
import argparse
import hashlib
import json
from importlib.machinery import SourceFileLoader
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED

ROOT = Path(__file__).resolve().parents[1]
ROM_MD5 = '2f344190e3c288fea360fa3e13f2c614'
ROM_BYTES = 33554430
SPECIES_TABLE = 0x1BD18DC
SPECIES_STRIDE = 112
SPECIES_COUNT = 259
TYPE_NAMES = 0x1BDDB5C
NATIVE_TYPES = ['None', 'Normal', 'Fire', 'Fighting', 'Water', 'Flying',
                'Grass', 'Poison', 'Electric', 'Ground', 'Psychic', 'Rock',
                'Ice', 'Bug', 'Dragon', 'Ghost', 'Dark', 'Steel', 'Fairy']
DISPLAY_TYPES = {'Normal': 0, 'Fighting': 1, 'Flying': 2, 'Poison': 3,
                 'Ground': 4, 'Rock': 5, 'Bug': 6, 'Ghost': 7, 'Steel': 8,
                 'Fire': 10, 'Water': 11, 'Grass': 12, 'Electric': 13,
                 'Psychic': 14, 'Ice': 15, 'Dragon': 16, 'Dark': 17, 'Fairy': 18}
Helpers = SourceFileLoader('crown_catalog_helpers', str(ROOT/'Scripts/Repair-Hearth-Dex.py')).load_module()
Graphics = SourceFileLoader('crown_native_graphics', str(ROOT/'Scripts/extract_unbound_menu_assets.py')).load_module()


def recover(rom_path, input_path, output_path):
    rom = rom_path.read_bytes()
    if len(rom) != ROM_BYTES or hashlib.md5(rom).hexdigest() != ROM_MD5:
        raise ValueError('This extractor supports only the verified Crown Beta 1 v9 ROM')
    if [Helpers.text(rom, TYPE_NAMES+i*12, 12) for i in range(19)] != NATIVE_TYPES:
        raise ValueError('Crown native type names differ from this profile')
    if Helpers.word(rom, 0x1251B64) != 0x08000000+SPECIES_TABLE:
        raise ValueError('Crown portrait lookup has a different species table')
    if Helpers.half(rom, 0x1251B0A) != 0x6E78 or Helpers.half(rom, 0x1251B30) != 0x6EB8:
        raise ValueError('Crown portrait lookup has different picture or palette fields')
    if rom[SPECIES_TABLE:SPECIES_TABLE+10] != b'MissingNo\x00':
        raise ValueError('Crown native species zero differs from this profile')
    replacements = {}
    species = []
    sources = []
    for species_id in range(1, SPECIES_COUNT):
        row = SPECIES_TABLE+species_id*SPECIES_STRIDE
        ascii_name = rom[row:row+16].split(b'\x00', 1)[0].decode('ascii')
        native_name = Helpers.text(rom, row+0x10, 16)
        normalized = lambda value: value.replace('.', '').replace(' ', '')
        if normalized(ascii_name) != normalized(native_name) or not native_name:
            raise ValueError('Crown native name identity mismatch for ID %d' % species_id)
        native_types = list(rom[row+0x30:row+0x32])
        if species_id == 246 and native_name == 'Webbing' and native_types == [0, 0]:
            continue
        if not 1 <= native_types[0] < len(NATIVE_TYPES) or not 0 <= native_types[1] < len(NATIVE_TYPES):
            raise ValueError('Unsupported Crown native type for ID %d' % species_id)
        normal_type = DISPLAY_TYPES[NATIVE_TYPES[native_types[0]]]
        secondary_type = DISPLAY_TYPES[NATIVE_TYPES[native_types[1]]] if native_types[1] else normal_type
        picture_at = Helpers.pointer(rom, row+0x64)
        palette_at = Helpers.pointer(rom, row+0x68)
        picture = Graphics.decompress(rom, picture_at)
        palette = Graphics.decompress(rom, palette_at)
        if len(picture) != 2048 or len(palette) != 32:
            raise ValueError('Crown original portrait or palette is incomplete for ID %d' % species_id)
        image = Helpers.sprite(picture, Helpers.palette(palette))
        replacements['battle_dex/%d.png' % species_id] = Helpers.png(image)
        species.append({'id': species_id, 'name': native_name, 'type1': normal_type,
                        'type2': secondary_type, 'nativeType1': native_types[0],
                        'nativeType2': native_types[1], 'category': '', 'height': 0,
                        'weight': 0, 'description': '', 'spriteFrames': 1})
        sources.append({'id': species_id, 'record': row, 'picture': picture_at,
                        'palette': palette_at, 'pictureBytes': len(picture),
                        'paletteBytes': len(palette)})
    if species[-1]['name'] != 'Charcadet':
        raise ValueError('Crown final species does not match the native table')
    replacements['battle_dex/species.json'] = json.dumps(species, ensure_ascii=False, separators=(',', ':')).encode('utf-8')
    replacements['encounters/wild_encounters.json'] = b'{}'
    report = {'profile': 'crown-beta1-v9', 'romMd5': ROM_MD5, 'romBytes': ROM_BYTES,
              'speciesTable': SPECIES_TABLE, 'speciesStride': SPECIES_STRIDE,
              'speciesCountIncludingMissingNo': SPECIES_COUNT, 'catalogSpecies': len(species),
              'excludedNativeRecords': [{'id': 0, 'name': 'MissingNo'}, {'id': 246, 'name': 'Webbing', 'reason': 'battle object with None types'}],
              'nameField': 0x10, 'typeFields': [0x30, 0x31], 'typeNames': TYPE_NAMES,
              'typeNameStride': 12, 'nativeTypeNames': NATIVE_TYPES,
              'pictureField': 0x64, 'paletteField': 0x68,
              'nativePortraitLoader': 0x09251AE8, 'pictureWidth': 64, 'pictureHeight': 64,
              'compression': 'original LZ77', 'spriteBackground': 'transparent palette index zero',
              'catalogIdentity': 'Crown native species IDs; stock FireRed encounter species are obsolete',
              'shinyPalette': 'No verified shiny portrait palette field in this table',
              'wildEncounters': {'available': False, 'reason': 'The old catalog contains stock FireRed encounter tables with incompatible species IDs'},
              'unknownMetadata': ['category', 'height', 'weight', 'description', 'native Dex numbering'],
              'sources': sources}
    replacements['battle_dex/extraction_report.json'] = json.dumps(report, ensure_ascii=False, indent=2).encode('utf-8')
    untouched = {}
    output_path.parent.mkdir(parents=True, exist_ok=True)
    temporary = output_path.with_suffix(output_path.suffix+'.tmp')
    with ZipFile(input_path) as package, ZipFile(temporary, 'w', ZIP_DEFLATED, compresslevel=6) as output:
        for info in package.infolist():
            data = replacements.pop(info.filename, None)
            if data is None:
                data = package.read(info.filename)
                untouched[info.filename] = hashlib.sha256(data).hexdigest()
            output.writestr(info, data)
        for name, data in sorted(replacements.items()):
            output.writestr(name, data)
    with ZipFile(temporary) as output:
        for name, expected in untouched.items():
            if hashlib.sha256(output.read(name)).hexdigest() != expected:
                raise ValueError('An unrelated Crown package entry changed')
        if output.testzip() is not None:
            raise ValueError('Crown package failed its integrity check')
    temporary.replace(output_path)
    print(json.dumps({'output': str(output_path), 'species': len(species), 'portraits': len(species),
                      'untouchedEntries': len(untouched), 'sha256': hashlib.sha256(output_path.read_bytes()).hexdigest()}), flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--rom', type=Path, required=True)
    parser.add_argument('--input', type=Path, required=True)
    parser.add_argument('--output', type=Path, required=True)
    arguments = parser.parse_args()
    recover(arguments.rom, arguments.input, arguments.output)


if __name__ == '__main__':
    main()
