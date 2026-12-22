"""Verify both stable DMGs against the published checksums before changing the cask."""
import hashlib
import json
from pathlib import Path
import re
import subprocess
import tempfile

repo = "bernardopg/wingdrive"
tag = json.loads(subprocess.check_output(["gh", "api", f"repos/{repo}/releases/latest"]))["tag_name"]
if not re.fullmatch(r"v\d+\.\d+\.\d+", tag):
    raise SystemExit("Expected a stable release")
version = tag[1:]
cask = Path("Casks/wingdrive.rb")
text = cask.read_text()
old = re.search(r'  version "([\d.]+)"', text)[1]
if tuple(map(int, version.split("."))) < tuple(map(int, old.split("."))):
    raise SystemExit("Refusing a downgrade")
text = text.replace(f'version "{old}"', f'version "{version}"')
with tempfile.TemporaryDirectory() as tmp:
    subprocess.run(["gh", "release", "download", tag, "-R", repo, "-D", tmp,
                    "-p", "SHA256SUMS", "-p", "*.dmg"], check=True)
    sums = (Path(tmp) / "SHA256SUMS").read_text().splitlines()
    for cpu, arch in [("arm", "aarch64"), ("intel", "x86_64")]:
        path = Path(tmp) / f"WingDrive-{version}-{arch}.dmg"
        with path.open("rb") as stream:
            digest = hashlib.file_digest(stream, "sha256").hexdigest()
        if sums.count(f"{digest}  {path.name}") != 1:
            raise SystemExit(f"Bad checksum for {path.name}")
        text, count = re.subn(rf'({cpu}: +")[0-9a-f]{{64}}"', rf'\g<1>{digest}"', text)
        if count != 1:
            raise SystemExit("Unexpected cask layout")
cask.write_text(text)
