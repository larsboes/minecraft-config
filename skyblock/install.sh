#!/usr/bin/env bash
# Builds the Sky Trees mod and installs it with the skyblock datapack into one Horizon instance.
# Every world created there later becomes a skyblock world. Existing worlds keep their old pack,
# except WORLD, which must already be a skyblock world. Its island and items stay.
# Usage: HORIZON_GAME_HOME=<instance folder> skyblock/install.sh [WORLD]
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
# No default: the selected instance can be one with normal worlds.
home="${HORIZON_GAME_HOME:?Set HORIZON_GAME_HOME to the folder of the skyblock instance (horizon-launcher instance list).}"
[[ -f "$home/horizon-mods.txt" ]] || { echo "No Horizon instance with mods at $home" >&2; exit 1; }
for mod in mekanism_horizon ae2_horizon jei_horizon sophisticatedcore toms_storage farmersdelight powah_horizon constructionstick elevatorid carryon fluxnetworks apothic_spawners hostilenetworks; do
  grep -Fxq "mod.$mod:true" "$home/horizon-mods.txt" || { echo "Install $mod first (docs/skyblock.md)." >&2; exit 1; }
done
# Packs of this repository that also fit an island.
extras=(fast_leaf_decay waystones)
# Packs that earlier installs added. Right-click harvesting replaces replant.
retired=(replant)
# Replaces a pack only if it is ours: our packs hold a data folder of their own name.
check_packs() {
  for pack in skyblock "${extras[@]}" "${retired[@]}"; do
    if [[ -e "$1/$pack" && ! -d "$1/$pack/data/$pack" ]]; then
      echo "Not our pack, nothing changed: $1/$pack" >&2
      exit 1
    fi
  done
}
install_packs() {
  mkdir -p "$1"
  rm -rf "${1:?}/skyblock"
  cp -R pack "$1/skyblock"
  for extra in "${extras[@]}"; do
    rm -rf "${1:?}/$extra"
    mkdir -p "$1/$extra"
    cp ../datapacks/packs/"$extra"/pack.mcmeta "$1/$extra/"
    cp -R ../datapacks/packs/"$extra"/data "$1/$extra/data"
  done
  for old in "${retired[@]}"; do
    rm -rf "${1:?}/$old"
  done
}

# shellcheck source=tools/horizon-paths.sh
source ../tools/horizon-paths.sh
horizon_require_closed "$home"
if [[ "${1:-}" == */* || "${1:-}" == .* ]]; then echo "Give the name of a world folder in saves." >&2; exit 1; fi
world="${1:+$home/saves/$1/datapacks}"
check_packs "$home/new-world-datapacks"
if [[ -n "$world" ]]; then
  # The Sky Trees recipes tell our pack from another one with the same name.
  [[ -d "$world/skyblock/data/sky_trees" ]] || { echo "Not a skyblock world: $1" >&2; exit 1; }
  check_packs "$world"
fi

uv run --no-project compat/prepare.py rebuild "$home" jei_horizon
bun generate.ts
(cd mod && cargo horizon-mod build --wasm)
cp mod/target/horizon-mod/sky_trees.hmod "$home/horizon-mods/"
mods="$(grep -v '^mod.sky_trees:' "$home/horizon-mods.txt")"
printf '%s\nmod.sky_trees:true\n' "$mods" >"$home/horizon-mods.txt"
# Leave backpack controls and crafting slots to the menu's own click handler.
if grep -Fxq 'mod.item_scroller:true' "$home/horizon-mods.txt"; then
  uv run --no-project compat/prepare.py rebuild "$home" item_scroller
  uv run --no-project compat/prepare.py rules "$home"
fi
# Sky Trees harvests these at the player, so nothing falls off the island. Keep a choice made in the game.
if grep -Fxq 'mod.right_click_crops:true' "$home/horizon-mods.txt"; then
  switches="$home/horizon-mods/.horizon-mod-data/right_click_crops"
  mkdir -p "$switches"
  for plant in beetroot cactus carrots cocoa nether_wart potatoes sugar_cane wheat; do
    [[ -e "$switches/$plant" ]] || printf false >"$switches/$plant"
  done
fi
install_packs "$home/new-world-datapacks"
if [[ -n "$world" ]]; then
  install_packs "$world"
  echo "Installed, and updated the world $1."
else
  echo "Installed. Create a new world in this instance to play."
fi
python3 ../tools/mod_scan.py "$home"
