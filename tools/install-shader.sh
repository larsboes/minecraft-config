#!/usr/bin/env bash
# Build Forever Woods (shader) and Forever Nature (resource pack), test them and copy them into
# the Horizon game folder.
# Usage: tools/install-shader.sh
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# shellcheck source=tools/horizon-paths.sh
source "$root/tools/horizon-paths.sh"
game_home="$(horizon_game_home)"
out="$root/.local/nature"

cd "$root"
uv run --python 3.13 client-packs/forever_nature.py "$out"
uv run --python 3.13 client-packs/test_forever_nature.py
mkdir -p "$game_home/resourcepacks" "$game_home/shaderpacks"
install -m 600 "$out/Forever-Nature.zip" "$game_home/resourcepacks/"
install -m 600 "$out/forever_woods.hshader" "$game_home/shaderpacks/"
echo "Installed. In game: select Forever Nature (Resource Packs) and Forever Woods (Shaders)."
