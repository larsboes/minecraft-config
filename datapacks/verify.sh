#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly REPO_ROOT

command -v bun >/dev/null || { echo "bun is required" >&2; exit 1; }
command -v jq >/dev/null || { echo "jq is required" >&2; exit 1; }

temp_root="$(mktemp -d)"
trap 'rm -rf "$temp_root"' EXIT
mkdir -p "$temp_root/packs"
cp -R "$REPO_ROOT/lib" "$temp_root/lib"

while IFS= read -r pack_dir; do
  pack_name="$(basename "$pack_dir")"
  cp -R "$pack_dir" "$temp_root/packs/$pack_name"
  (cd "$temp_root/packs/$pack_name" && bun generate.ts >/dev/null)

  diff -ru "$pack_dir/data" "$temp_root/packs/$pack_name/data"
  cmp "$pack_dir/pack.mcmeta" "$temp_root/packs/$pack_name/pack.mcmeta"
  if [[ -f "$pack_dir/atlas.generated.json" ]]; then
    cmp "$pack_dir/atlas.generated.json" "$temp_root/packs/$pack_name/atlas.generated.json"
  fi
  if [[ -f "$pack_dir/mod-table.generated.rs" ]]; then
    cmp "$pack_dir/mod-table.generated.rs" "$temp_root/packs/$pack_name/mod-table.generated.rs"
  fi
done < <(find "$REPO_ROOT/packs" -mindepth 1 -maxdepth 1 -type d -exec test -f '{}/generate.ts' ';' -print | sort)

find "$REPO_ROOT/packs" -type f \( -name '*.json' -o -name 'pack.mcmeta' \) -print0 \
  | xargs -0 bun "$REPO_ROOT/check-json.ts"

if grep -rnE --include='*.json' '"(on_click|button_width)"' "$REPO_ROOT/packs"; then
  echo "Obsolete dialog fields found." >&2
  exit 1
fi

if [[ -n "$(find "$REPO_ROOT/packs" -type f -name '._*' -print -quit)" ]]; then
  echo "AppleDouble metadata found in a datapack." >&2
  exit 1
fi

missing_dialog=false
while IFS= read -r dialog_id; do
  namespace="${dialog_id%%:*}"
  dialog_path="${dialog_id#*:}"
  if [[ -z "$(find "$REPO_ROOT/packs" -path "*/data/$namespace/dialog/$dialog_path.json" -print -quit)" ]]; then
    echo "Missing dialog target: $dialog_id" >&2
    missing_dialog=true
  fi
done < <(
  find "$REPO_ROOT/packs" -type f -path '*/dialog/*.json' -print0 \
    | xargs -0 jq -r \
      '.. | objects | select(.type? == "minecraft:show_dialog" or .action? == "show_dialog") | .dialog' \
    | sort -u
)

if [[ "$missing_dialog" == true ]]; then
  exit 1
fi

bun "$REPO_ROOT/test-quests.ts"
bun "$REPO_ROOT/test-sack-costs.ts"
bun "$REPO_ROOT/test-workforce.ts"
bun "$REPO_ROOT/test-economy.ts"

echo "Generated output is deterministic; JSON and dialog targets are valid."
