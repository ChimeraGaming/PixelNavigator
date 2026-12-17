"""Download explicitly named original sprite sheets for missing BattleDex art."""
import html, json, re, urllib.request
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

root=Path('build/issues/bof3/research/sheets');root.mkdir(parents=True,exist_ok=True)
site='https://www.spriters-resource.com'
def fetch(url):
    return urllib.request.urlopen(urllib.request.Request(url,headers={'User-Agent':'Mozilla/5.0'}),timeout=30).read()
catalog=Path('build/issues/bof3/research/sprites-resource.html').read_text()
links={html.unescape(name):path for path,name in re.findall(r'<a href="([^\"]+/asset/\d+/)"[^>]*>\s*<div[^>]*>\s*<div[^>]*title="([^\"]+)"',catalog)}
names=['Amalgam','Ammonite','Arwan','Balio','Dragon Lord','Elder','Gaist','Golem','Kassen McNeil','Manmo','Mikba','Nue','Stallion','Sunder','Beyd','Emitai & Family','Thugs','Dodo','Gisshan, Scylla & Charyb','Miscellaneous Objects']
def download(name):
    path=links[name];key=re.search(r'/asset/(\d+)',path)[1]
    cache=root/(key+'.html');page=cache.read_bytes() if cache.exists() else fetch(site+path);cache.write_bytes(page)
    urls=re.findall(r'(?:src|href|data-file)="([^\"]+/media/assets/[^\"]+|/media/assets/[^\"]+)"',page.decode())
    urls=[html.unescape(u) for u in urls]
    if not urls:raise ValueError('No original sheet link '+name)
    print(name,urls,flush=True)
    url=urls[0];url=url if url.startswith('http') else site+url
    target=root/(key+'.png')
    if not target.exists():target.write_bytes(fetch(url))
    return dict(name=name,page=site+path,url=url,file=target.as_posix())
with ThreadPoolExecutor(max_workers=4) as pool:
    result=list(pool.map(download,names))
(root/'catalog.json').write_text(json.dumps(result,indent=2)+'\n')
