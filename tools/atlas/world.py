"""Saved-state atlas. A recommendation is evidence, not proof of an untouched chunk."""

import collections
import concurrent.futures
import fcntl
import gzip
import hashlib
import json
import math
import os
import shutil
import stat
import struct
import sys
import tempfile
import uuid
import zlib
from contextlib import contextmanager
from pathlib import Path

from anvil import DATA_VERSION, checked_level, chunk, compact, metadata, records
from economy import forecast

DIMENSIONS = ("overworld", "the_nether", "the_end")
IMPORT_FILE = Path(".forever-atlas/imported-v1.json.gz")
IMPORT_LIMIT = 32 << 20  # Uncompressed coordinate data.
FOLDERS = ("region", "entities", "poi")
CACHES = ("data/horizon_far_summaries", "data/horizon_far_terrain", "horizon_lod")
BUILT = (
    "rail",
    "planks",
    "glass",
    "bricks",
    "torch",
    "lantern",
    "wool",
    "concrete",
    "glazed_terracotta",
    "bed",
    "bookshelf",
    "carpet",
    "stairs",
    "slab",
    "door",
    "fence",
    "wall",
    "redstone_wire",
    "repeater",
    "comparator",
    "piston",
    "farmland",
    "dirt_path",
    "nether_portal",
    "scaffolding",
    "ladder",
    "crafting_table",
    "cobblestone",
    "bell",
    "fence_gate",
    "redstone_lamp",
    "lever",
    "smooth_stone",
    "iron_block",
    "gold_block",
    "redstone_block",
    "diamond_block",
    "emerald_block",
    "button",
    "pressure_plate",
    "glass_pane",
    "iron_bars",
    "observer",
    "target",
    "tripwire_hook",
)


def dimension(world, name):
    return world / "dimensions" / "minecraft" / name


def imported(world, name):
    path = world / IMPORT_FILE
    if path.parent.is_symlink() or path.is_symlink():
        raise ValueError("Linked Atlas protection files are not supported.")
    if not path.parent.exists():
        return set()
    # Read through the gzip trailer so truncation or a bad checksum stops the scan.
    with gzip.open(path, "rb") as file:
        raw = file.read(IMPORT_LIMIT + 1)
    if len(raw) > IMPORT_LIMIT:
        raise ValueError("Atlas import protection exceeds the supported size.")
    data = json.loads(raw)
    if not isinstance(data, dict) or set(data) != set(DIMENSIONS):
        raise ValueError("Invalid Atlas import protection. Restore the original file.")
    pairs = data[name]
    if not isinstance(pairs, list) or not all(valid_pair(pair) for pair in pairs):
        raise ValueError("Invalid protected coordinates. Restore the original file.")
    return set(map(tuple, pairs))


def protect_import(world):
    """Record the imported footprint once, before exploring new terrain."""
    checked_level(world)
    with closed_world(world, create_lock=True):
        target = world / IMPORT_FILE
        if target.parent.exists() or target.parent.is_symlink():
            raise ValueError("Atlas protection already exists. Refusing to replace it.")
        before = dict(inventory(world))
        data = {}
        for name in DIMENSIONS:
            region_dir = dimension(world, name) / "region"
            data[name] = [
                coord
                for path in sorted(before)
                if path.parent == region_dir and path.match("r.*.*.mca")
                for coord in records(path)
            ]
        if not any(data.values()):
            raise ValueError("No terrain chunks to protect.")
        raw = json.dumps(data, separators=(",", ":")).encode()
        if len(raw) > IMPORT_LIMIT:
            raise ValueError("Too many chunks for Atlas import protection.")
        if dict(inventory(world)) != before:
            raise ValueError("Save changed while recording the import.")
        with tempfile.TemporaryDirectory(dir=world.parent.parent) as tmp:
            stage = Path(tmp) / "snapshot"
            stage.mkdir(mode=0o700)
            with gzip.open(stage / target.name, "wb") as file:
                file.write(raw)
            stage.rename(target.parent)
        return {key: len(rows) for key, rows in data.items()}


def fingerprint(world, name):
    base = dimension(world, name)
    files = [
        world / "level.dat",
        world / IMPORT_FILE,
        world / "data/minecraft/scoreboard.dat",
        world / "data/minecraft/world_clocks.dat",
        *(world / "players/data").glob("*.dat"),
    ]
    for folder in FOLDERS:
        files.extend((base / folder).glob("*.mc*"))
    keys = []
    for path in sorted(files):
        if path.is_file():
            info = path.stat()
            keys.append((str(path.relative_to(world)), info.st_size, info.st_mtime_ns))
    return hashlib.sha256(json.dumps([str(world), name, keys]).encode()).hexdigest()


def location(pos):
    return struct.unpack(">iii", pos) if isinstance(pos, memoryview) else pos


def place(kind, label, pos, radius=0):
    x, y, z = location(pos)
    return {
        "kind": kind,
        "name": label,
        "x": math.floor(x),
        "y": math.floor(y),
        "z": math.floor(z),
        "radius": radius,
    }


def landmarks(world, name):
    level = checked_level(world)
    starts = [level["spawn"]]
    for file in (world / "players/data").glob("*.dat"):
        player = metadata(file)
        if player["Dimension"] == f"minecraft:{name}":
            yield place("player", "Saved player", player["Pos"], 48)
        if "respawn" in player:
            starts.append(player["respawn"])
    for start in starts:
        if start.get("dimension") == f"minecraft:{name}":
            yield place("spawn", "Spawn", start["pos"], 96)


def block_name(block):
    # Horizon writes simple palette entries as strings or an unnamed compound field.
    if isinstance(block, str):
        return block
    return block.get("id", block.get("Name", block.get("", "")))


def terrain(nbt, key, reasons):
    pos = nbt.get("xPos"), nbt.get("zPos")
    if pos != key or nbt.get("DataVersion") != DATA_VERSION:
        reasons.add("Unverified chunk format")
    ticks = nbt.get("InhabitedTime", -1)
    if not isinstance(ticks, int) or ticks < 0:
        reasons.add("Unknown activity")
        ticks = 0
    if ticks >= 6000:
        reasons.add("At least five inhabited minutes")
    status = nbt.get("status", nbt.get("Status"))
    if not nbt.get("sections") or nbt.get("Status", status) != status:
        reasons.add("Incomplete chunk metadata")
    elif "retrogen" in nbt:
        # A target of full is not a completed chunk. Horizon still has work to do.
        reasons.add("Pending terrain update")
    elif status != "minecraft:full":
        reasons.add("Incomplete chunk metadata")
    if nbt.get("entities") or nbt.get("Entities"):
        reasons.add("Stored entities")
    if nbt.get("block_entities"):
        reasons.add("Block entities")
    if any(nbt.get("structures", {}).values()):
        reasons.add("Structure or reference")
    biomes = collections.Counter()
    for section in nbt["sections"]:
        if section["Y"] >= 0:
            source = section.get("biomes") or section.get("noise_biomes", {})
            biomes.update(source.get("palette", []))
        palette = section.get("block_states", {}).get("palette")
        if not palette:
            reasons.add("Missing block palette")
            continue
        for block in palette:
            block_id = block_name(block)
            if not block_id.startswith("minecraft:") or block_id == "minecraft:":
                reasons.add("Unrecognised blocks")
            elif block_id.endswith(BUILT) or block_id.startswith(
                ("minecraft:stripped_", "minecraft:polished_")
            ):
                reasons.add("Construction or transport blocks")
    biome = (
        biomes.most_common(1)[0][0].removeprefix("minecraft:") if biomes else "unknown"
    )
    return ticks, biome


def inhabitants(nbt, reasons, markers):
    for entity in nbt.get("Entities", []):
        kind = entity.get("id", "")
        tags = entity.get("Tags", [])
        if (
            kind.endswith(
                (
                    "villager",
                    "minecart",
                    "boat",
                    "item_frame",
                    "armor_stand",
                    "marker",
                    "painting",
                    "display",
                )
            )
            or tags
            or any(
                k in entity
                for k in (
                    "CustomName",
                    "Owner",
                    "SaddleItem",
                    "Leash",
                    "Items",
                    "Passengers",
                )
            )
            or entity.get("PersistenceRequired")
        ):
            reasons.add("Persistent entities or villagers")
        for tag, label in [
            ("vl.village", "village"),
            ("vl.proposal", "proposal"),
            ("stations.station", "station"),
        ]:
            if tag in tags:
                text = entity.get("data", {}).get("name", "")
                if isinstance(text, dict):
                    text = text.get("text", "")
                markers.append(
                    (
                        label,
                        str(uuid.UUID(bytes=bytes(entity["UUID"]))),
                        entity["Pos"],
                        str(text),
                    )
                )


def region(path):
    base = path.parent.parent
    tables = {}
    for folder in FOLDERS:
        file = base / folder / path.name
        tables[folder] = records(file) if file.exists() else {}
    markers, rows = [], []
    for key, (_, record) in tables["region"].items():
        reasons = set()
        size = len(record)
        ticks, biome = 0, "unknown"
        try:
            ticks, biome = terrain(chunk(record), key, reasons)
            if key in tables["entities"]:
                data = tables["entities"][key][1]
                size += len(data)
                saved = chunk(data)
                if (
                    saved.get("DataVersion") != DATA_VERSION
                    or struct.unpack(">ii", saved["Position"]) != key
                    or "Entities" not in saved
                ):
                    reasons.add("Unverified entities")
                inhabitants(saved, reasons, markers)
            if key in tables["poi"]:
                data = tables["poi"][key][1]
                size += len(data)
                saved = chunk(data)
                if saved.get("DataVersion") != DATA_VERSION or "Sections" not in saved:
                    reasons.add("Unverified points of interest")
                for section in saved.get("Sections", {}).values():
                    for point in section.get("Records", []):
                        if point["type"] != "minecraft:bee_nest":
                            reasons.add("Point of interest")
                        if point["type"] == "minecraft:meeting":
                            markers.append(("bell", "", location(point["pos"]), "Bell"))
        except (
            ValueError,
            KeyError,
            TypeError,
            AttributeError,
            IndexError,
            struct.error,
            OSError,
            EOFError,
            zlib.error,
        ):
            reasons.add("Unreadable data")
        rows.append(
            [
                *key,
                "keep" if reasons else "review" if ticks else "cold",
                ticks,
                size,
                biome,
                sorted(reasons),
            ]
        )
    return rows, markers


def scan(world, name, catalog, pool, progress, cache):
    revision = fingerprint(world, name)
    protected = imported(world, name)
    places = list(landmarks(world, name))
    board = world / "data/minecraft/scoreboard.dat"
    clock = world / "data/minecraft/world_clocks.dat"
    ticks = (
        metadata(clock)["data"].get("minecraft:overworld", {}).get("total_ticks")
        if clock.exists()
        else None
    )
    scores = collections.defaultdict(dict)
    if board.exists():
        for row in metadata(board)["data"].get("PlayerScores", []):
            if row["Objective"].startswith("vl."):
                scores[row["Name"]][row["Objective"][3:]] = row.get("Score", 0)
    base = dimension(world, name)
    jobs = {}
    keys = []
    for file in sorted((base / "region").glob("r.*.*.mca")):
        signature = tuple(
            (p.stat().st_mtime_ns, p.stat().st_size) if p.exists() else None
            for p in (base / folder / file.name for folder in FOLDERS)
        )
        keys.append(file)
        if file not in cache or cache[file][0] != signature:
            jobs[pool.submit(region, file)] = (file, signature)
        else:
            progress()
    for future in concurrent.futures.as_completed(jobs):
        file, signature = jobs[future]
        cache[file] = (signature, future.result())
        progress()
    rows = {}
    for file in keys:
        chunks, markers = cache[file][1]
        rows.update(((row[0], row[1]), row.copy()) for row in chunks)
        for kind, uid, pos, title in markers:
            state = scores[uid]
            radius = 32
            if kind == "village":
                i = state.get("name", 0)
                if 0 < i <= len(catalog["names"]):
                    title = catalog["names"][i - 1]
                radius = state.get("radius", 128)
                if state.get("bld_active"):
                    places.append(
                        place(
                            "plot", "Construction", [state["bld_" + a] for a in "xyz"]
                        )
                    )
            landmark = place(kind, title or kind.title(), pos, radius)
            if kind == "village":
                if ticks is not None and "day" in state:
                    state["days"] = ticks // 24000 - state["day"]
                landmark.update(forecast(catalog, state))
            places.append(landmark)
    for item in places:
        x, z = item["x"] // 16, item["z"] // 16
        r = 1 + math.ceil(min(256, item["radius"]) / 16)
        for a in range(x - r, x + r + 1):
            for b in range(z - r, z + r + 1):
                if row := rows.get((a, b)):
                    row[2] = "keep"
                    row[6] = sorted(set(row[6]) | {"Near " + item["kind"]})
    for key, row in rows.items():
        if key in protected:
            row[2] = "keep"
            row[6] = ["Imported terrain", *row[6]]
        if not row[6]:
            row[6] = [
                "Brief activity. Check for builds before resetting."
                if row[3]
                else "No recorded activity or detected build signals"
            ]
    return {"revision": revision, "chunks": list(rows.values()), "places": places}


def valid_pair(pair):
    return (
        isinstance(pair, list) and len(pair) == 2 and all(type(v) is int for v in pair)
    )


def selection(view, revision, chunks):
    if revision != view["revision"]:
        raise ValueError(
            "Rescan before copying. The selection refers to another snapshot."
        )
    if (
        not isinstance(chunks, list)
        or not chunks
        or not all(valid_pair(pair) for pair in chunks)
    ):
        raise ValueError("Select at least one valid chunk.")
    chosen = set(map(tuple, chunks))
    allowed = {
        (x, z) for x, z, status, *_ in view["chunks"] if status in ("cold", "review")
    }
    if not chosen <= allowed:
        raise ValueError("The selection contains protected or unknown chunks.")
    return chosen


def inventory(folder):
    """Unlike rglob, fail if any directory cannot be read."""
    for path in folder.iterdir():
        info = path.lstat()
        if stat.S_ISLNK(info.st_mode):
            raise ValueError("Linked files are not supported. Use an ordinary save.")
        if stat.S_ISDIR(info.st_mode):
            yield path, None
            yield from inventory(path)
        elif stat.S_ISREG(info.st_mode):
            yield path, (info.st_ino, info.st_size, info.st_mtime_ns)
        else:
            raise ValueError("Unexpected file in save.")


@contextmanager
def closed_world(world, *, create_lock=False):
    if world.is_symlink() or (world / "session.lock").is_symlink():
        raise ValueError("Linked files are not supported. Use an ordinary save.")
    flags = os.O_RDWR | os.O_NOFOLLOW
    if create_lock:
        flags |= os.O_CREAT
    with os.fdopen(os.open(world / "session.lock", flags, 0o600), "r+b") as lock:
        try:
            fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
            # Match Horizon's SessionLock. Only Linux has independent flock and POSIX locks.
            if sys.platform.startswith("linux"):
                fcntl.lockf(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except BlockingIOError as exc:
            raise ValueError("Close the world and rescan before continuing.") from exc
        yield


def make_copy(world, name, revision, chosen):
    """Lock the source, stage outside saves, then publish a new folder in one rename."""
    base = dimension(world, name)
    with closed_world(world):
        files = dict(inventory(world))
        if revision != fingerprint(world, name):
            raise ValueError("The save changed. Rescan and review the selection.")
        if not imported(world, name).isdisjoint(chosen):
            raise ValueError("The selection contains protected imported terrain.")
        targets = {f"r.{x // 32}.{z // 32}.mca" for x, z in chosen}
        if any(
            (base / f / f"c.{x}.{z}.mcc").exists() for f in FOLDERS for x, z in chosen
        ):
            raise ValueError("External chunks cannot be reset.")
        with tempfile.TemporaryDirectory(
            prefix=".atlas-", dir=world.parent.parent
        ) as tmp:
            out = Path(tmp) / "save"
            out.mkdir()
            removed = 0
            for src in files:
                rel = src.relative_to(world)
                if rel.as_posix() == "session.lock" or any(
                    src.is_relative_to(base / c) for c in CACHES
                ):
                    continue
                dest = out / rel
                if src.is_symlink():
                    raise ValueError("Save changed during copy.")
                if src.is_dir():
                    dest.mkdir(exist_ok=True, parents=True)
                elif not src.is_file():
                    raise ValueError("Unexpected file in save.")
                elif (
                    src.name in targets
                    and src.parent.parent == base
                    and src.parent.name in FOLDERS
                ):
                    count = compact(src, dest, chosen)
                    if src.parent.name == "region":
                        removed += count
                else:
                    shutil.copy2(src, dest)
                    if src.stat().st_size != dest.stat().st_size:
                        raise ValueError("Incomplete copy.")
            if removed != len(chosen) or dict(inventory(world)) != files:
                raise ValueError("Save changed during copy. Rescan first.")
            destination = world.with_name(
                f"{world.name} - Atlas {uuid.uuid4().hex[:8]}"
            )
            if destination.exists():
                raise FileExistsError(destination)
            out.rename(destination)
            return destination.name
