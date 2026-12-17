"""Download and inspect the two configured NES inputs in order."""
import base64,hashlib,json,time,urllib.parse,urllib.request
from pathlib import Path
from cryptography.hazmat.primitives.ciphers import Cipher,algorithms,modes
ROOT=Path(__file__).resolve().parents[1]
def b64(value):return base64.urlsafe_b64decode(value+'='*(-len(value)%4))
def request(url,data=None):
 req=urllib.request.Request(url,data=data,headers={'User-Agent':'PixelNavigator-Android','Content-Type':'application/json'})
 with urllib.request.urlopen(req,timeout=90) as response:return response.status,response.read()
def main():
 queue=json.loads((ROOT/'build/dq5-053/checkpoint.json').read_text())['authorizedQueueAfterDq5MapItemAudit']['order']
 for index,entry in enumerate(queue):
  game=['bards-tale-nes-053','might-magic-nes-053'][index];folder=ROOT/'build'/game;folder.mkdir(parents=True,exist_ok=True);parsed=urllib.parse.urlparse(entry['providedDownloadUrl']);key=b64(parsed.fragment)
  status,raw=request('https://g.api.mega.co.nz/cs?id='+str(time.time_ns()//1000000),json.dumps([{'a':'g','g':1,'p':parsed.path.rsplit('/',1)[1]}]).encode());remote=json.loads(raw)[0]
  if not isinstance(remote,dict):raise ValueError('MEGA response '+str(remote))
  aes=bytes(a^b for a,b in zip(key[:16],key[16:]));dec=Cipher(algorithms.AES(aes),modes.CBC(bytes(16))).decryptor();attrs=dec.update(b64(remote['at']))+dec.finalize()
  if not attrs.startswith(b'MEGA'):raise ValueError('MEGA attribute format')
  name=json.loads(attrs[4:].rstrip(b'\0'))['n']
  if name!=entry['fileName'] or Path(name).name!=name:raise ValueError('Unexpected supplied filename '+name)
  status,payload=request(remote['g'].replace('http://','https://',1));dec=Cipher(algorithms.AES(aes),modes.CTR(key[16:24]+bytes(8))).decryptor();rom=dec.update(payload)+dec.finalize()
  if len(rom)!=remote['s'] or rom[:4]!=b'NES\x1a':raise ValueError('NES download format')
  target=folder/'rom'/name;target.parent.mkdir(parents=True,exist_ok=True)
  if target.exists() and target.read_bytes()!=rom:raise ValueError('Preserve existing ROM')
  target.write_bytes(rom)
  h=rom[:16];trainer=512 if h[6]&4 else 0;prg=h[4]*16384;chr_bytes=h[5]*8192;mapper=(h[6]>>4)|(h[7]&240)
  nes2=(h[7]&12)==8
  if nes2:
   if h[9]!=0:raise ValueError('NES2 extended ROM size requires separate inspection')
   mapper|=(h[8]&15)<<8
  if len(rom)!=16+trainer+prg+chr_bytes:raise ValueError('Unexpected NES payload size')
  target=folder/'rom'/name;target.parent.mkdir(parents=True,exist_ok=True)
  if target.exists() and target.read_bytes()!=rom:raise ValueError('Preserve existing ROM')
  target.write_bytes(rom);md5=hashlib.md5(rom[16+trainer:16+trainer+prg+chr_bytes]).hexdigest()
  proof=dict(passed=True,title=entry['title'],sourceUrl=entry['providedDownloadUrl'],fileName=name,path=str(target),bytes=len(rom),sha256=hashlib.sha256(rom).hexdigest(),md5=hashlib.md5(rom).hexdigest(),nesContentMd5=md5,prgBytes=prg,chrBytes=chr_bytes,mapper=mapper,battery=bool(h[6]&2),trainerBytes=trainer,inesHeader=h.hex(),nes2=nes2,submapper=(h[8]>>4 if nes2 else 0),romModified=False,retroAchievementsVerified=False)
  for route in ['dorequest.php','rapi.php']:
   try:
    url='https://retroachievements.org/'+route+'?r=gameid&m='+md5;http,data=request(url);(folder/('ra-gameid-'+route+'.json')).write_bytes(data);lookup=json.loads(data);proof['raLookup']=dict(url=url,httpStatus=http,response=lookup);proof['retroAchievementsVerified']=lookup.get('GameID')==[1559,1836][index]
    if proof['retroAchievementsVerified']:break
   except Exception as error:proof['raLookupError']=str(error)
  (folder/'download-verification.json').write_text(json.dumps(proof,indent=2)+'\n');(folder/'checkpoint.json').write_text(json.dumps(dict(gameId=['bards_tale_nes','might_and_magic_nes'][index],title=entry['title'],status='Supplied ROM downloaded and inspected privately; integration not yet staged',downloadVerification='download-verification.json',nextStep='Verify official RA identity; boot privately with existing Mesen core and inspect native map/state/art. Preserve normal Thor DQ5 state. No release or tracking compatibility claim yet.',deviceTouched=False),indent=2)+'\n');print(json.dumps(proof),flush=True)
if __name__=='__main__':main()
