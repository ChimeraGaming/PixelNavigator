"""Verify the supplied NES download against the supported Chaos Rush ROM."""
import base64
import hashlib
import json
from pathlib import Path
import time
import urllib.parse
import urllib.request

from cryptography.hazmat.primitives.ciphers import Cipher, algorithms, modes

ROOT = Path(__file__).resolve().parents[1]
URL = "https://mega.nz/file/cxInHRAY#WV_1I0A7otQc7bb2_abf2XXSUQlgiMRAnwFEmKMtESE"
SHA256 = "2eb010382d1e6a0bceb57bae15f54f99658ed998cd1ba6026d575b968dc2c630"
RA_MD5 = "14c569e7d65c8f8a2a967f6bbaa5a52c"


def b64(value):
    return base64.urlsafe_b64decode(value + "=" * (-len(value) % 4))


def request(url, data=None):
    req = urllib.request.Request(url, data=data, headers={
        "User-Agent": "PixelNavigator-Android", "Content-Type": "application/json"})
    with urllib.request.urlopen(req, timeout=90) as response:
        return response.status, response.read()


def main():
    parsed = urllib.parse.urlparse(URL)
    key = b64(parsed.fragment)
    assert len(key) == 32
    status, raw = request("https://g.api.mega.co.nz/cs?id=" + str(time.time_ns() // 1000000),
                          json.dumps([{"a": "g", "g": 1, "p": parsed.path.rsplit("/", 1)[1]}]).encode())
    remote = json.loads(raw)[0]
    if not isinstance(remote, dict):
        raise RuntimeError("MEGA API error: " + str(remote))
    aes_key = bytes(a ^ b for a, b in zip(key[:16], key[16:]))
    dec = Cipher(algorithms.AES(aes_key), modes.CBC(bytes(16))).decryptor()
    attrs = dec.update(b64(remote["at"])) + dec.finalize()
    assert attrs.startswith(b"MEGA")
    name = json.loads(attrs[4:].rstrip(b"\0"))["n"]
    assert name.lower().endswith(".nes"), name
    payload_status, encrypted = request(remote["g"].replace("http://", "https://", 1))
    assert len(encrypted) == remote["s"]
    dec = Cipher(algorithms.AES(aes_key), modes.CTR(key[16:24] + bytes(8))).decryptor()
    rom = dec.update(encrypted) + dec.finalize()
    assert rom[:4] == b"NES\x1a" and len(rom) == 524304
    assert hashlib.sha256(rom).hexdigest() == SHA256
    assert hashlib.md5(rom[16:]).hexdigest() == RA_MD5
    local = ROOT / "build/ff3-nes-053/ready/Final Fantasy III (Japan) (En) (v1.3) (Chaos Rush).nes"
    assert local.read_bytes() == rom
    proof = {"passed": True, "url": URL, "remoteName": name, "bytes": len(rom),
             "apiHttpStatus": status, "payloadHttpStatus": payload_status,
             "sha256": SHA256, "retroAchievementsGameId": 5553,
             "retroAchievementsMd5": RA_MD5, "matchesLocalExactly": True,
             "plaintextWritten": False}
    output = ROOT / "build/ff3-nes-053/download-verification.json"
    output.write_text(json.dumps(proof, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(proof, indent=2))


if __name__ == "__main__":
    main()
