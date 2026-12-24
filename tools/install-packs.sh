#!/usr/bin/env bash
# Copy the generated datapacks into a Horizon world and, if the game is open with
# Agent Control on, reload them and list any function Horizon fails to load.
# Usage: HORIZON_WORLD=<world folder> tools/install-packs.sh [pack ...]   (default: every pack)
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# shellcheck source=tools/horizon-paths.sh
source "$root/tools/horizon-paths.sh"
game_home="$(horizon_game_home)"
world="$game_home/saves/${HORIZON_WORLD:?Set HORIZON_WORLD to an existing world folder name.}"
if [[ "$HORIZON_WORLD" == */* || "$HORIZON_WORLD" == . || "$HORIZON_WORLD" == .. ]]; then
  echo "Use a world folder name, not a path." >&2
  exit 1
fi
if [[ ! -d "$world" ]]; then
  echo "No world at $world" >&2
  echo "Set HORIZON_WORLD to a folder in $game_home/saves/ (create the world in game first)." >&2
  if [[ -d "$game_home/saves" ]]; then
    echo "Available worlds:" >&2
    ls -1 "$game_home/saves" >&2
  fi
  exit 1
fi

python3 "$root/tools/atlas/anvil.py" "$world"
packs=("$@")
if (( ${#packs[@]} == 0 )); then
  for d in "$root"/datapacks/packs/*/; do packs+=("$(basename "$d")"); done
fi

for pack in "${packs[@]}"; do
  [[ "$pack" =~ ^[a-z0-9_]+$ ]] || { echo "Invalid pack name: $pack" >&2; exit 1; }
  src="$root/datapacks/packs/$pack"
  [[ -f "$src/pack.mcmeta" ]] || { echo "Unknown pack: $pack" >&2; exit 1; }
  dst="$world/datapacks/$pack"
  rm -rf "$dst"
  mkdir -p "$dst"
  cp "$src/pack.mcmeta" "$dst/"
  cp -R "$src/data" "$dst/data"
done
echo "Installed ${#packs[@]} pack(s) into $world"

ctl="$(horizon_ctl || true)"
if [[ -n "$ctl" ]] && command -v jq >/dev/null &&
  [[ "$("$ctl" status 2>/dev/null | jq -r '.server.address // empty')" == local ]] &&
  [[ "$("$ctl" state | jq -r '.world // empty')" == "$HORIZON_WORLD" ]]; then
  log="$game_home/logs/latest.log"
  before="$(wc -l <"$log")"
  "$ctl" command reload >/dev/null
  sleep 5
  # A data file that does not parse fails the whole reload, and the game keeps the old data.
  if tail -n +"$((before + 1))" "$log" | grep -E 'failed to load function|Reload failed|Failed to execute reload'; then
    exit 1
  fi
  echo "Reloaded in the running game: the reload succeeded and no function failed to load."
else
  echo "Open the selected world, or run /reload in it."
fi
