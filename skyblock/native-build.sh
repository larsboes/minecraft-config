#!/usr/bin/env bash
# Build the installed Skyblock sources so the launcher's Build button uses the same fixes.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
if [[ $# -lt 1 || $# -gt 2 || -z $1 || (${2:-} != '' && $2 != --trust-native-code) ]]; then
  echo 'Usage: skyblock/native-build.sh INSTANCE_ID [--trust-native-code]' >&2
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
installed=$home/horizon-native-mods
stage=$(mktemp -d "$home/.skyblock-native.XXXXXX")
rollback=false
cleanup() {
  if [[ $rollback == true ]]; then
    echo 'Build failed. Restoring the previous packages and version.' >&2
    mv -f "$stage/previous/"*.hmod "$installed/"
    "$launcher" instance version "$1" "$(jq -er '.version' <<<"$before")"
  fi
  rm -rf "$stage"
}
trap 'cleanup "$1"' EXIT
src=$stage/src
uv run --no-project compat/prepare.py unpack "$home" "$src"
# Keep the mod's definition. Only the world pack should add it to non_treasure.
tag=data/minecraft/tags/enchantment/non_treasure.json
mod=$src/apothic_spawners
if ! jq -e --slurpfile pack "pack/$tag" '
  . == ($pack[0] + {replace:false}) and .values == ["apothic_spawners:capturing"]
' "$mod/$tag" >/dev/null || [[ ! -f $mod/data/apothic_spawners/enchantment/capturing.json ]]; then
  echo 'The Capturing definition or tag changed. Review Apothic Spawners before rebuilding.' >&2
  exit 1
fi
rm "$mod/$tag"
uv run --no-project compat/prepare.py native "$src"
uv run --no-project compat/prepare.py pack "$src" "$stage/packages"
mkdir "$stage/previous"
for file in "$stage/packages/"*.hmod; do
  cp "$installed/${file##*/}" "$stage/previous/"
done
rollback=true
mv -f "$stage/packages/"*.hmod "$installed/"
"$launcher" native-build --instance "$1" "${@:2}"
version=$(instance "$1" | jq -er '.version')
built="$launcher_home/versions/$version/horizon-native-mods"
# A successful launcher exit can still mean a mod failed to compile.
for file in "$installed/"*.hmod; do
  id=$(basename "$file" .hmod)
  grep -Fxq "mod.$id:true" "$home/horizon-mods.txt" || continue
  if [[ $version != native-0342a42-* ]] || ! unzip -p "$file" src/lib.rs | cmp -s - "$built/$id/src/lib.rs"; then
    echo "Incomplete native build ($id). Check native/build.log before opening a world." >&2
    exit 1
  fi
done
diff -qr "$src/sophisticatedcore/src" "$built/sophisticatedcore/src"
rollback=false
