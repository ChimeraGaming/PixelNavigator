"""Extract version-specific Unbound names and native Dex text."""
import argparse
import json
import struct
from pathlib import Path

CHARS = {0: ' ', 1: 'À', 2: 'Á', 3: 'Â', 4: 'Ç', 5: 'È', 6: 'É', 7: 'Ê',
         8: 'Ë', 9: 'Ì', 11: 'Î', 12: 'Ï', 13: 'Ò', 14: 'Ó', 15: 'Ô', 16: 'Œ',
         17: 'Ù', 18: 'Ú', 19: 'Û', 20: 'Ñ', 21: 'ß', 22: 'à', 23: 'á',
         25: 'ç', 26: 'è', 27: 'é', 28: 'ê', 29: 'ë', 30: 'ì', 32: 'î',
         33: 'ï', 34: 'ò', 35: 'ó', 36: 'ô', 37: 'œ', 38: 'ù', 39: 'ú',
         40: 'û', 41: 'ñ', 42: 'º', 43: 'ª', 45: '&', 46: '+', 53: '=', 54: ';',
         81: '¿', 82: '¡', 90: 'Í', 91: '%', 92: '(', 93: ')', 104: 'â', 111: 'í',
         0xAB: '!', 0xAC: '?', 0xAD: '.', 0xAE: '-', 0xAF: '·', 0xB0: '…',
         0xB1: '“', 0xB2: '”', 0xB3: '‘', 0xB4: "'", 0xB5: '♂', 0xB6: '♀',
         0xB7: '¥', 0xB8: ',', 0xB9: '×', 0xBA: '/', 0xF0: ':',
         0xF1: 'Ä', 0xF2: 'Ö', 0xF3: 'Ü', 0xF4: 'ä', 0xF5: 'ö', 0xF6: 'ü',
         0xFA: ' ', 0xFB: ' ', 0xFE: ' '}
CHARS.update({0xA1+i: str(i) for i in range(10)})
CHARS.update({0xBB+i: chr(65+i) for i in range(26)})
CHARS.update({0xD5+i: chr(97+i) for i in range(26)})


def decode(data):
    result = []
    for byte in data:
        if byte == 255:
            break
        if byte not in CHARS:
            raise ValueError(f"Unsupported native text byte {byte:02x}")
        result.append(CHARS[byte])
    return ' '.join(''.join(result).split())


def extract(rom, english):
    species = {str(n): decode(rom[0x166A98C+n*11:0x166A98C+(n+1)*11])
               for n in range(1, 1046)}
    dex = {}
    for n in range(1, 899):
        offset = 0x1A357CC+n*36
        pointer = struct.unpack_from('<I', rom, offset+16)[0] - 0x08000000
        if not 0 <= pointer < len(rom):
            raise ValueError('Native Dex description pointer outside ROM')
        dex[str(n)] = dict(category=decode(rom[offset:offset+12]),
                           description=decode(rom[pointer:pointer+1024]))
    if species['1'] != 'Bulbizarre' or species['398'] != 'Terhal':
        raise ValueError('Expected French Unbound v2.1.1.1')
    abilities = {}
    for n in range(1, 293):
        offset = 0xA36398+n*17
        original, translated = decode(english[offset:offset+17]), decode(rom[offset:offset+17])
        if original != '-':
            if original in abilities and abilities[original] != translated:
                raise ValueError('Conflicting native ability names: ' + original)
            abilities[original] = translated
    if abilities['Clear Body'] != 'Corps Sain' or abilities['Stench'] != 'Puanteur':
        raise ValueError('Expected matching native ability tables')
    return dict(species=species, dex=dex, abilities=abilities)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('rom', type=Path)
    parser.add_argument('--english-rom', type=Path, required=True)
    parser.add_argument('--output', type=Path, default=Path(__file__).resolve().parents[1] /
                        'Assets/app-assets/games/pokemon_unbound/localization/fr.json')
    args = parser.parse_args()
    result = extract(args.rom.read_bytes(), args.english_rom.read_bytes())
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, ensure_ascii=False, separators=(',', ':')), encoding='utf-8')
    print(f'Extracted 1045 native French names, 898 Dex records and {len(result["abilities"])} ability translations.')
