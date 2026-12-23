"""Narrow local bridge: only the installed Village Life action table reaches Horizon."""

import hashlib
import json
import math
import re
import subprocess
import threading
from pathlib import Path

PACK = Path(__file__).resolve().parents[2] / "datapacks/packs/village_life"
CATALOG = json.loads((PACK / "atlas.generated.json").read_text())
PREFIX = "Atlas | Village "
FIELDS = (
    "name",
    "x",
    "y",
    "z",
    "level",
    "radius",
    "req",
    "bld_active",
    "bld_stage",
    "bld_x",
    "bld_y",
    "bld_z",
    "offer",
    "px",
    "py",
    "pz",
)


def village(line):
    values = [int(v) for v in re.findall(r"-?\d+", line)]
    (
        village_id,
        x,
        y,
        z,
        level,
        radius,
        request,
        project,
        stage,
        bx,
        by,
        bz,
        offer,
        px,
        py,
        pz,
    ) = values
    names = CATALOG["names"]
    offers = ("", "Post", "Bell", "No site")
    return {
        "revision": hashlib.sha256(line.encode()).hexdigest()[:16],
        "expected": dict(zip(FIELDS, values, strict=True)),
        "name": names[village_id - 1] if village_id else "",
        "x": x,
        "y": y,
        "z": z,
        "level": level,
        "radius": radius,
        "request": CATALOG["requests"][request - 1] if request else "",
        "active": CATALOG["buildings"][project - 1]["id"] if project else "",
        "stage": stage,
        "proposal": f"{offers[offer]} · {px}, {py}, {pz}" if offer else "",
        "plot": {"x": bx, "y": by, "z": bz} if project else None,
    }


def action_code(data, current):
    if data.get("revision") != current["revision"]:
        raise ValueError("The village changed. Review it before repeating the action.")
    action = data.get("action")
    if action in ("found", "adopt", "next", "later"):
        allowed = {
            "found": ("Post",),
            "adopt": ("Bell",),
            "next": ("Post", "No site"),
            "later": ("Post", "Bell", "No site"),
        }
        if not current["proposal"].startswith(allowed[action]):
            raise ValueError("No matching proposal nearby.")
    elif not current["name"]:
        raise ValueError("Enter the village first.")
    if action == "preview":
        for building in CATALOG["buildings"]:
            if (
                data.get("building") == building["id"]
                and current["level"] >= building["minLevel"]
                and not current["active"]
            ):
                return building["code"]
        raise ValueError(
            "This building is locked, unknown or another project is active."
        )
    if action not in CATALOG["actions"]:
        raise ValueError("Unknown village action.")
    if action in ("another", "confirm", "cancel", "supply") and not current["active"]:
        raise ValueError("No project selected.")
    if action in ("another", "confirm") and current["stage"] != -1:
        raise ValueError("Choose a preview first.")
    if action == "supply" and current["stage"] not in range(4):
        raise ValueError("Confirm the preview first.")
    if action == "deliver" and not current["request"]:
        raise ValueError("No active request.")
    return CATALOG["actions"][action]


def target(data, current):
    if "site" not in data:
        return "manual:0,x:0,z:0"
    site = data["site"]
    if (
        data["action"] != "preview"
        or not isinstance(site, dict)
        or not all(type(site.get(k)) is int for k in ("x", "z"))
    ):
        raise ValueError("Choose a block in your village.")
    x, z = site["x"], site["z"]
    distance = math.hypot(x - current["x"], z - current["z"])
    if not 6 <= distance <= current["radius"] - 5:
        raise ValueError("Leave room around the bell and inside the village boundary.")
    return f"manual:1,x:{x},z:{z}"


class Game:
    def __init__(self, ctl, world):
        self.ctl, self.world = ctl, world
        self.current = None
        self.lock = threading.Lock()

    def call(self, *args):
        result = subprocess.run(
            [self.ctl, *args], capture_output=True, timeout=12, check=True
        )
        return json.loads(result.stdout)

    def live(self):
        if not self.ctl:
            return None
        try:
            state = self.call("state")
            if (
                state.get("world") != self.world.name
                or self.call("status")["server"]["address"] != "local"
            ):
                return None
            x, y, z = state["player"]["position"]
            return {
                "x": x,
                "y": y,
                "z": z,
                "dimension": state["dimension"].removeprefix("minecraft:"),
                "paused": state["paused"],
            }
        except (OSError, ValueError, KeyError, TypeError, subprocess.SubprocessError):
            return None

    def command(self, suffix):
        return self.call("command", f"function village_life:atlas/{suffix}").get(
            "chat", []
        )

    def view(self, data=None):
        with self.lock:
            live = self.live()
            if not live:
                self.current = None
                raise ValueError("Open this local world with Agent Control enabled.")
            if live["paused"]:
                raise ValueError(
                    "Resume Horizon. Turn off Pause on lost focus to use Atlas beside the game."
                )
            for path in ("atlas/run", "atlas/status", "act"):
                rel = f"data/village_life/function/{path}.mcfunction"
                installed = self.world / "datapacks/village_life" / rel
                if (
                    not installed.is_file()
                    or installed.read_bytes() != (PACK / rel).read_bytes()
                ):
                    raise ValueError(
                        "Install the matching Village Life pack and reload Horizon."
                    )
            lines = self.command("status" if self.current else "read")
            for line in lines:
                if line.startswith(PREFIX):
                    self.current = village(line)
            if not self.current:
                raise ValueError(
                    "No village status received. Check the installed pack and reload."
                )
            if data is None:
                return {k: v for k, v in self.current.items() if k != "expected"}
            code = action_code(data, self.current)
            plot = target(data, self.current)
            before = self.current
            self.current = None
            expected = json.dumps(before["expected"], separators=(",", ":"))
            reply = self.command(f"run {{code:{code},{plot},expected:{expected}}}")
            if "Atlas: Village changed. Action not run." in reply:
                raise ValueError(
                    "The village changed. Action not run. Review the current state."
                )
            messages = []
            for line in reply:
                if line.startswith(PREFIX):
                    self.current = village(line)
                else:
                    messages.append(line)
            if not self.current:
                raise ValueError("No confirmation. Check the game before retrying.")
            if data["action"] == "preview" and not self.current["plot"]:
                raise ValueError(" ".join(messages) or "No available plot.")
            if not messages:
                messages.append(
                    "Village state updated."
                    if before != self.current
                    else "No change reported. Check Horizon."
                )
            return {"message": " ".join(messages)}
