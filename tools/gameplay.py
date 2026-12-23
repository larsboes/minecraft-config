"""One pinned Horizon client per test. The test runner never accepts a save path."""

import json
import os
import shutil
import subprocess
import sys
import tempfile
import time
import zipfile
from pathlib import Path

import release
from release import ROOT

sys.path.insert(0, str(ROOT / "tools/atlas"))
from anvil import DATA_VERSION, checked_level


class Installation:
    def __init__(self, pin, version):
        if version != pin["minecraft"]:
            raise ValueError(
                f"Unreviewed version. This checkout targets {pin['minecraft']}."
            )
        self.version = version
        self.tag = pin["tag"]
        launcher = Path(os.environ["HORIZON_LAUNCHER_HOME"]).expanduser().resolve()
        folder = launcher / "versions" / self.tag
        self.client = folder / (
            "Horizon.app/Contents/MacOS/horizon-client"
            if sys.platform == "darwin"
            else "horizon-client"
        )
        self.ctl = folder / "horizon-ctl"
        self.resources = folder / ".local/horizon-client" / version
        if not (
            self.client.is_file() and self.ctl.is_file() and self.resources.is_dir()
        ):
            raise ValueError(f"Prepare {self.tag} in the Horizon launcher first.")
        jar = launcher / f"minecraft/versions/{version}/{version}.jar"
        with zipfile.ZipFile(jar) as archive:
            meta = json.loads(archive.read("version.json"))
        if meta["id"] != version or meta["world_version"] != DATA_VERSION:
            raise ValueError("The installed client and Atlas save versions differ.")
        self.formats = meta["pack_version"]

    @property
    def preview(self):
        return ROOT / ".local/previews" / self.tag

    def require_new_preview(self):
        if self.preview.exists() or self.preview.is_symlink():
            raise ValueError(
                f"Preview already exists: {self.preview}. Keep it or move it first."
            )

    def play(self):
        home = self.preview
        world = home / "saves/Preview"
        if (
            home.is_symlink()
            or world.resolve() != world
            or not (world / "level.dat").is_file()
        ):
            raise ValueError("No matching preview. Run ./forever upgrade first.")
        checked_level(world)
        os.chdir(home)
        os.environ["HORIZON_HOME"] = os.environ["HORIZON_GAME_HOME"] = str(home)
        os.execv(
            self.client,
            [
                self.client,
                "--game-dir",
                home,
                "--home",
                home,
                "--resources",
                self.resources,
                "--quickPlaySingleplayer",
                "Preview",
            ],
        )

    def launch(self, home, name, socket):
        return [
            self.client,
            "--game-dir",
            home,
            "--home",
            home,
            "--resources",
            self.resources,
            "--world",
            name,
            "--control-socket",
            socket,
            "--width",
            "960",
            "--height",
            "620",
            "--render-distance",
            "4",
            "--seed",
            "2425",
        ]


def install(game, home, name, screens):
    """Populate only a new game directory, never an existing profile."""
    home.mkdir()
    mods = home / "horizon-mods"
    mods.mkdir()
    for path in screens:
        shutil.copyfile(path, mods / path.name)
    (home / "horizon-mods.txt").write_text(
        "".join(f"mod.{p.stem}:true\n" for p in screens)
    )
    packs = home / "saves" / name / "datapacks"
    packs.mkdir(parents=True)
    formats = game.formats
    for meta in sorted((ROOT / "datapacks/packs").glob("*/pack.mcmeta")):
        pack = json.loads(meta.read_text())["pack"]
        if pack["min_format"] != [formats["data_major"], formats["data_minor"]]:
            raise ValueError(f"Wrong pack format: {meta.parent.name}")
        target = packs / meta.parent.name
        target.mkdir()
        shutil.copyfile(meta, target / meta.name)
        shutil.copytree(meta.parent / "data", target / "data")
    release.client_packs(home)
    nature = home / release.forever_nature.PACK
    with zipfile.ZipFile(nature) as archive:
        resource = json.loads(archive.read("pack.mcmeta"))["pack"]
    if resource["min_format"] != [formats["resource_major"], formats["resource_minor"]]:
        raise ValueError("Wrong Forever Nature format.")
    for directory, file in (
        ("resourcepacks", nature),
        ("shaderpacks", home / release.forever_nature.SHADER),
    ):
        (home / directory).mkdir()
        file.rename(home / directory / file.name)
    return packs.parent


class Lab:
    def __init__(self, game, world, socket):
        # Import after generation so the live bridge reads the new catalogue.
        from game import Game

        self.world, self.socket = world, socket
        self.atlas = Game(game.ctl, world, socket=socket)
        self.call = self.atlas.call

    def wait_ready(self, process):
        deadline = time.monotonic() + 90
        while process.poll() is None and time.monotonic() < deadline:
            if self.socket.exists():
                try:
                    state = self.call("state")
                    if state.get("screen") == "playing":
                        if (
                            state["world"] != self.world.name
                            or self.call("status")["server"]["address"] != "local"
                        ):
                            raise ValueError(
                                "Unexpected Horizon session. No commands sent."
                            )
                        return
                except (subprocess.CalledProcessError, json.JSONDecodeError):
                    pass
            time.sleep(0.25)
        raise RuntimeError("The isolated world did not open.")

    def send(self, command):
        result = self.call("command", command)
        messages = result.get("chat", [])
        if not result.get("ok") or any(
            s.startswith(("Unknown ", "Incorrect argument")) for s in messages
        ):
            raise RuntimeError(f"{command}: {messages}")
        return messages

    def expect(self, condition):
        messages = self.send(
            f'execute if {condition} run tellraw @s {{"text":"check passed"}}'
        )
        if "check passed" not in messages:
            raise RuntimeError(f"Failed gameplay check: {condition}")

    def exercise(self, screens):
        self.call("wait", "40")
        self.send("gamerule minecraft:send_command_feedback true")
        enabled = " ".join(self.send("datapack list enabled"))
        packs = list((self.world / "datapacks").iterdir())
        for pack in packs:
            if f"file/{pack.name} " not in enabled:
                raise RuntimeError(f"Pack not enabled: {pack.name}")
        print(f"Loaded {len(packs)} packs in a fresh local world.", flush=True)
        for mod, tag in (("sack_ui", "sacks.modui"), ("village_ui", "vl.modui")):
            if mod in screens:
                self.expect(f"entity @s[tag={tag}]")
        self.send("gamemode creative")
        self.send("gamerule minecraft:advance_time false")
        self.send("time set 6000")
        self.send("fill -16 240 -16 16 241 16 dirt")
        self.send("fill -16 242 -16 16 242 16 grass_block")
        self.send("tp @s 0 243 0")
        self.send("clear @s")
        self.send("scoreboard players set @s sack.tier 1")
        self.send("function sacks:set_cap")
        self.expect("score @s sack.cap matches 1..")
        self.send("scoreboard players set @s sack.auto_off 1")
        self.send("scoreboard players set @s sack.hopper 1")
        self.send("give @s stone 2304")
        self.send('function stations:order {label:{text:"No Room"}}')
        self.expect("score @s sack.hopper matches 1")
        self.send("clear @s stone")
        self.send('function stations:order {label:{text:"Test Station"}}')
        self.expect("score @s sack.hopper matches 0")
        self.expect(
            "items entity @s container.* minecraft:hopper[minecraft:custom_name]"
        )
        self.send('function stations:order {label:{text:"No Stock"}}')
        self.expect("score @s sack.hopper matches 0")
        self.send(
            "execute store result score #issued stations.time run clear @s hopper 0"
        )
        self.expect("score #issued stations.time matches 1")
        self.send("function forever_guide:done/timber")
        for _ in range(2):
            self.send("function forever_guide:claim/timber")
        self.expect("score @s quests.timber matches 2")
        self.expect('data entity @s Inventory[{id:"minecraft:bread",count:8}]')
        print("Sack, station hopper and single quest payout passed.", flush=True)

        for x in (-2, 0, 2):
            self.send(f"setblock {x} 243 7 red_bed[part=foot,facing=south]")
            self.send(f"setblock {x} 243 8 red_bed[part=head,facing=south]")
            self.send(
                f"summon villager {x} 243 6 "
                '{NoAI:1b,Brain:{memories:{"minecraft:home":{value:{dimension:"minecraft:overworld",'
                f"pos:[I;{x},243,8]" + "}}}}}"
            )
        self.send("function village_life:pass")
        self.expect("entity @e[tag=vl.proposal,distance=..48]")
        self.send("scoreboard players set @s vl.act 5")
        self.send("function village_life:act_trigger")
        self.expect("entity @e[tag=vl.village,distance=..2]")
        self.send("tp @s 0 243 -4")
        self.send("scoreboard players set @s sack.iron_ingot 3")
        self.send("give @s iron_ingot 6")
        self.send("scoreboard players set @e[tag=vl.village,distance=..10] vl.req 4")
        self.send("scoreboard players set @s vl.act 2")
        self.send("function village_life:act_trigger")
        self.expect("score @s sack.iron_ingot matches 0")
        self.expect('data entity @s Inventory[{id:"minecraft:iron_ingot",count:1}]')
        self.expect('data entity @s Inventory[{id:"minecraft:emerald",count:8}]')
        self.call("wait", "10")
        self.call("close")
        self.send("scoreboard players set @s sack.wheat 80")
        self.call("save")
        village = self.atlas.view()
        trade = {
            "action": "trade",
            "trade": "wheat_bone",
            "quantity": 5,
            "revision": village["revision"],
        }
        self.send("scoreboard players remove @s sack.wheat 1")
        try:
            self.atlas.view(trade)
        except ValueError as exc:
            if "village changed" not in str(exc):
                raise
        else:
            raise RuntimeError("Atlas accepted stale stock.")
        self.expect("score @s sack.wheat matches 79")
        self.send("scoreboard players add @s sack.wheat 1")
        trade["revision"] = self.atlas.view()["revision"]
        self.atlas.view(trade)
        self.expect("score @s sack.wheat matches 0")
        self.expect('data entity @s Inventory[{id:"minecraft:bone_meal",count:40}]')
        print("Founding, mixed payment and live Atlas bulk trade passed.", flush=True)


def session(game, home, name, screens, *, exercise):
    world = install(game, home, name, screens)
    with tempfile.TemporaryDirectory(prefix="fc-", dir="/tmp") as sockets:
        socket = Path(sockets) / "ctl.sock"
        lab = Lab(game, world, socket)
        log = home / "client.log"
        with log.open("wb") as stream:
            process = subprocess.Popen(
                game.launch(home, name, socket),
                cwd=home,
                stdout=stream,
                stderr=subprocess.STDOUT,
                env={
                    **os.environ,
                    "HORIZON_HOME": str(home),
                    "HORIZON_GAME_HOME": str(home),
                },
            )
            ready = False
            try:
                lab.wait_ready(process)
                ready = True
                if exercise:
                    lab.exercise({s.stem for s in screens})
                lab.call("save")
            finally:
                try:
                    if ready and process.poll() is None:
                        lab.call("quit")
                    process.wait(timeout=15 if ready else 1)
                finally:
                    if process.poll() is None:
                        process.terminate()
                        try:
                            process.wait(timeout=5)
                        except subprocess.TimeoutExpired:
                            process.kill()
                            process.wait()
        if process.returncode:
            raise RuntimeError(f"Test client exited with {process.returncode}.")
        level = checked_level(world)
        if not exercise and (level.get("GameType") != 0 or level.get("allowCommands")):
            raise RuntimeError("The preview must start in Survival without cheats.")
        lines = log.read_text(errors="replace").splitlines()
        for line in lines:
            if "failed to load function" in line or "Failed to load datapacks" in line:
                raise RuntimeError(line)
        if screens and not any(
            f"wasm mods loaded ({len(screens)})" in line for line in lines
        ):
            raise RuntimeError("Horizon did not load all selected screens.")
        print(f"Closed {name} on Minecraft {game.version}.", flush=True)


def test(game, screens):
    with tempfile.TemporaryDirectory(prefix="forever-test-") as tmp:
        home = Path(tmp) / "game"
        try:
            session(game, home, "Lab", screens, exercise=True)
        except Exception:
            log = home / "client.log"
            if log.is_file():
                print(
                    "\n".join(log.read_text(errors="replace").splitlines()[-8:]),
                    file=sys.stderr,
                )
            raise


def prepare(game, screens):
    game.require_new_preview()
    target = game.preview
    parent = target.parent
    parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=parent) as tmp:
        home = Path(tmp) / "game"
        session(game, home, "Preview", screens, exercise=False)
        game.require_new_preview()
        home.rename(target)
    print(f"New Survival profile: {target}")
