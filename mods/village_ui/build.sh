#!/usr/bin/env bash
# Builds village_ui.hmod for development. The level, job and request table comes from the
# village_life datapack (datapacks/packs/village_life/generate.ts).
# tools/release.py builds it in a fixed folder, so the same source gives the same file
# (docs/releases.md#reproducible-mod-builds).
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
exec python3 "$here/../../tools/release.py" mod village_ui
