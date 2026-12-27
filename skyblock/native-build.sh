#!/usr/bin/env bash
# Build the instance's enabled native mods without the premature Capturing tag.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
if [[ $# != 1 || -z $1 ]]; then
  echo 'Usage: skyblock/native-build.sh INSTANCE_ID' >&2
  exit 2
fi
home=$(horizon-launcher --json instance list | jq -er --arg id "$1" '
  .[] | select(.id == $id and .kind == "own") |
  select(.version == "nightly-2026-12-25-0342a42" or ((.version // "") | startswith("native-0342a42-"))) | .home
') || {
  echo 'Select a separate Skyblock instance pinned to Horizon 0342a42.' >&2
  exit 1
}
if lsof "$home/logs/latest.log" >/dev/null 2>&1; then
  echo 'Close the game first.' >&2
  exit 1
fi
python3 ../tools/mod_scan.py "$home"
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
for file in "$home"/horizon-native-mods/*.hmod; do
  id=$(basename "$file" .hmod)
  grep -Fxq "mod.$id:true" "$home/horizon-mods.txt" || continue
  unzip -q "$file" -d "$stage/$id"
done
# Keep the mod's definition. Only the world pack should add it to non_treasure.
tag=data/minecraft/tags/enchantment/non_treasure.json
mod=$stage/apothic_spawners
if ! jq -e --slurpfile pack "pack/$tag" '
  . == ($pack[0] + {replace:false}) and .values == ["apothic_spawners:capturing"]
' "$mod/$tag" >/dev/null || [[ ! -f $mod/data/apothic_spawners/enchantment/capturing.json ]]; then
  echo 'The Capturing definition or tag changed. Review Apothic Spawners before rebuilding.' >&2
  exit 1
fi
rm "$mod/$tag"
horizon-launcher native-build "$stage" --instance "$1"
