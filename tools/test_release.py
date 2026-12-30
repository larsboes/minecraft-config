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
        with tempfile.TemporaryDirectory() as tmp:
            folder = Path(tmp)
            for mod in cfg["guest"]["mods"]:
                (folder / f"{mod['id']}.hmod").write_bytes(b"built")
            known = {hashlib.sha256(b"built").hexdigest(): crate}
            (folder / release.MOD_LICENCES).write_text(json.dumps(known))
            return release.third_party(cfg, folder)

    def test_holds_crate_and_horizon_texts(self):
        text = self.texts(
            {
                "horizon-core 0.1.0": ("LGPL-3.0-or-later", None, {}),
                "rand 0.8.8": (
                    "MIT OR Apache-2.0",
                    None,
                    {"LICENSE-MIT": "Rand terms"},
                ),
            }
        )
        for part in (
            "Rand terms",
            "GNU LESSER GENERAL",
            "GNU GENERAL",
            "Rich Felker",
            SDK,
        ):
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
            patch.object(release, "released_mods", return_value=[sack, village]),
            patch.object(release, "build_mod", return_value=b"new") as build,
            patch.object(release, "linked_crates", return_value={"new 1.0.0": []}),
        ):
            out = Path(tmp)
            (out / "sack_ui.hmod").write_bytes(data)
            (out / "village_ui.hmod").write_bytes(b"old")
            (out / release.MOD_LICENCES).write_text(json.dumps({sack["sha256"]: {}}))
            release.build_mods(twice=True, out=out)
            self.assertEqual(
                [(c.args[0], c.kwargs.get("test", True)) for c in build.call_args_list],
                [(village, True), (village, False)],
            )
            self.assertEqual((out / "village_ui.hmod").read_bytes(), b"new")
            new = hashlib.sha256(b"new").hexdigest()
            self.assertEqual(
                release.mod_licences(out), {sack["sha256"]: {}, new: {"new 1.0.0": []}}
            )

    def test_pin_match_does_not_skip_second_clean_build(self):
        mod = pinned(SACK, b"pinned")
        with (
            patch.object(release, "released_mods", return_value=[mod]),
            patch.object(release, "check_tool"),
            patch.object(release, "build_mod", side_effect=[b"pinned", b"different"]),
            self.assertRaisesRegex(ValueError, "Two clean builds of sack_ui differ"),
        ):
            release.build_mods(twice=True, only=mod["id"])

    def test_matrix_builds_only_requested_mod_and_keeps_both_checks(self):
        with (
            patch.object(release, "check_tool"),
            patch.object(
                release, "build_mod", side_effect=[b"first", b"second"]
            ) as build,
            self.assertRaisesRegex(ValueError, "Two clean builds of village_ui differ"),
        ):
            release.build_mods(twice=True, only="village_ui")
        self.assertEqual(
            [c.args[0]["id"] for c in build.call_args_list], ["village_ui"] * 2
        )
        self.assertEqual(
            [c.kwargs["clean"] for c in build.call_args_list], [True, True]
        )

    def test_assemble_requires_exactly_one_package_and_licence_per_mod(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            parts = root / "parts"
            out = root / "mods"
            expected = {}
            for mod in release.released_mods(CFG):
                name = mod["id"]
                part = parts / name
                part.mkdir(parents=True)
                payload = name.encode()
                (part / f"{name}.hmod").write_bytes(payload)
                entry = {hashlib.sha256(payload).hexdigest(): {name: []}}
                expected.update(entry)
                (part / release.MOD_LICENCES).write_text(json.dumps(entry))
            release.assemble(parts, out)
            self.assertEqual(release.mod_licences(out), expected)
            self.assertEqual((out / "sack_ui.hmod").read_bytes(), b"sack_ui")
            # With no matrix jobs the download contains one flat artifact.
            flat = root / "reused"
            release.assemble(out, flat)
            self.assertEqual(release.mod_licences(flat), expected)
            self.assertEqual((flat / "sack_ui.hmod").read_bytes(), b"sack_ui")
            with self.assertRaisesRegex(ValueError, "Missing packages"):
                release.assemble(parts / "sack_ui", root / "empty")
            (parts / "village_ui/sack_ui.hmod").write_bytes(b"sack_ui")
            with self.assertRaisesRegex(ValueError, "duplicate package"):
                release.assemble(parts, root / "duplicate")
            (parts / "village_ui/sack_ui.hmod").unlink()
            (parts / "sack_ui/sack_ui.hmod").write_bytes(b"changed")
            with self.assertRaisesRegex(ValueError, "Missing linked licences"):
                release.assemble(parts, root / "corrupt")

    def test_reuse_takes_only_pinned_builds_with_licences(self):
        data = package(sack_files())
        cfg = dict(CFG, guest={"mods": [pinned(SACK, data)]}, client={})
        good = {hashlib.sha256(data).hexdigest(): {"rand 0.8.8": []}}
        cases = (
            ("no licences", data, {}, ["sack_ui"]),
            ("other bytes", data + b"x", good, ["sack_ui"]),
            ("pinned", data, good, []),
        )
        for name, content, known, missing in cases:
            with (
                self.subTest(name),
                tempfile.TemporaryDirectory() as tmp,
                patch.object(release, "config", return_value=cfg),
            ):
                source, out = Path(tmp) / "source", Path(tmp) / "out"
                source.mkdir()
                (source / "sack_ui.hmod").write_bytes(content)
                (source / release.MOD_LICENCES).write_text(json.dumps(known))
                self.assertEqual(release.reuse(out, [source]), missing)
                self.assertEqual((out / "sack_ui.hmod").is_file(), not missing)
                self.assertEqual(release.mod_licences(out), {} if missing else good)

    def test_reuse_rejects_a_pinned_build_of_other_source(self):
        files = sack_files()
        files["src/lib.rs"] += b"// previous commit"
        data = package(files)
        cfg = dict(CFG, guest={"mods": [pinned(SACK, data)]}, client={})
        with (
            tempfile.TemporaryDirectory() as tmp,
            patch.object(release, "config", return_value=cfg),
        ):
            source = Path(tmp) / "source"
            source.mkdir()
            (source / "sack_ui.hmod").write_bytes(data)
            known = {hashlib.sha256(data).hexdigest(): {}}
            (source / release.MOD_LICENCES).write_text(json.dumps(known))
            self.assertEqual(release.reuse(Path(tmp) / "out", [source]), ["sack_ui"])

    def test_old_pin_with_changed_source_rebuilds(self):
        files = sack_files()
        files["src/lib.rs"] += b"// previous commit"
        data = package(files)
        sack = pinned(SACK, data)
        with (
            tempfile.TemporaryDirectory() as tmp,
            patch.object(release, "check_tool"),
            patch.object(release, "released_mods", return_value=[sack]),
            patch.object(release, "build_mod", return_value=b"new") as build,
            patch.object(release, "linked_crates", return_value={"new 1.0.0": []}),
        ):
            out = Path(tmp)
            (out / "sack_ui.hmod").write_bytes(data)
            (out / release.MOD_LICENCES).write_text(json.dumps({sack["sha256"]: {}}))
            release.build_mods(out=out)
            build.assert_called_once_with(sack, clean=True)

    def test_verify_local_packages_without_building(self):
        data = package(sack_files())
        cfg = dict(CFG, guest={"mods": [pinned(SACK, data)]}, client={})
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
        single = registry_mod(side="client")
        client = {
            "mods": [pinned({"id": "guard_villagers", "side": "client"}, single)]
        }
        with (
            tempfile.TemporaryDirectory() as tmp,
            patch.object(
                release, "config", return_value=dict(CFG, guest=guest, client=client)
            ),
        ):
            folder = Path(tmp)
            out = folder / "out"
            out.mkdir()
            (out / "sack_ui.hmod").write_bytes(data)
            (folder / release.THIRD_PARTY).write_text("texts")
            (folder / release.MOD_LICENCES).write_text("{}")
            with self.assertRaises(FileNotFoundError):
                release.mods(out, "v2026.01.01", folder, "HEAD")
            (folder / "sack_ui.hmod").write_bytes(data)
            (folder / "guard_villagers.hmod").write_bytes(single)
            release.mods(out, "v2026.01.01", folder, "HEAD")
            with zipfile.ZipFile(out / "Forever-guest-v2026.01.01.zip") as archive:
                self.assertEqual(archive.read("horizon-mods/sack_ui.hmod"), data)
                self.assertIn("NOTICES.txt", archive.namelist())
                self.assertNotIn(
                    "horizon-mods/guard_villagers.hmod", archive.namelist()
                )
                self.assertEqual(archive.read(release.THIRD_PARTY), b"texts")

    def test_versions(self):
        for good in ("v2026.12.21", "v2026.12.21.2"):
            self.assertEqual(release.checked_version(good), good)
        for bad in ("2026.12.21", "v2026.13.01", "v2026.12.21.0", "v1.0.0"):
            with self.assertRaises(argparse.ArgumentTypeError):
                release.checked_version(bad)


if __name__ == "__main__":
    unittest.main()
