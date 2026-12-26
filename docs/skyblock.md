# Skyblock tech pack

[Owner note](Minecraft.md) · [Packs](../datapacks/README.md) · [Setup](setup.md)

Status: step 1 is done. The three mods load together. The world, the trees and the quests are not built yet.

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

## Steps

1. Done: load Mekanism, AE2 and JEI together in a disposable world.
2. Make a void world with a starting island as a datapack.
3. Make three resource trees: dirt, stone and iron. Play from an empty island to the first powered machine.
4. Add the remaining metals, then Certus Quartz for AE2, which cannot come from meteorites in a void world.
5. Add quests that lead from the first tree to autocrafting.

## Findings

Checked 2026-12-26 with Mekanism 0.6.0, AE2 0.8.7-preview.12.1 and JEI 0.5.0 on `nightly-2026-12-25-0342a42`.

- All three load in one world, and sample items from Mekanism and AE2 can be given. The machines were not used.
- Baseline in a normal world: 60 fps at the 60 fps cap, 3,997 MB resident, 143 entities, render distance 6.
  This is one reading shortly after the start. Compare the void world with it.
- Saplings need a mod. Growth places vanilla's features even when a datapack overrides them
  ([Horizon's note](https://github.com/horizon-rust/horizon/blob/main/docs/world-generation.md#data-packs)).
  The `block_grow_feature` hook can name another feature, so a WebAssembly mod can do it. This is not tested yet.
- Keep the void pack out of `datapacks/packs/`. `tools/install-packs.sh` installs every pack there by default,
  which would put the void dimension into an existing world.
- AE2's inscriber presses come from the mysterious cube of a meteorite. A void world needs a recipe for the cube.
- Mekanism's heat generator needs iron, copper, osmium, planks and a furnace. It is the first power target.

## Open

- [ ] Build the void world, the tree mod and the quests.
- [ ] Find a way to the End. A void world has no stronghold.
