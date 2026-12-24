#!/usr/bin/env bash
# Open the current local save, or pass its folder name after closing Horizon.
set -euo pipefail
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
# shellcheck source=tools/horizon-paths.sh
source "$here/horizon-paths.sh"
game_home="$(horizon_game_home)"
ctl=$(horizon_ctl || true)
world=${1:-${HORIZON_WORLD:-}}
if [[ -z "$world" && -n "$ctl" ]]; then
  world=$("$ctl" state 2>/dev/null | jq -r '.world // empty' || true)
fi
if [[ -z "$world" || "$world" == */* || "$world" == . || "$world" == .. || ! -d "$game_home/saves/$world" ]]; then
  echo 'Usage: tools/atlas.sh "World folder" [--port 8734 | --protect-import]' >&2
  exit 2
fi
if (($#)); then shift; fi
exec uv run --no-project python "$here/atlas/server.py" "$game_home/saves/$world" --ctl "$ctl" "$@"
