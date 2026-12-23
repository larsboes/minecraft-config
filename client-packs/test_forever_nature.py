"""Exercise the local Nature build and the Wilds placement graph without a running game."""

import io
import json
import tomllib
import unittest
from zipfile import ZipFile

import forever_nature as nature

DATA = nature.TOOLS.parent / "datapacks/packs/forever_wilds/data"


class NatureTests(unittest.TestCase):
    def test_models_and_tints(self):
        buffer = io.BytesIO()
        with ZipFile(buffer, "w") as out:
            nature.nature(out)
        with ZipFile(buffer) as archive:
            entries = {
                name: json.loads(archive.read(name)) for name in archive.namelist()
            }
        states = {
            path.split("/")[-1].split(".")[0]: data["variants"]
            for path, data in entries.items()
            if "/blockstates/" in path
        }
        self.assertFalse(any(name.endswith("_leaves") for name in states))
        self.assertEqual(len(states["short_grass"][""]), 12)
        for block, variants in states.items():
            for value in variants.values():
                for variant in value if isinstance(value, list) else [value]:
                    namespace, name = variant["model"].split(":")
                    if namespace == "minecraft":
                        continue
                    model = entries[f"assets/{namespace}/models/{name}.json"]
                    if block == "grass_block":
                        continue
                    for part in model["elements"]:
                        for face in part["faces"].values():
                            self.assertEqual(
                                "tintindex" in face,
                                block
                                in {"short_grass", "tall_grass", "fern", "large_fern"},
                            )

    def test_worldgen_only_and_local_references(self):
        files = list(DATA.rglob("*.json"))
        self.assertTrue(files)
        for path in files:
            ns, folder, kind, _ = path.relative_to(DATA).parts
            self.assertEqual(folder, "worldgen")
            obj = json.loads(path.read_text())
            if ns == "minecraft":
                self.assertEqual(kind, "placed_feature")
                self.assertIn({"type": "minecraft:biome"}, obj["placement"])
            if kind == "placed_feature":
                self.check_reference(obj["feature"], "feature")
            if obj.get("type") == "minecraft:random_selector":
                self.check_reference(obj["default"], "placed_feature")
                for choice in obj["features"]:
                    self.assertTrue(0 < choice["chance"] <= 1)
                    self.check_reference(choice["feature"], "placed_feature")

    def check_reference(self, ref, kind):
        if isinstance(ref, str) and ref.startswith("forever_wilds:"):
            name = ref.split(":")[1]
            self.assertTrue(
                (DATA / "forever_wilds/worldgen" / kind / f"{name}.json").exists(), ref
            )

    def test_shader_season_matches_the_calendar(self):
        calendar = nature.TOOLS.parent / "datapacks/packs/seasons/calendar.json"
        days = json.loads(calendar.read_text())["days"]
        woods = (nature.SOURCE / "woods.wgsl").read_text()
        self.assertIn(f"const SEASON_DAYS: u32 = {days}u;", woods)

    def test_shader_keeps_its_licence_and_credits(self):
        buffer = io.BytesIO()
        with ZipFile(buffer, "w") as out:
            nature.shader(out)
        with ZipFile(buffer) as archive:
            manifest = tomllib.loads(archive.read("horizon-shaders.toml").decode())
            self.assertIn(b"TheCMK", archive.read("LICENSE"))
            self.assertIn(b"Softlight", archive.read("README.md"))
        self.assertEqual(manifest["id"] + ".hshader", nature.SHADER)


if __name__ == "__main__":
    unittest.main()
