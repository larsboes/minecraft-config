#!/usr/bin/env bash
# Compare shader packs in the running game: alternate them over fixed views and print GPU times.
# Usage: tools/shader-bench.sh [-r ROUNDS] [-o SCREENSHOT_DIR] -v "X Y Z YAW PITCH" [-v ...] PACK.hshader ...
#
# Join a test copy of the world as an operator in Spectator first, and freeze it:
#   gamerule advance_time false, gamerule advance_weather false, weather clear, time set 2000
# Wait until the world has loaded, and ignore a first round that is slower than the next.
# The script lifts the frame cap and the idle limit so the GPU runs at full clock, and restores
# both at the end. While idle, the game drops to 10 fps and every time is wrong.
# Keep the game window in front and other heavy programs closed. Below about 100 fps the GPU clocks
# down and the times drift. The fps column shows it.
# Compare the total. On Apple GPUs passes overlap, so one pass's time moves into another's.
set -euo pipefail

ctl="${HORIZON_CTL:?Set HORIZON_CTL to the horizon-ctl of the running game}"
rounds=2
shots=""
views=()
while getopts "r:o:v:" flag; do
  case "$flag" in
    r) rounds="$OPTARG" ;;
    o) shots="$OPTARG" ;;
    v) views+=("$OPTARG") ;;
    *) exit 2 ;;
  esac
done
shift $((OPTIND - 1))
if (($# == 0 || ${#views[@]} == 0)); then
  sed -n '2,3p' "$0" >&2
  exit 2
fi

game="${HORIZON_HOME:-$HOME/Library/Application Support/horizon}"
saved() { sed -n "s/^$2://p" "$game/$1"; }
option() { "$ctl" options-set "$1" "$2" >/dev/null; }
pack="$(saved horizon-graphics.txt pickedShaderPack)"
vsync="$(saved options.txt enableVsync)"
fps="$(saved options.txt maxFps)"
idle="$(saved options.txt inactivityFpsLimit | tr -d '"')"

# The game needs a pause between two packs, and still ignores some picks: try again then.
# Wait until the pack draws the world: its loading screen also counts as "playing".
use() {
  local pick look drawn
  for pick in 1 2 3; do
    option pickedShaderPack ""
    sleep 3
    option pickedShaderPack "$1"
    drawn=0
    for ((look = 0; look < 14 && drawn < 3; look++)); do
      if "$ctl" bench 0.4 | jq -e '.gpu_passes.World and (.shader_passes | length > 0)' >/dev/null; then
        drawn=$((drawn + 1))
      else
        drawn=0
      fi
    done
    ((drawn < 3)) || return 0
  done
  echo "$1 does not draw the world after $pick tries" >&2
}
restore() {
  use "${pack#horizon:}.hshader"
  option enableVsync "$vsync"
  option maxFps "$fps"
  option inactivityFpsLimit "$idle"
  "$ctl" gpu-passes off >/dev/null
}
trap restore EXIT

option enableVsync false
option maxFps 260
option inactivityFpsLimit minimized
"$ctl" gpu-passes on >/dev/null
echo "round pack view fps gpu_ms world_ms shadow_ms"
for ((round = 1; round <= rounds; round++)); do
  for name in "$@"; do
    use "$name"
    for i in "${!views[@]}"; do
      "$ctl" command "tp @s ${views[$i]}" >/dev/null
      sleep 1.2
      "$ctl" bench 2.5 | jq -r --arg at "$round $name $i" '
        def ms: if . then (. * 100 | round / 100) else "-" end;
        if .shader_passes then
          "\($at) \(.avg_fps | round) \(.gpu.p50_ms | ms) \(.gpu_passes.World | ms) \(.gpu_passes["Native shader pack shadow"] | ms)"
        else "\($at) SHADER OFF" end'
      [[ -z "$shots" ]] || "$ctl" screenshot "$shots/$round-${name%.hshader}-$i.png" >/dev/null
    done
  done
done
