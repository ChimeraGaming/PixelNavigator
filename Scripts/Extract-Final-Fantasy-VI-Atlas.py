"""Extract original FFVI GBA data using the privately retained editor reference definitions."""
from pathlib import Path
import argparse,hashlib,json,os,shutil,subprocess,sys
ROOT=Path(__file__).resolve().parents[1]
WORK=ROOT/"build/ff6-advance/atlas-research"
def main():
 parser=argparse.ArgumentParser();parser.add_argument("rom",type=Path);parser.add_argument("--stage",type=Path,default=WORK/"stage");args=parser.parse_args()
 original=args.rom.read_bytes();digest=hashlib.sha256(original).hexdigest();assert original[0xa0:0xaa]==b"FF6ADVANCE" and original[0xac:0xb0] in (b"BZ6E",b"BZ6P")
 stage=args.stage.resolve();assert stage.is_relative_to((ROOT/"build/ff6-advance").resolve())
 node=os.environ.get("NODE") or shutil.which("node")
 if not node:raise RuntimeError("Install Node.js on PATH or set NODE to its executable.")
 subprocess.run([str(node),str(WORK/"stage-runtime.js"),str(args.rom.resolve()),str(stage)],check=True,cwd=ROOT,stdout=(WORK/"stage-runtime.log").open("w"))
 subprocess.run([sys.executable,str(WORK/"render-worlds.py"),str(stage)],check=True,cwd=ROOT)
 assert hashlib.sha256(args.rom.read_bytes()).hexdigest()==digest
 catalog=json.loads((stage/"maps/catalog.json").read_bytes());assert catalog["sourceRom"]["sha256"]==digest
 print("Native FFVI inputs staged for",catalog["sourceRom"]["gameCode"],len(catalog["maps"]),"maps; original unchanged.")
if __name__=="__main__":main()
