#!/usr/bin/env bash
# Closes or starts one Horizon instance on macOS.
#   tools/game.sh close <instance-id>
#   tools/game.sh start <instance-id> [world folder]
# Closing is a normal quit, so the game saves the world. It never kills the game.
set -euo pipefail
cd "$(dirname "$0")/.."
source tools/horizon-paths.sh

usage() {
  sed -n '2,5s/^# \{0,1\}//p' "$0" >&2; exit 2
}
(($# >= 2 && $# <= 3)) || usage
action=$1 id=$2 world=${3:-}
[[ -x "$launcher" ]] || {
  echo "No launcher at $launcher" >&2; exit 1
}
home=$("$launcher" --json instance list | jq -er --arg id "$id" '.[] | select(.id == $id) | .home') ||
  {
    echo "No instance with the id $id. See: horizon-launcher instance list" >&2; exit 1
  }

closed() { (horizon_require_closed "$home") >/dev/null 2>&1; }

case $action in
  close)
    closed && {
      echo "$id is not running"; exit 0
    }
    pid=$(lsof -a -c horizon-client -t "$home/logs/latest.log" | head -1)
    [[ -n "$pid" ]] || {
      echo "$id is starting. Try again in a moment." >&2; exit 1
    }
    # The game has no bundle id that tells two instances apart, so ask this process.
    swift - "$pid" <<'SWIFT'
import AppKit
let app = NSRunningApplication(processIdentifier: pid_t(CommandLine.arguments[1])!)
exit(app?.terminate() == true ? 0 : 1)
SWIFT
    for _ in {1..60}; do
      closed && {
        echo "$id saved and closed"; exit 0
      }
      sleep 1
    done
    echo "$id is still open after a minute. Look at its window." >&2
    exit 1
    ;;
  start)
    closed || {
      echo "$id is already running"; exit 0
    }
    if [[ -n "$world" && ! -f "$home/saves/$world/level.dat" ]]; then
      echo "No world folder $world in $id" >&2
      exit 1
    fi
    log=$(mktemp -t horizon-play)
    nohup "$launcher" play --instance "$id" ${world:+--world "$world"} >"$log" 2>&1 </dev/null &
    for _ in {1..90}; do
      if ! closed && { [[ -z "$world" ]] || grep -qF "$home/saves/$world/" < <(lsof -c horizon-client 2>/dev/null); }; then
        echo "$id is open${world:+ and loads $world}"
        exit 0
      fi
      sleep 1
    done
    echo "$id did not open. The launcher says:" >&2
    tail -5 "$log" >&2
    exit 1
    ;;
  *) usage ;;
esac
