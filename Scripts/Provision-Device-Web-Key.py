import argparse, getpass, socket, zipfile, base64
from pathlib import Path
p=argparse.ArgumentParser();p.add_argument('--port',type=int,required=True);p.add_argument('--nonce',required=True);p.add_argument('--apk',required=True);a=p.parse_args()
key=getpass.getpass('Thor Web API key (hidden): ').strip()
if not key:raise SystemExit('No key entered')
patterns=[key.encode(),key.encode('utf-16le'),base64.b64encode(key.encode())]
with zipfile.ZipFile(a.apk) as z:
 for info in z.infolist():
  with z.open(info) as f:
   tail=b''
   while True:
    chunk=f.read(1024*1024)
    if not chunk:break
    data=tail+chunk
    if any(pattern in data for pattern in patterns):raise SystemExit('STOP: credential found in APK')
    tail=data[-max(map(len,patterns)):]
print('PASS: supplied key is absent from the APK',flush=True)
with socket.create_connection(('127.0.0.1',a.port),timeout=15) as c:
 c.settimeout(30);c.sendall((a.nonce+'\n'+key+'\n').encode());answer=c.recv(64)
 if answer.strip()!=b'VERIFIED':raise SystemExit('Device verification did not complete')
key='';patterns.clear();print('PASS: key verified and encrypted on Thor; no key written on host',flush=True)
