# Skyblock tech pack

[Owner note](Minecraft.md) · [Packs](../datapacks/README.md) · [Setup](setup.md)

Status: planned. Nothing here is built or tested yet.

## Decisions

- Build a new single-player pack for Horizon. Do not port an existing pack. Horizon does not run Java mods.
- Resource trees drive progression: saplings yield dirt, stone and metals, then machines automate them.
- The void start, resource loop and quests are datapacks in this repository. Existing Horizon mods supply the machines.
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

1. Load Mekanism, AE2 and JEI together in a disposable world. Stop if they conflict.
2. Make a void world with a starting island as a datapack.
3. Make three resource trees: dirt, stone and iron. Play from an empty island to the first powered machine.
4. Add the remaining metals, then Certus Quartz for AE2, which cannot come from meteorites in a void world.
5. Add quests that lead from the first tree to autocrafting.

## Open

- [ ] Allow a native mod for this pack. Mekanism needs it.
- [ ] Choose the Horizon build. AE2 was tested on a newer build than the [release pin](../release/release.toml).
- [ ] Check whether a datapack alone can add custom saplings, or whether they need a content mod.
