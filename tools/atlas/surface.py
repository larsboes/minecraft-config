"""Draw one 16×16 chunk tile on demand from saved heights and block palettes."""

import functools
import struct
import zlib

from anvil import chunk, records
from world import block_name

SIDE = 256
COLORS = (
    (("water", "kelp", "seagrass", "bubble_column"), (48, 113, 165)),
    (("snow", "ice", "quartz", "white_"), (213, 227, 233)),
    (("lava", "magma"), (240, 99, 32)),
    (("leaves", "vine", "bamboo", "cactus"), (47, 105, 66)),
    (("grass", "moss", "fern", "wheat", "azalea"), (114, 156, 79)),
    (("sand", "birch", "path"), (216, 189, 125)),
    (("dirt", "mud", "podzol", "spruce", "dark_oak"), (121, 86, 59)),
    (("log", "planks", "wood", "chest", "barrel", "fence"), (180, 134, 83)),
    (("netherrack", "brick", "red_", "terracotta"), (157, 76, 62)),
    (("glass", "prismarine", "copper"), (100, 177, 174)),
    (("rail", "torch", "lantern", "gold", "bell"), (255, 202, 68)),
    (("deepslate", "black", "basalt", "obsidian"), (65, 66, 75)),
)


@functools.lru_cache(maxsize=2048)
def color(name):
    return next(
        (rgb for names, rgb in COLORS if any(n in name for n in names)), (142, 141, 134)
    )


def packed(data, bits, index):
    word, slot = divmod(index, 64 // bits)
    return (struct.unpack_from(">Q", data, word * 8)[0] >> (slot * bits)) & (
        (1 << bits) - 1
    )


def paint(buf, dx, dz, nbt):
    heights = nbt["Heightmaps"]["WORLD_SURFACE"]
    sections = {
        s["Y"]: s["block_states"] for s in nbt["sections"] if "block_states" in s
    }
    for i in range(256):
        z, x = divmod(i, 16)
        top = packed(heights, 9, i)
        if not top:
            continue
        y = nbt["yPos"] * 16 + top - 1
        states = sections[y // 16]
        palette = states["palette"]
        idx = (
            0
            if len(palette) == 1
            else packed(
                states["data"],
                max(4, (len(palette) - 1).bit_length()),
                (y % 16) * 256 + i,
            )
        )
        name = block_name(palette[idx]).removeprefix("minecraft:")
        north = packed(heights, 9, i - 16) if z else top
        shade = max(-32, min(32, (top - north) * 14))
        start = ((dz + z) * SIDE + dx + x) * 4
        buf[start : start + 3] = bytes(max(0, min(255, v + shade)) for v in color(name))
        buf[start + 3] = 255


def png_part(tag, data):
    return (
        struct.pack(">I", len(data))
        + tag
        + data
        + struct.pack(">I", zlib.crc32(tag + data))
    )


@functools.lru_cache(maxsize=80)
def surface(base, revision, tx, tz):
    path = base / "region" / f"r.{tx // 2}.{tz // 2}.mca"
    image = bytearray(SIDE * SIDE * 4)
    if path.exists():
        for (x, z), (_, data) in records(path).items():
            if (x // 16, z // 16) != (tx, tz):
                continue
            try:
                paint(image, x % 16 * 16, z % 16 * 16, chunk(data))
            except (
                ValueError,
                KeyError,
                TypeError,
                AttributeError,
                IndexError,
                struct.error,
                zlib.error,
            ):
                continue  # Keep the chunk status visible when no surface is available.
    stride = SIDE * 4
    pixels = b"".join(
        b"\0" + image[i : i + stride] for i in range(0, len(image), stride)
    )
    return (
        b"\x89PNG\r\n\x1a\n"
        + png_part(b"IHDR", struct.pack(">IIBBBBB", SIDE, SIDE, 8, 6, 0, 0, 0))
        + png_part(b"IDAT", zlib.compress(pixels, 3))
        + png_part(b"IEND", b"")
    )
