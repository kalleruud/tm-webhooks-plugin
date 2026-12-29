"""Check the actual archive just before upload, including duplicate entries."""

import sys
from pathlib import Path
from zipfile import ZipFile

root = Path(__file__).resolve().parents[1]
files = [root / "info.toml", root / "src", *(root / "src").rglob("*")]
expected = {p.relative_to(root).as_posix(): p for p in files if p.is_file()}
folders = {p.relative_to(root).as_posix() + "/" for p in files if p.is_dir()}

with ZipFile(sys.argv[1]) as archive:
    paths = archive.namelist()
    if len(paths) != len(set(paths)) or set(paths) - folders != set(expected):
        sys.exit("Release members differ from info.toml and src/")
    for name, source in expected.items():
        payload = archive.read(name)
        if source.is_symlink() or payload != source.read_bytes():
            sys.exit(f"Release file mismatch in {name}")
        if any(marker in payload for marker in (
            b"RaceProbe", b"ProbeNameId", b"ProbeEventName", b"ProbeReceiverUrl",
            b"TM Webhooks (Development)", b"TM Webhooks diagnostics",
        )):
            sys.exit(f"Development code in {name}")

print(f"Verified {len(expected)} production files")
