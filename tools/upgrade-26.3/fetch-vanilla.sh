#!/usr/bin/env bash
# Download a vanilla server jar from Mojang, check its SHA-1, and unpack its data/ folder
# into .local/vanilla/<version>/. Nothing here is committed (.local/ is ignored).
# Usage: tools/upgrade-26.3/fetch-vanilla.sh 26.2 26.3
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
manifest="https://piston-meta.mojang.com/mc/game/version_manifest_v2.json"

for version in "$@"; do
  dest="$root/.local/vanilla/$version"
  mkdir -p "$dest"
  url="$(curl -fsS "$manifest" | jq -r --arg v "$version" '.versions[] | select(.id == $v) | .url')"
  [[ -n "$url" ]] || { echo "Unknown version: $version" >&2; exit 2; }
  read -r jar_url sha1 < <(curl -fsS "$url" | jq -r '.downloads.server | "\(.url) \(.sha1)"')
  curl -fsSL -o "$dest/server.jar" "$jar_url"
  echo "$sha1  $dest/server.jar" | shasum -c -
  inner="$(unzip -Z1 "$dest/server.jar" | grep -E '^META-INF/versions/.*\.jar$')"
  unzip -q -o "$dest/server.jar" "$inner" -d "$dest"
  unzip -q -o "$dest/$inner" 'data/*' 'version.json' -d "$dest"
  jq -c '{id, world_version, pack_version}' "$dest/version.json"
  # Keep the extracted data, not the server executables.
  rm -f "$dest/server.jar" "$dest/$inner"
done
