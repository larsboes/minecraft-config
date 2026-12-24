#!/usr/bin/env bash
# Verify optional inputs in a temporary tree, never in the pack installed by the player.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
root=$(cd .. && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
# Never approve generated world destinations, even when the caller supplied a matching profile.
jq -e 'all(.actions[]; .action.dialog != "utility:travel")' packs/utility/data/utility/dialog/quick.json >/dev/null || {
  echo "Regenerate utility without HORIZON_TRAVEL_FILE before publication." >&2
  exit 1
}
# Multiple jq inputs can join into one valid document. Each file must stand alone.
printf '{"valid":true}' >"$tmp/with spaces.json"
bun check-json.ts "$tmp/with spaces.json"
printf '{"split":' >"$tmp/left.json"
printf 'true}' >"$tmp/right.json"
if bun check-json.ts "$tmp/left.json" "$tmp/right.json" 2>"$tmp/error"; then
  echo "Accepted a document split across two files." >&2
  exit 1
fi
grep -Fq "$tmp/left.json" "$tmp/error"
mkdir "$tmp/packs"
cp -R lib "$tmp/lib"
cp -R packs/utility "$tmp/packs/"
cd "$tmp/packs/utility"
unset HORIZON_TRAVEL_FILE
bun generate.ts >/dev/null
jq -e 'all(.actions[]; .action.dialog != "utility:travel")' data/utility/dialog/quick.json >/dev/null
export HORIZON_TRAVEL_FILE="$tmp/places.json"
echo '[{"name":"Harbour","x":120,"z":-80}]' >"$HORIZON_TRAVEL_FILE"
bun generate.ts >/dev/null
jq -e 'any(.actions[]; .action.dialog == "utility:travel")' data/utility/dialog/quick.json >/dev/null
grep -Fq 'x: 120, z: -80, name: "Harbour"' data/utility/function/travel/run.mcfunction
MINECRAFT_26_4_1_JAR='' python3 "$root/tools/world-pack.py" "$tmp/world.zip" >/dev/null 2>&1
unzip -p "$tmp/world.zip" forever_world/data/utility/function/travel/run.mcfunction >"$tmp/run"
grep -Fq 'name: "Harbour"' "$tmp/run"
echo '[{"name":"Bad!","x":1,"z":0}]' >"$HORIZON_TRAVEL_FILE"
if bun generate.ts >/dev/null 2>&1; then
  echo "Accepted an invalid Travel name" >&2
  exit 1
fi
echo "Travel: disabled, configured and invalid profiles checked."
