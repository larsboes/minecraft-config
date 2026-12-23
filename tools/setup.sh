#!/usr/bin/env bash
# Install registry mods, datapacks and optional client packs in one step.
# Usage: HORIZON_WORLD="My World" tools/setup.sh [--skip-mods] [--skip-shader]
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
skip_mods=false
skip_shader=false
for arg in "$@"; do
  case "$arg" in
    --skip-mods) skip_mods=true ;;
    --skip-shader) skip_shader=true ;;
    -h|--help)
      echo "Usage: HORIZON_WORLD=\"My World\" tools/setup.sh [--skip-mods] [--skip-shader]"
      exit 0
      ;;
    *)
      echo "Unknown option: $arg" >&2
      exit 2
      ;;
  esac
done

: "${HORIZON_WORLD:?Set HORIZON_WORLD to an existing world folder name.}"
if [[ "$skip_mods" == false ]]; then
  "$root/tools/install-mods.sh"
fi
"$root/tools/install-packs.sh"
if [[ "$skip_shader" == false ]]; then
  "$root/tools/install-shader.sh"
fi
