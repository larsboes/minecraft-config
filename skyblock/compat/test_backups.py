"""Exercise rotation without requiring a launcher or player data."""

import tempfile
import unittest
import zipfile
from pathlib import Path
from unittest.mock import patch

import backups


class Rotation(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.home = Path(temp.name)
        self.world = self.home / "saves" / "Test A"
        (self.world / "datapacks/skyblock/data/skyblock").mkdir(parents=True)
        self.folder = self.home / "backups"
        self.folder.mkdir()
        self.auto = self.folder / "skyblock-auto" / self.world.name
        self.level = self.world / "level.dat"
        self.level.write_bytes(b"save")

    def make(self, day, hour=0):
        name = f"2026-01-{day:02d}_{hour:02d}-00-00_Test A.zip"
        path = self.folder / name
        with zipfile.ZipFile(path, "w") as archive:
            for file in self.world.rglob("*"):
                if file.is_file():
                    archive.write(file, file.relative_to(self.world.parent))
        return path

    def test_verify_before_pruning(self):
        manual = self.folder / "manual.zip"
        manual.touch()
        with patch.object(backups, "KEEP", 2), patch.object(backups, "DAYS", 2):
            for day in range(1, 4):
                backups.rotate(self.world, self.make(day))
            for hour in range(1, 5):
                backups.rotate(self.world, self.make(3, hour))
            incomplete = self.make(4)
            self.level.write_bytes(b"new")
            with self.assertRaises(SystemExit):
                backups.rotate(self.world, incomplete)
            self.assertTrue(manual.exists())
            kept = backups.archives(self.auto, self.world)
            self.assertEqual(
                [p.name[8:13] for p in kept], ["02_00", "03_00", "03_03", "03_04"]
            )

    def test_unchanged_and_missing_regions(self):
        region = self.world / "region/r.0.0.mca"
        region.parent.mkdir()
        region.write_bytes(b"terrain")
        with patch.object(
            backups, "launcher", return_value={"backup": str(self.make(1))}
        ) as run:
            backups.backup(self.home, "test")
            backups.backup(self.home, "test")
            region.unlink()
            with self.assertRaises(SystemExit):
                backups.backup(self.home, "test")
            run.assert_called_once()


if __name__ == "__main__":
    unittest.main()
