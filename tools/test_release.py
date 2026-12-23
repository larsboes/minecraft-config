"""Exercise the release's mod checks with packages made from this repository."""

import argparse
import hashlib
import io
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
    def test_no_publication_commands(self):
        for command in ("publish", "attach"):
            with (
                self.subTest(command=command),
                patch("sys.argv", ["release.py", command, "v2026.01.01"]),
                patch("subprocess.run") as run,
                patch("sys.stderr", new_callable=io.StringIO),
                self.assertRaises(SystemExit) as result,
            ):
                release.main()
            self.assertEqual(result.exception.code, 2)
            run.assert_not_called()


class LicenceTests(unittest.TestCase):
    def texts(self, crate):
        cfg = {"horizon": {"commit": SDK}, "guest": {"mods": [{"id": "sack_ui"}]}}
        with patch.object(release, "linked_crates", return_value=crate):
            return release.third_party(cfg)

    def test_holds_crate_and_horizon_texts(self):
        text = self.texts(
            {
                "horizon-core 0.1.0": ("LGPL-3.0-or-later", None, {}),
                "rand 0.8.8": ("MIT OR Apache-2.0", None, {"LICENSE-MIT": "Rand terms"}),
            }
        )
        for part in ("Rand terms", "GNU LESSER GENERAL", "GNU GENERAL", "Rich Felker", SDK):
            self.assertIn(part, text)

    def test_rejects_a_crate_without_a_licence_text(self):
        with self.assertRaisesRegex(ValueError, "odd 1.0.0"):
            self.texts({"odd 1.0.0": ("MIT", None, {})})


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
            patch.object(release, "guest_mods", return_value=[sack, village]),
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
            patch.object(release, "guest_mods", return_value=[sack]),
            patch.object(release, "build_mod", return_value=b"new") as build,
        ):
            out = Path(tmp)
            (out / "sack_ui.hmod").write_bytes(data)
            release.build_mods(out=out)
            build.assert_called_once_with(sack, clean=True)

    def test_verify_local_packages_without_building(self):
        data = package(sack_files())
        cfg = dict(CFG, guest={"mods": [pinned(SACK, data)]})
        with (
            tempfile.TemporaryDirectory() as tmp,
            patch.object(release, "config", return_value=cfg),
            patch.object(release, "build_mods", side_effect=AssertionError),
        ):
            folder = Path(tmp)
            path = folder / "sack_ui.hmod"
            path.write_bytes(data)
            self.assertEqual(release.verified_mods(folder, "HEAD"), {"sack_ui": data})
            path.write_bytes(data + b"tampered")
            with self.assertRaisesRegex(ValueError, "not the pin"):
                release.verified_mods(folder, "HEAD")

    def test_guest_uses_only_supplied_packages(self):
        data = package(sack_files())
        guest = dict(CFG["guest"], mods=[pinned(SACK, data)])
        with (
            tempfile.TemporaryDirectory() as tmp,
            patch.object(release, "config", return_value=dict(CFG, guest=guest)),
        ):
            folder = Path(tmp)
            out = folder / "out"
            out.mkdir()
            (out / "sack_ui.hmod").write_bytes(data)
            (folder / release.THIRD_PARTY).write_text("texts")
            with self.assertRaises(FileNotFoundError):
                release.mods(out, "v2026.01.01", folder, "HEAD")
            (folder / "sack_ui.hmod").write_bytes(data)
            release.mods(out, "v2026.01.01", folder, "HEAD")
            with zipfile.ZipFile(out / "Forever-guest-v2026.01.01.zip") as archive:
                self.assertEqual(archive.read("horizon-mods/sack_ui.hmod"), data)
                self.assertIn("NOTICES.txt", archive.namelist())
                self.assertEqual(archive.read(release.THIRD_PARTY), b"texts")

    def test_versions(self):
        for good in ("v2026.12.21", "v2026.12.21.2"):
            self.assertEqual(release.checked_version(good), good)
        for bad in ("2026.12.21", "v2026.13.01", "v2026.12.21.0", "v1.0.0"):
            with self.assertRaises(argparse.ArgumentTypeError):
                release.checked_version(bad)


if __name__ == "__main__":
    unittest.main()
