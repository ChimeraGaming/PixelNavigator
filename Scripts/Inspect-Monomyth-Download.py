"""Inspect and verify the user-supplied Monomyth download."""
import base64
import hashlib
import json
import time
import urllib.parse
import urllib.request
from pathlib import Path

from cryptography.hazmat.primitives.ciphers import Cipher, algorithms, modes

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "build/monomyth-053"
URL = "https://mega.nz/file/QxJwHa6K#BtlnIzlXorqIMjIRN6kCnJKHxCkzgx9b7KxRqv7zNz8"


def b64(value):
    return base64.urlsafe_b64decode(value + "=" * (-len(value) % 4))


def request(url, data=None):
    req = urllib.request.Request(url, data=data, headers={
        "User-Agent": "PixelNavigator-Android", "Content-Type": "application/json"})
    with urllib.request.urlopen(req, timeout=120) as response:
        return response.status, response.read()


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    parsed = urllib.parse.urlparse(URL)
    key = b64(parsed.fragment)
    status, raw = request("https://g.api.mega.co.nz/cs?id=" + str(time.time_ns() // 1000000),
                          json.dumps([{"a": "g", "g": 1, "p": parsed.path.rsplit("/", 1)[1]}]).encode())
    remote = json.loads(raw)[0]
    assert isinstance(remote, dict), remote
    aes_key = bytes(a ^ b for a, b in zip(key[:16], key[16:]))
    dec = Cipher(algorithms.AES(aes_key), modes.CBC(bytes(16))).decryptor()
    attrs = dec.update(b64(remote["at"])) + dec.finalize()
    assert attrs.startswith(b"MEGA")
    name = json.loads(attrs[4:].rstrip(b"\0"))["n"]
    assert name.lower().endswith(".gba") and Path(name).name == name, name
    print(json.dumps({"remoteName": name, "bytes": remote["s"]}), flush=True)
    payload_status, encrypted = request(remote["g"].replace("http://", "https://", 1))
    assert len(encrypted) == remote["s"]
    dec = Cipher(algorithms.AES(aes_key), modes.CTR(key[16:24] + bytes(8))).decryptor()
    rom = dec.update(encrypted) + dec.finalize()
    assert len(rom) >= 0xc0 and rom[0xb2] == 0x96
    checksum = (-sum(rom[0xa0:0xbd]) - 0x19) & 0xff
    assert checksum == rom[0xbd], "GBA header checksum"
    target = OUT / "rom" / name
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_bytes(rom)
    proof = {"passed": True, "url": URL, "remoteName": name, "bytes": len(rom),
             "apiHttpStatus": status, "payloadHttpStatus": payload_status,
             "sha256": hashlib.sha256(rom).hexdigest(), "md5": hashlib.md5(rom).hexdigest(),
             "headerTitle": rom[0xa0:0xac].rstrip(b"\0").decode("ascii"),
             "gameCode": rom[0xac:0xb0].decode("ascii"), "headerChecksum": checksum,
             "path": str(target)}
    (OUT / "download-verification.json").write_text(json.dumps(proof, indent=2) + "\n")
    print(json.dumps(proof, indent=2))


if __name__ == "__main__":
    main()
