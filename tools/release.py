# /// script
# requires-python = ">=3.11"
# ///
"""Build Forever assets, locally or in the release workflow. See release/release.toml for the pinned inputs.

Versions are CalVer tags: vYYYY.MM.DD, and vYYYY.MM.DD.N for a second release on one day.
"""

import argparse
import fcntl
import hashlib
import io
import json
import os
import re
import shutil
import subprocess
import sys
import tarfile
import tempfile
import tomllib
import urllib.request
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CONFIG = ROOT / "release/release.toml"
VERSION = re.compile(r"v\d{4}\.(0[1-9]|1[0-2])\.(0[1-9]|[12]\d|3[01])(\.[1-9]\d*)?")
EPOCH = (1980, 1, 1, 0, 0, 0)
BUILD_FILES = ("Cargo.toml", "Cargo.lock", "horizon-mod.toml", "README.md", "LICENSE")
# Our mods build in this fixed folder. Cargo puts the absolute path of the Horizon SDK crates
# into their symbol names, so a build in another folder gives another mod.wasm
# (docs/releases.md#reproducible-mod-builds). macOS resolves /tmp to /private/tmp.
STAGE = Path("/tmp/forever-mods")
TOOL = "https://github.com/horizon-rust/horizon"
sys.path.insert(0, str(ROOT / "client-packs"))
import forever_nature

THIRD_PARTY = "THIRD_PARTY_LICENSES.txt"
# {SHA-256 of a .hmod: linked_crates() of its build}. It lets a release reuse a finished build.
MOD_LICENCES = "mod-licences.json"
REPO = "larsboes/minecraft-config"
# Stable manifest order, independent of the order in which the assets were built.
ASSETS = (
    "forever-datapacks-{v}.zip",
    forever_nature.PACK,
    forever_nature.SHADER,
    "sack_ui.hmod",
    "village_ui.hmod",
    "forever_ui.hmod",
    "steady_scroll.hmod",
    "Forever-guest-{v}.zip",
    "LICENSE",
    THIRD_PARTY,
    MOD_LICENCES,
)
# What the mods link statically besides the crates in their Cargo.lock.
RUNTIME = """Rust standard library, https://github.com/rust-lang/rust
Licence: MIT OR Apache-2.0. Used under Apache-2.0, text below.

wasi-libc, https://github.com/WebAssembly/wasi-libc
Licence: Apache-2.0 WITH LLVM-exception OR Apache-2.0 OR MIT. Used under Apache-2.0, text below.
It contains parts of musl:

"""


def git(*args):
    return subprocess.run(
        ["git", "-C", str(ROOT), *args], check=True, capture_output=True
    ).stdout


def config():
    return tomllib.loads(CONFIG.read_text())


def checked_version(value):
    if not VERSION.fullmatch(value):
        raise argparse.ArgumentTypeError(
            f"{value!r} is not vYYYY.MM.DD or vYYYY.MM.DD.N"
        )
    return value


def write(archive, path, data, mode=0o644):
    info = zipfile.ZipInfo(path, EPOCH)
    info.external_attr = mode << 16
    info.compress_type = zipfile.ZIP_DEFLATED
    archive.writestr(info, data, compresslevel=9)


def datapacks(dest):
    """Zip each tracked pack.mcmeta and data/ file, sorted, with fixed dates and modes."""
    files = sorted(
        path
        for path in git("ls-files", "-z", "datapacks/packs").decode().split("\0")
        if re.fullmatch(r"datapacks/packs/[a-z0-9_]+/(pack\.mcmeta|data/.+)", path)
    )
    with zipfile.ZipFile(dest, "w") as out:
        for path in files:
            write(
                out, path.removeprefix("datapacks/packs/"), (ROOT / path).read_bytes()
            )
    return sorted({path.split("/")[2] for path in files})


def client_packs(out):
    with zipfile.ZipFile(out / forever_nature.PACK, "w") as archive:
        forever_nature.nature(archive)
    with zipfile.ZipFile(out / forever_nature.SHADER, "w") as archive:
        forever_nature.shader(archive)


def built_manifest(archive, name):
    """The packaged horizon-mod.toml without the [wasm] table the build appends, which must
    name the packaged mod.wasm."""
    text = archive.read("horizon-mod.toml").decode()
    source, table, _ = text.partition("\n[wasm]\n")
    wasm = tomllib.loads(text).get("wasm", {})
    if (
        not table
        or wasm.get("sha512") != hashlib.sha512(archive.read("mod.wasm")).hexdigest()
    ):
        raise ValueError(
            f"{name}.hmod: [wasm] in horizon-mod.toml does not match mod.wasm"
        )
    return (source.rstrip("\n") + "\n").encode()


def check_mod(package, mod, commit, cfg):
    """Fail unless the package is the pinned build for the pinned SDK, with tagged source."""
    name = mod["id"]
    if hashlib.sha256(package).hexdigest() != mod["sha256"]:
        raise ValueError(f"{name}.hmod is not the pinned build (release/release.toml)")
    with zipfile.ZipFile(io.BytesIO(package)) as archive:
        manifest = tomllib.loads(archive.read("horizon-mod.toml").decode())
        cargo = tomllib.loads(archive.read("Cargo.toml").decode())
        side = mod.get("side", "both")
        if manifest["id"] != name or manifest.get("side") != side:
            raise ValueError(f"{name}.hmod is not the {side}-side mod {name}")
        if cargo["package"]["metadata"]["horizon"]["sdk"] != cfg["horizon"]["commit"]:
            raise ValueError(f"{name}.hmod is built for another Horizon SDK")
        if "source" not in mod:
            return
        copied = mod.get("copied", {})
        listing = git(
            "ls-tree", "-r", "-z", "--name-only", commit, f"{mod['source']}/src"
        )
        tracked = {
            path.removeprefix(mod["source"] + "/")
            for path in listing.decode().split("\0")
            if path
        }
        packaged = {p for p in archive.namelist() if p.startswith("src/")}
        if packaged != tracked | set(copied):
            raise ValueError(f"{name}.hmod has other src/ files than {mod['source']}")
        packaged |= set(BUILD_FILES)
        for path in sorted(packaged):
            origin = copied.get(path, f"{mod['source']}/{path}")
            data = (
                built_manifest(archive, name)
                if path == "horizon-mod.toml"
                else archive.read(path)
            )
            if data != git("show", f"{commit}:{origin}"):
                raise ValueError(
                    f"{name}.hmod {path} differs from {origin} at {commit[:12]}"
                )


def guest_mods(cfg):
    return cfg["guest"]["mods"]


def released_mods(cfg):
    """Every pinned mod. Client-only mods are single files, never in the guest ZIP."""
    return guest_mods(cfg) + cfg.get("client", {}).get("mods", [])


def own_mods(cfg):
    return [mod for mod in released_mods(cfg) if "source" in mod]


def check_tool(cfg):
    """Fail unless cargo-horizon-mod is the pinned commit: it sets the compiler flags."""
    rev = cfg["horizon"]["tool"]
    listing = subprocess.run(
        ["cargo", "install", "--list"], check=True, capture_output=True, text=True
    ).stdout
    # `--rev` installs list the source as TOOL?rev=<rev>#<short rev>.
    found = re.search(
        rf"^cargo-horizon-mod v\S+ \({re.escape(TOOL)}(\?\S*)?#([0-9a-f]+)\):",
        listing,
        re.MULTILINE,
    )
    if not found or not rev.startswith(found.group(2)):
        installed = found.group(0) if found else "not installed"
        raise ValueError(
            f"cargo-horizon-mod is not {rev[:8]} ({installed}): "
            f"cargo install --locked --git {TOOL} --rev {rev} cargo-horizon-mod"
        )


def upstream_files(mod, cfg):
    """{path: bytes} of an outside mod at its pinned commit, moved to our Horizon SDK."""
    up = mod["upstream"]
    url = f"https://codeload.github.com/{up['repo']}/tar.gz/{up['commit']}"
    with urllib.request.urlopen(url, timeout=60) as reply:
        data = reply.read()
    prefix = f"{up['path']}/" if up.get("path") else ""
    files = {}
    with tarfile.open(fileobj=io.BytesIO(data)) as archive:
        for member in archive.getmembers():
            path = member.name.partition("/")[2]
            if not member.isfile() or ".." in path.split("/"):
                continue
            if path.startswith(prefix):
                files[path.removeprefix(prefix)] = archive.extractfile(member).read()
            elif path == "LICENSE":
                files.setdefault("LICENSE", archive.extractfile(member).read())
    cargo, count = re.subn(
        rb'(?m)^sdk = "[0-9a-f]{40}"',
        f'sdk = "{cfg["horizon"]["commit"]}"'.encode(),
        files["Cargo.toml"],
    )
    if count != 1:
        raise ValueError(f"{mod['id']}: Cargo.toml has {count} SDK pins")
    files["Cargo.toml"] = cargo
    files["Cargo.lock"] = (ROOT / up["lock"]).read_bytes()
    return files


def own_files(mod):
    listing = git(
        "ls-files",
        "-z",
        "--cached",
        "--others",
        "--exclude-standard",
        "--",
        mod["source"],
    )
    files = {
        path.removeprefix(mod["source"] + "/"): (ROOT / path).read_bytes()
        for path in listing.decode().split("\0")
        if path and (ROOT / path).is_file()
    }
    for dest, origin in mod.get("copied", {}).items():
        files[dest] = (ROOT / origin).read_bytes()
    return files


def build_mod(mod, clean, *, test=True):
    """Build a mod in STAGE from our working tree or its upstream commit. Return the package.
    For our own mods, also copy it to <source>/target/horizon-mod/ and the copied files into
    <source>."""
    stage = STAGE / mod["id"]
    stage.mkdir(parents=True, exist_ok=True)
    files = own_files(mod) if "source" in mod else upstream_files(mod, config())
    with open(STAGE / f"{mod['id']}.lock", "w") as lock:
        fcntl.flock(lock, fcntl.LOCK_EX)
        # Keep the fetched SDK. Keep Cargo's target folder unless the build must be clean.
        keep = {".horizon"} if clean else {".horizon", "target"}
        for entry in stage.iterdir():
            if entry.name in keep:
                continue
            if entry.is_dir() and not entry.is_symlink():
                shutil.rmtree(entry)
            else:
                entry.unlink()
        for name, data in files.items():
            (stage / name).parent.mkdir(parents=True, exist_ok=True)
            (stage / name).write_bytes(data)
        subprocess.run(
            ["cargo", "horizon-mod", "build", "--wasm"], cwd=stage, check=True
        )
        # The SDK and generated table live together only in this locked workspace.
        if test and "source" in mod:
            subprocess.run(["cargo", "test", "--locked"], cwd=stage, check=True)
        package = (stage / "target/horizon-mod" / f"{mod['id']}.hmod").read_bytes()
    if "source" in mod:
        source = ROOT / mod["source"]
        for dest, origin in mod.get("copied", {}).items():
            shutil.copyfile(ROOT / origin, source / dest)
        (source / "target/horizon-mod").mkdir(parents=True, exist_ok=True)
        (source / "target/horizon-mod" / f"{mod['id']}.hmod").write_bytes(package)
    return package


def linked_crates(stage):
    """Every crate a built mod links: name, version, licence and its licence files."""
    meta = json.loads(
        subprocess.run(
            [
                *("cargo", "metadata", "--locked", "--format-version", "1"),
                *("--filter-platform", "wasm32-wasip1"),
            ],
            cwd=stage,
            check=True,
            capture_output=True,
        ).stdout
    )
    packages = {p["id"]: p for p in meta["packages"]}
    nodes = {n["id"]: n for n in meta["resolve"]["nodes"]}
    root = meta["resolve"]["root"]
    seen, todo, crates = set(), [root], {}
    while todo:
        key = todo.pop()
        if key in seen:
            continue
        seen.add(key)
        package = packages[key]
        # Macros run at build time. Nothing they link reaches mod.wasm.
        if any("proc-macro" in t["kind"] for t in package["targets"]):
            continue
        todo += [
            d["pkg"]
            for d in nodes[key]["deps"]
            if any(k["kind"] is None for k in d["dep_kinds"])
        ]
        if key == root:
            continue
        folder = Path(package["manifest_path"]).parent
        texts = {
            f.name: f.read_text(errors="replace")
            for f in sorted(folder.iterdir())
            if f.is_file()
            and f.name.upper().startswith(("LICEN", "COPYING", "NOTICE", "UNLICENSE"))
        }
        name = f"{package['name']} {package['version']}"
        crates[name] = (package["license"], package["repository"], texts)
    return crates


def mod_licences(folder):
    path = folder / MOD_LICENCES
    return json.loads(path.read_text()) if path.is_file() else {}


def third_party(cfg, folder):
    """The licence texts for everything the builds in folder link. Fail on a crate without one."""
    crates, known = {}, mod_licences(folder)
    for mod in released_mods(cfg):
        crates |= known[sha256(folder / f"{mod['id']}.hmod")]
    commit = cfg["horizon"]["commit"]
    rule = "=" * 78 + "\n"
    intro = f"""Licences of the code inside Forever's .hmod files

Horizon (LGPL-3.0-or-later), source: {TOOL}/tree/{commit}
Each .hmod holds its own source and Cargo.lock. To rebuild it, also against a changed Horizon:
https://github.com/larsboes/minecraft-config/blob/main/docs/releases.md#rebuild-a-mod
"""
    parts = [intro, RUNTIME + (ROOT / "release/licences/musl.txt").read_text()]
    for name, (licence, repository, texts) in sorted(crates.items()):
        text = f"{name}\nLicence: {licence}\n{repository or ''}\n"
        if name.startswith("horizon-"):
            text += "Part of Horizon, see the LGPL-3.0 and GPL-3.0 texts below.\n"
        elif texts:
            text += "".join(f"\n--- {n}\n{t.strip()}\n" for n, t in texts.items())
        elif licence and "Apache-2.0" in licence:
            text += "No licence file in the crate. Used under Apache-2.0, text below.\n"
        else:
            raise ValueError(f"{name} ({licence}) has no licence text")
        parts.append(text)
    for spdx in ("LGPL-3.0", "GPL-3.0", "Apache-2.0"):
        parts.append((ROOT / f"release/licences/{spdx}.txt").read_text())
    return rule.join(parts)


def fetch_builds(folder):
    """Yield folders with finished builds: the latest release, then recent runs of mods.yml."""
    release = folder / "release"
    command = ["gh", "release", "download", "--repo", REPO, "--dir", str(release)]
    for pattern in ("Forever-guest-*.zip", "*.hmod", MOD_LICENCES):
        command += ["--pattern", pattern]
    if subprocess.run(command, check=False).returncode == 0:
        for path in release.glob("Forever-guest-*.zip"):
            with zipfile.ZipFile(path) as archive:
                for name in archive.namelist():
                    if re.fullmatch(r"horizon-mods/[a-z_]+\.hmod", name):
                        (release / Path(name).name).write_bytes(archive.read(name))
        yield release
    listing = subprocess.run(
        [
            *("gh", "api", f"repos/{REPO}/actions/artifacts?name=mods&per_page=5"),
            *("--jq", ".artifacts[] | select(.expired | not) | .workflow_run.id"),
        ],
        check=False,
        capture_output=True,
        text=True,
    )
    for run in listing.stdout.split():
        found = folder / run
        command = ["gh", "run", "download", run, "--repo", REPO, "--name", "mods"]
        command += ["--dir", str(found)]
        if subprocess.run(command, check=False).returncode == 0:
            yield found


def reuse(out, sources):
    """Copy each finished build that equals its pin and HEAD's source. Return the missing mods."""
    cfg = config()
    missing = {mod["id"]: mod for mod in released_mods(cfg)}
    out.mkdir(parents=True, exist_ok=True)
    licences = {}
    for folder in sources:
        known = mod_licences(folder)
        for name, mod in list(missing.items()):
            path = folder / f"{name}.hmod"
            if not path.is_file() or mod["sha256"] not in known:
                continue
            package = path.read_bytes()
            try:
                check_mod(package, mod, "HEAD", cfg)
            except (ValueError, KeyError, zipfile.BadZipFile) as error:
                print(f"Not reused: {error}")
                continue
            (out / f"{name}.hmod").write_bytes(package)
            licences[mod["sha256"]] = known[mod["sha256"]]
            del missing[name]
            print(f"Reuse {name}.hmod from {folder.name}")
        if not missing:
            break
    (out / MOD_LICENCES).write_text(json.dumps(licences, sort_keys=True) + "\n")
    return sorted(missing)


def build_mods(twice=False, out=None, *, only=None):
    """Build the packages that out does not hold yet, or all without out."""
    cfg = config()
    packages = {}
    licences = mod_licences(out) if out else {}
    for mod in released_mods(cfg):
        if only is not None and mod["id"] != only:
            continue
        if out:
            path = out / f"{mod['id']}.hmod"
            if path.is_file() and sha256(path) in licences:
                cached = path.read_bytes()
                try:
                    check_mod(cached, mod, "HEAD", cfg)
                except (ValueError, KeyError, zipfile.BadZipFile) as error:
                    # An edited source can still have the previous build's pin.
                    print(f"Rebuilding {path.name}: {error}")
                else:
                    print(f"Reused {path.name}")
                    packages[mod["id"]] = cached
                    continue
        check_tool(cfg)
        print(f"Building {mod['id']} (clean, with tests for local mods)", flush=True)
        package = build_mod(mod, clean=True)
        if twice:
            print(f"Rebuilding {mod['id']} (clean, byte comparison)", flush=True)
            if build_mod(mod, clean=True, test=False) != package:
                raise ValueError(f"Two clean builds of {mod['id']} differ")
            print(f"Two clean builds of {mod['id']} are identical.", flush=True)
        packages[mod["id"]] = package
        if out:
            out.mkdir(parents=True, exist_ok=True)
            (out / f"{mod['id']}.hmod").write_bytes(package)
            licences[hashlib.sha256(package).hexdigest()] = linked_crates(
                STAGE / mod["id"]
            )
            (out / MOD_LICENCES).write_text(json.dumps(licences, sort_keys=True) + "\n")
    return packages


def assemble(parts, out):
    """Combine matrix outputs without letting one worker overwrite another's licences."""
    expected = {m["id"] for m in released_mods(config())}
    packages, licences = {}, {}
    # download-artifact extracts a single match directly into the destination.
    for folder in (parts, *sorted(parts.glob("*/"))):
        known = mod_licences(folder)
        for path in folder.glob("*.hmod"):
            if path.stem not in expected or path.stem in packages:
                raise ValueError(f"Unexpected or duplicate package: {path.name}")
            digest = sha256(path)
            if digest not in known:
                raise ValueError(f"Missing linked licences for {path.name}")
            packages[path.stem] = path
            licences[digest] = known[digest]
    missing = expected - packages.keys()
    if missing:
        raise ValueError(f"Missing packages: {', '.join(sorted(missing))}")
    out.mkdir(parents=True)
    for path in packages.values():
        shutil.copyfile(path, out / path.name)
    (out / MOD_LICENCES).write_text(json.dumps(licences, sort_keys=True) + "\n")


def mods(out, version, mods_dir, commit):
    """Verify local packages before including them in the release."""
    cfg = config()
    guest = {}
    guests = {mod["id"] for mod in guest_mods(cfg)}
    for mod in released_mods(cfg):
        name = f"{mod['id']}.hmod"
        package = (mods_dir / name).read_bytes()
        check_mod(package, mod, commit, cfg)
        if mod["id"] in guests:
            guest[mod["id"]] = package
        if "source" in mod:
            (out / f"{mod['id']}.hmod").write_bytes(package)
    names = sorted(guest)
    with zipfile.ZipFile(out / f"Forever-guest-{version}.zip", "w") as archive:
        for name in names:
            write(archive, f"horizon-mods/{name}.hmod", guest[name])
        write(archive, "horizon-mods.txt", "".join(f"mod.{n}:true\n" for n in names))
        write(archive, "NOTICES.txt", (ROOT / cfg["guest"]["notices"]).read_bytes())
        write(archive, THIRD_PARTY, (mods_dir / THIRD_PARTY).read_bytes())
    for name in (THIRD_PARTY, MOD_LICENCES):
        shutil.copyfile(mods_dir / name, out / name)


def sha256(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def finish(out, version, manifest):
    """Record every asset in out in manifest.json and SHA256SUMS."""
    names = [name.format(v=version) for name in ASSETS]
    manifest["assets"] = [
        {"name": n, "sha256": sha256(out / n), "size": (out / n).stat().st_size}
        for n in names
        if (out / n).exists()
    ]
    (out / "manifest.json").write_text(json.dumps(manifest, indent=2) + "\n")
    sums = [(sha256(out / a["name"]), a["name"]) for a in manifest["assets"]]
    sums.append((sha256(out / "manifest.json"), "manifest.json"))
    (out / "SHA256SUMS").write_text(
        "".join(f"{h}  {n}\n" for h, n in sorted(sums, key=lambda s: s[1]))
    )


def build(version, out, mods_dir=None):
    cfg = config()
    out.mkdir(parents=True)
    commit = git("rev-parse", "HEAD").decode().strip()
    packs = datapacks(out / f"forever-datapacks-{version}.zip")
    client_packs(out)
    shutil.copyfile(ROOT / "LICENSE", out / "LICENSE")
    if mods_dir:
        mods(out, version, mods_dir, commit)
    manifest = {
        "version": version,
        "commit": commit,
        "minecraft": cfg["horizon"]["minecraft"],
        "horizon": {"tag": cfg["horizon"]["tag"], "commit": cfg["horizon"]["commit"]},
        "datapacks": packs,
    }
    finish(out, version, manifest)
    return manifest


def verified_mods(folder, commit):
    """Check pins and embedded source even on a cache hit or artifact download."""
    cfg = config()
    packages = {
        mod["id"]: (folder / f"{mod['id']}.hmod").read_bytes()
        for mod in released_mods(cfg)
    }
    report_mods(packages)
    for mod in released_mods(cfg):
        check_mod(packages[mod["id"]], mod, commit, cfg)
    return packages


def check():
    cfg = config()
    for mod in own_mods(cfg):
        cargo = tomllib.loads((ROOT / mod["source"] / "Cargo.toml").read_text())
        if cargo["package"]["metadata"]["horizon"]["sdk"] != cfg["horizon"]["commit"]:
            raise ValueError(
                f"{mod['source']}/Cargo.toml pins another SDK than release.toml"
            )
        for origin in mod.get("copied", {}).values():
            if not (ROOT / origin).is_file():
                raise ValueError(f"{mod['id']}: {origin} does not exist")
    if not re.fullmatch(r"[0-9a-f]{40}", cfg["horizon"]["tool"]):
        raise ValueError("release.toml: horizon.tool is not a full commit")
    if not cfg["horizon"]["tag"].endswith(cfg["horizon"]["commit"][:7]):
        raise ValueError("release.toml: the Horizon tag and commit differ")
    if not (ROOT / cfg["guest"]["notices"]).is_file():
        raise ValueError("release.toml: the guest notices file does not exist")
    with tempfile.TemporaryDirectory() as tmp:
        first = build("v2000.01.01", Path(tmp) / "a")
        build("v2000.01.01", Path(tmp) / "b")
        a, b = ((Path(tmp) / d / "SHA256SUMS").read_text() for d in "ab")
        if a != b:
            raise ValueError(
                "Two release builds differ: the build is not deterministic"
            )
    print(
        f"Release build is deterministic: {len(first['datapacks'])} datapacks, "
        f"{len(first['assets'])} assets without mods."
    )


def report_mods(packages):
    """Print each build's SHA-256 and fail if one is not its pin."""
    cfg = config()
    pins = {mod["id"]: mod["sha256"] for mod in released_mods(cfg)}
    wrong = []
    for name, package in packages.items():
        digest = hashlib.sha256(package).hexdigest()
        pinned = digest == pins[name]
        print(f"{digest}  {name}.hmod  {'pinned' if pinned else 'NOT the pin'}")
        if not pinned:
            wrong.append(name)
    if wrong:
        raise ValueError(
            f"{', '.join(wrong)}: not the pin in release.toml. Only a build in {STAGE} "
            "on Linux reproduces the pins (docs/releases.md#reproducible-mod-builds)."
        )


def main():
    parser = argparse.ArgumentParser(
        description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter
    )
    sub = parser.add_subparsers(dest="command", required=True)
    b = sub.add_parser("build", help="build the assets locally")
    b.add_argument("version", type=checked_version)
    b.add_argument(
        "--out", type=Path, help="new folder (default .local/release/VERSION)"
    )
    b.add_argument(
        "--mods",
        type=Path,
        help="folder with the pinned .hmod builds; without it, no mods",
    )
    sub.add_parser("check", help="the gate's smoke test")
    m = sub.add_parser("mod", help="build one of our mods for development")
    m.add_argument("id", choices=[mod["id"] for mod in own_mods(config())])
    ms = sub.add_parser("mods", help="build our mods from clean, compare with the pins")
    ms.add_argument(
        "--twice", action="store_true", help="build each twice and fail if they differ"
    )
    ci = sub.add_parser("ci-mods", help="build CI candidates before checking pins")
    ci.add_argument("out", type=Path)
    ci.add_argument("--twice", action="store_true")
    ci.add_argument("--only", choices=[m["id"] for m in released_mods(config())])
    join = sub.add_parser("assemble", help="combine verified and newly built mod parts")
    join.add_argument("parts", type=Path)
    join.add_argument("out", type=Path)
    again = sub.add_parser(
        "reuse", help="before ci-mods: fetch finished builds that match the pins"
    )
    again.add_argument("folder", type=Path)
    again.add_argument("--rebuild", action="store_true", help="skip package reuse")
    third = sub.add_parser(
        "licences", help="after ci-mods: write the texts for all linked code"
    )
    third.add_argument("folder", type=Path)
    verify = sub.add_parser("verify-mods", help="verify the CI candidates against HEAD")
    verify.add_argument("folder", type=Path)
    args = parser.parse_args()
    if args.command == "build":
        out = args.out or ROOT / ".local/release" / args.version
        manifest = build(args.version, out, args.mods)
        print(f"Built {len(manifest['assets'])} assets in {out}")
    elif args.command == "mod":
        cfg = config()
        check_tool(cfg)
        mod = next(m for m in own_mods(cfg) if m["id"] == args.id)
        build_mod(mod, clean=False)
        print(f"Built {mod['source']}/target/horizon-mod/{args.id}.hmod")
    elif args.command in ("mods", "ci-mods"):
        packages = build_mods(
            args.twice, getattr(args, "out", None), only=getattr(args, "only", None)
        )
        if args.command == "mods":
            report_mods(packages)
    elif args.command == "assemble":
        assemble(args.parts, args.out)
    elif args.command == "verify-mods":
        verified_mods(args.folder, "HEAD")
    elif args.command == "reuse":
        with tempfile.TemporaryDirectory() as tmp:
            sources = () if args.rebuild else fetch_builds(Path(tmp))
            missing = reuse(args.folder, sources)
        print(f"To build: {', '.join(missing) or 'nothing'}")
        if output := os.environ.get("GITHUB_OUTPUT"):
            with open(output, "a") as file:
                file.write(f"build={' '.join(missing)}\n")
                file.write(f"matrix={json.dumps(missing)}\n")
                file.write(f"tool={config()['horizon']['tool']}\n")
    elif args.command == "licences":
        (args.folder / THIRD_PARTY).write_text(third_party(config(), args.folder))
    else:
        check()


if __name__ == "__main__":
    try:
        main()
    except (
        OSError,
        ValueError,
        KeyError,
        zipfile.BadZipFile,
        subprocess.CalledProcessError,
    ) as error:
        sys.exit(f"release: {error}")
