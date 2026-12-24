"""Synthetic saves only. No installed game, browser or private save required."""

import concurrent.futures
import fcntl
import gzip
import struct
import tempfile
import unittest
import zlib
from pathlib import Path

from anvil import SECTOR, checked_level, chunk, records
from game import CATALOG, Game, action_code, target, village
from surface import packed
from world import (
    CACHES,
    FOLDERS,
    dimension,
    fingerprint,
    make_copy,
    scan,
    selection,
    terrain,
)


def tag(kind, name, data):
    return struct.pack(">BH", kind, len(name)) + name.encode() + data


def number(name, n):
    return tag(3, name, struct.pack(">i", n))


def synthetic_world(world, version=5141):
    base = dimension(world, "overworld")
    fixture(base / "region/r.-1.-1.mca")
    data = (
        number("DataVersion", version)
        + tag(8, "LevelName", b"\x00\x04Test")
        + tag(10, "spawn", b"\0")
        + b"\0"
    )
    (world / "level.dat").write_bytes(
        gzip.compress(tag(10, "", tag(10, "Data", data) + b"\0"))
    )
    (world / "session.lock").touch()
    for cache in CACHES:
        (base / cache).mkdir(parents=True)
        (base / cache / "tile").touch()


def fixture(file):
    file.parent.mkdir(parents=True, exist_ok=True)
    raw = bytearray(SECTOR * 5)
    for i, sector in [(0, 4), (31, 2), (1023, 3)]:
        blocks = tag(9, "palette", struct.pack(">BIH", 8, 1, 15) + b"minecraft:stone")
        section = number("Y", 4) + tag(10, "block_states", blocks + b"\0") + b"\0"
        nbt = tag(
            10,
            "",
            number("xPos", i % 32 - 32)
            + number("zPos", i // 32 - 32)
            + number("InhabitedTime", 0 if i == 31 else 6000)
            + number("DataVersion", 5141)
            + tag(8, "Status", b"\0\x0eminecraft:full")
            + tag(9, "sections", struct.pack(">BI", 10, 1) + section)
            + b"\0",
        )
        data = b"\x02" + zlib.compress(nbt)
        struct.pack_into(">I", raw, 4 * i, (sector << 8) | 1)
        struct.pack_into(">I", raw, SECTOR + 4 * i, 1234 + i)
        struct.pack_into(">I", raw, sector * SECTOR, len(data))
        raw[sector * SECTOR + 4 : sector * SECTOR + 4 + len(data)] = data
    file.write_bytes(raw)


class CopyTests(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.world = Path(tmp.name) / "saves" / "source"
        self.base = dimension(self.world, "overworld")
        self.rel = Path("region/r.-1.-1.mca")
        for folder in FOLDERS:
            fixture(self.base / folder / self.rel.name)
        (self.world / "session.lock").touch()
        (self.world / "level.dat").write_bytes(b"preserve")
        self.revision = fingerprint(self.world, "overworld")

    def apply(self):
        return self.world.parent / make_copy(
            self.world, "overworld", self.revision, {(-1, -32)}
        )

    def test_installer_and_atlas_reject_previous_world_format(self):
        synthetic_world(self.world, version=5023)
        with self.assertRaisesRegex(ValueError, "Do not upgrade"):
            checked_level(self.world)
        current = self.world.with_name("current")
        synthetic_world(current)
        self.assertEqual(checked_level(current)["DataVersion"], 5141)

    def test_keeps_exact_payloads_timestamps_and_other_dimensions(self):
        other = dimension(self.world, "the_nether") / self.rel
        fixture(other)
        out = self.apply()
        self.assertNotEqual(out, self.world)
        self.assertEqual(fingerprint(self.world, "overworld"), self.revision)
        self.assertEqual((out / "level.dat").read_bytes(), b"preserve")
        self.assertEqual(
            (dimension(out, "the_nether") / self.rel).read_bytes(), other.read_bytes()
        )
        for folder in FOLDERS:
            source = records(self.base / folder / self.rel.name)
            self.assertEqual(len(source), 3)
            source.pop((-1, -32))
            copied = records(dimension(out, "overworld") / folder / self.rel.name)
            self.assertEqual(copied, source)
            self.assertEqual(chunk(copied[-1, -1][1])["xPos"], -1)

    def test_scan_to_copy_and_cache_invalidation(self):
        world = self.world.with_name("synthetic")
        synthetic_world(world)
        with concurrent.futures.ThreadPoolExecutor(1) as pool:
            view = scan(world, "overworld", {}, pool, lambda: None, {})
        self.assertEqual([row[2] for row in view["chunks"]], ["keep", "cold", "keep"])
        chosen = selection(view, view["revision"], [[-1, -32]])
        out = world.parent / make_copy(world, "overworld", view["revision"], chosen)
        for cache in CACHES:
            self.assertTrue((dimension(world, "overworld") / cache / "tile").exists())
            self.assertFalse((dimension(out, "overworld") / cache).exists())

    def test_edited_copy_has_same_display_name_but_a_different_session(self):
        source = self.world.with_name("Test")
        copy = self.world.with_name("Test - Atlas 12345678")
        synthetic_world(source)
        synthetic_world(copy)
        with (copy / "session.lock").open("rb") as lock:
            fcntl.flock(lock, fcntl.LOCK_EX)
            self.assertFalse(Game(None, source).owns_session("Test"))
            self.assertTrue(Game(None, copy).owns_session("Test"))
            self.assertFalse(Game(None, copy).owns_session("Other"))

    def test_locked_or_changed_source_never_publishes(self):
        with (self.world / "session.lock").open("rb") as handle:
            fcntl.flock(handle, fcntl.LOCK_EX)
            with self.assertRaisesRegex(ValueError, "Close"):
                self.apply()
        (self.world / "level.dat").write_bytes(b"changed")
        with self.assertRaisesRegex(ValueError, "changed"):
            self.apply()
        self.assertEqual(list(self.world.parent.iterdir()), [self.world])

    def test_link_or_overlapping_sectors_never_publish(self):
        (self.world / "link").symlink_to(self.world / "level.dat")
        with self.assertRaisesRegex(ValueError, "Linked"):
            self.apply()
        path = self.base / self.rel
        with path.open("r+b") as handle:
            handle.write(struct.pack(">I", 2 << 8 | 1))
        with self.assertRaisesRegex(ValueError, "sector"):
            records(path)

    def test_server_rechecks_status_and_revision(self):
        view = {
            "revision": "one",
            "chunks": [[1, -3, "keep"], [1, 0, "review"], [2, 0, "cold"]],
        }
        self.assertEqual(selection(view, "one", [[1, 0], [2, 0]]), {(1, 0), (2, 0)})
        for pair in [[1, -3], [True, 0], [5, 6], ["1", 0]]:
            with self.assertRaises(ValueError):
                selection(view, "one", [pair])
        with self.assertRaises(ValueError):
            selection(view, "old", [[2, 0]])

    def test_zero_time_is_not_enough(self):
        flags = set()
        section = {
            "Y": 4,
            "block_states": {
                "palette": [
                    "minecraft:air",
                    {"": "minecraft:stone"},
                    {"id": "minecraft:rail"},
                ]
            },
        }
        terrain(
            {
                "sections": [section],
                "InhabitedTime": 0,
                "DataVersion": 5141,
                "xPos": -1,
                "zPos": 0,
                "Status": "minecraft:full",
            },
            (-1, 0),
            flags,
        )
        self.assertEqual(flags, {"Construction or transport blocks"})

    def test_heightmap_padding(self):
        data = struct.pack(">QQ", 180 << 54, 241)
        self.assertEqual(packed(data, 9, 6), 180)
        self.assertEqual(packed(data, 9, 7), 241)


class GameTests(unittest.TestCase):
    def test_management_snapshot_and_prices(self):
        def status(**values):
            return (
                "Atlas | Village 1 at 0 131 0 | Level 3 | Radius 36 | Request 0 | Project 0 stage 0 at 0 0 0 | Offer 0 at 0 0 0 | "
                + " ".join(str(values.get(k, 0)) for k in CATALOG["fields"])
                + f" {values.get('table', CATALOG['table'])} 0 0 0"
            )

        with self.assertRaises(ValueError):
            village(status(table=-1))
        state = village(
            status(
                villagers=5,
                workers=4,
                n0=4,
                l0=2,
                f0=1,
                spec=1,
                bld_mask=4,
                t0=80,
                t1=-1,
            )
        )
        job = state["jobs"][0]
        self.assertEqual(job["limit"], 1)
        self.assertAlmostEqual(sum(g["chance"] for g in job["goods"]), 100, delta=0.1)
        self.assertEqual(job["focus"], job["goods"][0]["label"])
        self.assertGreater(job["daily"], village(status(n0=1))["jobs"][0]["daily"])
        self.assertEqual(village(status(n0=4, l0=1))["production"], 0)

        def code(action, **params):
            return action_code(
                {"revision": state["revision"], "action": action, **params}, state
            )

        self.assertEqual(code("job", job="farmer", operation="route"), 106)
        self.assertEqual(code("specialty", index=2), 252)
        self.assertEqual(code("trade", trade="wheat_bone", quantity=5), 300)
        self.assertEqual(code("trade", trade="wheat_bone", quantity="max"), 400)
        for action, args in [
            ("job", {"job": "farmer", "operation": "other"}),
            ("specialty", {"index": True}),
            ("trade", {"trade": "wheat_bone", "quantity": True}),
            ("trade", {"trade": CATALOG["trades"][1]["id"], "quantity": 1}),
        ]:
            with self.assertRaises(ValueError):
                code(action, **args)

    def test_manual_plot_is_bounded_and_only_for_preview(self):
        state = {"x": 30, "z": -43, "radius": 24}
        request = {"action": "preview", "site": {"x": 42, "z": -39}}
        self.assertEqual(target(request, state), "manual:1,x:42,z:-39")
        for x in (30, 50, True, "42", 42.1):
            with self.assertRaises(ValueError):
                target({"action": "preview", "site": {"x": x, "z": -43}}, state)
        with self.assertRaises(ValueError):
            target({**request, "action": "confirm"}, state)

    def test_binding_and_preview_guards(self):
        state = village(
            "Atlas | Village 1 at 2 70 -3 | Level 1 | Radius 24 | Request 0 | Project 1 stage -1 at -7 71 8 | Offer 0 at 0 0 0 |"
            + " 0" * len(CATALOG["fields"])
            + f" {CATALOG['table']} 0 0 0"
        )
        self.assertEqual(state["plot"]["x"], -7)
        request = {"action": "confirm", "revision": state["revision"]}
        self.assertEqual(action_code(request, state), 12)
        for action in ["supply", "deliver", "found", "adopt", "arbitrary"]:
            with self.assertRaises(ValueError):
                action_code({**request, "action": action}, state)
        with self.assertRaises(ValueError):
            action_code({**request, "revision": "stale"}, state)


if __name__ == "__main__":
    unittest.main()
