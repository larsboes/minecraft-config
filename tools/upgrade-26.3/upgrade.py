"""Rewrite 26.2 data-pack JSON to the 26.3 format (rules derived from vanilla 26.2 vs 26.3)."""

import argparse
import json
import pathlib

CRIT_KEYS = {
    "cause",
    "player",
    "entity",
    "location",
    "child",
    "parent",
    "partner",
    "projectile",
    "villager",
    "zombie",
    "killer",
    "victim",
    "lightning",
    "bystander",
    "source",
    "shooter",
    "item_entity",
    "target",
}


def merge(lst):
    lst = [conv(x) for x in lst]
    if len(lst) == 1:
        return lst[0]
    return {"type": "minecraft:all_of", "terms": lst}


def is_cond(o):
    return isinstance(o, dict) and "condition" in o and isinstance(o["condition"], str)


def conv_cond(o):
    o = dict(o)
    t = o.pop("condition")
    out = {"type": t}
    if t == "minecraft:block_state_property":
        out["type"] = "minecraft:match_block"
        out["blocks"] = o.pop("block")
        if "properties" in o:
            out["state"] = o.pop("properties")
    for k, v in o.items():
        out[k] = conv(v, parent=k)
    return out


def conv(o, parent=None, in_criterion=False):
    if isinstance(o, list):
        return [conv(x, parent) for x in o]
    if not isinstance(o, dict):
        return o
    if is_cond(o):
        return conv_cond(o)
    if (
        set(o) >= {"Name"}
        and set(o) <= {"Name", "Properties"}
        and isinstance(o["Name"], str)
    ):
        return {
            "id": o["Name"],
            **({"properties": o["Properties"]} if "Properties" in o else {}),
        }
    if o.get("type") == "minecraft:tag" and "name" in o:
        o = {**o, "items": "#" + o["name"]}
        del o["name"]
    out = {}
    for k, v in o.items():
        if k == "conditions" and isinstance(v, list):
            out["condition"] = merge(v)
        elif (
            k == "functions"
            and isinstance(v, list)
            and all(isinstance(x, dict) and "function" in x for x in v)
        ):
            out["modifier"] = mods(v)
        elif k == "conditions" and isinstance(v, dict) and "trigger_marker" not in v:
            ren = {
                "block": "blocks",
                "recipe": "recipes",
                "recipe_id": "recipes",
                "loot_table": "loot_tables",
            }
            v = {
                (ren[ck] if ck in ren and isinstance(cv, str) else ck): cv
                for ck, cv in v.items()
            }
            out[k] = {
                ck: (
                    merge(cv)
                    if ck in CRIT_KEYS
                    and isinstance(cv, list)
                    and cv
                    and all(is_cond(x) for x in cv)
                    else [merge(x) for x in cv]
                    if isinstance(cv, list)
                    and cv
                    and all(
                        isinstance(x, list) and x and all(is_cond(y) for y in x)
                        for x in cv
                    )
                    else conv(cv, ck)
                )
                for ck, cv in v.items()
            }
        elif (
            k == "tags"
            and isinstance(v, list)
            and all(isinstance(x, dict) and "id" in x and "expected" in x for x in v)
        ):
            out[k] = [
                {**x, "id": x["id"] if x["id"].startswith("#") else "#" + x["id"]}
                for x in v
            ]
        else:
            out[k] = conv(v, k)
    # 26.3: cookingtime is the base time; smokers and blast furnaces apply the fast multiplier themselves
    if (
        out.get("type") in ("minecraft:blasting", "minecraft:smoking")
        and "cookingtime" in out
    ):
        out["cookingtime"] = out["cookingtime"] * 2
    if (
        out.get("type")
        in (
            "minecraft:smelting",
            "minecraft:blasting",
            "minecraft:smoking",
            "minecraft:campfire_cooking",
        )
        and "cookingtime" not in out
    ):
        out["cookingtime"] = {
            "minecraft:smelting": 200,
            "minecraft:blasting": 200,
            "minecraft:smoking": 200,
            "minecraft:campfire_cooking": 100,
        }[out["type"]]
    return out


def conv_fn(f):
    f = dict(f)
    t = f.pop("function")
    return {"type": t, **conv(f)}


def mods(v):
    v = [conv_fn(x) for x in v]
    return v[0] if len(v) == 1 else v


def convert_file(src, dst):
    o = json.loads(src.read_text())
    dst.parent.mkdir(parents=True, exist_ok=True)
    dst.write_text(json.dumps(conv(o), indent=2, ensure_ascii=False) + "\n")


DATA_FORMAT = (121, 0)  # data_major/data_minor in the 26.3 server jar's version.json


def upgrade_function(text):
    """Inline loot modifiers in commands (item modify ... {...}) use "type" like the JSON files."""
    return text.replace('{"function":"minecraft:', '{"type":"minecraft:')


def upgrade_pack(src, dst):
    """Copy one pack folder, rewriting its JSON, functions and pack.mcmeta for 26.3."""
    for f in src.rglob("*"):
        if not f.is_file():
            continue
        out = dst / f.relative_to(src)
        out.parent.mkdir(parents=True, exist_ok=True)
        if f.name == "pack.mcmeta":
            meta = json.loads(f.read_text())
            meta["pack"].pop("pack_format", None)
            meta["pack"]["min_format"] = list(DATA_FORMAT)
            meta["pack"]["max_format"] = DATA_FORMAT[0]
            out.write_text(json.dumps(meta, indent=2, ensure_ascii=False) + "\n")
        elif f.suffix == ".json":
            convert_file(f, out)
        elif f.suffix == ".mcfunction":
            out.write_text(upgrade_function(f.read_text()))
        else:
            out.write_bytes(f.read_bytes())


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("src", type=pathlib.Path, help="folder of 26.2 packs")
    parser.add_argument("dst", type=pathlib.Path, help="separate output directory")
    args = parser.parse_args()
    src, dst = args.src.resolve(), args.dst.resolve()
    if not src.is_dir():
        parser.error(f"Source directory not found: {src}")
    if dst.is_relative_to(src) or src.is_relative_to(dst):
        parser.error("Choose separate input and output directories. Do not nest them.")
    packs = sorted(p for p in src.iterdir() if (p / "pack.mcmeta").is_file())
    if not packs:
        parser.error(f"No pack folders found in {src}")
    for pack in packs:
        upgrade_pack(pack, dst / pack.name)
        print("upgraded", pack.name)
