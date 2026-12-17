"""Inspect the two Wizardry inputs without modifying them."""
from pathlib import Path
import base64,hashlib,json,time,urllib.request,urllib.parse,datetime
from cryptography.hazmat.primitives.ciphers import Cipher,algorithms,modes
ROOT=Path(__file__).resolve().parents[1];OUT=ROOT/'build/wizardry-scenarios-053'
SOURCES=[(2,'https://mega.nz/file/h4pBhAAI#1ZLA4dVdzMGs1Lf7yXwT5SJ3d0Nj1dWu8JT4Bggop0Y'),(3,'https://mega.nz/file/0t4mCZqb#DqskI6FbL8tzvBOFAJjn2TGGrMJE50N_o2dfP8ulOsA')]
def b64(s):return base64.urlsafe_b64decode(s+'='*(-len(s)%4))
def request(url,data=None):
 req=urllib.request.Request(url,data=data,headers={'User-Agent':'PixelNavigator-Android','Content-Type':'application/json'})
 with urllib.request.urlopen(req,timeout=60) as r:return r.read()
def main():
 OUT.mkdir(parents=True,exist_ok=True);rows=[];catalog=json.loads((ROOT/'build/retroachievements-053/account-library-inventory-480/catalog-7.json').read_text())
 for scenario,url in SOURCES:
  parsed=urllib.parse.urlparse(url);key=b64(parsed.fragment);remote=json.loads(request('https://g.api.mega.co.nz/cs?id='+str(time.time_ns()//1000000),json.dumps([{'a':'g','g':1,'p':parsed.path.rsplit('/',1)[1]}]).encode()))[0]
  if not isinstance(remote,dict):raise ValueError('Download metadata unavailable '+str(remote))
  aes=bytes(a^b for a,b in zip(key[:16],key[16:]));dec=Cipher(algorithms.AES(aes),modes.CBC(bytes(16))).decryptor();attrs=dec.update(b64(remote['at']))+dec.finalize();assert attrs.startswith(b'MEGA');name=json.loads(attrs[4:].rstrip(b'\0'))['n'];assert Path(name).name==name and 'wizardry' in name.lower()
  folder=OUT/('scenario-'+str(scenario));folder.mkdir(exist_ok=True);target=folder/name
  if target.exists():payload=target.read_bytes();assert len(payload)==remote['s']
  else:
   encrypted=request(remote['g'].replace('http://','https://',1));dec=Cipher(algorithms.AES(aes),modes.CTR(key[16:24]+bytes(8))).decryptor();payload=dec.update(encrypted)+dec.finalize();assert len(payload)==remote['s'];target.write_bytes(payload)
  row=dict(userScenario=scenario,sourceUrl=url,fileName=name,path=str(target),bytes=len(payload),sha256=hashlib.sha256(payload).hexdigest(),header=payload[:16].hex(),modified=False)
  if payload[:4]==b'NES\x1a':
   h=payload[:16];trainer=512 if h[6]&4 else 0;prg=h[4]*16384;chrbytes=h[5]*8192;assert len(payload)==16+trainer+prg+chrbytes
   md5=hashlib.md5(payload[16+trainer:]).hexdigest();matches=[{'gameId':r['ID'],'title':r['Title'],'achievements':r['NumAchievements']} for r in catalog if md5 in r.get('Hashes',[])]
   row.update(nesContentMd5=md5,prgBytes=prg,chrBytes=chrbytes,mapper=(h[6]>>4)|(h[7]&240),battery=bool(h[6]&2),retroAchievementsPublishedHashMatches=matches)
  (folder/'download-verification.json').write_text(json.dumps(row,indent=2)+'\n');rows.append(row);print(json.dumps(row),flush=True)
 checkpoint=dict(status='Supplied files downloaded and preserved privately; verifying original engine/map/state/art before integration.',updatedUtc=datetime.datetime.now(datetime.timezone.utc).isoformat(),workspace=str(ROOT),queue=rows,order=[2,3],next=['Complete Classic NES Zelda removal483 delivery','Verify each supplied game and RA hash identity','Extract original native maps/actors/items/battle data separately','Reuse verified NES/Mesen setup and add profiles/art/download packages','Test host-native code first, then both actual Thor displays/allthemes','Audit remaining actionable defects and deliver new named APK'],constraints=['No Git or publishing','Preserve current sessions, all original ROMs/maps/APKs/saves/settings/key/ownership','No invented art, markers, claim flags or achievement compatibility','No old-state restoration or ended private-session reuse','Keep Web API key only encrypted on Thor; never export it','README game-list rows only'])
 (OUT/'checkpoint.json').write_text(json.dumps(checkpoint,indent=2)+'\n')
if __name__=='__main__':main()
