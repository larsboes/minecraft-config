#!/usr/bin/env python3
"""Pack one world's private additions as a datapack that loads on top of a public release.

Usage: HORIZON_TRAVEL_FILE=... MINECRAFT_26_4_1_JAR=... tools/world-pack.py OUT.zip

Runs the utility and forever_loot generators in a temporary copy of the tracked files. The ZIP
holds only what they change, as the pack forever_world. The same inputs give the same file.
The result contains coordinates and game data. Keep it out of this repository.
"""

import json
import os
import subprocess
import sys
import tempfile
import zipfile
from pathlib import Path

from release import ROOT, git, write

PACKS = ("utility", "forever_loot")
NAME = "forever_world"


def world_files():
    """{data/...: bytes} that the private inputs add to or change in the tracked packs."""
    listing = git("ls-files", "-z", "datapacks/lib", *(f"datapacks/packs/{p}" for p in PACKS))
    tracked = {p: (ROOT / p).read_bytes() for p in listing.decode().split("\0") if p}
    files = {}
    with tempfile.TemporaryDirectory() as tmp:
        for path, data in tracked.items():
            (Path(tmp) / path).parent.mkdir(parents=True, exist_ok=True)
            (Path(tmp) / path).write_bytes(data)
        for pack in PACKS:
            folder = Path(tmp) / "datapacks/packs" / pack
            subprocess.run(["bun", "generate.ts"], cwd=folder, check=True, stdout=sys.stderr)
            for file in sorted((folder / "data").rglob("*")):
                rel = file.relative_to(folder).as_posix()
                if not file.is_file() or tracked.get(f"datapacks/packs/{pack}/{rel}") == file.read_bytes():
                    continue
                if rel in files:
                    raise ValueError(f"Two packs write {rel}")
                files[rel] = file.read_bytes()
    return files


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    if not os.environ.get("HORIZON_TRAVEL_FILE") and not os.environ.get("MINECRAFT_26_4_1_JAR"):
        sys.exit("Set HORIZON_TRAVEL_FILE, MINECRAFT_26_4_1_JAR or both.")
    files = world_files()
    if not files:
        sys.exit("The inputs change nothing.")
    meta = json.loads((ROOT / "datapacks/packs/forever_loot/pack.mcmeta").read_text())
    meta["pack"]["description"] = "Forever World: this world's destinations and chest loot"
    with zipfile.ZipFile(sys.argv[1], "w") as archive:
        write(archive, f"{NAME}/pack.mcmeta", json.dumps(meta, indent=2) + "\n")
        for path, data in sorted(files.items()):
            write(archive, f"{NAME}/{path}", data)
    print(f"{NAME}: {len(files)} files")


if __name__ == "__main__":
    main()
