#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly REPO_ROOT

if (( $# == 0 )); then
  packs=()
  while IFS= read -r pack_dir; do
    packs+=("$pack_dir")
  done < <(find "$REPO_ROOT/packs" -mindepth 1 -maxdepth 1 -type d -exec test -f '{}/generate.ts' ';' -print | sort)
else
  packs=()
  for pack_name in "$@"; do
    if [[ ! "$pack_name" =~ ^[a-z0-9_]+$ ]] || [[ ! -f "$REPO_ROOT/packs/$pack_name/generate.ts" ]]; then
      echo "Unknown pack: $pack_name" >&2
      exit 2
    fi
    packs+=("$REPO_ROOT/packs/$pack_name")
  done
fi

for pack_dir in "${packs[@]}"; do
  echo "Generating $(basename "$pack_dir")"
  (cd "$pack_dir" && bun generate.ts)
done
