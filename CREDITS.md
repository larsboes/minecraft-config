# Credits and licences

This repository distributes source, generated datapacks and [releases](#releases), never the game.
Third-party work keeps its own licence.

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
The screenshots show our dialogs, the Skyblock island and mod screens in Horizon. Game and mod imagery belongs to its respective owners.
The boundary for individual data overrides is not explicit. The MIT licence covers only original work.

## Vanilla game data in this repository

These files contain or are generated from Mojang data. No game textures, sounds, game code or jars are
committed. The six optional [chest overrides](datapacks/README.md#forever_loot) build locally from an owned jar.

| File | What it holds | How it is made |
| --- | --- | --- |
| [`datapacks/lib/items.generated.ts`](datapacks/lib/items.generated.ts) | Item ids, English names, sprite paths and item tags | [`tools/item-table.ts`](tools/item-table.ts) from the 26.4.1 client jar |
| `datapacks/packs/*/mod-table.generated.rs` | Item ids and names for the two UI mods | The pack generators |
| `datapacks/packs/*/data/minecraft/` | Overrides of vanilla loot tables, recipes and tags; most start from the vanilla file | The pack generators |
| `skyblock/mod/data/sky_trees/worldgen/` | Tree shapes modelled on the vanilla oak | [`skyblock/generate.ts`](skyblock/generate.ts) |
| `skyblock/pack/data/minecraft/loot_table/`, `skyblock/pack/data/sky_trees/loot_table/blocks/*_leaves.json` | Tables that follow the vanilla oak leaf and gravel tables, with their sapling, stick and Fortune chances. The resource chances are our own | [`skyblock/generate.ts`](skyblock/generate.ts) |
| [Forever Nature](client-packs/forever_nature.py) | Block models that point at vanilla textures; no texture is copied | The build script |

## Releases

Checked on 2026-12-23 against the upstream files at the versions below.

| Asset | Contains | Licence | How the terms are met |
| --- | --- | --- | --- |
| Datapacks, Forever Nature | Our own work, plus the [vanilla data](#vanilla-game-data-in-this-repository) that this repository already holds | MIT for our work | `LICENSE` is a release file. |
| `forever_woods.hshader` | Fork of Softlight 2.3.2 (liqttt), based on Mellow v3.5 (TheCMK) | MIT OR Apache-2.0 | The original `LICENSE` and the credits are in the pack. It has its own name, as Mellow's author asks. |
| Sack UI, Village UI, Forever UI, Steady Scroll | Our own code | MIT | `LICENSE` is in each `.hmod`. |
| Guard Villagers 0.8.0 (CGRLabs), in the guest ZIP | [Tagged source](https://github.com/CGRLabs/guard-villagers/tree/v0.8.0-hmod/hmod), rebuilt for our SDK | MIT | `LICENSE` is in the `.hmod`. |
| Jade for Horizon 0.1.2 (Pierddev), in the guest ZIP | [Tagged source](https://github.com/Pierddev/jade-horizon/tree/v0.1.2), rebuilt for our SDK | CC-BY-NC-SA-4.0 | **Free of charge only.** Attribution, licence link and the change are in the notices. `LICENSE` and `NOTICE` are in the `.hmod`. The rebuild keeps the licence. |
| Every `.hmod` | Horizon's `horizon-core` and `horizon-mod-runtime`, linked statically | LGPL-3.0-or-later | [Notices](release/guest-notices.txt), both licence texts, the exact Horizon source commit and a [rebuild guide](docs/releases.md#rebuild-a-mod). Each `.hmod` holds its full source, which replaces object files for relinking. |
| Every `.hmod` | Rust crates, the Rust standard library and wasi-libc | Permissive | `THIRD_PARTY_LICENSES.txt`, collected from the linked crates at build time. A crate without a licence text stops the build. |

This is a review of the licence texts, not legal advice.

Not in a release: Horizon and Minecraft themselves, the structure packs, Tectonic, and the other client mods.
Get them from their authors. The six optional chest tables stay local, because they start from game files.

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
| [Chunk Map](https://playhorizon.dev/mods/chunkmap) | HerculeWu | CC-BY-NC-SA-4.0 | [GearBox-MC/chunkmap](https://github.com/GearBox-MC/chunkmap) | Optional registry mod for Skyblock. Install separately. |
| [Trinkets](https://playhorizon.dev/mods/trinkets) | lavoide, Emi, C4 | MIT | [lavoide/horizon-ports](https://github.com/lavoide/horizon-ports/tree/main/trinkets) | Optional native registry mod for Skyblock. Install separately. |
| [Vein Miner](https://playhorizon.dev/mods/gearbox_veinminer) | HerculeWu | CC-BY-NC-SA-4.0 | [GearBox-MC/veinminer](https://github.com/GearBox-MC/veinminer) | Registry mod in the skyblock instance |
| [Zoom](https://playhorizon.dev/mods/zoom) | Horizon | MIT | [horizon-mods/native/zoom](https://github.com/horizon-rust/horizon-mods/tree/main/native/zoom) | Registry mod |
| [Motschen's Better Leaves](https://modrinth.com/resourcepack/better-leaves) | TeamMidnightDust | MIT | [BetterLeavesLite](https://github.com/TeamMidnightDust/BetterLeavesLite) | Client resource pack |
| [Tectonic](https://modrinth.com/datapack/tectonic) | Apollo | MIT | [Apollounknowndev/tectonic](https://github.com/Apollounknowndev/tectonic) | World-generation datapack on the server |
| [Towns and Towers](https://modrinth.com/mod/towns-and-towers) | see page | CC-BY-NC-SA-4.0 | Modrinth | Structure datapack |
| [Dungeons and Taverns](https://modrinth.com/mod/dungeons-and-taverns) | see page | All rights reserved | Modrinth | Structure datapack. Never commit or rehost it. |
| [Structory](https://modrinth.com/mod/structory) | Stardust Labs | [Stardust Labs License](https://github.com/Stardust-Labs-MC/license/blob/main/license.txt) | [Stardust-Labs-MC/Structory](https://github.com/Stardust-Labs-MC/Structory) | Structure datapack |
| [Mekanism: Horizon Edition](https://playhorizon.dev/mods/mekanism_horizon) | Aidan C. Brady, Mekanism contributors, thomasxd24 | MIT. Checked 0.6.1 on 2026-12-27 | [thomasxd24/horizon-mekanism](https://github.com/thomasxd24/horizon-mekanism) | Registry mod for the [skyblock pack](docs/skyblock.md#mods) |
| [Applied Energistics 2](https://playhorizon.dev/mods/ae2_horizon) | TeamAppliedEnergistics, AlgorithmX2 et al., Joeypc6 | Code LGPL-3.0-or-later, art CC-BY-NC-SA-3.0, text CC0. Checked 2026-12-26 | [gtlux34/ae2-horizon](https://github.com/gtlux34/ae2-horizon) | Registry mod for the [skyblock pack](docs/skyblock.md#mods) |
| [JEI](https://playhorizon.dev/mods/jei_horizon) | mezz, Dinorap4009, Hark | MIT. Checked 2026-12-26 | [redere1234/jei-horizon](https://github.com/redere1234/jei-horizon) | Registry mod for the [skyblock pack](docs/skyblock.md#mods) |
| [Sophisticated Backpacks and Storage](https://playhorizon.dev/mods/sophisticatedcore) | lavoide, P3pp3rF1y, Ridanisaurus, Salandora | The port and the Fabric 1.20.1 branches it builds on say GPL-3.0-only. The original projects changed to All Rights Reserved on 2025-02-10. Whether later code from them is in those branches is unverified. Never bundle it. Checked 2026-12-26 | [lavoide/horizon-ports](https://github.com/lavoide/horizon-ports) | Registry mod for the [skyblock pack](docs/skyblock.md#mods) |
| [Tom's Storage](https://playhorizon.dev/mods/toms_storage) | lavoide, tom5454 | MIT. Checked 2026-12-26 | [lavoide/horizon-ports](https://github.com/lavoide/horizon-ports) | Registry mod for the [skyblock pack](docs/skyblock.md#mods) |
| [Farmer's Delight](https://playhorizon.dev/mods/farmersdelight) | vectorwing, MehVahdJukaar, MerchantPug | MIT. Checked 2026-12-26 | [MehVahdJukaar/FarmersDelight](https://github.com/MehVahdJukaar/FarmersDelight) | Registry mod for the [skyblock pack](docs/skyblock.md#mods) |
| [Powah! Horizon](https://playhorizon.dev/mods/powah_horizon) | owmii, Technici4n, shartte, SmileZ115 | LGPL-3.0-only. Checked 2026-12-26 | [SmileZ115/powah_horizon](https://github.com/SmileZ115/powah_horizon) | Registry mod for the [skyblock pack](docs/skyblock.md#mods) |
| [Construction Sticks](https://playhorizon.dev/mods/constructionstick) | Mrbysco, AdLf0208 | MIT. Checked 2026-12-26 | [Mrbysco/ConstructionSticks](https://github.com/Mrbysco/ConstructionSticks) | Registry mod for the [skyblock pack](docs/skyblock.md#mods) |
| [Elevators](https://playhorizon.dev/mods/elevatorid) | Vasco (VsnGamer), Horizon native mod contributors | MIT. Checked 2026-12-26 | [VsnGamer/ElevatorMod](https://github.com/VsnGamer/ElevatorMod) | Registry mod for the [skyblock pack](docs/skyblock.md#mods) |
| [Carry On](https://playhorizon.dev/mods/carryon) | Tschipp, Purplicious_Cow, cy4n | LGPL-3.0-only. Checked 2026-12-26 | [Tschipp/CarryOn](https://github.com/Tschipp/CarryOn) | Registry mod for the [skyblock pack](docs/skyblock.md#mods) |
| [Flux Networks](https://playhorizon.dev/mods/fluxnetworks) | Sonar Sonic, BloCamLimb, AdLf0208 | MIT. Checked 2026-12-26 | [AdLf0208/flux_networks](https://github.com/AdLf0208/flux_networks) | Registry mod for the [skyblock pack](docs/skyblock.md#mods) |
| [Apothic Spawners](https://playhorizon.dev/mods/apothic_spawners) | Shadows_of_Fire, AdLf0208 | MIT. Checked 2026-12-26 | [AdLf0208/apothic_spawners](https://github.com/AdLf0208/apothic_spawners) | Registry mod for the [skyblock pack](docs/skyblock.md#mods) |
| [Hostile Neural Networks](https://playhorizon.dev/mods/hostilenetworks) | Shadows_of_Fire, AdLf0208 | MIT. Checked 2026-12-27 | [AdLf0208/hostile_neural_networks](https://github.com/AdLf0208/hostile_neural_networks) | Registry mod for the [skyblock pack](docs/skyblock.md#mods) |
| [Factory Blocks](https://playhorizon.dev/mods/factory_blocks) | slaincow, AdLf0208 | MIT. Checked 2026-12-28 | [AdLf0208/factory_blocks_forge_fabric_neoforge](https://github.com/AdLf0208/factory_blocks_forge_fabric_neoforge) | Optional Mod API 0.2 building-block mod for the [skyblock pack](docs/skyblock.md#building-blocks) |
| [Xtones Reworked](https://playhorizon.dev/mods/xtonesreworked) | TobsenD, AdLf0208 | MIT. Checked 2026-12-28 | [AdLf0208/xtonesreworked](https://github.com/AdLf0208/xtonesreworked) | Optional Mod API 0.2 building-block mod for the [skyblock pack](docs/skyblock.md#building-blocks) |
| [Simply Light](https://playhorizon.dev/mods/simplylight) | Flanks255, AdLf0208 | MIT. Checked 2026-12-28 | [AdLf0208/simply_light](https://github.com/AdLf0208/simply_light) | Optional Mod API 0.2 lighting mod for the [skyblock pack](docs/skyblock.md#building-blocks) |
| [Additional Lights](https://playhorizon.dev/mods/additional_lights) | mgen256, AdLf0208 | MIT. Checked 2026-12-28 | [AdLf0208/additional_lights](https://github.com/AdLf0208/additional_lights) | Optional Mod API 0.2 lighting mod for the [skyblock pack](docs/skyblock.md#building-blocks) |
| [Clumps](https://playhorizon.dev/mods/clumps) | Jaredlll08, GoldenRose01 | MIT. Checked 2026-12-28 | [GoldenRose01/Clumps](https://github.com/GoldenRose01/Clumps/tree/horizon-port/horizon) | Optional registry mod for the [skyblock pack](docs/skyblock.md#more-optional-mods) |
| [Right-Click Crops](https://playhorizon.dev/mods/right_click_crops) | AyanoKaito | MIT. Checked 2026-12-28 | [AyanoKaito/horizon-right-click-crops](https://github.com/AyanoKaito/horizon-right-click-crops) | Optional registry mod for the [skyblock pack](docs/skyblock.md#more-optional-mods) |
| [Villagers in a Box](https://playhorizon.dev/mods/villagers_in_a_box) | Igor | MIT. Checked 2026-12-28 | [igoriv91/villagers-in-a-box](https://github.com/igoriv91/villagers-in-a-box) | Optional registry mod for the [skyblock pack](docs/skyblock.md#more-optional-mods) |
| [Extended Crafting](https://playhorizon.dev/mods/extendedcrafting) | BlakeBr0 (original mod), Igor (port) | MIT. Checked 2026-12-28 | [igoriv91/extended-crafting-horizon](https://github.com/igoriv91/extended-crafting-horizon) | Optional registry mod for the [skyblock pack](docs/skyblock.md#more-optional-mods) |
| [Energized Power](https://playhorizon.dev/mods/energizedpower) | JDDev0 (original mod), Igor (port) | MIT. Checked 2026-12-28 | [igoriv91/energized-power-horizon](https://github.com/igoriv91/energized-power-horizon) | Optional registry mod for the [skyblock pack](docs/skyblock.md#more-optional-mods) |
| [Macaw's Fences and Walls](https://playhorizon.dev/mods/mcwfences) | Sketch Macaw, Peachy Macaw, unnamed0631 | MIT. Checked 2026-12-28 | [unnamed0631/mcwfences](https://github.com/unnamed0631/mcwfences) | Optional registry mod for the [skyblock pack](docs/skyblock.md#more-optional-mods) |
| [Macaw's Paths and Pavings](https://playhorizon.dev/mods/mcwpaths) | Sketch Macaw, Peachy Macaw, AdLf0208 | MIT. Checked 2026-12-28 | [AdLf0208/mcwpaths](https://github.com/AdLf0208/mcwpaths) | Optional registry mod for the [skyblock pack](docs/skyblock.md#more-optional-mods) |
| [Refined Storage Horizon](https://github.com/redere1234/refined-storage-horizon) | Dinorap4009, redere1234 | MIT. Checked 2026-12-28 | [redere1234/refined-storage-horizon](https://github.com/redere1234/refined-storage-horizon) | Optional mod for the [skyblock pack](docs/skyblock.md#more-optional-mods). Install separately. |

[Skyblock local builds](docs/skyblock.md#local-builds) adapt the installed JEI, Item Scroller, Sophisticated Core, Tom's Storage, Flux Networks, Farmer's Delight and Apothic Spawners packages.
The backpack menu in `skyblock/compat/bag.rs` is adapted from Sophisticated Core and stays under GPL-3.0-only.
Keep the upstream licences with local copies. Do not distribute those builds.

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
| [FTB Quests](https://github.com/FTBTeam/FTB-Quests) by the FTB Team | All rights reserved. Checked 2026-12-26 | The arrangement of the [skyblock quest map](docs/skyblock.md): chapters at the side, quests as a tree, a window with tasks and rewards, and a reward to choose. Seen in screenshots. Code, drawings and texts are our own. |
| [All the Mods 10](https://github.com/AllTheMods/ATM-10) by the ATM Team | No licence stated. Checked 2026-12-26 | One last item that needs every mod: the Crown of the [skyblock pack](docs/skyblock.md). Its name, parts, picture and effect are our own. |
| [Avaritia](https://github.com/Morpheus1101/Avaritia) | No licence stated. Checked 2026-12-26 | The same idea of an item beyond the end of a pack. |
| [Project Infinity 0.1](https://www.curseforge.com/minecraft/modpacks/project-infinity-0-1) by BOLT_M4G1C | GPL-3.0 on CurseForge, with [conditions](#project-infinity-on-horizon). Checked 2026-12-31. Only two screenshots were used | Coins as a quest reward and a shop chapter in the [skyblock pack](docs/skyblock.md). The offers and prices are our own. |
| SkyFactory 4 and Ex Nihilo-style sifting | Not checked: no file was used | The resource trees, crook, hammer, sieve, crucible and tree pots in the [skyblock pack](docs/skyblock.md). Written from general knowledge of the packs. Names, textures and code are our own, and so are the numbers outside the [vanilla data](#vanilla-game-data-in-this-repository). |

The other datapacks (`timber`, `silk_spawners`, `mob_heads`, `stonecutter` and similar) are our
own implementations of common vanilla-plus ideas. No source is recorded for them: the earlier private
history names none (searched 2026-12-21).
Which packs inspired them is unverified.

## Project Infinity on Horizon

Checked on 2026-12-31 for version 0.0.53.3 (Minecraft 1.20.1, Forge). This is a reading of the licence texts, not legal advice.

**A complete port cannot be published under the current terms. Parts of the pack can be reused.**

| Part | Terms | Port to Horizon |
| --- | --- | --- |
| The author's scripts, quests, configs and art | CurseForge names GPLv3. The page also allows reuse of "code or assets" in other projects under MIT or GPLv3 | Yes, with credit. Keep the chosen licence on those files. |
| The pack as a whole | The page forbids redistribution "in full, in part, or in a modified or repackaged form" on other platforms without permission. This conflicts with GPLv3 and with the reuse grant | Ask the author first. |
| The 374 listed mods and resource packs | Each has its own licence. The pack's licence does not cover them | One decision per mod, below. |

The [source repository](https://github.com/BOLTMAGIC/Project-Infinity-0.1) has no licence file, and other people contributed to it.
The author [removed quest chapters after a copyright strike](https://github.com/BOLTMAGIC/Project-Infinity-0.1/issues/26). Never take quests from versions before that.
Some textures are named after other mods, such as Draconic Evolution. Whether they derive from those mods is unverified, so do not reuse them.

The [Horizon mod policy](https://github.com/horizon-rust/horizon-mods/blob/main/MOD-POLICY.md) accepts a port if the original licence allows it or its authors agree.
All rights reserved needs written permission. A rewrite that copies nothing needs none.

The licence field in each file's `mods.toml` gives this split. The field can be outdated, so check the source repository before porting a mod.
Re:Avaritia declares MIT, but its [repository](https://github.com/Nova-Committee/Re-Avaritia) reserves all rights to the textures.

| Declared licence | Files | Examples |
| --- | --- | --- |
| Permissive | 167 | Mekanism, NuclearCraft: Neoteric, Mystical Agriculture, Masterful Machinery Fork |
| Copyleft | 85 | KubeJS, Woot Revived, ExtendedAE |
| All rights reserved | 80 | FTB Quests, Sophisticated Backpacks and Storage, Rechiseled, Allthemodium |
| Custom terms | 17 | Thermal series, Draconic Evolution, Botania, Chipped |
| Non-commercial | 8 | Jade, Patchouli |
| Unclear or missing | 17 | L_Ender's Cataclysm. Applied Energistics 2 only points to its repository |

A Horizon modpack [pins registry packages](https://playhorizon.dev/mods/horizon_infinity) and does not bundle them, so existing ports need no new permission.
On that date the registry had no KubeJS, Masterful Machinery, NuclearCraft, Avaritia, Draconic Evolution, Thermal, Blood Magic or Cataclysm.
The pack's scripts need KubeJS, so they would have to be rewritten.

**Next step:** ask the author for written permission before publishing anything under the pack's name or structure.
