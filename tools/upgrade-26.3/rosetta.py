"""Check upgrade.py against Mojang's own data.

Converts every vanilla 26.2 file of the given registries with upgrade.conv and compares the
result with the same file in vanilla 26.3. A file that differs is either a format rule
upgrade.py lacks, or a content change Mojang made in 26.3 (check which before adding a rule).

Usage: uv run python rosetta.py --vanilla .local/vanilla advancement loot_table recipe enchantment
The vanilla folder holds 26.2/data and 26.3/data, unpacked from the server jars
(see fetch-vanilla.sh).
"""

import argparse
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).parent))
from upgrade import conv


def norm(o):
    """Compare 1.0 and 1 as equal; vanilla 26.3 writes some floats as integers."""
    if isinstance(o, float) and o.is_integer():
        return int(o)
    if isinstance(o, dict):
        return {k: norm(v) for k, v in o.items()}
    if isinstance(o, list):
        return [norm(v) for v in o]
    return o


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--vanilla", required=True, type=pathlib.Path)
    ap.add_argument("registries", nargs="+")
    args = ap.parse_args()
    old = args.vanilla / "26.2/data/minecraft"
    new = args.vanilla / "26.3/data/minecraft"
    for reg in args.registries:
        same, differ = 0, []
        for f in sorted((old / reg).rglob("*.json")):
            g = new / reg / f.relative_to(old / reg)
            if not g.exists():
                continue
            if norm(conv(json.loads(f.read_text()))) == norm(json.loads(g.read_text())):
                same += 1
            else:
                differ.append(str(f.relative_to(old / reg)))
        print(f"{reg}: {same} identical, {len(differ)} differ")
        for name in differ[:8]:
            print("   ", name)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
