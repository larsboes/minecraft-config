"""Build the selected packs and screens. Run local tests without touching a player profile."""

import argparse
import hashlib
import json
import os
import subprocess
import sys
import zipfile
from pathlib import Path

import release
from release import ROOT

PACKS = ROOT / "datapacks/packs"
LOCAL = ROOT / ".local"
CHECKS = {
    "test-economy.ts": {"village_life"},
    "test-workforce.ts": {"village_life"},
    "test-quests.ts": {"forever_guide"},
    "test-sack-costs.ts": {"sacks", "village_life", "stations"},
}


def run(*args, **kwargs):
    print("+", *args, flush=True)
    subprocess.run(args, cwd=ROOT, check=True, **kwargs)


def plan(cfg, targets):
    """The copied table is a build dependency in both directions."""
    available = {p.parent.name for p in PACKS.glob("*/generate.ts")}
    mods = {m["id"]: m for m in release.own_mods(cfg)}
    unknown = set(targets) - available - mods.keys()
    if unknown:
        raise ValueError(f"Unknown targets: {', '.join(sorted(unknown))}")
    requested = set(targets)
    packs = available & requested if targets else available
    selected = []
    for name, mod in mods.items():
        tables = {Path(p).parent.name for p in mod.get("copied", {}).values()}
        if name in requested:
            packs.update(tables | set(mod.get("packs", [])))
        if (
            name in requested
            or not targets
            or requested.intersection(tables | set(mod.get("packs", [])))
        ):
            selected.append(mod)
    return sorted(packs), selected


def inputs(mod, horizon):
    files = release.own_files(mod)
    hashes = {p: hashlib.sha256(data).hexdigest() for p, data in files.items()}
    return hashlib.sha256(
        json.dumps([horizon, hashes], sort_keys=True).encode()
    ).hexdigest()


def build_screen(mod, cfg):
    """A local cache hit needs both the exact inputs and the tested output."""
    name = mod["id"]
    path = ROOT / mod["source"] / "target/horizon-mod" / f"{name}.hmod"
    stamp = path.with_suffix(".tested")
    key = inputs(mod, cfg["horizon"])
    if (
        path.is_file()
        and stamp.is_file()
        and stamp.read_text() == key + release.sha256(path)
    ):
        print(f"Reuse tested local {name}", flush=True)
    else:
        release.check_tool(cfg)
        print(f"Build and test {name}", flush=True)
        package = release.build_mod(mod, clean=False)
        if inputs(mod, cfg["horizon"]) != key:
            raise ValueError(f"{name} inputs changed while building. Retry.")
        stamp.write_text(key + hashlib.sha256(package).hexdigest())
    return path


def build(cfg, targets):
    packs, screens = plan(cfg, targets)
    if packs:
        run("datapacks/generate.sh", *packs)
        for test, affected in CHECKS.items():
            if affected.intersection(packs):
                run("bun", f"datapacks/{test}")
        if "village_life" in packs:
            run(sys.executable, "tools/atlas/test_atlas.py")
    return [build_screen(mod, cfg) for mod in screens]


def ci_status():
    branch = release.git("branch", "--show-current").decode().strip()
    if not branch:
        raise ValueError("Check out a branch to inspect its latest Verify mods run.")
    result = subprocess.check_output(
        [
            "gh",
            "run",
            "list",
            "--workflow",
            "mods.yml",
            "--branch",
            branch,
            "--limit",
            "1",
            "--json",
            "databaseId,headSha,url",
        ],
        cwd=ROOT,
        text=True,
    )
    runs = json.loads(result)
    if not runs:
        raise ValueError(f"No Verify mods run for {branch}.")
    latest = runs[0]
    head = release.git("rev-parse", "HEAD").decode().strip()
    print(branch, latest["headSha"][:10], latest["url"], flush=True)
    if head != latest["headSha"]:
        print("This run is not for the current HEAD.", flush=True)
    report = json.loads(
        subprocess.check_output(
            [
                "gh",
                "run",
                "view",
                str(latest["databaseId"]),
                "--json",
                "status,conclusion,jobs",
            ],
            cwd=ROOT,
            text=True,
        )
    )
    print(report["conclusion"] or report["status"])
    for job in report["jobs"]:
        if job["conclusion"] == "skipped" and "${{ matrix.mod }}" in job["name"]:
            print("  No mod workers started.")
            continue
        active = next(
            (
                s
                for s in job["steps"]
                if s["status"] == "in_progress" or s["conclusion"] == "failure"
            ),
            None,
        )
        step = f" — {active['name']} since {active['startedAt']}" if active else ""
        print(f"  {job['name']}: {job['conclusion'] or job['status']}{step}")
    if report["status"] == "completed" and report["conclusion"] != "success":
        raise SystemExit(1)


def main():
    parser = argparse.ArgumentParser(prog="./forever", description=__doc__)
    commands = parser.add_subparsers(dest="cmd", required=True)
    commands.add_parser("check", help="run the full repository gate")
    commands.add_parser("toolchain", help="install the pinned mod builder in .local")
    for verb, help_text in (
        (
            "build",
            "generate affected packs, validate contracts and build matching screens",
        ),
        ("dev", "build and exercise the selection in a temporary game"),
    ):
        sub = commands.add_parser(verb, help=help_text)
        sub.add_argument("targets", nargs="*", help="pack or mod names (default: all)")
    commands.add_parser("test", help="run all gameplay checks").add_argument(
        "suite", choices=["gameplay"]
    )
    commands.add_parser(
        "upgrade", help="test and stage a fresh profile for the reviewed pin"
    ).add_argument("version", help="Minecraft version pinned in release/release.toml")
    commands.add_parser(
        "play", help="open only the isolated preview prepared by upgrade"
    )
    commands.add_parser(
        "ci", help="read the current branch's latest Linux run"
    ).add_argument("action", choices=["status"])
    args = parser.parse_args()
    # These commands never generate or install private travel or loot overrides.
    for key in list(os.environ):
        if key in {"HORIZON_WORLD", "HORIZON_TRAVEL_FILE", "HORIZON_CONTROL"} or (
            key.startswith("MINECRAFT_") and key.endswith("_JAR")
        ):
            del os.environ[key]
    if args.cmd == "ci":
        return ci_status()
    if args.cmd == "check":
        return run("./check.sh")
    cfg = release.config()
    pin = cfg["horizon"]
    tool = LOCAL / "tools" / pin["tool"]
    if args.cmd == "toolchain" or (tool / "bin/cargo-horizon-mod").is_file():
        os.environ["CARGO_INSTALL_ROOT"] = str(tool)
        os.environ["PATH"] = str(tool / "bin") + os.pathsep + os.environ["PATH"]
    if args.cmd == "toolchain":
        run("tools/mod-toolchain.sh")
        return release.check_tool(cfg)
    targets = getattr(args, "targets", [])
    if args.cmd == "build":
        return build(cfg, targets)

    import gameplay

    game = gameplay.Installation(pin, getattr(args, "version", pin["minecraft"]))
    if args.cmd == "play":
        return game.play()
    if args.cmd == "upgrade":
        game.require_new_preview()
        run("./check.sh")
    screens = build(cfg, targets)
    gameplay.test(game, screens)
    if args.cmd == "upgrade":
        gameplay.prepare(game, screens)


if __name__ == "__main__":
    try:
        main()
    except (
        OSError,
        KeyError,
        ValueError,
        RuntimeError,
        subprocess.SubprocessError,
        zipfile.BadZipFile,
    ) as exc:
        sys.exit(f"forever: {exc}")
