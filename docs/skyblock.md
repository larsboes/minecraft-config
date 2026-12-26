# Skyblock tech pack

[Owner note](Minecraft.md) · [Packs](../datapacks/README.md) · [Setup](setup.md)

Status: playable from the empty island. The world, 19 resource trees and 15 quests work in game.
The full path to autocrafting has not been played through yet.

## Install

1. Create a separate Horizon instance on the build in [Findings](#findings).
2. Install `mekanism_horizon`, `ae2_horizon` and `jei_horizon` from the Horizon registry with `horizon-launcher mods install`.
   Mekanism is a native mod. Horizon stores the permission for native code for the whole install, not for one instance.
3. Run `horizon-launcher native-build --instance <name>`.
4. Run `HORIZON_GAME_HOME=<instance folder> skyblock/install.sh`.
5. Create a new world in that instance.

Trees, drops, recipes and quests come from [`skyblock/trees.ts`](../skyblock/trees.ts). Run `bun skyblock/generate.ts` after a change.
A changed tree needs the installer. A world that already exists keeps its old copy of the datapack.

## Decisions

- Build a new single-player pack for Horizon. Do not port an existing pack. Horizon does not run Java mods.
- Resource trees drive progression: saplings yield dirt, stone and metals, then machines automate them.
- The void start, recipes, drops and quests are a datapack. A small mod adds the trees. Existing Horizon mods supply the machines.
- Keep it light. Nothing may run on every tick. Growth uses vanilla's random ticks, and quests are advancements.
- Use a separate Horizon instance. Never open an existing world with this mod set.

## Mods

Checked in the [Horizon registry](https://github.com/horizon-rust/horizon-mods) on 2026-12-26. Descriptions are the authors' own.

| Mod | Role | Status |
| --- | --- | --- |
| [Mekanism: Horizon Edition](https://playhorizon.dev/mods/mekanism_horizon) | Power, ore processing, logistics | Built for 26.4.1. Its page asks for testers. Native mod: runs with the player's rights |
| [Applied Energistics 2](https://playhorizon.dev/mods/ae2_horizon) | Storage and autocrafting | Preview for 26.4.1, tested by its author on `nightly-2026-12-25-0342a42` |
| [JEI](https://playhorizon.dev/mods/jei_horizon) | Recipe lookup | Built for 26.4.1 |
| [Tinkers' Construct](https://playhorizon.dev/mods/tconstruct) | Tools and smeltery | Left out: the listed build is for 26.3, and its ore generation is inactive |

Many other tech ports cover only one or a few machines. Read the "Not yet ported" part of a page before using one.

## Findings

Checked 2026-12-26 with Mekanism 0.6.0, AE2 0.8.7-preview.12.1 and JEI 0.5.0 on `nightly-2026-12-25-0342a42`.

- The mods load in one world with Sky Trees. Mekanism's heat generator heats up beside lava and stores energy. No other machine was tested.
- All 19 saplings grew their own tree by random ticks. All tree recipes loaded, and every tree dropped its resource.
- Every quest completed when its item entered the inventory. A stone sapling was crafted by hand.
- Load in the same instance, a new world each, render distance 6, 60 fps cap, two 8-second CPU samples:

  | World | CPU of one core | Memory footprint | Mobs |
  | --- | --- | --- | --- |
  | Normal | 27 to 29 % | 2,536 MB | 108 |
  | Skyblock | 18 to 20 % | 1,774 MB | 0 |

  Use `footprint <pid>` for memory. The resident size also counts pages that macOS can reclaim.
- Saplings need a mod. Growth places vanilla's features even when a datapack overrides them
  ([Horizon's note](https://github.com/horizon-rust/horizon/blob/main/docs/world-generation.md#data-packs)).
  Sky Trees names another feature in the `block_grow_feature` hook, so it runs only when a tree grows.
- Keep the void pack out of `datapacks/packs/`. `tools/install-packs.sh` installs every pack there by default,
  which would put the void dimension into an existing world.
- AE2's inscriber presses come from the mysterious cube of a meteorite. The pack adds a recipe for the cube.
- Mekanism's heat generator needs iron, copper, osmium, planks and a furnace. It is the first power target.

## Open

- [ ] Play from the island to the first generator, then to autocrafting. Adjust the drop chances in `trees.ts`.
- [ ] Find a way to the End. A void world has no stronghold.
