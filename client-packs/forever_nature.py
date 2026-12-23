"""Build the client packs: Forever Nature (models) and Forever Woods (shader)."""

import argparse
import json
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo

TOOLS = Path(__file__).parent
PACK = "Forever-Nature.zip"
SHADER = "forever_woods.hshader"
SOURCE = TOOLS / "forever_woods"


def write(out, path, data):
    if isinstance(data, dict):
        data = json.dumps(data, separators=(",", ":"))
    out.writestr(ZipInfo(path), data, compress_type=ZIP_DEFLATED)


def blade(angle, width, height, x, z, tinted):
    face = {"texture": "#plant", "uv": [0, 0, 16, 16]}
    if tinted:
        face["tintindex"] = 0
    return {
        "from": [x - width / 2, 0, z],
        "to": [x + width / 2, height, z],
        "rotation": {"origin": [x, 0, z], "axis": "y", "angle": angle},
        "shade_direction_override": "up",
        "faces": {"north": face, "south": face},
    }


def plant(out, name, profiles, tinted=False, tuft=False):
    variants = []
    for i, (height, width) in enumerate(profiles):
        elements = [blade(a, width, height, 8, 8, tinted) for a in (-45, 45)]
        if tuft:
            elements.append(blade(22.5, 10, round(height * 0.62), 6, 5, tinted))
        model = f"{name}_{i}"
        write(
            out,
            f"assets/forever/models/block/{model}.json",
            {
                "ambientocclusion": False,
                "textures": {"plant": f"minecraft:block/{name}", "particle": "#plant"},
                "elements": elements,
            },
        )
        for angle in (0, 90, 180, 270):
            variants.append({"model": f"forever:block/{model}", "y": angle})
    return variants


def block(out, name, variants):
    write(out, f"assets/minecraft/blockstates/{name}.json", {"variants": variants})


def nature(out):
    write(
        out,
        "pack.mcmeta",
        {
            "pack": {
                "description": "Forever Nature",
                "min_format": [104, 0],
                "max_format": [104, 0],
            }
        },
    )
    for name in ("short_grass", "fern"):
        block(
            out, name, {"": plant(out, name, [(9, 15), (13, 19), (16, 20)], True, True)}
        )
    for name in ("tall_grass", "large_fern"):
        # Keep both halves aligned even if the two blocks choose different variants.
        bottom = plant(out, name + "_bottom", [(16, 20)], True)
        top = plant(out, name + "_top", [(12, 20), (16, 20)], True)
        block(out, name, {"half=lower": bottom[:1], "half=upper": top[::4]})
    for name in (
        "dandelion",
        "poppy",
        "blue_orchid",
        "cornflower",
        "oxeye_daisy",
        "allium",
        "azure_bluet",
    ):
        block(out, name, {"": plant(out, name, [(12, 16), (15, 18), (16, 20)])})
    for name in ("red_mushroom", "brown_mushroom"):
        block(out, name, {"": plant(out, name, [(12, 15), (16, 19)])})
    block(
        out, "seagrass", {"": plant(out, "seagrass", [(12, 16), (16, 19)], False, True)}
    )
    for name in ("stone", "gravel", "moss_block"):
        block(
            out,
            name,
            {
                "": [
                    {"model": f"minecraft:block/{name}", "y": y}
                    for y in range(0, 360, 90)
                ]
            },
        )
    # Stretch only the tinted fringe on exposed sides. Snowy sides use the original model.
    sides = ("north", "south", "east", "west")
    faces = {d: {"texture": "#side", "cullface": d} for d in sides}
    faces["up"] = {"texture": "#top", "cullface": "up", "tintindex": 0}
    faces["down"] = {"texture": "#bottom", "cullface": "down"}
    fringe = {
        d: {"texture": "#overlay", "uv": [0, 0, 16, 11], "tintindex": 0, "cullface": d}
        for d in sides
    }
    write(
        out,
        "assets/forever/models/block/bank.json",
        {
            "parent": "minecraft:block/grass_block",
            "elements": [
                {"from": [0, 0, 0], "to": [16, 16, 16], "faces": f}
                for f in (faces, fringe)
            ],
        },
    )
    block(
        out,
        "grass_block",
        {
            "snowy=false": [
                {"model": model, "y": y}
                for y in range(0, 360, 90)
                for model in ("minecraft:block/grass_block", "forever:block/bank")
            ],
            "snowy=true": {"model": "minecraft:block/grass_block_snow"},
        },
    )


def sources():
    """The shader's files by archive path, sorted, so two builds are the same."""
    files = (p for p in SOURCE.rglob("*") if p.is_file())
    return {
        p.relative_to(SOURCE).as_posix(): p.read_bytes()
        for p in sorted(files)
        if p.name == "LICENSE" or p.suffix in {".md", ".png", ".toml", ".wgsl"}
    }


def shader(out):
    for path, data in sources().items():
        write(out, path, data)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    with ZipFile(args.output / PACK, "w") as out:
        nature(out)
    with ZipFile(args.output / SHADER, "w") as out:
        shader(out)


if __name__ == "__main__":
    main()
