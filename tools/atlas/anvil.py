"""Read Java NBT and compact selected Anvil regions without re-encoding kept chunks."""

import gzip
import struct
import sys
import zlib
from pathlib import Path

DATA_VERSION = 5141
SECTOR = 4096
LIMIT = 16 << 20


def unpack(data):
    """Decode metadata. Keep array payloads as views, not millions of block indices."""
    buf = memoryview(data)
    pos = 0

    def take(n):
        nonlocal pos
        if n < 0 or pos + n > len(buf):
            raise ValueError("Invalid NBT length")
        pos += n
        return buf[pos - n : pos]

    def number(n):
        return int.from_bytes(take(n), "big", signed=True)

    def string():
        return bytes(take(int.from_bytes(take(2), "big"))).decode("utf8", "replace")

    def value(kind, depth=0):
        if depth > 80:
            raise ValueError("NBT is too deeply nested")
        if kind in (1, 2, 3, 4):
            return number(1 << (kind - 1))
        if kind in (5, 6):
            return struct.unpack(
                ">f" if kind == 5 else ">d", take(4 if kind == 5 else 8)
            )[0]
        if kind in (7, 11, 12):
            return take(number(4) * {7: 1, 11: 4, 12: 8}[kind])
        if kind == 8:
            return string()
        if kind == 9:
            child, size = number(1), number(4)
            if not 0 <= size <= min(len(buf) - pos, 1_000_000):
                raise ValueError("Invalid NBT list")
            return [value(child, depth + 1) for _ in range(size)]
        if kind == 10:
            fields = {}
            while child := number(1):
                name = string()
                fields[name] = value(child, depth + 1)
            return fields
        raise ValueError("Invalid NBT type")

    if number(1) != 10:
        raise ValueError("Expected compound")
    string()
    root = value(10)
    if pos != len(buf):
        raise ValueError("Extra bytes after NBT")
    return root


def metadata(path):
    with gzip.open(path) as stream:
        return unpack(stream.read(LIMIT))


def checked_level(world):
    level = metadata(world / "level.dat")["Data"]
    if level.get("DataVersion") != DATA_VERSION:
        raise ValueError("Select a fresh Java 26.4.1 world. Do not upgrade an older save.")
    return level


def chunk(record):
    n = int.from_bytes(record[:4], "big")
    if not 1 < n <= len(record) - 4:
        raise ValueError("Invalid record length")
    codec = record[4]
    payload = record[5 : 4 + n]
    if codec in (1, 2):
        decoder = zlib.decompressobj(31 if codec == 1 else 15)
        payload = decoder.decompress(payload, LIMIT)
        if not decoder.eof or decoder.unused_data:
            raise ValueError("Invalid compressed chunk")
    elif codec != 3:
        raise ValueError("Unsupported compression or external chunk")
    return unpack(payload)


def records(path: Path):
    """Validate the entire allocation table before returning any record."""
    _, rx, rz, _ = path.name.split(".")
    raw = memoryview(path.read_bytes())
    if not raw:  # Horizon creates empty files for regions without records.
        return {}
    if len(raw) < 2 * SECTOR or len(raw) % SECTOR:
        raise ValueError(f"Invalid region size: {path.name}")
    used = {0, 1}
    result = {}
    for i, (entry,) in enumerate(struct.iter_unpack(">I", raw[:SECTOR])):
        if not entry:
            continue
        start, size = entry >> 8, entry & 255
        end = start + size
        if (
            not size
            or end * SECTOR > len(raw)
            or not used.isdisjoint(range(start, end))
        ):
            raise ValueError(f"Invalid sector allocation: {path.name}")
        used.update(range(start, end))
        x, z = int(rx) * 32 + i % 32, int(rz) * 32 + i // 32
        result[x, z] = (
            raw[SECTOR + i * 4 : SECTOR + i * 4 + 4],
            raw[start * SECTOR : end * SECTOR],
        )
    return result


def compact(source, destination, selected):
    entries = records(source)
    keep = {key: pair for key, pair in entries.items() if key not in selected}
    header = bytearray(2 * SECTOR)
    if keep:
        with destination.open("xb") as out:
            out.seek(len(header))
            for (x, z), (stamp, record) in keep.items():
                i = 4 * (x % 32 + 32 * (z % 32))
                entry = (out.tell() // SECTOR << 8) | (len(record) // SECTOR)
                struct.pack_into(">I", header, i, entry)
                header[SECTOR + i : SECTOR + i + 4] = stamp
                out.write(record)
            out.seek(0)
            out.write(header)
        if records(destination) != keep:
            raise ValueError(f"Verification failed: {source.name}")
    return len(entries) - len(keep)


if __name__ == "__main__":
    # The installer needs the same version gate before replacing any packs.
    try:
        checked_level(Path(sys.argv[1]))
    except (OSError, EOFError, KeyError, ValueError, zlib.error) as error:
        sys.exit(f"Cannot install packs: {error}")
