"""Compare read-only production reader replays with individually observed native screens."""
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
AUDIT = ROOT / 'build/live-audit-20261006'
EXPECTED = {
    'pokemon_clover': {
        'partyScreenshot': 'pokemon_clover/native-party.png',
        'summaryScreenshot': None,
        'expected': [{'name': 'Ejacasm', 'level': 13, 'hp': 46, 'maxHp': 50}],
        'observations': 'Native female Lv13 46/50 party verified visually. An earlier native summary showed Sassy, shiny star and Quick Claw. Current native-summary.png contains the party action menu, so those earlier summary observations are not counted as a screenshot comparison.',
        'knownMissingFields': ['gender', 'ability', 'types', 'maxPp', 'experienceAtLevel', 'experienceNextLevel'],
        'bagPocketExpected': {'Items': []},
        'bagScreenshot': 'pokemon_clover/native-bag-confirmed.png',
    },
    'pokemon_odyssey': {
        'partyScreenshot': 'pokemon_odyssey/native-party.png',
        'summaryScreenshot': 'pokemon_odyssey/native-summary.png',
        'expected': [{'name': 'Plusle', 'level': 5, 'hp': 24, 'maxHp': 24, 'gender': 254, 'ot': 'Nyx', 'trainerId': 35783, 'nature': 14}, {'name': 'Minun', 'level': 6, 'hp': 25, 'maxHp': 25, 'gender': 254}],
        'observations': 'Native party has female Plusle Lv5 24/24 and female Minun Lv6 25/25. Plusle native summary shows OT Nyx, ID35783, Naive, no held item and met at Lv5.',
        'knownMissingFields': ['heldItem', 'experience', 'moves', 'pp', 'maxPp', 'ivs', 'evs', 'ability', 'types', 'experienceAtLevel', 'experienceNextLevel'],
    },
    'pokemon_emerald_rogue': {
        'partyScreenshot': 'pokemon_emerald_rogue/native-party.png',
        'summaryScreenshot': 'pokemon_emerald_rogue/native-summary.png',
        'expected': [{'name': 'Trapinch', 'level': 10, 'hp': 31, 'maxHp': 31, 'gender': 0, 'ot': 'Rogue', 'trainerId': 26920, 'nature': 22}],
        'observations': 'Native party has Trapinch Lv10 31/31. Native summary shows male Trapinch, OT Rogue, ID26920, Ground, Hyper Cutter and Sassy. Native party uses104-byte stride with status/stats atoffset80. Confirmed native Bag Items pocket is empty. Its own ROM proves nine occupied-count pockets, one sorted SaveBlock1 array, key from SaveBlock2 offset0x4c, and separate native40-byte/48-byte item tables. Replay now reads that exact schema.',
        'knownMissingFields': ['heldItem', 'experience', 'moves', 'pp', 'maxPp', 'ivs', 'evs', 'ability', 'types', 'experienceAtLevel', 'experienceNextLevel'],
        'bagPocketExpected': {'Items': []},
    },
    'pokemon_soulgold': {
        'partyScreenshot': 'pokemon_soulgold/native-party.png',
        'summaryScreenshot': 'pokemon_soulgold/native-summary.png',
        'expected': [{'name': 'Fennekin', 'level': 6, 'hp': 25, 'maxHp': 25, 'gender': 0, 'ot': 'Ethan', 'trainerId': 5418, 'nature': 17}],
        'observations': 'The native screen shows male Fennekin Lv6 25/25, Fire, Blaze, Quiet, OT Ethan, ID05418, met in New Bark at Lv5. The native Items pocket is empty; Medicine separately contains Potion1.',
        'knownMissingFields': ['heldItem', 'experience', 'moves', 'pp', 'maxPp', 'ivs', 'evs', 'ability', 'types', 'experienceAtLevel', 'experienceNextLevel'],
    },
    'pokemon_heart_and_soul': {
        'partyScreenshot': 'pokemon_heart_and_soul/native-party.png',
        'summaryScreenshot': 'pokemon_heart_and_soul/native-summary.png',
        'expected': [{'name': 'TOTODILE', 'level': 6, 'hp': 16, 'maxHp': 27, 'gender': 0, 'ot': 'GOLD', 'trainerId': 36036, 'nature': 20, 'shiny': True}],
        'observations': 'The trainer ID on the native summary is 36036; the first reading of 36086 was incorrect. Native Calm, Water, Torrent, shiny male TOTODILE matches the validated record identity. Native MEDICINE has POTION x1. The captured replay now supports its own pointer-based item table and six packed pocket descriptors.',
        'knownMissingFields': ['ability', 'types', 'maxPp', 'experienceAtLevel', 'experienceNextLevel'],
        'bagExpected': [{'name': 'POTION', 'quantity': 1}],
    },
    'pokemon_dark_rising_1': {
        'partyScreenshot': 'pokemon_dark_rising_1/native-party.png',
        'summaryScreenshot': None,
        'expected': [{'name': 'BAGON', 'level': 7, 'hp': 8, 'maxHp': 25, 'gender': 254}],
        'observations': 'The native party shows female BAGON Lv7 HP8/25. Native ITEMS pocket has DRAGON FANG x1. No native summary comparison yet.',
        'knownMissingFields': ['ability', 'types', 'maxPp', 'experienceAtLevel', 'experienceNextLevel'],
        'bagExpected': [{'name': 'DRAGON FANG', 'quantity': 1}],
    },
    'pokemon_elysium_part_a': {
        'partyScreenshot': 'pokemon_elysium_part_a/native-party.png',
        'summaryScreenshot': None,
        'expected': [{'name': 'Cyndaquil', 'level': 5, 'hp': 19, 'maxHp': 19, 'gender': 0}],
        'observations': 'The native party shows male Cyndaquil Lv5 HP19/19. Native ITEMS pocket is empty and shows CANCEL. No native summary comparison yet.',
        'knownMissingFields': ['ability', 'types', 'maxPp', 'experienceAtLevel', 'experienceNextLevel'],
        'bagExpected': [],
    },
    'pokemon_elysium_part_b': {
        'partyScreenshot': 'pokemon_elysium_part_b/native-party.png',
        'summaryScreenshot': None,
        'expected': [{'name': 'Sylvia', 'level': 82, 'hp': 287, 'maxHp': 287, 'gender': 254}, {'name': 'Swampert', 'level': 82, 'hp': 276, 'maxHp': 276, 'gender': 0}, {'name': 'Blaziken', 'level': 81, 'hp': 248, 'maxHp': 248, 'gender': 0}, {'name': 'Salamence', 'level': 82, 'gender': 0}, {'name': 'Roserade', 'level': 82, 'gender': 254}, {'name': 'Magnezone', 'level': 82}],
        'observations': 'The native font shows Sylvia at 287 HP and Blaziken at 248 HP. The first readings were 237 and 218. Validated native records match corrected HP. Native ITEMS has MAX REPEL24, REVIVE21, HYPER POTION22 and MAX POTION23; remaining visible quantities are obscured.',
        'knownMissingFields': ['ability', 'types', 'maxPp', 'experienceAtLevel', 'experienceNextLevel'],
        'bagExpected': [{'name': 'MAX REPEL', 'quantity': 24}, {'name': 'REVIVE', 'quantity': 21}, {'name': 'HYPER POTION', 'quantity': 22}, {'name': 'MAX POTION', 'quantity': 23}],
    },
    'pokemon_gaia': {
        'partyScreenshot': 'pokemon_gaia/native-party.png',
        'summaryScreenshot': None,
        'expected': [{'name': 'Piplup', 'level': 5, 'hp': 19, 'maxHp': 21, 'gender': 0}],
        'observations': 'The native party shows male Piplup Lv5 HP19/21 and Potion x2 with native20HP description. Native Dex is not unlocked in the current menu/save.',
        'knownMissingFields': ['ability', 'types', 'maxPp', 'experienceAtLevel', 'experienceNextLevel'],
        'bagExpected': [{'name': 'Potion', 'quantity': 2}],
    },
    'pokemon_evolved': {
        'partyScreenshot': 'pokemon_evolved/native-party-confirmed.png',
        'summaryScreenshot': None,
        'expected': [{'name': 'CHARMELEON', 'level': 19, 'hp': 51, 'maxHp': 57, 'gender': 0}, {'name': 'PIDGEOTTO', 'level': 22, 'hp': 3, 'maxHp': 63, 'gender': 0}, {'name': 'PIKACHU', 'level': 13, 'hp': 40, 'maxHp': 40, 'gender': 254}],
        'observations': 'The captured native party is Charmeleon19 51/57, Pidgeotto22 3/63 and Pikachu13 40/40. The confirmed capture supersedes an earlier different-state fixture. Actual screenshot names are uppercase. Native Bag has ANTIDOTE2 and POTION3. Native Dex TOC shows Seen26/Owned5; companion rows remain a separate visual failure.',
        'knownMissingFields': ['ability', 'types', 'maxPp', 'experienceAtLevel', 'experienceNextLevel'],
        'bagExpected': [{'name': 'ANTIDOTE', 'quantity': 2}, {'name': 'POTION', 'quantity': 3}],
    },
    'pokemon_hlw': {
        'partyScreenshot': 'pokemon_hlw/native-party.png',
        'summaryScreenshot': None,
        'expected': [{'level': 9, 'hp': 5, 'maxHp': 30}],
        'observations': 'The native screen shows a Lv9 party member nicknamed Totodile with HP5/30 and PSN; the Bag has Potion x1. Native icon resembles Charmander; the nickname alone does not establish species. Preserve the game native species IDs and original assets. HLW v0.3.19 uses pointer-based item names and packed pocket descriptors.',
        'knownMissingFields': ['ability', 'types', 'maxPp', 'experienceAtLevel', 'experienceNextLevel'],
        'bagExpected': [{'name': 'Potion', 'quantity': 1}],
    },
    'pokemon_glazed': {
        'partyScreenshot': 'pokemon_glazed/native-party.png',
        'summaryScreenshot': None,
        'expected': [{'name': 'PIPLUP', 'level': 5, 'hp': 20, 'maxHp': 20, 'gender': 0}],
        'observations': 'The native screen shows Piplup at Lv5; the first reading of Lv6 was incorrect. Native party shows male Piplup5 HP20/20. Native Items pocket is empty. Original Emerald item tables number Balls as pocket2; the reader previously only recognized FireRed pocket3.',
        'knownMissingFields': ['gender', 'ability', 'types', 'maxPp', 'experienceAtLevel', 'experienceNextLevel'],
        'bagExpected': [],
        'bagPocketExpected': {'Items': []},
    },
    'pokemon_lazarus': {
        'partyScreenshot': 'pokemon_lazarus/native-party.png',
        'summaryScreenshot': None,
        'expected': [{'name': 'Froakie', 'level': 5, 'hp': 20, 'maxHp': 20, 'gender': 254}],
        'observations': 'Native female Froakie5 HP20/20 is read through the actual configured SaveBlock1 pointer, count offset0x234 and party offset0x238. Native Items is empty. The verified own 80-byte item table supports the native bag; packed EXP remains unknown rather than being rendered as a u32 value.',
        'knownMissingFields': ['gender', 'ability', 'types', 'experience', 'maxPp', 'experienceAtLevel', 'experienceNextLevel'],
        'bagPocketExpected': {'Items': []},
    },
    'pokemon_wishes_of_tomorrow': {
        'partyScreenshot': 'pokemon_wishes_of_tomorrow/native-party.png',
        'summaryScreenshot': None,
        'expected': [{'name': 'Axew', 'level': 5, 'hp': 19, 'maxHp': 19, 'gender': 0}],
        'observations': 'The native screen shows male Axew5 HP19/19 and Potion2. The captured replay supports its own pointer-based item table and packed five-pocket bag. Native species IDs from this game are preserved.',
        'knownMissingFields': ['gender', 'ability', 'types', 'maxPp', 'experienceAtLevel', 'experienceNextLevel'],
        'bagExpected': [{'name': 'Potion', 'quantity': 2}],
    },
    'pokemon_hyper_emerald': {
        'partyScreenshot': 'pokemon_hyper_emerald/native-party.png',
        'summaryScreenshot': None,
        'expected': [{'name': 'Squirtle', 'level': 12, 'hp': 3, 'maxHp': 36, 'gender': 0}],
        'observations': 'The native screen shows male Squirtle12 HP3/36 and empty Items. The captured reader reads current party and bag. Custom compressed secure fields remain unknown. Native Dex counts Hoenn Seen4/Own0 and National Seen12/Own1 are separate checks.',
        'knownMissingFields': ['gender', 'heldItem', 'experience', 'moves', 'pp', 'maxPp', 'ivs', 'evs', 'ability', 'types', 'experienceAtLevel', 'experienceNextLevel'],
        'bagPocketExpected': {'Items': []},
    },
    'mariomon': {
        'partyScreenshot': 'mariomon/native-party.png',
        'summaryScreenshot': None,
        'expected': [{'name': 'CHUCKYA', 'level': 14, 'hp': 46, 'maxHp': 70, 'gender': 254, 'egg': False}, {'egg': True}],
        'observations': 'Validated native RAM resolves the initial uncertain Chuckya currentHP45/46 reading to46. The native screen shows female Chuckya14 maxHP70 and an Egg second slot. Native ITEMS has Stardust1. The replay reads own six-pocket40-byte item tables. The companion must hide Egg identity and stats; this data replay does not certify that UI behavior.',
        'knownMissingFields': ['gender', 'ability', 'types', 'maxPp', 'experienceAtLevel', 'experienceNextLevel'],
        'bagExpected': [{'name': 'Stardust', 'quantity': 1}],
    },
    'unbound': {
        'partyScreenshot': 'unbound/native-party.png',
        'summaryScreenshot': 'unbound/native-summary.png',
        'expected': [{'name': 'Beldum', 'level': 14, 'hp': 14, 'maxHp': 39, 'gender': 255, 'ot': 'Francis', 'trainerId': 9391, 'nature': 21, 'experience': 1626, 'experienceNextLevel': 2034, 'ability': 29}, {'name': 'Bergmite', 'level': 9, 'hp': 9, 'maxHp': 29}],
        'observations': 'Native screenshots and host fixture checks verify Beldum stats, OT, Gentle, Clear Body, EXP1626 with408 remaining, and Tackle35/35, Flash20/20, Metal Bash17/35. Installed decoder replay JSON remains a separate check. Original ROM GetBoxMonData proves caught ball in Growth byte10.',
        'knownMissingFields': [],
    },
}

BAG_ONLY_EXPECTED = {
    'pokemon_crown': {
        'bagScreenshot': 'pokemon_crown/native-bag.png',
        'bagPocketExpected': {'Items': []},
        'observations': 'The native Crown Bag shows empty Items. The confirmed current dock menu exposes Quests, Bag, Rian, Save, Options and Exit, with Party and Dex inaccessible. Original Crown count, pocket-name and item-name routines prove five fixed raw u16 ID/quantity arrays and a separate 68-byte native item table. The fingerprinted replay reads all five original pockets. Synthetic occupied-slot regressions test native IDs and names without certifying a populated live Bag. The stock configured empty Party replay does not establish the different Crown native Party record layout or any Party support.',
    },
    'pokemon_elite_redux': {
        'bagScreenshot': 'pokemon_elite_redux/native-bag.png',
        'bagPocketExpected': {'Items': []},
        'observations': 'The native Bag in the pre-starter state shows empty Items and Close Bag. Native Party and Dex are inaccessible. Original ROM code proves a76-byte party stride with different native count/address, and an owned-item bitset rather than ordinary item/quantity pockets. The reader verifies the exact ROM getters, reads its eight original labels and accepts only empty owned-item inventory and empty Party. Populated custom party records and owned-item quantity behavior remain unsupported. This empty read does not establish native Party or Dex support.',
    },
    'pokemon_emerald_seaglass': {
        'bagScreenshot': 'pokemon_emerald_seaglass/native-bag.png',
        'bagPocketExpected': {'ITEMS': []},
        'observations': 'The native Bag in Seaglass 3.0 shows empty Items and Close Bag. Native Party and Dex are inaccessible in the current pre-starter save. The own-ROM item-name getter proves original84-byte inline records; the reader now uses its original five pocket labels and validates description/artwork pointers and native nonoverlapping descriptors. Empty decoded Party data does not establish a native Party comparison.',
    },
    'pokemon_dreamstone_mysteries': {
        'bagScreenshot': 'pokemon_dreamstone_mysteries/native-bag.png',
        'bagPocketExpected': {'Items': []},
        'observations': 'The native Bag in the pre-starter state shows empty Items and CLOSE BAG. Party and Dex are inaccessible in this save state. The cartridge has original ARM startup code where an expanded ROM header was previously assumed. Its own item getter and party-copy code prove seven original pockets, 80-byte item records and a different native party count/address. The captured replay reads this fingerprinted layout. Empty decoded party data does not establish a native Party comparison.',
    },
    'pokemon_hearth': {
        'bagScreenshot': 'pokemon_hearth/native-bag.png',
        'bagPocketExpected': {'Items': []},
        'observations': 'In the pre-starter save, the native Bag shows empty Items and CLOSE BAG. The current native Start menu has Bag, profile, Save, Settings and Exit, with no accessible Party or Dex. The replay now reads the own-ROM 44-byte pointer-based item table and five packed pocket descriptors, including Techniques. Empty decoded party data does not establish a native Party comparison.',
    },
    'pokemon_radical_red': {
        'bagScreenshot': 'pokemon_radical_red/native-bag.png',
        'bagPocketExpected': {'Items': []},
        'observations': 'The native Bag in the pre-starter state shows empty Items. Party and Dex are inaccessible in this save state. The captured replay reads all five original FireRed pockets. Empty decoded party data does not establish a native Party comparison.',
    },
}


def compare_bag_pockets(payload, expected):
    pockets = payload.get('bag') or []
    comparisons = []
    for name, items in expected.items():
        pocket = next((pocket for pocket in pockets if pocket['name'] == name), None)
        actual = None if pocket is None else [dict(name=item['name'], quantity=item['quantity']) for item in pocket['items']]
        comparisons.append(dict(pocket=name, expected=items, actual=actual, match=actual == items))
    return comparisons

def missing_field(mon, field):
    if mon.get('egg'):
        return False
    if field in ('gender', 'ability', 'experienceAtLevel', 'experienceNextLevel'):
        return mon.get(field, -1) < 0
    if field == 'types':
        return any(value < 0 for value in mon.get('types', [-1, -1]))
    if field == 'heldItem':
        return not mon.get('identityAvailable', False)
    if field == 'experience':
        return not mon.get('detailsAvailable', False) or mon.get('experience', -1) < 0
    if field == 'maxPp':
        return not mon.get('detailsAvailable', False) or any(move and not maximum for move, maximum in zip(mon.get('moves', []), mon.get('maxPp', [])))
    if field in ('moves', 'pp', 'ivs', 'evs'):
        return not mon.get('detailsAvailable', False)
    return True


def main():
    report = {
        'date': '2026-10-06',
        'scope': 'Captured RAM replays through production PokemonRamReader and installed Gen3PartyReader.inspect. These comparisons verify data fields only. They do not certify native visual parity, actions, sprites, frames or all games.',
        'emulatorWrites': False,
        'deviceReplayFileWrites': 'Only isolated DEX and frozen fixture copies are pushed for app_process replays. Game RAM, saves and inputs are untouched by the replay.',
        'games': [],
    }
    ids = set(EXPECTED) | set(BAG_ONLY_EXPECTED)
    ids.update(path.parent.name for path in AUDIT.glob('*/reader-party.json'))
    for game in sorted(ids):
        fixture = AUDIT / game / 'reader-party.json'
        reference = EXPECTED.get(game)
        entry = {'game': game, 'status': 'pending', 'comparisons': [], 'missingNativeFields': [], 'visualParity': 'not-tested-by-replay'}
        if reference:
            entry.update(partyScreenshot=reference['partyScreenshot'], summaryScreenshot=reference['summaryScreenshot'], observations=reference['observations'])
            if 'bagScreenshot' in reference:
                entry['bagScreenshot'] = reference['bagScreenshot']
        if not fixture.is_file():
            bag_reference = BAG_ONLY_EXPECTED.get(game)
            bag_fixture = AUDIT / game / 'reader-bag.json'
            if bag_reference and bag_fixture.is_file():
                payload = json.loads(bag_fixture.read_text(encoding='utf-8-sig'))
                checks = compare_bag_pockets(payload, bag_reference['bagPocketExpected'])
                entry.update(
                    status='bag-data-match' if payload.get('bagStatus') == 'read' and all(check['match'] for check in checks) else 'bag-reader-failed',
                    bagScreenshot=bag_reference['bagScreenshot'], observations=bag_reference['observations'],
                    nativePartyAccessible=False, nativeDexAccessible=False,
                    partyAudit='not-native-accessible-current-save', dexAudit='not-native-accessible-current-save',
                    bagReaderEvidence=str(bag_fixture.relative_to(AUDIT)).replace('\\', '/'),
                    bagReaderSha256=hashlib.sha256(bag_fixture.read_bytes()).hexdigest(),
                    bagRamSha256=payload.get('ramSha256'), bagCaptureSource=payload.get('captureSource'),
                    bagStatus=payload.get('bagStatus', 'not-replayed'), bagError=payload.get('bagError'),
                    actualBag=payload.get('bag'), bagPocketComparisons=checks,
                )
                report['games'].append(entry)
                continue
            entry['reason'] = 'No production captured-reader replay JSON yet.'
            report['games'].append(entry)
            continue
        payload = json.loads(fixture.read_text(encoding='utf-8-sig'))
        entry.update(readerEvidence=str(fixture.relative_to(AUDIT)).replace('\\', '/'), readerSha256=hashlib.sha256(fixture.read_bytes()).hexdigest(), ramSha256=payload.get('ramSha256'), captureSource=payload.get('captureSource'), format=payload.get('format'), stride=payload.get('stride'), actualParty=payload.get('party', []))
        bag_fixture = AUDIT / game / 'reader-bag.json'
        bag_payload = payload
        if bag_fixture.is_file():
            bag_payload = json.loads(bag_fixture.read_text(encoding='utf-8-sig'))
            entry.update(bagReaderEvidence=str(bag_fixture.relative_to(AUDIT)).replace('\\', '/'), bagRamSha256=bag_payload.get('ramSha256'), bagCaptureSource=bag_payload.get('captureSource'))
        entry['bagStatus'] = bag_payload.get('bagStatus', 'not-replayed')
        entry['bagError'] = bag_payload.get('bagError')
        entry['actualBag'] = bag_payload.get('bag')
        if payload.get('partyStatus') != 'read':
            entry.update(status='reader-failed', reason=payload.get('partyError', 'Unknown replay error'))
        elif reference is None:
            entry.update(status='reference-pending', reason='Reader produced data but expected native values have not been supplied.')
        else:
            actual = payload.get('party', [])
            entry['comparisons'].append({'field': 'partyCount', 'expected': len(reference['expected']), 'actual': len(actual), 'match': len(reference['expected']) == len(actual)})
            for slot, expected in enumerate(reference['expected']):
                if slot >= len(actual):
                    continue
                for field, value in expected.items():
                    got = actual[slot].get(field)
                    entry['comparisons'].append({'slot': slot, 'field': field, 'expected': value, 'actual': got, 'match': got == value})
                missing = [field for field in reference['knownMissingFields'] if missing_field(actual[slot], field)]
                missing.extend(check['field'] for check in entry['comparisons'] if check.get('slot') == slot and not check['match'])
                if missing:
                    entry['missingNativeFields'].append({'slot': slot, 'fields': sorted(set(missing))})
            matched = all(check['match'] for check in entry['comparisons'])
            entry['nativePartyFieldsMatch'] = matched
            entry['status'] = 'data-match' if matched and not entry['missingNativeFields'] else 'incomplete-native-fields'
            if 'bagExpected' in reference:
                entry['bagExpected'] = reference['bagExpected']
                if entry['bagStatus'] == 'read':
                    items = [item for pocket in bag_payload.get('bag', []) for item in pocket['items']]
                    entry['bagComparisons'] = [dict(expected=expected, match=expected in [dict(name=item['name'], quantity=item['quantity']) for item in items]) for expected in reference['bagExpected']]
                else:
                    entry['bagComparisons'] = []
            if 'bagPocketExpected' in reference:
                entry['bagPocketComparisons'] = compare_bag_pockets(bag_payload, reference['bagPocketExpected'])
        report['games'].append(entry)
    output = AUDIT / 'ram-comparisons.json'
    output.write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    print('Updated', output.relative_to(ROOT))
    for entry in report['games']:
        print(entry['game'] + ': ' + entry['status'])


if __name__ == '__main__':
    main()
