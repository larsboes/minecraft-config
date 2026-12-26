"""Exercise the development tooling without an installed game or a network."""

import json
import os
import subprocess
import tempfile
import unittest
from pathlib import Path
from unittest.mock import Mock, patch

import forever
import gameplay

import release


class SelectionTests(unittest.TestCase):
    def selection(self, *targets):
        packs, mods = forever.plan(release.config(), targets)
        return packs, [mod["id"] for mod in mods]

    def test_table_dependencies(self):
        for target in ("village_ui", "village_life"):
            self.assertEqual(self.selection(target), (["village_life"], ["village_ui"]))
        self.assertEqual(self.selection("sack_ui"), (["sacks"], ["sack_ui"]))
        self.assertEqual(self.selection("stations"), (["stations"], ["forever_ui"]))
        self.assertEqual(
            self.selection("forever_ui"),
            (["forever_guide", "sacks", "stations"], ["forever_ui"]),
        )
        self.assertEqual(self.selection("seasons"), (["seasons"], []))
        self.assertEqual(
            set(self.selection()[1]), {"sack_ui", "village_ui", "forever_ui", "steady_scroll"}
        )
        self.assertNotIn(
            "forever_ui", [m["id"] for m in release.guest_mods(release.config())]
        )

    def test_unknown_target_cannot_select_a_folder(self):
        with self.assertRaisesRegex(ValueError, "Unknown targets"):
            self.selection("../saves")

    def test_reuse_needs_exact_sources_tool_and_package(self):
        mod = {"id": "test", "source": "mod"}
        cfg = {"horizon": {"tool": "first"}}
        files = {"src/table.generated.rs": b"data", "README.md": b"notes"}
        with (
            tempfile.TemporaryDirectory() as tmp,
            patch.object(forever, "ROOT", Path(tmp)),
            patch.object(release, "check_tool"),
            patch.object(release, "own_files", return_value=files),
            patch.object(release, "build_mod") as build,
        ):
            output = Path(tmp) / "mod/target/horizon-mod/test.hmod"
            output.parent.mkdir(parents=True)

            def write_package(mod, clean):
                output.write_bytes(b"built")
                return output.read_bytes()

            build.side_effect = write_package
            forever.build_screen(mod, cfg)
            forever.build_screen(mod, cfg)
            self.assertEqual(build.call_count, 1)
            files["src/table.generated.rs"] = b"changed"
            forever.build_screen(mod, cfg)
            output.write_bytes(b"other")
            forever.build_screen(mod, cfg)
            cfg["horizon"]["tool"] = "next"
            forever.build_screen(mod, cfg)
            self.assertEqual(build.call_count, 4)


class IsolationTests(unittest.TestCase):
    def test_selected_instance_and_explicit_override(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            home = root / "Fresh World"
            home.mkdir()
            launcher = root / "launcher"
            launcher.write_text('#!/bin/sh\nprintf "%s\\n" "$INSTANCES"\n')
            launcher.chmod(0o700)

            def resolve(instances, override=""):
                return subprocess.run(
                    [
                        "bash",
                        "-c",
                        "source tools/horizon-paths.sh && horizon_game_home",
                    ],
                    cwd=release.ROOT,
                    env={
                        **os.environ,
                        "HORIZON_GAME_HOME": override,
                        "HORIZON_LAUNCHER": str(launcher),
                        "INSTANCES": json.dumps(instances),
                    },
                    capture_output=True,
                    check=False,
                    text=True,
                )

            old = {"selected": False, "kind": "default", "home": tmp}
            new = {"selected": True, "kind": "own", "home": str(home)}
            self.assertEqual(resolve([old, new]).stdout.strip(), str(home))
            self.assertEqual(resolve([old, new], tmp).stdout.strip(), tmp)
            self.assertNotEqual(resolve([old]).returncode, 0)
            self.assertNotEqual(resolve([dict(new, kind="java")]).returncode, 0)

    def test_wrong_version_before_open(self):
        with self.assertRaisesRegex(ValueError, "Unreviewed version"):
            gameplay.Installation({"minecraft": "new"}, "old")

    def test_existing_profile_never_replaced(self):
        with tempfile.TemporaryDirectory() as tmp, self.assertRaises(FileExistsError):
            gameplay.install(None, Path(tmp), "Lab", [])

    def test_remote_or_wrong_world_never_ready(self):
        for name, address in (("Lab", "remote"), ("Other", "local")):
            with tempfile.TemporaryDirectory() as tmp:
                socket = Path(tmp) / "ctl.sock"
                socket.touch()
                lab = gameplay.Lab(Mock(), Path(tmp) / "Lab", socket)
                lab.call = Mock(
                    side_effect=[
                        {"screen": "playing", "world": name},
                        {"server": {"address": address}},
                    ]
                )
                with self.assertRaisesRegex(ValueError, "Unexpected Horizon session"):
                    lab.wait_ready(Mock(**{"poll.return_value": None}))
                self.assertNotIn(
                    "command", [c.args[0] for c in lab.call.call_args_list]
                )

    def test_failed_check_quits_our_client_and_removes_fixture(self):
        def fixture(game, home, name, screens):
            home.mkdir()
            return home / "saves" / name

        with (
            patch.object(gameplay, "install", side_effect=fixture),
            patch.object(gameplay, "Lab") as lab,
            patch.object(subprocess, "Popen") as start,
        ):
            process = start.return_value
            process.poll.side_effect = [None, 0]
            lab.return_value.exercise.side_effect = RuntimeError("failed check")
            with self.assertRaisesRegex(RuntimeError, "failed check"):
                gameplay.test(Mock(), [])
            lab.return_value.call.assert_called_once_with("quit")
            process.terminate.assert_not_called()
            self.assertFalse(start.call_args.kwargs["cwd"].exists())


if __name__ == "__main__":
    unittest.main()
