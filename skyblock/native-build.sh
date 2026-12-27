#!/usr/bin/env bash
# Adapt the enabled Skyblock mods in a temporary build tree.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
if [[ $# != 1 || -z $1 ]]; then
  echo 'Usage: skyblock/native-build.sh INSTANCE_ID' >&2
  exit 2
fi
# shellcheck source=tools/horizon-paths.sh
source ../tools/horizon-paths.sh
instance() {
  "$launcher" --json instance list | jq -e --arg id "$1" '.[] | select(.id == $id)'
}
before=$(instance "$1")
home=$(jq -er --arg id "$1" '
  select(.id == $id and .kind == "own") |
  select(.version == "nightly-2026-12-25-0342a42" or ((.version // "") | startswith("native-0342a42-"))) | .home
' <<<"$before") || {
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
uv run --no-project compat/prepare.py native "$stage"
# A successful launcher exit can still mean a mod failed to compile.
"$launcher" native-build "$stage" --instance "$1"
version=$(instance "$1" | jq -er '.version')
built="$launcher_home/versions/$version/horizon-native-mods"
for source in "$stage"/*; do
  id=${source##*/}
  if [[ $version != native-0342a42-* ]] || ! cmp -s "$source/src/lib.rs" "$built/$id/src/lib.rs"; then
    echo "Incomplete native build ($id). Check native/build.log before opening a world." >&2
    "$launcher" instance version "$1" "$(jq -er '.version' <<<"$before")"
    exit 1
  fi
done
