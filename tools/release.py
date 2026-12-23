# /// script
# requires-python = ">=3.11"
# ///
"""Build and publish Forever releases. What a release ships is in release/release.toml.

  build VERSION    build the assets into .local/release/VERSION (or --out)
  publish VERSION  CI: package the tagged commit with its verified mod artifact and create a draft
  attach VERSION   host: add the guest ZIP to the draft, then publish it
  check            the gate: config matches the mods, and two builds are identical
  mod ID           build one of our mods for development (the mod's build.sh)
  mods             build our mods from clean and compare them with their pins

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
import tempfile
import tomllib
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CONFIG = ROOT / "release/release.toml"
VERSION = re.compile(r"v\d{4}\.(0[1-9]|1[0-2])\.(0[1-9]|[12]\d|3[01])(\.[1-9]\d*)?")
EPOCH = (1980, 1, 1, 0, 0, 0)
BUILD_FILES = ("Cargo.toml", "Cargo.lock", "horizon-mod.toml", "README.md")
# Our mods build in this fixed folder. Cargo puts the absolute path of the Horizon SDK crates
# into their symbol names, so a build in another folder gives another mod.wasm
# (docs/releases.md#reproducible-mod-builds). macOS resolves /tmp to /private/tmp.
STAGE = Path("/tmp/forever-mods")
TOOL = "https://github.com/horizon-rust/horizon"
sys.path.insert(0, str(ROOT / "client-packs"))
import forever_nature

# Release assets and what each one is. The release notes list them in this order.
ASSETS = {
    "forever-datapacks-{v}.zip": "The datapacks. Extract into the world's datapacks/ folder.",
    forever_nature.PACK: "Forever Nature resource pack. Put it in resourcepacks/.",
    forever_nature.SHADER: "Forever Woods shader (modified Softlight 2.3.2). Put it in shaderpacks/.",
    "sack_ui.hmod": "Sack UI mod. Put it in horizon-mods/.",
    "village_ui.hmod": "Village UI mod. Put it in horizon-mods/.",
    "Forever-guest-{v}.zip": "Guest profile: drag it onto the Horizon launcher to join the server.",
    "manifest.json": "Versions, commit and the SHA-256 of every asset.",
}


def git(*args):
    return subprocess.run(
        ["git", "-C", str(ROOT), *args], check=True, capture_output=True
    ).stdout


def config():
    return tomllib.loads(CONFIG.read_text())


def asset_names(version):
    return [name.format(v=version) for name in ASSETS]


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


def client_packs(out, softlight):
    with zipfile.ZipFile(out / forever_nature.PACK, "w") as archive:
        forever_nature.nature(archive)
    if softlight:
        with zipfile.ZipFile(out / forever_nature.SHADER, "w") as archive:
            forever_nature.shader(softlight, archive)


def fetch_softlight(source, dest):
    """Download the Softlight archive from its GitHub release with gh, which reads system certificates."""
    gh(
        "release",
        "download",
        source["tag"],
        "--repo",
        source["repo"],
        "--pattern",
        source["asset"],
        "--output",
        str(dest),
    )
    if sha256(dest) != forever_nature.SOFTLIGHT:
        raise ValueError(
            f"{source['asset']} is not the Softlight archive forever_nature.py expects"
        )
    return dest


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
        if manifest["id"] != name or manifest.get("side") != "both":
            raise ValueError(f"{name}.hmod is not the both-side mod {name}")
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


def own_mods(cfg):
    return [mod for mod in cfg["guest"]["mods"] if "source" in mod]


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


def build_mod(mod, clean, *, test=True):
    """Build one of our mods in STAGE from its working-tree files and return the package.
    Also copy it to <source>/target/horizon-mod/ and the copied files into <source>."""
    source = ROOT / mod["source"]
    stage = STAGE / mod["id"]
    stage.mkdir(parents=True, exist_ok=True)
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
            path.removeprefix(mod["source"] + "/"): ROOT / path
            for path in listing.decode().split("\0")
            if path and (ROOT / path).is_file()
        }
        files |= {dest: ROOT / origin for dest, origin in mod.get("copied", {}).items()}
        for name, origin in files.items():
            (stage / name).parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(origin, stage / name)
        subprocess.run(
            ["cargo", "horizon-mod", "build", "--wasm"], cwd=stage, check=True
        )
        # The SDK and generated table live together only in this locked workspace.
        if test:
            subprocess.run(["cargo", "test", "--locked"], cwd=stage, check=True)
        package = (stage / "target/horizon-mod" / f"{mod['id']}.hmod").read_bytes()
    for dest, origin in mod.get("copied", {}).items():
        shutil.copyfile(ROOT / origin, source / dest)
    (source / "target/horizon-mod").mkdir(parents=True, exist_ok=True)
    (source / "target/horizon-mod" / f"{mod['id']}.hmod").write_bytes(package)
    return package


def build_mods(twice=False, out=None):
    """Build missing CI packages, or build all from clean for local and repeat runs."""
    cfg = config()
    check_tool(cfg)
    packages = {}
    for mod in own_mods(cfg):
        if out and not twice:
            path = out / f"{mod['id']}.hmod"
            if path.is_file():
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
        package = build_mod(mod, clean=True)
        if twice and build_mod(mod, clean=True, test=False) != package:
            raise ValueError(f"Two clean builds of {mod['id']} differ")
        packages[mod["id"]] = package
        if out:
            out.mkdir(parents=True, exist_ok=True)
            (out / f"{mod['id']}.hmod").write_bytes(package)
    return packages


def mods(out, version, mods_dir, commit):
    """Write our own mods and the guest ZIP from the pinned builds. Our mods come from out when
    CI built them there, else from mods_dir."""
    cfg = config()
    guest = {}
    for mod in cfg["guest"]["mods"]:
        name = f"{mod['id']}.hmod"
        ci = "source" in mod and (out / name).is_file()
        package = (out / name if ci else mods_dir / name).read_bytes()
        check_mod(package, mod, commit, cfg)
        guest[mod["id"]] = package
        if "source" in mod:
            (out / f"{mod['id']}.hmod").write_bytes(package)
    names = sorted(guest)
    with zipfile.ZipFile(out / f"Forever-guest-{version}.zip", "w") as archive:
        for name in names:
            write(archive, f"horizon-mods/{name}.hmod", guest[name])
        write(archive, "horizon-mods.txt", "".join(f"mod.{n}:true\n" for n in names))
        write(archive, "NOTICES.txt", (ROOT / cfg["guest"]["notices"]).read_bytes())


def sha256(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def finish(out, version, manifest):
    """Record every asset in out in manifest.json and SHA256SUMS."""
    names = [n for n in asset_names(version) if n != "manifest.json"]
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


def build(version, out, softlight=None, mods_dir=None):
    cfg = config()
    out.mkdir(parents=True)
    commit = git("rev-parse", "HEAD").decode().strip()
    packs = datapacks(out / f"forever-datapacks-{version}.zip")
    client_packs(out, softlight)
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


def notes(manifest, url):
    present = {a["name"] for a in manifest["assets"]} | {"manifest.json"}
    lines = [
        f"Minecraft Java {manifest['minecraft']} on Horizon `{manifest['horizon']['tag']}`.",
        "Use exactly this Horizon build. A newer build cannot open the world again.",
        "",
        f"Install: {url}/blob/{manifest['version']}/README.md#install",
        "",
        "| Asset | What |",
        "| --- | --- |",
    ]
    for template, what in ASSETS.items():
        name = template.format(v=manifest["version"])
        if name in present:
            lines.append(f"| `{name}` | {what} |")
    missing = [n for n in asset_names(manifest["version"]) if n not in present]
    if missing:
        lines += ["", "Draft: the host still attaches " + ", ".join(missing) + "."]
    lines += ["", "Check downloads with `shasum -a 256 -c SHA256SUMS`.", ""]
    return "\n".join(lines)


def gh(*args, capture=False):
    result = subprocess.run(["gh", *args], check=True, capture_output=capture, cwd=ROOT)
    return result.stdout.decode() if capture else None


def verified_mods(folder, commit):
    """Check pins and embedded source even on a cache hit or artifact download."""
    cfg = config()
    packages = {
        mod["id"]: (folder / f"{mod['id']}.hmod").read_bytes() for mod in own_mods(cfg)
    }
    report_mods(packages)
    for mod in own_mods(cfg):
        check_mod(packages[mod["id"]], mod, commit, cfg)
    return packages


def release_mods(commit):
    """Only promote a successful main build of the exact tag target."""
    runs = json.loads(
        gh(
            "run",
            "list",
            "--workflow",
            "mods.yml",
            "--branch",
            "main",
            "--commit",
            commit,
            "--status",
            "success",
            "--json",
            "databaseId,attempt,event,headSha,headBranch,conclusion",
            capture=True,
        )
    )
    for run in runs:
        if (
            run["event"] not in ("push", "workflow_dispatch")
            or run["headBranch"] != "main"
            or run["headSha"] != commit
            or run["conclusion"] != "success"
        ):
            continue
        with tempfile.TemporaryDirectory() as tmp:
            print(f"Checking UI mods from run {run['databaseId']} for {commit}")
            gh(
                "run",
                "download",
                str(run["databaseId"]),
                "--name",
                f"forever-ui-{run['attempt']}",
                "--dir",
                tmp,
            )
            return verified_mods(Path(tmp), commit)
    raise ValueError(f"No successful mods build on main for {commit}")


def publish(version):
    if git("status", "--porcelain", "--untracked-files=no").strip():
        raise ValueError(
            "The working tree has changes. Publish from the tagged commit."
        )
    head = git("rev-parse", "HEAD").decode().strip()
    tagged = git("rev-list", "-n", "1", version).decode().strip()
    if head != tagged:
        raise ValueError(f"HEAD is not the commit of tag {version}")
    packages = release_mods(head)
    out = ROOT / ".local/release" / version
    with tempfile.TemporaryDirectory() as tmp:
        softlight = fetch_softlight(
            config()["softlight"], Path(tmp) / "softlight.hshader"
        )
        manifest = build(version, out, softlight)
    for name, package in packages.items():
        (out / f"{name}.hmod").write_bytes(package)
    finish(out, version, manifest)
    url = gh("repo", "view", "--json", "url", "--jq", ".url", capture=True).strip()
    files = [str(out / a["name"]) for a in manifest["assets"]]
    files += [str(out / "manifest.json"), str(out / "SHA256SUMS")]
    gh(
        "release",
        "create",
        version,
        "--draft",
        "--verify-tag",
        "--title",
        f"Forever {version}",
        "--notes",
        notes(manifest, url),
        *files,
    )


def attach(version, mods_dir):
    with tempfile.TemporaryDirectory() as tmp:
        out = Path(tmp)
        gh("release", "download", version, "--dir", tmp, "--pattern", "*")
        manifest = json.loads((out / "manifest.json").read_text())
        for asset in manifest["assets"]:
            if sha256(out / asset["name"]) != asset["sha256"]:
                raise ValueError(
                    f"{asset['name']} on the release does not match its manifest"
                )
        mods(out, version, mods_dir, manifest["commit"])
        finish(out, version, manifest)
        new = [f"Forever-guest-{version}.zip"]
        gh(
            "release",
            "upload",
            version,
            "--clobber",
            *[str(out / n) for n in new + ["manifest.json", "SHA256SUMS"]],
        )
        url = gh("repo", "view", "--json", "url", "--jq", ".url", capture=True).strip()
        gh("release", "edit", version, "--draft=false", "--notes", notes(manifest, url))
    print(f"Published {version}.")


def check():
    cfg = config()
    for mod in (m for m in cfg["guest"]["mods"] if "source" in m):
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
        f"{len(first['assets'])} assets without Softlight and mods."
    )


def report_mods(packages):
    """Print each build's SHA-256 and fail if one is not its pin."""
    cfg = config()
    pins = {mod["id"]: mod["sha256"] for mod in own_mods(cfg)}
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


def default_mods_dir():
    if sys.platform == "darwin":
        home = Path.home() / "Library/Application Support/horizon"
    else:
        home = (
            Path(os.environ.get("XDG_DATA_HOME", Path.home() / ".local/share"))
            / "horizon"
        )
    return Path(os.environ.get("HORIZON_GAME_HOME", home)) / "horizon-mods"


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
        "--softlight",
        type=Path,
        help="the Softlight 2.3.2 archive; without it, no shader",
    )
    b.add_argument(
        "--mods",
        type=Path,
        help="folder with the pinned .hmod builds; without it, no mods",
    )
    p = sub.add_parser("publish", help="CI: create the draft release for a tag")
    p.add_argument("version", type=checked_version)
    a = sub.add_parser("attach", help="host: add mods and guest ZIP, then publish")
    a.add_argument("version", type=checked_version)
    a.add_argument(
        "--mods",
        type=Path,
        default=default_mods_dir(),
        help="default: Horizon's horizon-mods/",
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
    verify = sub.add_parser("verify-mods", help="verify the CI candidates against HEAD")
    verify.add_argument("folder", type=Path)
    args = parser.parse_args()
    if args.command in ("publish", "attach"):
        visibility = gh(
            "repo", "view", "--json", "visibility", "--jq", ".visibility", capture=True
        )
        if visibility.strip() != "PRIVATE":
            parser.error("Guest builds can only be published to a private repository.")
    if args.command == "build":
        out = args.out or ROOT / ".local/release" / args.version
        manifest = build(args.version, out, args.softlight, args.mods)
        print(f"Built {len(manifest['assets'])} assets in {out}")
    elif args.command == "publish":
        publish(args.version)
    elif args.command == "attach":
        attach(args.version, args.mods)
    elif args.command == "mod":
        cfg = config()
        check_tool(cfg)
        mod = next(m for m in own_mods(cfg) if m["id"] == args.id)
        build_mod(mod, clean=False)
        print(f"Built {mod['source']}/target/horizon-mod/{args.id}.hmod")
    elif args.command in ("mods", "ci-mods"):
        packages = build_mods(args.twice, getattr(args, "out", None))
        if args.twice:
            print("Two clean builds of each mod are identical.")
        if args.command == "mods":
            report_mods(packages)
    elif args.command == "verify-mods":
        verified_mods(args.folder, "HEAD")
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
