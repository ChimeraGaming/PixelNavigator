"""Extract original DQ5 PS2 archives from the verified English v1.2 DQ Naming disc."""
import argparse, hashlib, json, struct, time
from pathlib import Path

ISO_SHA256='e51796e3677f6b5b96a9f3c90159d8cc2cc54d0dc607ac1ce314bffc32d2ce02'
MAGIC=b'A3DATA Ver0.2s\0\0'

def digest(data): return hashlib.sha256(data).hexdigest()

def decompress(data):
    if not data.startswith(MAGIC): return data, None
    size, packed=struct.unpack_from('<II',data,16)
    if size>64*1024*1024 or packed>len(data)-24: raise ValueError('Invalid compressed bounds')
    src=memoryview(data)[24:24+packed]; ring=bytearray(4096); dst=bytearray(size+17)
    cursor=0; produced=0; pos=4078
    while produced<size:
        if cursor>=len(src): raise ValueError('Truncated flags')
        flags=src[cursor]; cursor+=1
        for bit in range(8):
            if produced>=size: break
            if flags & (1<<bit):
                if cursor>=len(src): raise ValueError('Truncated literal')
                value=src[cursor]; cursor+=1; dst[produced]=value; produced+=1
                ring[pos]=value; pos=(pos+1)&4095
            else:
                if cursor+2>len(src): raise ValueError('Truncated match')
                a,b=src[cursor:cursor+2]; cursor+=2; at=a|((b&240)<<4)
                for k in range((b&15)+3):
                    value=ring[(at+k)&4095]; dst[produced]=value; produced+=1
                    ring[pos]=value; pos=(pos+1)&4095
    return bytes(dst[:produced]), dict(declaredBytes=size,decodedBytes=produced,packedBytes=packed,consumedBytes=cursor,nativeMatchOverrunBytes=produced-size)

def iso_root(f):
    f.seek(16*2048); pvd=f.read(2048)
    if pvd[1:6]!=b'CD001':raise ValueError('Expected ISO9660')
    sector,size=struct.unpack_from('<I',pvd,158)[0],struct.unpack_from('<I',pvd,166)[0]
    f.seek(sector*2048);data=f.read(size);files={};pos=0
    while pos<size:
        length=data[pos]
        if not length:pos=(pos//2048+1)*2048;continue
        row=data[pos:pos+length];pos+=length
        name=row[33:33+row[32]].decode('ascii').split(';')[0]
        if name not in ('\0','\1'):files[name]=(struct.unpack_from('<I',row,2)[0]*2048,struct.unpack_from('<I',row,10)[0])
    return files

def main():
    p=argparse.ArgumentParser();p.add_argument('iso',type=Path);p.add_argument('output',type=Path);args=p.parse_args()
    args.output.mkdir(parents=True,exist_ok=True);start=time.monotonic()
    with args.iso.open('rb') as f:
        hs=hashlib.sha256()
        for b in iter(lambda:f.read(8*1024*1024),b''):hs.update(b)
        if hs.hexdigest()!=ISO_SHA256:raise ValueError('Expected the verified v1.2 DQ Naming ISO')
        base,archive_size=iso_root(f)['DATA.DAT'];f.seek(base);header=f.read(2048)
        if header[:10]!=b'EB2ChainDH':raise ValueError('Expected EB2ChainDH')
        count,table_bytes=struct.unpack_from('<II',header,16)
        if count!=3499 or table_bytes!=(count*64+2047)//2048*2048:raise ValueError('Unexpected archive index')
        table=f.read(table_bytes);entries=[];names=set()
        for i in range(count):
            row=table[i*64:(i+1)*64];name=row[:48].split(b'\0')[0].decode('ascii');offset,size,bucket,reserved=struct.unpack_from('<4I',row,48)
            path=Path(name)
            if not name or path.is_absolute() or '..' in path.parts or ':' in name:raise ValueError('Unsafe archive name')
            if name in names or offset<2048+table_bytes or offset+size>archive_size or reserved:raise ValueError('Invalid archive entry')
            names.add(name);entries.append(dict(name=name,offset=offset,bytes=size,bucket=bucket))
        by_offset=sorted(entries,key=lambda x:x['offset']);checks=[]
        for i,entry in enumerate(by_offset):
            offset=entry['offset'];limit=by_offset[i+1]['offset'] if i+1<len(by_offset) else archive_size
            if offset+entry['bytes']>limit:raise ValueError('Archive files overlap')
            f.seek(base+offset);head=f.read(24)
            amount=max(entry['bytes'],24+struct.unpack_from('<I',head,20)[0]) if head.startswith(MAGIC) else entry['bytes']
            if amount>limit-offset:raise ValueError('Compressed stream overlaps next file')
            f.seek(base+offset);raw=f.read(amount);decoded,compression=decompress(raw)
            target=args.output/'files'/entry['name'];target.parent.mkdir(parents=True,exist_ok=True)
            if target.exists():
                if digest(target.read_bytes())!=digest(decoded):raise ValueError('Existing extraction differs: '+entry['name'])
            else:target.write_bytes(decoded)
            check=dict(entry,sha256=digest(decoded),decodedBytes=len(decoded),compression=compression)
            checks.append(check)
            if (i+1)%100==0:print(f'{i+1}/{count} files verified',flush=True)
        result=dict(passed=True,sourceSha256=ISO_SHA256,archiveBytes=archive_size,files=count,compressedFiles=sum(c['compression'] is not None for c in checks),decodedBytes=sum(c['decodedBytes'] for c in checks),elapsedSeconds=round(time.monotonic()-start,2),entries=checks)
        (args.output/'manifest.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
        print(json.dumps({k:v for k,v in result.items() if k!='entries'},indent=2),flush=True)
if __name__=='__main__':main()
