# Credits and licences

This repository distributes source and generated datapacks, not game binaries or guest bundles.
[Local builds](docs/releases.md) can contain third-party work. Its licences still apply.

Licences below were checked on 2026-12-21 from the source named in each row: the Modrinth API
(`https://api.modrinth.com/v2/project/<slug>`), the Horizon registry
(`horizon-launcher mods search <name> --source horizon --json`), the GitHub API or the file's own
licence. "Unverified" means the source did not state a licence.

## Licence of this repository

Our own code, datapacks and documentation are licensed under the [MIT License](LICENSE).
Third-party work listed below keeps its own licence.

## Not affiliated with Mojang

NOT AN OFFICIAL MINECRAFT PRODUCT. NOT APPROVED BY OR ASSOCIATED WITH MOJANG OR MICROSOFT.
Minecraft is a trademark of Mojang Synergies AB. Its code and assets belong to Mojang and
Microsoft under the [Minecraft EULA](https://www.minecraft.net/en-us/eula) and
[Minecraft Usage Guidelines](https://www.minecraft.net/en-us/usage-guidelines) allow original Java mods, not redistribution of the game or substantial portions of its content.
The two screenshots show the custom dialogs in Horizon. Game imagery belongs to its respective owners.
The boundary for individual data overrides is not explicit. The MIT licence covers only original work.

## Vanilla game data in this repository

These files contain or are generated from Mojang data. No game textures, sounds, game code or jars are
committed. The six optional [chest overrides](datapacks/README.md#forever_loot) build locally from an owned jar.

| File | What it holds | How it is made |
| --- | --- | --- |
| [`datapacks/lib/items.generated.ts`](datapacks/lib/items.generated.ts) | Item ids, English names, sprite paths and item tags | [`tools/item-table.ts`](tools/item-table.ts) from the 26.3 client jar |
| `datapacks/packs/*/mod-table.generated.rs` | Item ids and names for the two UI mods | The pack generators |
| `datapacks/packs/*/data/minecraft/` | Overrides of vanilla loot tables, recipes and tags; most start from the vanilla file | The pack generators |
| [Forever Nature](client-packs/forever_nature.py) | Block models that point at vanilla textures; no texture is copied | The build script |

## Local builds

The optional builder can combine these parts. This repository does not publish those builds.

| Asset | Third-party part | Licence | How the terms are met |
| --- | --- | --- | --- |
| `forever_woods.hshader` | Softlight 2.3.2 (liqttt), based on Mellow v3.5 (TheCMK) | MIT OR Apache-2.0 | The original `LICENSE` and a README with the credits are in the pack. The pack has its own name and says "A fork of Softlight 2.3.2, based on Mellow by TheCMK", as Mellow's author asks. |
| `Forever-guest-<version>.zip` | Guard Villagers 0.8.0 (CGRLabs), rebuilt against the pinned SDK | MIT | `NOTICES.txt` holds the MIT text. The `.hmod` holds its source. |
| `Forever-guest-<version>.zip` | Jade for Horizon 0.1.2 (Pierddev), rebuilt against the pinned SDK | CC-BY-NC-SA-4.0 | Attribution and licence link in `NOTICES.txt`. `LICENSE` and `NOTICE` stay in the `.hmod`. Shared free of charge only (non-commercial), and the rebuild stays under the same licence. |

`NOTICES.txt` is [`release/guest-notices.txt`](release/guest-notices.txt). Our own assets (the
datapacks, Forever Nature, Sack UI, Village UI) are MIT-licensed ([above](#licence-of-this-repository)).
Every `.hmod` statically links Horizon's `horizon-core` and `horizon-mod-runtime` crates
(LGPL-3.0-or-later) into its `mod.wasm` (Sack UI build log, 2026-12-21). Under LGPL-3.0 §4(d)(0),
distributing the binary requires: (1) a prominent LGPL-3.0 notice, (2) copies of the
GPL-3.0 and LGPL-3.0 licence texts, (3) the Corresponding Source of Horizon at the pinned commit
(`horizon-rust/horizon`), and (4) relinkable object files or complete mod source + `Cargo.lock` +
build instructions so a recipient can modify the LGPL library and rebuild `mod.wasm`. Each `.hmod`
already embeds its source and `Cargo.lock`, and [`release/guest-notices.txt`](release/guest-notices.txt)
now carries the LGPL notice and upstream links. Before any binary distribution, include both full licence texts and verify corresponding source and rebuild instructions.

For `jade_horizon.hmod` (`CC-BY-NC-SA-4.0`), public redistribution is permitted only
non-commercially, with creator attribution, a link to the licence, an explicit indication that it
was modified (rebuilt against the pinned Horizon SDK), and the rebuild remaining under
`CC-BY-NC-SA-4.0`. All of those are recorded in [`release/guest-notices.txt`](release/guest-notices.txt).

## Used at run time, not redistributed

| What | Author | Licence | Source | Use here |
| --- | --- | --- | --- | --- |
| Horizon (client, server, launcher) | Horizon team | LGPL-3.0-or-later; code from before the licence change also MIT | [horizon-rust/horizon](https://github.com/horizon-rust/horizon) | The game. The two mods in [`mods/`](mods/) build against its `horizon-mod-api` crate (same licence), fetched by `cargo horizon-mod` and not committed. |
| `horizon-shader` checker | Horizon team | LGPL-3.0-or-later | `crates/horizon-shader-api` in the Horizon repo | Validates the Forever Woods build |
| [Softlight 2.3.2](https://playhorizon.dev/mods/softlight) | liqttt (port), TheCMK (Mellow Shader v3.5) | MIT OR Apache-2.0 (the archive's `LICENSE`) | [liqttt/softlight-shader](https://github.com/liqttt/softlight-shader), [Mellow](https://codeberg.org/TheCMK/mellow-shader) | [Forever Woods](client-packs/forever_woods/README.md) is a fork. The repo holds its full source, including both original textures, with the original `LICENSE` and credits. Mellow's author asks that derivatives use their own name, logo and screenshots. |
| [World Atlas](https://playhorizon.dev/mods/world_atlas) | publicusr | MIT | [publicusr/atlas](https://github.com/publicusr/atlas) | Registry mod |
| [Guard Villagers](https://playhorizon.dev/mods/guard_villagers) | CGRLabs | MIT (registry) | registry only | Registry mod; `village_life` counts its `guard_villagers:guard` tag |
| [Item Scroller](https://playhorizon.dev/mods/item_scroller) | caskh | LGPL-3.0-only | [sakura-ryoko/itemscroller](https://github.com/sakura-ryoko/itemscroller) | Registry mod |
| [AppleSkin +](https://playhorizon.dev/mods/appleskin_plus) | squeek502, Xileon-exe | Unlicense | [Xileon-exe/appleskin_horizon](https://github.com/Xileon-exe/appleskin_horizon) | Registry mod |
| [Jade for Horizon](https://playhorizon.dev/mods/jade_horizon) | Pierddev | CC-BY-NC-SA-4.0 | registry only | Registry mod |
| [Zoom](https://playhorizon.dev/mods/zoom) | Horizon | MIT | [horizon-mods/native/zoom](https://github.com/horizon-rust/horizon-mods/tree/main/native/zoom) | Registry mod |
| [Motschen's Better Leaves](https://modrinth.com/resourcepack/better-leaves) | TeamMidnightDust | MIT | [BetterLeavesLite](https://github.com/TeamMidnightDust/BetterLeavesLite) | Client resource pack |
| [Tectonic](https://modrinth.com/datapack/tectonic) | Apollo | MIT | [Apollounknowndev/tectonic](https://github.com/Apollounknowndev/tectonic) | World-generation datapack on the server |
| [Towns and Towers](https://modrinth.com/mod/towns-and-towers) | see page | CC-BY-NC-SA-4.0 | Modrinth | Structure datapack |
| [Dungeons and Taverns](https://modrinth.com/mod/dungeons-and-taverns) | see page | All rights reserved | Modrinth | Structure datapack. Never commit or rehost it. |
| [Structory](https://modrinth.com/mod/structory) | Stardust Labs | [Stardust Labs License](https://github.com/Stardust-Labs-MC/license/blob/main/license.txt) | [Stardust-Labs-MC/Structory](https://github.com/Stardust-Labs-MC/Structory) | Structure datapack |

## Ideas taken from other work

No files from these projects are in the tree. Where a name or a mechanic follows them, the row
says so.

| Project | Licence | What we took |
| --- | --- | --- |
| Matcha Flavoured by Klei (a data and resource pack for 26.2) | Unverified: its Modrinth page answers "Project not found" since 2026-12-17. Packs built on it on Modrinth list CC-BY-NC-SA-4.0. | The relic book names and themes in [`blessings`](datapacks/README.md#blessings), several dish names in [`cooking`](datapacks/README.md#cooking), the `bloodrage` enchantment name, the idea of mob drops in chests and a wider trader stock ([`forever_loot`](datapacks/README.md#forever_loot)). Recipes, effects and code are our own; a sample of recipes was compared with Matcha 1.03 and differs. |
| Matcha Reloaded by forestfire (Modrinth fork of Matcha Flavoured) | LGPL-3.0-or-later (checked 2026-12-22 via Modrinth) | Referenced for comparison only; no files or code copied. |
| [Repair Cost Fixer](https://modrinth.com/datapack/repair-cost-remover) by MiziraGamez (credited by Matcha for the same mechanic) | MIT | The [`anvil_repair`](datapacks/README.md#anvil_repair) mechanic: reset `repair_cost` on inventory change |
| [Geophilic](https://modrinth.com/mod/geophilic) | All rights reserved | The stump and mossy-boulder idea in [`forever_wilds`](datapacks/README.md#forever_wilds). Its files are not used. |
| [Plume 0.8.1](https://playhorizon.dev/mods/plume_shader) by coke | All rights reserved | The look of clear, refracting water in Forever Woods. No Plume code is copied. |
| [Clumps](https://modrinth.com/mod/clumps) | MIT | Considered and rejected; nothing used |

The other datapacks (`timber`, `silk_spawners`, `mob_heads`, `stonecutter` and similar) are our
own implementations of common vanilla-plus ideas. No source is recorded for them: the earlier private
history names none (searched 2026-12-21).
Which packs inspired them is unverified.
