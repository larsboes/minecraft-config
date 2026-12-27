#!/usr/bin/env bash
# Install the registry mods this setup uses (docs/setup.md#mods) with the Horizon launcher.
# Usage: tools/install-mods.sh
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# shellcheck source=tools/horizon-paths.sh
source "$root/tools/horizon-paths.sh"
[[ -x "$launcher" ]] || { echo "Horizon launcher not found. Set HORIZON_LAUNCHER." >&2; exit 1; }

# Keep this list and the table in docs/setup.md#mods the same.
mods=(world_atlas guard_villagers item_scroller appleskin_plus jade_horizon zoom)
for mod in "${mods[@]}"; do
  "$launcher" mods install "$mod" --source horizon
done
echo "Installed ${#mods[@]} mods. Restart the game to load them."
instance="$(horizon_game_home)"
python3 "$root/tools/mod_scan.py" "$instance"
