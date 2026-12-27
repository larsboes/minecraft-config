#!/usr/bin/env bash
# Regenerates the skyblock pack and mod files in a temporary folder and compares them.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
temp="$(mktemp -d)"
trap 'rm -rf "$temp"' EXIT
mkdir -p "$temp/datapacks" "$temp/skyblock/mod/src"
cp -R ../datapacks/lib "$temp/datapacks/lib"
cp ./*.ts "$temp/skyblock/"
(cd "$temp/skyblock" && bun generate.ts)
bun balance.ts --check
# The local native build omits this contribution. Keep it required without replacing other enchantments.
jq -e '. == {"values": ["apothic_spawners:capturing"]}' pack/data/minecraft/tags/enchantment/non_treasure.json >/dev/null
for path in pack mod/assets mod/data mod/src/trees.generated.rs mod/src/quests.generated.rs; do
  diff -r "$path" "$temp/skyblock/$path"
done
find pack mod/assets mod/data -type f \( -name '*.json' -o -name 'pack.mcmeta' \) -print0 | xargs -0 bun ../datapacks/check-json.ts
