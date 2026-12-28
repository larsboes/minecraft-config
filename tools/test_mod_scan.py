"""Test the mod scan on invented packages, without an instance or a network."""

import hashlib
import io
import unittest
import zipfile

import mod_scan


def package(files, capabilities='["registries"]'):
    data = io.BytesIO()
    with zipfile.ZipFile(data, "w") as out:
        out.writestr("horizon-mod.toml", f'id = "thing"\nversion = "1"\ncapabilities = {capabilities}\n')
        for name, content in files.items():
            out.writestr(name, content)
    return data.getvalue()


def registry(data, **extra):
    file = {"sha256": hashlib.sha256(data).hexdigest()}
    return {"projects": [{"id": "thing", "versions": [{"version": "1", "file": file}]}], **extra}


def wasm(module):
    name = module.encode()
    body = bytes([1, len(name)]) + name + b"\x01f\x00\x00"
    return b"\0asm\1\0\0\0" + bytes([2, len(body)]) + body


def problems(data, index=None, reviewed=None, **options):
    options.setdefault("known", lambda lock: [])
    return mod_scan.scan(data, index or registry(data), reviewed or {}, **options)[2]


class ModScanTests(unittest.TestCase):
    def test_clean_packages(self):
        self.assertEqual(problems(package({"mod.wasm": wasm("game")})), [])
        self.assertEqual(problems(package({"src/lib.rs": "// std::fs in a comment\nfn main() {}"})), [])

    def test_registry_content(self):
        for suffix, expected in (("", []), ("\n[native]", ["native without source"]), ("\n[wasm]", ["native without source"])):
            data = package({"data/thing/blocks/lamp.json": "{}"}, '["registries"]' + suffix)
            index = registry(data)
            index["projects"][0]["kind"] = "mod"
            self.assertEqual(problems(data, index), expected)
            index["projects"][0]["kind"] = "native-mod"
            self.assertIn("native without source", problems(data, index))
        for files in ({"assets/test.png": b"\x7fELF"}, {"data/test.json": "{}", "Cargo.toml": ""}, {}):
            data = package(files)
            index = registry(data)
            index["projects"][0]["kind"] = "mod"
            self.assertTrue(problems(data, index))

    def test_changed_and_unknown_packages(self):
        good, changed = package({"mod.wasm": wasm("game")}), package({"mod.wasm": wasm("other")})
        self.assertEqual(problems(changed, registry(good)), ["differs from every registry build"])
        self.assertEqual(problems(good, {"projects": []}), ["is not in the registry"])
        self.assertEqual(problems(good, {"projects": []}, own={"thing"}), [])
        digest = hashlib.sha256(changed).hexdigest()
        self.assertEqual(problems(changed, registry(good), {digest: "local rebuild"}), [])

    def test_revoked(self):
        data = package({"mod.wasm": wasm("game")})
        digest = hashlib.sha256(data).hexdigest()
        for entry, expected in (({}, 1), ({"sha256": digest}, 1), ({"sha256": "0"}, 0)):
            index = registry(data, revoked=[{"id": "thing", "reason": "bad", **entry}])
            self.assertEqual(len(problems(data, index)), expected)

    def test_sandbox_exits(self):
        self.assertIn("wasi", problems(package({"mod.wasm": wasm("wasi_snapshot_preview1")}))[0])
        self.assertIn("network", problems(package({"mod.wasm": wasm("game")}, '["registries", "network"]'))[0])

    def test_native_risks(self):
        for line in (
            "use std::net::TcpStream;",
            "std::process::Command::new(x)",
            "use std::{fs, io};",
            "std::env::var(x)",
            "unsafe { go() }",
            "#[cfg(test)]\nmod t { fn f() { std::fs::read(x); } }",
        ):
            with self.subTest(line):
                self.assertTrue(problems(package({"src/lib.rs": line})))
        for line in (
            '#[link(name = "x")]',
            'include!("data.txt");',
            '#[path = "../assets/x.json"] mod x;',
            f'const X: &str = "{"QUJD" * 60}";',
            "let a\u202e = 1;",
            "x" * 5001,
        ):
            with self.subTest(line[:40]):
                self.assertTrue(problems(package({"src/lib.rs": line})))
        self.assertEqual(problems(package({"src/lib.rs": 'include!("generated/a.rs");'})), [])
        self.assertTrue(problems(package({"src/lib.rs": "", "assets/x.png": b"\x7fELF"})))
        self.assertTrue(problems(package({})))
        self.assertTrue(problems(package({"src/lib.rs": "", "build.rs": ""})))
        self.assertTrue(problems(package({"src/lib.rs": "", "Cargo.toml": '[dependencies]\nother = "1"\n'})))

    def test_review_counts_for_one_checksum(self):
        data, later = (package({"src/lib.rs": f"std::fs::read({n})"}) for n in "ab")
        reviewed = {hashlib.sha256(data).hexdigest(): "reads its settings"}
        self.assertEqual(problems(data, reviewed=reviewed), [])
        self.assertTrue(problems(later, reviewed=reviewed))

    def test_vulnerabilities(self):
        data = package({"mod.wasm": wasm("game"), "Cargo.lock": ""})
        found = ["RUSTSEC-1 in crate 1.0"]
        self.assertEqual(problems(data, known=lambda lock: found), found)
        self.assertEqual(problems(data, known=lambda lock: found, accepted={"RUSTSEC-1"}), [])


if __name__ == "__main__":
    unittest.main()
