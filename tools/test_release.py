"""Exercise the release's mod checks with packages made from this repository."""

import argparse
import hashlib
import io
import json
import tempfile
import unittest
import zipfile
from pathlib import Path
from unittest.mock import patch

import release

CFG = release.config()
SDK = CFG["horizon"]["commit"]
SACK = next(m for m in CFG["guest"]["mods"] if m["id"] == "sack_ui")


def package(files):
    buffer = io.BytesIO()
    with zipfile.ZipFile(buffer, "w") as archive:
        for path, data in files.items():
            archive.writestr(path, data)
    return buffer.getvalue()


def pinned(mod, data):
    return dict(mod, sha256=hashlib.sha256(data).hexdigest())


def registry_mod(side="both", sdk=SDK):
    return package(
        {
            "horizon-mod.toml": f'id = "guard_villagers"\nside = "{side}"\n',
            "Cargo.toml": f'[package.metadata.horizon]\nsdk = "{sdk}"\n',
        }
    )


def sack_files(wasm=b"\0asm"):
    """The files a Sack UI build packages, read from HEAD, with the [wasm] table the build adds."""
    source = SACK["source"]
    listing = release.git("ls-tree", "-r", "--name-only", "HEAD", f"{source}/src")
    paths = [p.removeprefix(source + "/") for p in listing.decode().split()]
    paths += list(release.BUILD_FILES)
    files = {p: release.git("show", f"HEAD:{source}/{p}") for p in paths}
    for path, origin in SACK["copied"].items():
        files[path] = release.git("show", f"HEAD:{origin}")
    files["mod.wasm"] = wasm
    files["horizon-mod.toml"] += (
        f'\n[wasm]\nsha512 = "{hashlib.sha512(wasm).hexdigest()}"\ntoolchain = "1.99.1"\n'
    ).encode()
    return files


class PublicationTests(unittest.TestCase):
    def test_guest_commands_refuse_public_repositories(self):
        for command in ("publish", "attach"):
            with (
                self.subTest(command=command),
                patch("sys.argv", ["release.py", command, "v2026.01.01"]),
                patch.object(release, "gh", return_value="PUBLIC") as gh,
                patch("sys.stderr", new_callable=io.StringIO) as stderr,
                self.assertRaises(SystemExit) as result,
            ):
                release.main()
            self.assertEqual(result.exception.code, 2)
            self.assertIn("private repository", stderr.getvalue())
            gh.assert_called_once_with(
                "repo",
                "view",
                "--json",
                "visibility",
                "--jq",
                ".visibility",
                capture=True,
            )


class ModTests(unittest.TestCase):
    def check(self, mod, data):
        release.check_mod(data, mod, "HEAD", CFG)

    def test_registry_mod(self):
        data = registry_mod()
        self.check(pinned({"id": "guard_villagers"}, data), data)

    def test_rejects_unpinned_build(self):
        with self.assertRaisesRegex(ValueError, "pinned build"):
            self.check({"id": "guard_villagers", "sha256": "0" * 64}, registry_mod())

    def test_rejects_client_mod_and_other_sdk(self):
        for data in (registry_mod(side="client"), registry_mod(sdk="0" * 40)):
            with self.assertRaises(ValueError):
                self.check(pinned({"id": "guard_villagers"}, data), data)

    def test_own_mod_matches_commit(self):
        data = package(sack_files())
        self.check(pinned(SACK, data), data)

    def test_own_mod_with_changed_source(self):
        files = sack_files()
        files["src/lib.rs"] += b"\n"
        data = package(files)
        with self.assertRaisesRegex(ValueError, "src/lib.rs differs"):
            self.check(pinned(SACK, data), data)

    def test_own_mod_with_changed_readme(self):
        files = sack_files()
        files["README.md"] += b"outdated"
        data = package(files)
        with self.assertRaisesRegex(ValueError, "README.md differs"):
            self.check(pinned(SACK, data), data)

    def test_own_mod_with_other_wasm(self):
        files = sack_files()
        files["mod.wasm"] = b"other"
        data = package(files)
        with self.assertRaisesRegex(ValueError, "does not match mod.wasm"):
            self.check(pinned(SACK, data), data)

    def test_partial_cache_reuses_only_verified_inputs(self):
        data = package(sack_files())
        sack = pinned(SACK, data)
        village = next(m for m in CFG["guest"]["mods"] if m["id"] == "village_ui")
        with (
            tempfile.TemporaryDirectory() as tmp,
            patch.object(release, "check_tool"),
            patch.object(release, "own_mods", return_value=[sack, village]),
            patch.object(release, "build_mod", return_value=b"new") as build,
        ):
            out = Path(tmp)
            (out / "sack_ui.hmod").write_bytes(data)
            (out / "village_ui.hmod").write_bytes(b"old")
            release.build_mods(out=out)
            build.assert_called_once_with(village, clean=True)
            self.assertEqual((out / "village_ui.hmod").read_bytes(), b"new")
            build.reset_mock()
            release.build_mods(twice=True, out=out)
            self.assertEqual(build.call_count, 4)
            self.assertEqual(
                [call.kwargs.get("test", True) for call in build.call_args_list],
                [True, False, True, False],
            )

    def test_old_pin_with_changed_source_rebuilds(self):
        files = sack_files()
        files["src/lib.rs"] += b"// previous commit"
        data = package(files)
        sack = pinned(SACK, data)
        with (
            tempfile.TemporaryDirectory() as tmp,
            patch.object(release, "check_tool"),
            patch.object(release, "own_mods", return_value=[sack]),
            patch.object(release, "build_mod", return_value=b"new") as build,
        ):
            out = Path(tmp)
            (out / "sack_ui.hmod").write_bytes(data)
            release.build_mods(out=out)
            build.assert_called_once_with(sack, clean=True)

    def test_promote_exact_run_without_building(self):
        data = package(sack_files())
        cfg = dict(CFG, guest={"mods": [pinned(SACK, data)]})
        run = {
            "databaseId": 42,
            "attempt": 2,
            "headBranch": "main",
            "headSha": "HEAD",
            "event": "push",
            "conclusion": "success",
        }

        def download(*args, **kwargs):
            if args[:2] == ("run", "list"):
                return json.dumps([run])
            self.assertEqual(
                args[:5], ("run", "download", "42", "--name", "forever-ui-2")
            )
            (Path(args[-1]) / "sack_ui.hmod").write_bytes(data)

        with (
            patch.object(release, "config", return_value=cfg),
            patch.object(release, "gh", side_effect=download),
            patch.object(release, "build_mods", side_effect=AssertionError),
        ):
            self.assertEqual(release.release_mods("HEAD"), {"sack_ui": data})
            data += b"tampered"
            with self.assertRaisesRegex(ValueError, "not the pin"):
                release.release_mods("HEAD")

    def test_no_fallback_to_stale_or_untrusted_artifacts(self):
        run = {
            "headBranch": "main",
            "headSha": "HEAD",
            "event": "push",
            "conclusion": "success",
        }
        runs = [
            dict(run, headSha="old"),
            dict(run, event="pull_request"),
            dict(run, headBranch="other"),
            dict(run, conclusion="failure"),
        ]
        with patch.object(release, "gh", return_value=json.dumps(runs)) as gh:
            with self.assertRaisesRegex(ValueError, "No successful mods build"):
                release.release_mods("HEAD")
            gh.assert_called_once()

    def test_versions(self):
        for good in ("v2026.12.21", "v2026.12.21.2"):
            self.assertEqual(release.checked_version(good), good)
        for bad in ("2026.12.21", "v2026.13.01", "v2026.12.21.0", "v1.0.0"):
            with self.assertRaises(argparse.ArgumentTypeError):
                release.checked_version(bad)


if __name__ == "__main__":
    unittest.main()
