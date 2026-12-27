# shellcheck shell=bash disable=SC2034
# Sourced by the install scripts. Sets the Horizon game folder, launcher and horizon-ctl paths.
# Override with HORIZON_GAME_HOME, HORIZON_LAUNCHER_HOME and HORIZON_LAUNCHER.
# Windows users: set HORIZON_GAME_HOME="$APPDATA/horizon" in Git Bash or WSL.
case "$(uname -s)" in
  Darwin)
    game_home="${HORIZON_GAME_HOME:-$HOME/Library/Application Support/horizon}"
    launcher_home="${HORIZON_LAUNCHER_HOME:-$HOME/Library/Application Support/horizon-launcher}"
    default_launcher=/Applications/Horizon.app/Contents/MacOS/horizon-launcher
    ;;
  *)
    game_home="${HORIZON_GAME_HOME:-${XDG_DATA_HOME:-$HOME/.local/share}/horizon}"
    launcher_home="${HORIZON_LAUNCHER_HOME:-${XDG_DATA_HOME:-$HOME/.local/share}/horizon-launcher}"
    default_launcher="$(command -v horizon-launcher || true)"
    ;;
esac
launcher="${HORIZON_LAUNCHER:-$default_launcher}"

# The launcher stores custom instances outside the default saves folder.
horizon_game_home() {
  if [[ -n "${HORIZON_GAME_HOME:-}" || ! -x "$launcher" ]]; then
    printf '%s\n' "$game_home"
    return
  fi
  local instances home
  if instances=$("$launcher" --json instance list) &&
    home=$(jq -er '
      map(select(.selected == true)) | select(length == 1) | .[0] |
      select(.kind == "default" or .kind == "own") | .home |
      select(type == "string" and length > 0)
    ' <<<"$instances") && [[ -d "$home" ]]; then
    printf '%s\n' "$home"
    return
  fi
  echo "Select a Horizon instance or set HORIZON_GAME_HOME to its game folder." >&2
  return 1
}

# Check this instance during startup and play. A shell command can mention both
# horizon-client and the instance name without running the client.
horizon_require_closed() {
  local home=$1
  if ! command -v lsof >/dev/null; then
    echo "Cannot check whether Horizon is running without lsof." >&2
    return 1
  fi
  if lsof -a -c horizon-client -t "$home/logs/latest.log" >/dev/null 2>&1 ||
    lsof -a -c horizon-client -d cwd -t "$home" >/dev/null 2>&1; then
    echo "Close the game in this instance first." >&2
    return 1
  fi
}

# horizon-ctl ships with each installed game version. Prints the newest one, or nothing.
horizon_ctl() {
  local ctls
  shopt -s nullglob
  ctls=("$launcher_home"/versions/*/horizon-ctl)
  shopt -u nullglob
  ((${#ctls[@]})) && printf '%s\n' "${ctls[${#ctls[@]} - 1]}"
}
