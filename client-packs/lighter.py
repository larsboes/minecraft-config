"""Speed patches for Forever Woods. The patches skip work whose result Softlight throws away, so the
picture stays the same. The shadow distance is a real trade, so it is an option.
docs/benchmarks.md has the measurements.

A patch is (old text, new text). The old text must occur exactly once in the pinned Softlight.
"""

FOG = [
    # Near terrain keeps its colour: at 0.35 of the fog's end the sky's share is under 0.1 %.
    ("    let sky_col = get_mellow_sky(dir);\n", ""),
    (
        "        color = mix(sky_col, color, strength);",
        """        if dist > 0.35 * fog_end {
            color = mix(get_mellow_sky(dir), color, strength);
        }""",
    ),
    # Past 53 blocks the radius is under half a pixel, so each sample reads its own pixel.
    (
        """    if !ssao {
        return color;
    }
    let radius""",
        """    if !ssao || dist > 53.4 {
        return color;
    }
    // Distance along a ray goes with 1 / (a * depth + b). The rays are at most 4 pixels apart.
    let a_w = frame.projection_inverse[2].w;
    let b_w = frame.projection_inverse[3].w;
    let scaled = dist * (a_w * depth_at(uv) + b_w);
    let radius""",
    ),
    (
        "            let s_dist = length(view_position(sample_uv, sd));\n            let diff = dist - s_dist;",
        "            let diff = dist - scaled / (a_w * sd + b_w);",
    ),
]

# The shadow pass draws the terrain in its square again, so its cost follows the distance.
SHADOW_OPTION = """
[[options]]
id = "shadow_distance"
name = "Shadow Distance"
description = "How far moving shadows reach, in blocks. Beyond it, light comes from the sky level only. Lower is faster, and near shadows get sharper."
type = "choice"
values = ["48", "64", "96", "128"]
default = "64"
"""

MATERIAL = [
    # Fade over the last quarter of the distance, so a shorter one keeps most of its range.
    (
        "    let fade = smoothstep(frame.shadow_distance - 32.0, frame.shadow_distance, dist);\n    if fade >= 1.0 {",
        "    let fade = smoothstep(frame.shadow_distance * 0.75, frame.shadow_distance, dist);\n    if fade >= 1.0 {",
    ),
    (
        "            let fade = smoothstep(frame.shadow_distance - 32.0, frame.shadow_distance, dist);\n            let sss_phase",
        "            let fade = smoothstep(frame.shadow_distance * 0.75, frame.shadow_distance, dist);\n            let sss_phase",
    ),
    # The tint of coloured glass matters only where the sun arrives.
    (
        "    let trans_lit = textureSampleCompareLevel(shadow_map_translucent, shadow_sampler, sp.xy, sp.z);\n",
        "",
    ),
    (
        "    if lit > 0.5 && trans_lit < 0.5 {",
        "    if lit > 0.5 && textureSampleCompareLevel(shadow_map_translucent, shadow_sampler, sp.xy, sp.z) < 0.5 {",
    ),
    # Without skylight the sun terms are multiplied by zero. Water still reads its shadow.
    (
        "        shadow = sample_shadow(input.position, flat_normal, lm_sky, ndotl_flat, do_sss);",
        """        if lm_sky > 0.0 || input.fluid != 0u {
            shadow = sample_shadow(input.position, flat_normal, lm_sky, ndotl_flat, do_sss);
        } else {
            shadow = vec3<f32>(0.0);
        }""",
    ),
    (
        "        if do_sss {\n            let dist",
        "        if do_sss && any(shadow > vec3<f32>(0.0)) {\n            let dist",
    ),
]


def patch(text, patches, name):
    for old, new in patches:
        if text.count(old) != 1:
            raise ValueError(f"Softlight {name} changed: {old.strip()[:60]!r}")
        text = text.replace(old, new)
    return text
