#!/usr/bin/env bash
# Builds sack_ui.hmod for development. The item table comes from the sacks datapack
# (datapacks/packs/sacks/generate.ts).
# tools/release.py builds it in a fixed folder, so the same source gives the same file
# (docs/releases.md#reproducible-mod-builds).
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
exec python3 "$here/../../tools/release.py" mod sack_ui
