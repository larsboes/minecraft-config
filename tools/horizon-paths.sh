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

# horizon-ctl ships with each installed game version. Prints the newest one, or nothing.
horizon_ctl() {
  local ctls
  shopt -s nullglob
  ctls=("$launcher_home"/versions/*/horizon-ctl)
  shopt -u nullglob
  (( ${#ctls[@]} )) && printf '%s\n' "${ctls[${#ctls[@]}-1]}"
}
