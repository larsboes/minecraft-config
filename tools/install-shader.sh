#!/usr/bin/env bash
# Build Forever Woods (shader) and Forever Nature (resource pack) from the pinned
# Softlight 2.3.2 archive (downloaded from GitHub if not already installed), test the
# build and copy both packs into the Horizon game folder.
# Usage: tools/install-shader.sh
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# shellcheck source=tools/horizon-paths.sh
source "$root/tools/horizon-paths.sh"
out="$root/.local/nature"
softlight="$game_home/shaderpacks/softlight-2.3.2.hshader"
if [[ ! -f "$softlight" ]]; then
  softlight="$out/softlight-2.3.2.hshader"
  if [[ ! -f "$softlight" ]]; then
    mkdir -p "$out"
    repo=$(python3 -c 'import tomllib; print(tomllib.load(open("'"$root"'/release/release.toml", "rb"))["softlight"]["repo"])')
    tag=$(python3 -c 'import tomllib; print(tomllib.load(open("'"$root"'/release/release.toml", "rb"))["softlight"]["tag"])')
    asset=$(python3 -c 'import tomllib; print(tomllib.load(open("'"$root"'/release/release.toml", "rb"))["softlight"]["asset"])')
    echo "Softlight not found locally; downloading $asset ($tag) from $repo..."
    if command -v gh >/dev/null 2>&1; then
      gh release download "$tag" --repo "$repo" --pattern "$asset" --output "$softlight"
    else
      curl -fsSL "https://github.com/$repo/releases/download/$tag/$asset" -o "$softlight"
    fi
  fi
fi

cd "$root"
uv run --python 3.13 client-packs/forever_nature.py "$softlight" "$out"
uv run --python 3.13 client-packs/test_forever_nature.py
mkdir -p "$game_home/resourcepacks" "$game_home/shaderpacks"
install -m 600 "$out/Forever-Nature.zip" "$game_home/resourcepacks/"
install -m 600 "$out/forever_woods.hshader" "$game_home/shaderpacks/"
echo "Installed. In game: select Forever Nature (Resource Packs) and Forever Woods (Shaders)."
