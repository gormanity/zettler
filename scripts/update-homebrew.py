"""Update a Zettler formula using the archives staged for publication."""

import hashlib
import re
import sys
from pathlib import Path

formula, dist = map(Path, sys.argv[1:3])
tag = sys.argv[3]
if not re.fullmatch(r"v[0-9]+\.[0-9]+\.[0-9]+", tag):
    sys.exit(f"Invalid release tag: {tag}")

text = formula.read_text()
version = tag[1:]
current, = re.findall(r'^  version "([0-9.]+)"$', text, re.MULTILINE)
if tuple(map(int, version.split("."))) < tuple(map(int, current.split("."))):
    sys.exit(f"Refusing to downgrade {current} to {version}")
text = text.replace(f'version "{current}"', f'version "{version}"')

for os in ("darwin", "linux"):
    for arch in ("amd64", "arm64"):
        name = f"zettler-{os}-{arch}.tar.gz"
        archive = dist / name
        if not archive.is_file():
            sys.exit(f"Missing archive: {archive}")
        digest = hashlib.sha256(archive.read_bytes()).hexdigest()
        pattern = rf'(/{re.escape(name)}"\n +sha256 ")[a-f0-9]{{64}}"'
        text, count = re.subn(pattern, rf'\g<1>{digest}"', text)
        if count != 1:
            sys.exit(f"Expected one checksum for {name}")

formula.write_text(text)
