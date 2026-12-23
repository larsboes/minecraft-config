"""Build the client packs locally. Only models and shader edits live here."""

import argparse
import hashlib
import json
import tomllib
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo

import lighter

TOOLS = Path(__file__).parent
SOFTLIGHT = "3e97168d6c50800c55d02643e70d02ebe82db827cabbb67cc9fe0930da408378"
PACK = "Forever-Nature.zip"
SHADER = "forever_woods.hshader"
FOG = "post/sky_clouds_fog.wgsl"
# Above water only. Underwater views and the underside keep Softlight's blended water.
CLEAR_WATER = """        if clear_water && frame.eye_in == 0u && input.normal.y > -0.01 {
            let sun_shadow = select(1.0, shadow.r, dynamic_shadows && frame.has_shadow != 0u);
            let clear = woods_water(input, view_dir, wn, fresnel, light_final * glcolor_rgb,
                                    glcolor_rgb, lm_sky, sun_shadow);
            return Surface(vec4<f32>(clear, 1.0));
        }
"""
WATER_OPTIONS = """
[[options]]
id = "clear_water"
name = "Clear Water"
description = "See into shallow water. Deep water absorbs light. Off: Softlight's blended water."
type = "bool"
default = true

[[options]]
id = "water_mirror"
name = "Water Mirror"
description = "Mirror the shore in still water. Draws the world a second time at half resolution."
type = "bool"
default = true

[[options]]
id = "water_clarity"
name = "Water Clarity"
description = "How far you see into clear water. Higher is clearer."
type = "float"
default = 1.0
min = 0.25
max = 3.0
step = 0.25

[reflection]
option = "water_mirror"
"""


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
                "min_format": [97, 1],
                "max_format": [97, 1],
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


def shader(source, out):
    if hashlib.sha256(source.read_bytes()).hexdigest() != SOFTLIGHT:
        raise ValueError("Expected the unmodified Softlight 2.3.2 registry package")
    days = json.loads(
        (TOOLS.parent / "datapacks/packs/seasons/calendar.json").read_text()
    )["days"]
    with ZipFile(source) as base:
        for path in base.namelist():
            if path not in {"material.wgsl", "vertex.wgsl", "horizon-shaders.toml", FOG}:
                write(out, path, base.read(path))
        material = base.read("material.wgsl").decode().replace("\r\n", "\n")
        vertex = base.read("vertex.wgsl").decode()
        fog = base.read(FOG).decode().replace("\r\n", "\n")
        manifest = base.read("horizon-shaders.toml").decode().splitlines()

    write(out, FOG, lighter.patch(fog, lighter.FOG, "fog"))
    material = lighter.patch(material, lighter.MATERIAL, "material")

    options = {
        "dynamic_shadows": "true",
        "ssao": "true",
        "atm_fog": "0.08",
        "bloom": "0.25",
        "exposure": "1.60",
        "vibrance": "1.10",
    }
    option = None
    for i, line in enumerate(manifest):
        if line.startswith("id = "):
            option = line.split('"')[1] if '"' in line else None
        if line.startswith("default = ") and option in options:
            manifest[i] = "default = " + options.pop(option)
        if line == 'id = "softlight"':
            manifest[i] = 'id = "forever_woods"'
        if line == 'name = "Softlight"':
            manifest[i] = 'name = "Forever Woods"'
        if line.startswith("description = ") and i < 10:
            manifest[i] = (
                'description = "Seasonal woodland light. Modified Softlight 2.3.2, based on Mellow by TheCMK."'
            )
    if options:
        raise ValueError(f"Unknown settings: {options}")
    # First match wins. Only deciduous leaves change colour. Keep Softlight wind on both.
    first = manifest.index("[[materials]]")
    manifest[first:first] = [
        "[[materials]]",
        "id = 9",
        'blocks = ["oak_leaves", "birch_leaves", "dark_oak_leaves"]',
    ]
    manifest.extend(["[[materials]]", "id = 8", 'blocks = ["grass_block"]'])
    # Clear water: new options on Softlight's water page. The mirror pass runs only while its option is on.
    water_page = manifest.index('    "water_fog"', manifest.index('id = "water"'))
    manifest[water_page] = '    "water_fog",'
    manifest[water_page + 1 : water_page + 1] = [
        '    "clear_water",',
        '    "water_mirror",',
        '    "water_clarity"',
    ]
    manifest.extend(WATER_OPTIONS.splitlines())
    shadow = manifest.index('option = "dynamic_shadows"')
    manifest.insert(shadow + 1, 'distance_option = "shadow_distance"')
    terrain_page = manifest.index(
        '    "dynamic_shadows",', manifest.index('id = "terrain"')
    )
    manifest.insert(terrain_page + 1, '    "shadow_distance",')
    manifest.extend(lighter.SHADOW_OPTION.splitlines())
    for filename, code in (("material", material), ("vertex", vertex)):
        if "input.material == 1u" not in code:
            raise ValueError(f"Unknown leaf material in {filename}")
    leaves = "(input.material == 1u || input.material == 9u)"
    write(out, "vertex.wgsl", vertex.replace("input.material == 1u", leaves))
    material = material.replace("input.material == 1u", leaves)
    text = "\n".join(manifest) + "\n"
    if tomllib.loads(text)["id"] != "forever_woods":
        raise ValueError("Unexpected shader manifest")
    write(out, "horizon-shaders.toml", text)
    tint = (TOOLS / "woods.wgsl").read_text()
    original = "input.albedo.rgb * input.tint.rgb * input.ao"
    if material.count(original) != 1:
        raise ValueError("Softlight material changed")
    material = material.replace(
        original, "input.albedo.rgb * woods_tint(input) * input.ao"
    )
    # Hand clear water the scheme's water colour before Softlight darkens it for its alpha blend.
    shade = "        if dynamic_shadows && frame.has_shadow != 0u {\n            glcolor_rgb *= 0.66;"
    if material.count(shade) != 1:
        raise ValueError("Softlight water changed")
    material = material.replace(shade, CLEAR_WATER + shade)
    water = (TOOLS / "water.wgsl").read_text()
    write(
        out,
        "material.wgsl",
        f"const SEASON_DAYS: u32 = {days}u;\n{tint}\n{material}\n{water}",
    )


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("softlight", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    with ZipFile(args.output / PACK, "w") as out:
        nature(out)
    with ZipFile(args.output / SHADER, "w") as out:
        shader(args.softlight, out)


if __name__ == "__main__":
    main()
