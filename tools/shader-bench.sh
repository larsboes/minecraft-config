#!/usr/bin/env bash
# Compare shader packs with a base pack. Each pack runs between two runs of the base.
# Usage: HORIZON_HOME=DIR tools/shader-bench.sh [-r ROUNDS] [-p "X Y Z YAW PITCH"] BASE PACK ...
#
# Use a second, hidden game with its own folder. A game window is tied to the display's refresh rate:
# below that load the GPU clocks down and the times drift.
#   1. Copy a world, options.txt, horizon-graphics.txt and the packs into DIR. Never use the real world.
#   2. In DIR/options.txt set enableVsync:false, maxFps:260 and inactivityFpsLimit:"minimized".
#   3. horizon-ctl --socket DIR/ctl.sock launch --world NAME --offscreen --width 1920 --height 1080 --game-dir DIR
#   4. In Spectator: gamerule advance_time false, weather clear, time set 2000, tick freeze.
# BASE and PACK are file names in DIR/shaderpacks without .hshader. A pack's options are in
# shaderpacks/.horizon-options/PACK.txt. A choice is stored there as its position, from 0.
# Compare the frame time. Passes overlap on Apple GPUs, so one pass's time moves into another's.
set -euo pipefail

home="${HORIZON_HOME:?Set HORIZON_HOME to the folder of the hidden game}"
ctl="${HORIZON_CTL:?Set HORIZON_CTL to the horizon-ctl of that game}"
rounds=1
place=""
while getopts "r:p:" flag; do
  case "$flag" in
    r) rounds="$OPTARG" ;;
    p) place="$OPTARG" ;;
    *) exit 2 ;;
  esac
done
shift $((OPTIND - 1))
if (($# < 2)); then
  sed -n '2,3p' "$0" >&2
  exit 2
fi
base="$1"
shift

game() { "$ctl" --socket "$home/ctl.sock" "$@"; }
option() { game options-set "$1" "$2" >/dev/null; }
loads() { grep -c "shader pack $1 " "$home/logs/latest.log" || true; }
# Frame ms, then the world, shadow and post passes in ms.
measure() {
  game bench "$1" | jq -r '"\(1000 / .avg_fps) \(.gpu_passes.World // 0) \(
    .gpu_passes["Native shader pack shadow"] // 0) \([.shader_passes // {} | .[]] | add // 0)"'
}
# Pick a pack, wait for the game to log it, then for two equal readings. The game ignores some picks.
use() {
  local before last=0 now world i
  before="$(loads "$1")"
  for _ in 1 2 3; do
    option pickedShaderPack "$1.hshader"
    for ((i = 0; i < 25; i++)); do
      (($(loads "$1") > before)) && break 2
      sleep 0.2
    done
    option pickedShaderPack ""
    sleep 2
  done
  for ((i = 0; i < 25; i++)); do
    read -r now world _ < <(measure 0.4)
    awk -v a="$last" -v b="$now" -v w="$world" \
      'BEGIN { d = a - b; if (d < 0) d = -d; exit !(w > 0.3 && d < 0.04 * b) }' && return 0
    last="$now"
  done
  echo "$1 is not steady" >&2
}
# An uncapped game keeps the whole GPU busy, so slow it down when the script ends.
trap 'option maxFps 10' EXIT

option maxFps 260
game gpu-passes on >/dev/null
[[ -z "$place" ]] || game command "tp @s $place" >/dev/null
use "$base"
measure 2 >/dev/null
for ((round = 1; round <= rounds; round++)); do
  first="$(measure 1)"
  for pack in "$@"; do
    use "$pack"
    result="$(measure 1)"
    use "$base"
    second="$(measure 1)"
    echo "$pack $result $first $second" | awk '{ b = ($6 + $10) / 2
      printf "%-20s frame %5.2f ms  base %5.2f %5.2f  %+5.1f %%  world %5.2f  shadow %5.2f  post %5.2f\n",
        $1, $2, $6, $10, ($2 / b - 1) * 100, $3, $4, $5 }'
    first="$second"
  done
done
