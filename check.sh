#!/usr/bin/env bash
# The repository gate. Run before every commit; CI runs the same script.
# Needs bun, jq, rustc (edition 2024), python3 (3.11 or newer), shellcheck, ruff, typos and lychee.
# CI runs the same checks on a GitHub-hosted runner.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

step() { printf '\n== %s\n' "$1"; }

step "Datapacks: deterministic output, JSON, dialog targets"
bash datapacks/verify.sh
bash datapacks/test-profile.sh

step "Skyblock: deterministic output"
bash skyblock/verify.sh

step "Shell scripts"
git ls-files -z '*.sh' | xargs -0 shellcheck -x
shellcheck -x forever

step "Python"
if command -v ruff >/dev/null; then ruff check tools client-packs skyblock/compat; else uvx ruff check tools client-packs skyblock/compat; fi
python3 client-packs/test_forever_nature.py
python3 tools/test_release.py
python3 tools/test_forever.py
python3 tools/test_mod_scan.py
python3 tools/atlas/test_atlas.py
python3 tools/upgrade-26.3/upgrade.py --help >/dev/null
python3 tools/hzperf.py stacks --help >/dev/null

step "Release: config matches the mods, two builds are identical"
python3 tools/release.py check

step "Spelling"
typos

step "Links"
lychee --offline --include-fragments --no-progress README.md AGENTS.md CREDITS.md docs datapacks/README.md mods

printf '\nAll checks passed.\n'
