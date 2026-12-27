"""Use Horizon's world backup before Play. Rotate only archives this hook verified."""

import argparse
import json
import os
import shlex
import shutil
import subprocess
import sys
import zipfile
from pathlib import Path

KEEP = 3
DAYS = 7


def launcher(*args):
    # Play sets HORIZON_HOME to the game directory. The launcher needs its own instance list.
    environ = os.environ.copy()
    environ.pop("HORIZON_HOME", None)
    result = subprocess.run(
        [os.environ.get("HORIZON_LAUNCHER", "horizon-launcher"), "--json", *args],
        check=True,
        text=True,
        stdout=subprocess.PIPE,
        env=environ,
    )
    return json.loads(result.stdout)


def archives(folder, world):
    return sorted(
        p
        for p in folder.glob("????-??-??_??-??-??_*.zip")
        if p.name[19:] == f"_{world.name}.zip" and not p.is_symlink()
    )


def matches(world, archive):
    files = {
        path.relative_to(world.parent).as_posix(): path
        for path in world.rglob("*")
        if path.is_file() and path.name != "session.lock"
    }
    with zipfile.ZipFile(archive) as saved:
        names = {
            p.filename
            for p in saved.infolist()
            if not p.is_dir() and not p.filename.endswith("/session.lock")
        }
        regions = {
            name for name in names if "/region/" in name and name.endswith(".mca")
        }
        if not regions.issubset(files):
            raise SystemExit(
                "Region files disappeared. Check the previous backup before playing."
            )
        if names != files.keys() or f"{world.name}/level.dat" not in names:
            return False
        for name, file in files.items():
            with saved.open(name) as a, file.open("rb") as b:
                while data := a.read(1024 * 1024):
                    if data != b.read(len(data)):
                        return False
                if b.read(1):
                    return False
    return True


def rotate(world, archive):
    if not matches(world, archive):
        raise SystemExit("Incomplete world backup. Check the archive before playing.")
    folder = archive.parent / "skyblock-auto" / world.name
    folder.mkdir(parents=True, exist_ok=True)
    target = folder / archive.name
    if target.exists():
        raise SystemExit("Backup name collision. Check the automatic backup folder.")
    archive.rename(target)
    recent = archives(folder, world)
    first = {}
    for path in recent:
        first.setdefault(path.name[:10], path)
    keep = {target, *recent[-KEEP:], *list(first.values())[-DAYS:]}
    for old in recent:
        if old not in keep:
            old.unlink()
    print(f"Verified {target}")


def backup(home, instance):
    if not (home / "saves").is_dir():
        return
    for world in (home / "saves").iterdir():
        if world.is_symlink() or not (world / "level.dat").is_file():
            continue
        if not (world / "datapacks/skyblock/data/skyblock").is_dir():
            continue
        prior = archives(home / "backups/skyblock-auto" / world.name, world)
        if prior and matches(world, prior[-1]):
            print(f"Already backed up: {world.name}")
            continue
        result = launcher("worlds", "backup", "--instance", instance, "--", world.name)
        archive = Path(result["backup"])
        if archive.parent.resolve() != (home / "backups").resolve():
            raise SystemExit(
                "Unexpected backup directory. Check the selected instance."
            )
        rotate(world, archive)


def enable(instance):
    info = next(i for i in launcher("instance", "list") if i["id"] == instance)
    home = Path(info["home"])
    if info["kind"] != "own" or not (home / "new-world-datapacks/skyblock").is_dir():
        raise SystemExit("Install Skyblock in a separate instance first.")
    script = home / "config/skyblock/backups.py"
    executable = shutil.which(os.environ.get("HORIZON_LAUNCHER", "horizon-launcher"))
    uv = shutil.which("uv")
    if not executable or not uv:
        raise SystemExit("Put uv and the Horizon launcher on PATH.")
    command = shlex.join(
        [
            "env",
            f"HORIZON_LAUNCHER={executable}",
            uv,
            "run",
            "--no-project",
            str(script),
        ]
    )
    before = launcher("instance", "launch", instance)["pre_launch"]
    if before and before != command:
        raise SystemExit("A pre-launch command already exists. It was not replaced.")
    script.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(__file__, script)
    if not before:
        launcher("instance", "launch", instance, "--pre-launch", command)
    if launcher("instance", "launch", instance)["pre_launch"] != command:
        raise SystemExit("Horizon did not save the backup hook.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--enable", metavar="INSTANCE")
    args = parser.parse_args()
    if args.enable:
        enable(args.enable)
    elif "INST_ID" in os.environ and "INST_MC_DIR" in os.environ:
        backup(Path(os.environ["INST_MC_DIR"]), os.environ["INST_ID"])
    else:
        sys.exit("Run from Horizon or supply --enable INSTANCE.")
