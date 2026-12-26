#!/usr/bin/env bash
# Builds the Sky Trees mod and installs it with the skyblock datapack into one Horizon instance.
# Every world created there later becomes a skyblock world. Existing worlds do not change.
# Usage: HORIZON_GAME_HOME=<instance folder> skyblock/install.sh
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
# No default: the selected instance can be one with normal worlds.
home="${HORIZON_GAME_HOME:?Set HORIZON_GAME_HOME to the folder of the skyblock instance (horizon-launcher instance list).}"
[[ -f "$home/horizon-mods.txt" ]] || { echo "No Horizon instance with mods at $home" >&2; exit 1; }
for mod in mekanism_horizon ae2_horizon; do
  grep -qx "mod.$mod:true" "$home/horizon-mods.txt" || { echo "Install $mod first (docs/skyblock.md)." >&2; exit 1; }
done

bun generate.ts
(cd mod && cargo horizon-mod build --wasm)
cp mod/target/horizon-mod/sky_trees.hmod "$home/horizon-mods/"
grep -q '^mod.sky_trees:' "$home/horizon-mods.txt" || echo 'mod.sky_trees:true' >>"$home/horizon-mods.txt"
packs="$home/new-world-datapacks"
mkdir -p "$packs"
rm -rf "$packs/skyblock"
cp -R pack "$packs/skyblock"
echo "Installed. Create a new world in this instance to play."
