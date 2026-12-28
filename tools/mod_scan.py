#!/usr/bin/env python3
"""Check the mods installed in a Horizon instance. Reads files only and never runs a mod.

Compares every package with the registry index the launcher keeps, and reads the code of native
mods, which run outside Horizon's sandbox. A text search finds careless or open risks, not hidden ones.
"""

import argparse
import hashlib
import io
import json
import re
import shutil
import subprocess
import sys
import tempfile
import tomllib
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
REVIEWED = ROOT / "tools/mod-scan.toml"
RELEASE = ROOT / "release/release.toml"
FOLDERS = ("horizon-mods", "horizon-native-mods")
# What a game mod has no need for outside the mod API.
RISKS = {
    "grouped import": r"\bstd::\{[^}]*\b(net|process|fs|env)\b",
    "network": r"std::net|\b(Tcp|Udp)(Stream|Listener|Socket)\b|\b(reqwest|ureq|hyper|curl)::",
    "programs": r"std::process|process::Command",
    "files": r"std::fs|\bfs::(read|write|remove|create|copy|rename)|\bFile::(open|create)\b",
    "environment": r"std::env|\benv::var",
    "linked code": r"#\[(link|no_mangle|unsafe\(no_mangle)|\bglobal_asm!",
    "code from another file type": r"(\binclude!\s*\(\s*|#\[path\s*=\s*)\"(?![^\"]*\.rs\")",
    "encoded data": r"\"[A-Za-z0-9+/=]{200,}\"",
    "invisible characters": "[\u200b-\u200f\u202a-\u202e\u2060-\u2069]",
    "unsafe code": r"\bunsafe\s*(\{|fn|impl|extern)|extern\s+\"C\"|\b(libloading|dlopen|transmute)\b|\basm!",
}


# The first bytes of macOS, Linux and Windows programs, static libraries and scripts.
PROGRAMS = (b"\xcf\xfa\xed\xfe", b"\xca\xfe\xba\xbe", b"\x7fELF", b"MZ", b"!<arch>", b"#!")


def leb(data, at):
    value = shift = 0
    while True:
        byte = data[at]
        at += 1
        value |= (byte & 127) << shift
        shift += 7
        if byte < 128:
            return value, at


def wasm_imports(data):
    """The modules a WebAssembly file imports from: all that it can reach."""
    if data[:4] != b"\0asm":
        raise ValueError("mod.wasm is not WebAssembly")
    at, found = 8, set()
    while at < len(data):
        section = data[at]
        size, at = leb(data, at + 1)
        end = at + size
        if section == 2:
            count, at = leb(data, at)
            for _ in range(count):
                length, at = leb(data, at)
                found.add(data[at : at + length].decode())
                at += length
                length, at = leb(data, at)
                at += length
                kind = data[at]
                at += 1
                if kind == 0:
                    _, at = leb(data, at)
                elif kind == 3:
                    at += 2
                elif kind == 4:
                    _, at = leb(data, at + 1)
                else:
                    at += kind == 1
                    flags, at = leb(data, at)
                    _, at = leb(data, at)
                    if flags & 1:
                        _, at = leb(data, at)
        at = end
    return found


def risks(package):
    found = []
    for name in package.namelist():
        with package.open(name) as file:
            if file.read(8).startswith(PROGRAMS) and not name.endswith(".rs"):
                found.append(f"contains a program or script: {name}")
        if Path(name).name == "build.rs":
            found.append(f"build script {name} runs during the build")
        if not name.endswith(".rs"):
            continue
        # Unit tests count too: skipping them would give code a place to hide.
        for number, line in enumerate(package.read(name).decode(errors="replace").splitlines(), 1):
            if line.lstrip().startswith("//"):
                continue
            if len(line) > 5000:
                found.append(f"very long line: {name}:{number}")
            for risk, pattern in RISKS.items():
                if re.search(pattern, line):
                    found.append(f"{risk}: {name}:{number}: {line.strip()[:100]}")
    cargo = tomllib.loads(package.read("Cargo.toml").decode()) if "Cargo.toml" in package.namelist() else {}
    for table in ("dependencies", "build-dependencies"):
        found += [f"dependency {name}" for name in cargo.get(table, {}) if name not in ("horizon-mod-api", "log")]
    return found


def vulnerabilities(lock):
    """Known vulnerabilities of the locked crates. Sends only public crate names to osv.dev."""
    if not shutil.which("osv-scanner"):
        return None
    with tempfile.TemporaryDirectory() as folder:
        path = Path(folder) / "Cargo.lock"
        path.write_bytes(lock)
        command = ["osv-scanner", "scan", "source", "--format", "json", "--lockfile", str(path)]
        try:
            run = subprocess.run(command, capture_output=True, text=True, timeout=60, check=False)
        except subprocess.TimeoutExpired:
            return None
    if run.returncode not in (0, 1):
        return [] if "No package sources found" in run.stderr else None
    found = set()
    for result in json.loads(run.stdout).get("results") or []:
        for package in result["packages"]:
            for item in package.get("vulnerabilities", []):
                found.add(f"{item['id']} in {package['package']['name']} {package['package']['version']}")
    return sorted(found)


def scan(data, index, reviewed, own=(), accepted=(), known=vulnerabilities):
    """One package: its id, a one-line description, problems and notes."""
    package = zipfile.ZipFile(io.BytesIO(data))
    names = package.namelist()
    manifest = tomllib.loads(package.read("horizon-mod.toml").decode())
    mod, digest = manifest["id"], hashlib.sha256(data).hexdigest()
    problems, notes = [], []

    project = next((p for p in index["projects"] if p["id"] == mod), None)
    versions = project["versions"] if project else []
    if any(v["file"]["sha256"] == digest for v in versions):
        origin = "registry"
        if versions[0]["file"]["sha256"] != digest:
            notes.append(f"registry has {versions[0]['version']} for {versions[0].get('game', 'an unknown game')}")
    elif mod in own:
        origin = "built here"
    elif digest in reviewed:
        origin = "reviewed build"
        notes.append(reviewed[digest])
    else:
        origin = "unknown origin"
        problems.append("differs from every registry build" if project else "is not in the registry")
    for entry in index.get("revoked", []):
        if entry["id"] == mod and entry.get("sha256", digest) == digest:
            problems.append(f"revoked by the registry: {entry['reason']}")

    extra = [c for c in manifest.get("capabilities", []) if c != "registries"]
    if extra:
        problems.append(f"asks for {', '.join(extra)}")
    if "mod.wasm" not in names:
        found = risks(package)
        source = any(name.endswith(".rs") for name in names)
        # Horizon's content packages declare neither a native entry nor a WASM module.
        content = (
            origin == "registry" and project.get("kind") == "mod"
            and not source and "native" not in manifest and "wasm" not in manifest
            and "Cargo.toml" not in names
            and any(name.startswith(("data/", "assets/")) for name in names)
        )
        kind = "content only" if content else "native, full access"
        if not content and not source:
            problems.append("native without source")
        if found and reviewed.get(digest) is None:
            problems += found
        elif found and origin == "registry":
            notes.append(f"{len(found)} findings reviewed: {reviewed[digest]}")
    else:
        kind = "sandboxed"
        if "native" in manifest:
            problems.append("declares both native code and WebAssembly")
        for module in sorted(wasm_imports(package.read("mod.wasm"))):
            if module.startswith("wasi"):
                problems.append(f"imports system functions from {module}")
    if "Cargo.lock" in names:
        vulnerable = known(package.read("Cargo.lock"))
        if vulnerable is None:
            notes.append("known vulnerabilities not checked")
        else:
            problems += [v for v in vulnerable if v.split()[0] not in accepted]
    return mod, f"{manifest.get('version', '?')}, {kind}, {origin}", problems, notes


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("instance", type=Path, help="the game folder of an instance (horizon-launcher instance list)")
    args = parser.parse_args()
    # The launcher refreshes the index of the instance it works on. All of them list the same registry.
    indexes = [json.loads(f.read_text()) for f in args.instance.parent.glob("*/mod-browser/horizon-index.json")]
    if not indexes:
        sys.exit("No registry index beside this instance. Install or update a registry mod first.")
    index = max(indexes, key=lambda i: i["generated"])
    decisions = tomllib.loads(REVIEWED.read_text())
    pins = tomllib.loads(RELEASE.read_text())["guest"]["mods"]
    reviewed = {m["sha256"]: "pinned in release.toml" for m in pins}
    for mod in decisions.get("reviewed", []):
        reviewed[mod["sha256"]] = mod["note"]
        for digest in mod.get("previous", []):
            reviewed[digest] = "Previous local build. Rebuild from the pinned registry archive."
    accepted = {a["id"] for a in decisions.get("accepted", [])}
    own = {p.parent.name for p in ROOT.glob("mods/*/Cargo.toml")} | {"sky_trees"}
    files = [f for folder in FOLDERS for f in sorted((args.instance / folder).glob("*.hmod"))]
    print(f"{len(files)} mods, registry index of {index['generated'][:10]}")
    failed = 0
    for path in files:
        try:
            mod, about, problems, notes = scan(path.read_bytes(), index, reviewed, own, accepted)
        except (KeyError, ValueError, IndexError, zipfile.BadZipFile) as error:
            mod, about, problems, notes = path.name, "unreadable", [str(error)], []
        failed += bool(problems)
        print(f"{'FAIL' if problems else 'ok  '} {mod} ({about})")
        for line in problems[:12]:
            print(f"       ! {line}")
        if len(problems) > 12:
            print(f"       ! and {len(problems) - 12} more")
        for line in notes:
            print(f"       - {line}")
    if failed:
        sys.exit(f"{failed} mods need a look. Record a reviewed package in {REVIEWED.relative_to(ROOT)}.")


if __name__ == "__main__":
    main()
