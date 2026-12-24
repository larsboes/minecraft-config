#!/usr/bin/env bash
# Installs what our mods build with: Rust through rustup, and cargo-horizon-mod at the commit
# release/release.toml pins (horizon.tool). The first mod build installs the Rust version that
# commit names, with rust-src and the wasm target.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
rev=$(python3 -c 'import tomllib; print(tomllib.load(open("release/release.toml", "rb"))["horizon"]["tool"])')
cargo_home="${CARGO_INSTALL_ROOT:-${CARGO_HOME:-$HOME/.cargo}}"
if [[ -x "$cargo_home/bin/cargo-horizon-mod" ]] &&
  grep -q "cargo-horizon-mod .*#$rev" "$cargo_home/.crates.toml" 2>/dev/null; then
  echo "cargo-horizon-mod $rev is already installed."
  exit 0
fi
rustup toolchain install stable --profile minimal
cargo +stable install --locked --git https://github.com/horizon-rust/horizon --rev "$rev" cargo-horizon-mod
