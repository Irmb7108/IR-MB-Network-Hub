#!/usr/bin/env bash
# IR-MB // NETWORK HUB
# Release Builder

set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

PACKAGE="$ROOT/package"
DIST="$ROOT/dist"

mkdir -p "$DIST"

python3 - "$PACKAGE" "$DIST" <<'PY'
import hashlib
import json
import re
import sys

from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED


package = Path(sys.argv[1])
dist = Path(sys.argv[2])

files = [
    "metadata.json",
    "contents/config/main.xml",
    "contents/images/network-globe.svg",
    "contents/images/network-hub.svg",
    "contents/ui/main.qml",
    "contents/ui/NetworkEngine.qml",
    "contents/ui/HubButton.qml",
]

if package.is_symlink() or dist.is_symlink():
    raise SystemExit("Unexpected directory symlink.")

for name in files:
    path = package / name

    if not path.is_file() or path.is_symlink():
        raise SystemExit(f"Missing or invalid file: {name}")

    if not path.resolve().is_relative_to(package.resolve()):
        raise SystemExit(f"File outside package: {name}")

metadata = json.loads(
    (package / "metadata.json").read_text(encoding="utf-8")
)

plugin = metadata["KPlugin"]

if plugin["Id"] != "org.irmb.networkhub":
    raise SystemExit("Unexpected widget identifier.")

version = plugin["Version"]

if not re.fullmatch(r"\d+\.\d+\.\d+", version):
    raise SystemExit("Invalid version.")

output = dist / f"IR-MB-Network-Hub-v{version}.plasmoid"
checksum = output.with_suffix(".plasmoid.sha256")

if output.is_symlink() or checksum.is_symlink():
    raise SystemExit("Unexpected output symlink.")

with ZipFile(output, "w", ZIP_DEFLATED) as archive:
    for name in files:
        archive.write(package / name, name)

with ZipFile(output) as archive:
    if archive.testzip() is not None:
        raise SystemExit("Archive integrity check failed.")

    if archive.namelist() != files:
        raise SystemExit("Unexpected archive contents.")

digest = hashlib.sha256(output.read_bytes()).hexdigest()

checksum.write_text(
    f"{digest}  {output.name}\n",
    encoding="utf-8",
)

print()
print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
print(" IR-MB // NETWORK HUB")
print(" RELEASE BUILDER")
print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
print()
print(f"✔ Version: {version}")
print(f"✔ Package: {output.name}")
print(f"✔ Size: {output.stat().st_size} bytes")
print(f"✔ Files: {len(files)}")
print("✔ ZIP integrity verified")
print("✔ SHA256 generated")
print()
print(f"Output: {dist}")
print()
print("Hello, friend.")
PY
