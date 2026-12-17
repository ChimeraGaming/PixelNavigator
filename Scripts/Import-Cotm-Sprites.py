"""Preserve original Circle of the Moon sprite sheets for the app asset library."""
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
from html.parser import HTMLParser
from io import BytesIO
import json
from pathlib import Path
from urllib.request import Request, urlopen
from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
SOURCE = 'https://www.castlevaniacrypt.com/cotm-sprites/'
PREFIX = 'https://www.castlevaniacrypt.com/wp-content/img/cotm/sprites/'
TARGET = ROOT / 'Assets/app-assets/games/castlevania_circle_of_the_moon/sprites/sheets'

def fetch(url):
    with urlopen(Request(url, headers={'User-Agent': 'PixelNavigator asset import'}), timeout=30) as response:
        return response.read()

class Links(HTMLParser):
    def __init__(self):
        super().__init__()
        self.urls = []
    def handle_starttag(self, tag, attrs):
        url = dict(attrs).get('href', '')
        if tag == 'a' and url.startswith(PREFIX) and not url.split('/')[-1].startswith('bg-'):
            self.urls.append(url)

def download(url):
    filename = url.removeprefix(PREFIX)
    assert '/' not in filename and Path(filename).suffix in ('.png', '.gif')
    path = TARGET / filename
    data = path.read_bytes() if path.exists() else fetch(url)
    with Image.open(BytesIO(data)) as image:
        image.verify()
    path.write_bytes(data)
    return {'file': 'sheets/' + filename, 'source': url, 'sha256': sha256(data).hexdigest()}

if __name__ == '__main__':
    parser = Links()
    parser.feed(fetch(SOURCE).decode('utf-8'))
    urls = sorted(set(parser.urls))
    assert len(urls) >= 100, 'Incomplete sprite-sheet index'
    TARGET.mkdir(parents=True, exist_ok=True)
    with ThreadPoolExecutor(max_workers=6) as pool:
        records = list(pool.map(download, urls))
    (TARGET.parent / 'sheets.json').write_text(json.dumps({'source': SOURCE, 'sheets': records}, indent=2), encoding='utf-8')
    print(f'Preserved {len(records)} verified original sprite sheets')
