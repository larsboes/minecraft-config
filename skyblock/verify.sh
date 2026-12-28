#!/usr/bin/env bash
# Regenerates the skyblock pack and mod files in a temporary folder and compares them.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
temp="$(mktemp -d)"
trap 'rm -rf "$temp"' EXIT
mkdir -p "$temp/datapacks" "$temp/skyblock/mod/src"
cp -R ../datapacks/lib "$temp/datapacks/lib"
cp ./*.ts names.generated.json "$temp/skyblock/"
(cd "$temp/skyblock" && bun generate.ts)
bun balance.ts --check
python3 compat/test_backups.py
for tests in ingredients clicks fuel queue; do
  rustc --edition 2024 --test "compat/$tests.rs" -o "$temp/$tests"
  "$temp/$tests"
done

# Mentioning the executable and instance together in a shell must not block a closed instance.
if command -v lsof >/dev/null; then
  mkdir "$temp/closed-instance"
  bash -c 'source ../tools/horizon-paths.sh; horizon_require_closed "$1"' \
    'horizon-client closed-instance' "$temp/closed-instance"
fi

# Preserve existing rules, including a final line without a newline. A second install must be inert.
rules="$temp/config/item_scroller/rules.txt"
mkdir -p "${rules%/*}"
printf 'menu sophisticatedbackpacks:grid_27\nmenu example:custom' >"$rules"
python3 compat/prepare.py rules "$temp"
cp "$rules" "$temp/first"
python3 compat/prepare.py rules "$temp"
cmp "$rules" "$temp/first"
grep -Fxq 'menu example:custom' "$rules"
for size in 27 45 54 81 108 120; do
  menu="sophisticatedbackpacks:grid_$size"
  if grep -Fxq "menu $menu" "$rules"; then exit 1; fi
  for ((slot = size; slot < size + 21; slot++)); do
    echo "slot $menu $slot"
  done >"$temp/expected"
  grep -F "slot $menu " "$rules" >"$temp/actual"
  cmp "$temp/expected" "$temp/actual"
done

# The local native build omits this contribution. Keep it required without replacing other enchantments.
jq -e '. == {"values": ["apothic_spawners:capturing"]}' pack/data/minecraft/tags/enchantment/non_treasure.json >/dev/null
for path in pack mod/assets mod/data compat/furnaces.generated.rs mod/src/trees.generated.rs mod/src/quests.generated.rs; do
  diff -r "$path" "$temp/skyblock/$path"
done
find pack mod/assets mod/data -type f \( -name '*.json' -o -name 'pack.mcmeta' \) -print0 | xargs -0 bun ../datapacks/check-json.ts
