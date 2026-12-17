"""Bundle the verified local FFIV and FFV copies for the user's upload."""
import argparse
import hashlib
import json
import os
from pathlib import Path
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED

ROOT=Path(__file__).resolve().parents[1]
parser=argparse.ArgumentParser()
parser.add_argument("--ff5",required=True,type=Path)
parser.add_argument("--ff5-sha256",required=True)
parser.add_argument("--ff5-version",required=True)
args=parser.parse_args()
ff4=ROOT/"build/ff4-advance/roms/Final Fantasy IV Advance (USA) - Bit Improvement v1.0a.gba"
ff4_bytes=ff4.read_bytes();ff5_bytes=args.ff5.read_bytes()
assert hashlib.sha256(ff4_bytes).hexdigest()=="2319fde2cfb612f926ae3516a9a090dea8339af683607df48e6381202bdcf1c2"
assert hashlib.sha256(ff5_bytes).hexdigest()==args.ff5_sha256.lower()
assert ff4_bytes[0xac:0xb0]==b"BZ4E" and ff5_bytes[0xac:0xb0]==b"BZ5E"
assert hashlib.sha256((Path(os.environ.get("PIXELNAVIGATOR_ROM_DIR", ROOT / "build/inputs")) / 'Final Fantasy IV Advance.gba').read_bytes()).hexdigest()=="fdc7a48c4cf22746bf13c9a953d92d92f73e76218d0173495d4692c3d6c91abd"
assert hashlib.sha256((Path(os.environ.get("PIXELNAVIGATOR_ROM_DIR", ROOT / "build/inputs")) / 'Final Fantasy V Advance (USA).gba').read_bytes()).hexdigest()=="55c5f8222759b556c562fc6f72f54ac01128e077e3dde25035be1158ff704374"
files={ff4.name:ff4_bytes,args.ff5.name:ff5_bytes}
assert len(files)==2
checksums="".join(hashlib.sha256(data).hexdigest()+"  "+name+"\n" for name,data in files.items())
readme=("Final Fantasy Advance upload files\n\n"
        "Final Fantasy IV: USA, Bit Improvement v1.0a. Supported RetroAchievements MD5: 9f5913c0b6cd4f7bb243fe2e1f0cae77.\n"
        "Final Fantasy V: "+args.ff5_version+". This modified version is not listed among the supported RetroAchievements hashes.\n\n"
        "FFV Treasure Table Fix restores the original 337-record layout and shared collection flags, retains all seven intended Ian reward changes, and restores four late-game treasures.\n\n"
        "Prepared from the user's supplied cartridges. Original local files are unchanged. Upload the individual GBA files or this ZIP, then provide the download link for app integration.\n")
files["README.txt"]=readme.encode("utf-8");files["SHA256SUMS.txt"]=checksums.encode("ascii")
output=ROOT/"build/final-fantasy-upload/Final_Fantasy_IV_and_V_Advance.zip";output.parent.mkdir(parents=True,exist_ok=True)
with ZipFile(output,"w") as archive:
    for name,data in files.items():
        info=ZipInfo(name,(2026,10,30,0,0,0));info.compress_type=ZIP_DEFLATED;archive.writestr(info,data,compresslevel=6)
with ZipFile(output) as archive:
    assert archive.testzip() is None
    for name,data in files.items():assert archive.read(name)==data
record={"zip":str(output),"bytes":output.stat().st_size,"sha256":hashlib.sha256(output.read_bytes()).hexdigest(),"roms":[{"file":name,"bytes":len(data),"sha256":hashlib.sha256(data).hexdigest(),"md5":hashlib.md5(data).hexdigest()} for name,data in files.items() if name.endswith(".gba")]}
(output.parent/"verification.json").write_text(json.dumps(record,indent=2))
print(json.dumps(record,indent=2))
