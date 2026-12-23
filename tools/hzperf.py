"""Summarise a Horizon performance capture (.hzperf) without the web viewer.

Usage:
  uv run tools/hzperf.py spans FILE [N]           time per tick of the N slowest spans
  uv run tools/hzperf.py stacks FILE [N] [FILTER]  share of samples per function

`horizon-server report` and `horizon-ctl profile` write the file. It is a gzip-compressed
protobuf without a published schema. The field numbers below were read from captures of
nightly-2026-12-20-c666da0 and can change with a Horizon update:
  3      strings: 2 = id, 3 = text
  16     span table: 4 = ticks, 5 = spans (1 = name id, 4 = total ms, 5 = self ms, 6 = calls)
  18     samples: 6.1 = frame name ids, 7.1 = stack parent, 7.2 = stack frame, 9.1 = sample stack
"""

import argparse
import gzip
import struct
from collections import Counter


def varint(buf: bytes, i: int) -> tuple[int, int]:
    result = shift = 0
    while True:
        byte = buf[i]
        i += 1
        result |= (byte & 0x7F) << shift
        shift += 7
        if byte < 0x80:
            return result, i


def fields(buf: bytes) -> list[tuple[int, int, object]]:
    out, i = [], 0
    while i < len(buf):
        key, i = varint(buf, i)
        number, wire = key >> 3, key & 7
        if wire == 0:
            value, i = varint(buf, i)
        elif wire == 1:
            value, i = buf[i : i + 8], i + 8
        elif wire == 5:
            value, i = buf[i : i + 4], i + 4
        elif wire == 2:
            length, i = varint(buf, i)
            value, i = buf[i : i + length], i + length
        else:
            raise ValueError(f"unsupported wire type {wire}")
        out.append((number, wire, value))
    return out


def packed(buf: bytes) -> list[int]:
    out, i = [], 0
    while i < len(buf):
        value, i = varint(buf, i)
        out.append(value)
    return out


def strings(top: list) -> dict[int, str]:
    names = {}
    for number, _, value in top:
        if number == 3:
            entry = {n: v for n, _, v in fields(value)}
            if 3 in entry:
                names[entry.get(2)] = entry[3].decode("utf-8", "replace")
    return names


def spans(top: list, limit: int) -> None:
    names = strings(top)
    for number, _, value in top:
        if number != 16:
            continue
        table = fields(value)
        ticks = next(v for n, _, v in table if n == 4)
        rows = []
        for n, _, v in table:
            if n == 5:
                span = {a: c for a, _, c in fields(v)}
                total = struct.unpack("<d", span[4])[0] if 4 in span else 0.0
                rows.append(
                    (total / ticks, span.get(6), names.get(span.get(1), span.get(1)))
                )
        print(f"section: {ticks} ticks")
        for ms, calls, name in sorted(rows, reverse=True)[:limit]:
            print(f"{ms:8.3f} ms/tick  calls {calls}  {name}")


def stacks(top: list, limit: int, needle: str) -> None:
    names = strings(top)
    samples_section = next((v for n, _, v in top if n == 18), None)
    if samples_section is None:
        raise ValueError("This capture has no stack samples. Try the spans command.")
    section = {n: v for n, _, v in fields(samples_section)}

    def column(sub: int, field: int) -> list[int]:
        return packed(next(v for n, _, v in fields(section[sub]) if n == field))

    frame_name = [names.get(i, str(i)) for i in column(6, 1)]
    parent, frame, samples = column(7, 1), column(7, 2), column(9, 1)
    inclusive: Counter[str] = Counter()
    for stack in samples:
        seen = set()
        while True:
            name = frame_name[frame[stack]]
            if name not in seen:
                inclusive[name] += 1
                seen.add(name)
            if stack == 0 or parent[stack] == stack:
                break
            stack = parent[stack]
    print(f"{len(samples)} samples")
    shown = 0
    for name, count in inclusive.most_common():
        if needle in name:
            print(f"{count / len(samples) * 100:5.1f}%  {name[:160]}")
            shown += 1
            if shown == limit:
                break


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    commands = parser.add_subparsers(dest="command", required=True)
    for name in ("spans", "stacks"):
        command = commands.add_parser(name)
        command.add_argument("capture", help="Horizon .hzperf file")
        command.add_argument("limit", type=int, nargs="?", default=20)
        if name == "stacks":
            command.add_argument("filter", nargs="?", default="", help="name substring")
    args = parser.parse_args()
    try:
        with gzip.open(args.capture) as capture:
            top = fields(capture.read())
        if args.command == "spans":
            spans(top, args.limit)
        else:
            stacks(top, args.limit, args.filter)
    except (OSError, ValueError) as error:
        parser.error(str(error))


if __name__ == "__main__":
    main()
