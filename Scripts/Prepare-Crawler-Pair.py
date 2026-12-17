"""Preserve and identify the two supplied NES cartridges before integration."""
from pathlib import Path
import base64,hashlib,json,time,urllib.request,urllib.parse,datetime,zlib
from cryptography.hazmat.primitives.ciphers import Cipher,algorithms,modes
ROOT=Path(__file__).resolve().parents[1]
SOURCES=[('swords_and_serpents_nes','swords-serpents-nes-053','https://mega.nz/file/ZpBnmIDS#1U-iI9f93L-TUc_J3ZZpQbY1BTvWaEe2xyRMSj3ocFM','serpents'),('pool_of_radiance_nes','pool-radiance-nes-053','https://mega.nz/file/AoYVkLhb#M_HYDT35Gel3imv4a4ArxUA3mCu1V_MBJxXSzIT6dj8','radiance')]
def b64(s):return base64.urlsafe_b64decode(s+'='*(-len(s)%4))
def request(url,data=None):
 req=urllib.request.Request(url,data=data,headers={'User-Agent':'PixelNavigator-Android','Content-Type':'application/json'})
 with urllib.request.urlopen(req,timeout=45)as response:return response.read()
def main():
 catalog=json.loads((ROOT/'build/retroachievements-053/account-library-inventory-480/catalog-7.json').read_text())
 for id,folder,url,word in SOURCES:
  out=ROOT/'build'/folder;out.mkdir(parents=True,exist_ok=True);parsed=urllib.parse.urlparse(url);key=b64(parsed.fragment);remote=json.loads(request('https://g.api.mega.co.nz/cs?id='+str(time.time_ns()//1000000),json.dumps([{'a':'g','g':1,'p':parsed.path.rsplit('/',1)[1]}]).encode()))[0];assert isinstance(remote,dict)and 0<remote['s']<2097152,'Bounded supplied cartridge'
  aes=bytes(a^b for a,b in zip(key[:16],key[16:]));dec=Cipher(algorithms.AES(aes),modes.CBC(bytes(16))).decryptor();attrs=dec.update(b64(remote['at']))+dec.finalize();assert attrs.startswith(b'MEGA');name=json.loads(attrs[4:].rstrip(b'\0'))['n'];assert Path(name).name==name and word in name.lower()and name.lower().endswith('.nes');target=out/name
  if target.exists():payload=target.read_bytes();assert len(payload)==remote['s']
  else:
   encrypted=request(remote['g'].replace('http://','https://',1));dec=Cipher(algorithms.AES(aes),modes.CTR(key[16:24]+bytes(8))).decryptor();payload=dec.update(encrypted)+dec.finalize();assert len(payload)==remote['s'];target.write_bytes(payload)
  h=payload[:16];assert h[:4]==b'NES\x1a';trainer=512 if h[6]&4 else 0;prg=h[4]*16384;chrbytes=h[5]*8192;assert len(payload)==16+trainer+prg+chrbytes;md5=hashlib.md5(payload[16+trainer:]).hexdigest();matches=[dict(gameId=r['ID'],title=r['Title'],achievements=r['NumAchievements'],points=r['Points'])for r in catalog if md5 in r.get('Hashes',[])]
  row=dict(gameId=id,sourceUrl=url,fileName=name,path=str(target),bytes=len(payload),sha256=hashlib.sha256(payload).hexdigest(),nesContentMd5=md5,prgCrc32=format(zlib.crc32(payload[16+trainer:16+trainer+prg])&0xffffffff,'08x'),header=h.hex(),prgBytes=prg,chrBytes=chrbytes,mapper=(h[6]>>4)|(h[7]&240),battery=bool(h[6]&2),modified=False,retroAchievementsPublishedHashMatches=matches)
  proof=out/'download-verification.json';proof.write_text(json.dumps(row,indent=2)+'\n');checkpoint=out/'checkpoint.json'
  if not checkpoint.exists():checkpoint.write_text(json.dumps(dict(gameId=id,status='Original supplied ROM preserved and identified; full native integration required before release. No preview delivery.',updatedUtc=datetime.datetime.now(datetime.timezone.utc).isoformat(),downloadVerification='download-verification.json',next=['Fresh private Mesen boot and exact native map/state research','Verify all maps, navigation, events, items, native claim behavior and battle data','Original cover/title/family art and normal NES launch/download/RA integration','Native behavior proofs, host tests and responsive read-only tracking','Both actual Thor screens and all themes, production asset installation','Complete signed release only after all coverage passes'],constraints=['Projects workspace only','Preserve all original ROMs/APKs/maps/saves/settings/signing key/ownership','No invented data or compatibility claims','Preserve current normal Knight session before any device game switch','Web API credentials remain encrypted only on Thor','README game-list rows only','Do not register incomplete coverage as LIVE or deliver a preview']),indent=2)+'\n')
  print(json.dumps(row),flush=True)
if __name__=='__main__':main()
