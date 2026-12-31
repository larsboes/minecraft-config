# Skyblock tech pack

[Owner note](Minecraft.md) · [Packs](../datapacks/README.md) · [Setup](setup.md)

Status: playable from the empty island. The world, resource trees, hand tools, sieve, tree pots, early storage and quests work in game.
[Automation, soils, islands, rewards and the final goal](#automation-to-the-end) were tested one by one in a separate instance on 2026-12-26. Nobody has played them through.
A powered AE2 network completed an autocrafting order. The full survival path from the starting island remains untested.

## Install

1. Create a separate Horizon instance on the build that [`native-build.sh`](../skyblock/native-build.sh) names as `target`.
2. Install `mekanism_horizon`, `ae2_horizon`, `jei_horizon`, `sophisticatedcore`, `toms_storage`, `farmersdelight`, `powah_horizon`, `constructionstick`, `elevatorid`, `carryon`, `fluxnetworks`, `apothic_spawners` and `hostilenetworks`
   with `horizon-launcher mods install <id> --source horizon --instance <name>`. All but AE2 and JEI are native mods. Run `tools/mod_scan.py` before you allow them. Horizon stores the permission for native code for the whole install, not for one instance.
   For [equipment and maps](#equipment-and-maps), also install `trinkets` and `chunkmap` before the scan.
3. Close the game. Run `skyblock/native-build.sh <instance-id>` for the [native fixes](#local-builds). Check the exit code.
4. Run `HORIZON_GAME_HOME=<instance folder> skyblock/install.sh`.
5. Create a new world in that instance.

Trees, quests and their rewards come from [`skyblock/trees.ts`](../skyblock/trees.ts). [`skyblock/steps.ts`](../skyblock/steps.ts) holds the steps. [`skyblock/quests.ts`](../skyblock/quests.ts) builds the functions and the tables that [the Quest Map](../skyblock/mod/src/map.rs) draws.
The generator stops if a step asks for a tree before the trees it is made of, also for someone who skips every optional quest.
`bun skyblock/balance.ts` prints what each tree gives and what its sapling costs ([Balance](#balance)).
Never rename a quest id: it names the saved progress.
Items in quests carry the game's own names. After a quest names a new item, run [`names.ts`](../skyblock/names.ts), then `generate.ts`. Tools, sieve drops, pot speed and storage recipes come from
[`skyblock/gear.ts`](../skyblock/gear.ts). Machines, soils, islands, monster models, seals and the crown come from [`skyblock/extras.ts`](../skyblock/extras.ts). After a change, close the game and run the installer.
For an existing Skyblock world, back it up first with `horizon-launcher worlds backup <world> --instance <instance-id>`.
Verify the archive. Add the world folder name to the installer command to update its datapacks.

### Check an instance

Close the target instance before installing. The installers use `lsof` to check its log and the client's working directory.
Check the selected version with `horizon-launcher instance list`. Read the latest game log with `horizon-launcher logs`.

Horizon can copy `options.txt` without copying the selected resource packs.
Compare the `resourcePacks` line with the instance's own `resourcepacks/` folder.
For each missing `file/` entry, copy the matching local pack there or deselect it in Options.
Keep the order of the [nature packs](setup.md#forever-woods-and-forever-nature) if both are selected.

### Automatic backups

After installation, run `uv run --no-project skyblock/compat/backups.py --enable <instance-id>`.
Repeat after updating the backup script. This copies the script into the instance and registers a Horizon pre-launch command.
It refuses to replace another command. The first launch backs up each existing Skyblock save.
Later launches skip unchanged saves. The hook compares archive contents with the closed save before rotating automatic copies.
It keeps the newest three and the first on each of the last seven backup dates.
Manual backups stay separate. This does not take snapshots during a session.

If verification fails or a region disappears, Play stops. Keep the current save and inspect `backups/skyblock-auto/<world>/`.
Test a recovery by extracting the archive outside the saves directory. Give the extracted folder a new name before moving it into saves.
Never overwrite a world. After checking the save, clear the hook with `horizon-launcher instance launch <instance-id> --pre-launch ""` if needed.

### Island safety

- In Overworld Survival, falling below the build limit returns you to the last safe block sampled during this session.
  The landing needs a loaded, sturdy floor and two air blocks. No safe landing means normal void damage.
- After two minutes without input in single-player, the pause menu opens. Open inventories and other screens do not trigger it.
  Press Escape before leaving a menu unattended. The timer does not protect a LAN game.
- Run `/darkspots` in the Overworld. Sparks mark unlit candidates on the current floor, up to five blocks away.
  The scan checks zombie spawn surfaces, two air blocks and Mega Torch protection. It ignores daylight to show nighttime risks.
  It does not predict every spawn rule or mark other floors.

### Local builds

Keep the native build and the world pack together. Never upload local builds.
The [adapter](../skyblock/compat/prepare.py) saves the original packages under `config/skyblock/upstream/`.
It verifies the [registry and local package hashes](../tools/mod-scan.toml) and installs the adapted sources in this instance.
Horizon compares enabled packages with compiled sources. A build from a temporary folder alone leaves them out of sync.
The launcher's Build button now compiles the same fixes.
If Build reports that the releases list does not pin the source, keep the selected native version.
It stays playable while its compiled sources match the installed packages. Do not reinstall native packages until the source is pinned again.

- Sophisticated Core 0.5.2 gets [chest-like clicks](#moving-items) and one screen for storage and crafting. All tiers accept JEI transfers.
- Trinkets 0.4.4 names one exact Horizon build because it hooks game functions. The adapter moves that pin to the build in `native-build.sh`.
  Before you move it again, compare the hooked functions in both SDKs (`functions.json`). Never build without Trinkets while a backpack is worn.
- Tom's Storage 0.4.1 gets the same clicks. Both use [`clicks.rs`](../skyblock/compat/clicks.rs).
- Sky Trees builds with the 0342a42 SDK, which has the pause menu call it uses.
- Flux Networks 0.2.40 used to consume every client block click. Only Flux devices now consume it.
  This lets a bucket collect a fluid source in front of an ordinary block.
- Farmer's Delight 0.5.6 adds optional loot pools only for installed add-ons.
  The world pack still supplies the hoglin and barter tables.
- Apothic Spawners needs the [Capturing fix](#capturing-on-horizon-0342a42).

`skyblock/native-build.sh <instance-id>` builds for the Horizon version it names as `target`. Run it again after reinstalling registry packages. Close the game first.
If Horizon requires approval for changed packages, review every enabled native mod before appending `--trust-native-code`.
This authorizes the enabled code to run with your account's rights. Horizon remembers approval across instances.
A failed build restores the previous packages and requests the previous version.
Check the selected version and `native/build.log` before opening a world after a failure.

The installer also rebuilds JEI 0.5.0 from the registry package for the added recipe pages,
and Item Scroller 0.5.1, if it is on, for [double chests](#moving-items). A first rebuild takes about two minutes each.
The build path is fixed [for reproducibility](releases.md#reproducible-mod-builds). If a build hash is unknown, installation continues with the registry package and without that addition.
Review a new platform build before adding its hash to `tools/mod-scan.toml`.

### Capturing on Horizon 0342a42

Horizon preloads mod tags [before the world pack](https://github.com/horizon-rust/horizon/blob/0342a42bd8279d6d5ba4b06ef6f3271b797f5667/crates/horizon-client/src/game/world/world_loading.rs#L812-L821).
The [server preload](https://github.com/horizon-rust/horizon/blob/0342a42bd8279d6d5ba4b06ef6f3271b797f5667/crates/horizon-client/src/game/network/lan/sync.rs#L405-L415) does the same.
Apothic Spawners 0.2.18 adds Capturing to `minecraft:non_treasure` before the enchantment itself is available.
The missing member invalidates that tag and five others during preload.

The native build omits the matching Apothic tag file. The world pack supplies the required entry when the enchantment exists.

Check a disposable world after a restart. Look for `Couldn't load tag` in `logs/latest.log`.
Hold an unenchanted diamond sword. These commands must apply Capturing III and print `CapturingTagOK`:

```text
/enchant @s apothic_spawners:capturing 3
/execute if items entity @s weapon.mainhand diamond_sword[enchantments~[{enchantments:"#minecraft:in_enchanting_table",levels:3}]] run say CapturingTagOK
```

## Early game

| Piece | What it does |
| --- | --- |
| Crook | Rolls a tree's drop a second time, gives more saplings, and string for a backpack (wood, iron, diamond) |
| Tool leveling & repair | `sky_trees` crooks and hammers gain XP per block broken (up to level 10: +12 % speed and +6 % durability save per level), auto-repair slowly (Moss trait), and repair 35 % durability when crouching + right-clicking with the matching material in the offhand (planks/stick for wood crook, iron, cobblestone, or diamond) |
| Crouching | Each crouch gives bone meal to some of the saplings and crops nearby (`GROWS` and `REACH` in `skyblock/mod/src/lib.rs`), and a random tick to some pots. Sugar cane, cactus and nether wart grow too |
| Right-click a ripe crop | Harvests it and replants it with one seed (`CROPS` in `lib.rs`). It works with anything in the hand, so bone meal can be held on one plant |
| Sugar cane, cactus, nether wart | Bone meal grows them, stalks up to `TALL` blocks. A right-click on a taller stalk harvests all but its lowest block |
| Hammer | Crushes cobblestone to gravel, gravel to sand, and sand to dust |
| Sieve | Right-click with dirt, gravel, sand or dust for seeds, ores and gems |
| Tree Pot | Grows any tree in one block, about once a minute: its resource, saplings, logs, sticks and leaves. Right-click it with dirt and a sapling, or place them on its screen. It holds up to `POT_MAX` of each item. A right-click takes them. When there is nothing to take, a right-click opens the screen. A hopper in its third slot is optional and fills the container below. A separate hopper or pipe works too. Breaking the pot returns everything |
| Backpack, chests, barrels | Sophisticated Backpacks and Storage |
| Terminal and cables | Tom's Storage. Put the terminal on an inventory connector, a cable connector or a chest, not on a plain cable |

## Balance

Each tree has a tier in [`trees.ts`](../skyblock/trees.ts). `TIERS` sets the chance per leaf, how slowly a crouch grows the sapling, and how many leaves' worth a pot grows at a time. `potYields` in [`gear.ts`](../skyblock/gear.ts) gives a pot the tree's own rates for the other items. Only the rate for whole leaves is a free choice. `bulk` corrects single resources.
[`balance.ts`](../skyblock/balance.ts) turns the tables into drops per tree, drops per pot and hour, and the trees that one sapling costs.
The check fails when a sapling costs too much or, for the two rarest tiers, too little.

## Automation to the end

| Piece | What it does |
| --- | --- |
| Auto hammer, auto sieve | Process what a hopper or pipe puts in and hand the result to the block below. Without room there they keep the input and try again every 2 seconds. With nothing below, the result drops. Other items pass through, so they stack: three hammers and a sieve turn cobblestone into sieved dust. No power |
| Crucible | Melts stone to lava over something hot. `HEAT` in [`gear.ts`](../skyblock/gear.ts) sets how fast. A click puts stone in or fills a bucket, hoppers fill it, and pipes empty it. It acts on random ticks only |
| Tree Pot upgrades | The pot's screen makes the next rank from `POT_RANKS`, and each rank holds one more tree. Every harvest counts towards `POT_LEVELS`, also with a hopper. Leaf Compost or bone meal feeds it, by hand or from a hopper. Soil, level and fertilizer add up and do not multiply, so rare trees stay rare. The values are in [`gear.ts`](../skyblock/gear.ts), and `bun balance.ts` prints the yields. A broken pot keeps its rank and level |
| Rich and living soil | Use on a pot: 2 and 4 times the speed. The pot shows the soil, and its screen the speed and the yield in an hour. A click only puts in better soil and gives the old one back. The screen takes any |
| Furnace upgrades | Four cooking upgrades for the backpack. `FURNACES` in [`gear.ts`](../skyblock/gear.ts) sets their speed and how much coal they need, see [Cook from storage](#moving-items) |
| Islands | Six blocks. Place one, right-click it with an empty hand, and it becomes a 9x9 island with its own biome, plants and animals. It fills only air |
| Mega Torch | No monster appears within `TORCH_REACH` blocks ([`torch.rs`](../skyblock/mod/src/torch.rs)). The registry's `torchmaster_wasm` does the same job |
| Quest Map | `H`, `/quests`, the Quest Book item or `G`. Left: chapters, the goal and the coins. Middle: the chapter's quests as a tree, to drag and zoom. A click opens a window with tasks, rewards, steps, recipes and explanations. `places()` in [`quests.ts`](../skyblock/quests.ts) sets the tree from each quest's `parent`. The next step stays at the top of the screen, and a tick box turns that off. Optional quests (`side`) become the goal by themselves only when nothing else is open. A step can also be a deed, such as sleeping (`when` in `steps.ts`) |
| Choice of reward | A quest with `choose` in [`trees.ts`](../skyblock/trees.ts) gives one of its rewards. The player picks it in the quest's window. **Claim all rewards** leaves these quests alone |
| Shop | Claimed rewards pay coins by their XP (`coins`). `OFFERS` in [`trees.ts`](../skyblock/trees.ts) lists the goods. Each one opens with a quest |
| Achievements | Each quest is one achievement, so the two cannot disagree. The Quest Map opens in place of the achievements screen. The button in the pause menu still opens the plain one |
| Heart of the Sky | Three cores of nine different things each, a nether star and dragon's breath |
| Crown of the Sky | The end of the pack: the Heart and eight seals (`SEALS` in [`extras.ts`](../skyblock/extras.ts)). Each seal needs the best things of one part of the pack, so the crown needs every mod that adds items. A right-click lets the player fly as in creative mode, the next one stops it ([`crown.rs`](../skyblock/mod/src/crown.rs)). A tag on the player keeps the flight after a death or a restart, so nothing runs meanwhile |

Reused instead of built again:

- **JEI** shows an information page for our own items: what they do and how to use them.
  [`skyblock/guide.ts`](../skyblock/guide.ts) writes the texts from the tables, because JEI reads `jei_horizon.info.<namespace>.<item>` from any language file.
  JEI keeps its own page for cobblestone, obsidian, slime balls, ender pearls and blaze rods.
  Tabs for trees, pots, the sieve and the hammer show each result with its chance or its rate per hour.
  A search for a metal's ingot finds the tree of its ore, and a click on the sapling shows how to craft it.
  [`pages.ts`](../skyblock/pages.ts) writes them from the tables, and [`jei.rs`](../skyblock/compat/jei.rs) draws them.
  The same file adds tabs for Mekanism's and Energized Power's machines, the cooking pot, the cutting board, the Energizing Orb and AE2.
  Chemicals stand in the text of a page, because JEI has no slots for them. Painting and pigments are left out.
  It also shows the crafting recipes that mods keep in a format of their own. **+** places those with ordinary clicks.
- **JEI's search** starts empty with `Ctrl+F`, or `Cmd+F` on a Mac. `Alt+Up` brings the last search back. Change the key under Controls.
- **Mekanism's crusher** already turns cobblestone into gravel and sand. The pack adds sand to dust.
- **The recipe book** shows every recipe of this pack from the start. AE2 and Mekanism unlock their crafting recipes themselves.
  Sophisticated Storage and Backpacks unlock none, so `UNLOCKS` in `gear.ts` names the useful ones. Machine recipes are only in JEI.
- **Our own packs:** the installer adds [`fast_leaf_decay`](../datapacks/README.md#fast_leaf_decay)
  and [`waystones`](../datapacks/README.md#waystones). Lodestones link the islands. Each pack checks for players every 4 ticks, the only polling here.
- Left out: [`replant`](../datapacks/README.md#replant) repeats what a right-click does here. The installer removes an earlier copy.
  `timber` would replant an oak, because every tree has an oak trunk. `block_crushing` makes the hammer pointless.
  `forever_guide` and `sacks` belong to the survival world, and advancements and Tom's Storage do their jobs here.

## Food, building and big power

- Farmer's Delight crops do not grow wild in a void, so the sieve gives their seeds from dirt.
- The pack has a recipe for the first netherite upgrade template, because no bastion is near.
- Items stay with the player on death. The load function sets the game rule once per world, so it can be turned off.
- A Flux Networks device joins a network only by an operator's command, because the port has no screen for it yet. [`flux.rs`](../skyblock/mod/src/flux.rs) joins each placed one to network 1. The pack has a recipe for Flux Dust, because this Overworld has no bedrock.
- A Flux Point fills machines and energy cubes, but not a Powah Energy Cell: by default the cell gives the power straight back. Set the cell's side to Receive.
- Apothic Spawners has no recipe for a spawner, so the pack adds one. Spawn eggs come from the shop or its Capturing enchantment.
- Hostile Neural Networks makes monster drops from power. The port has no way yet to get its models, so `MODELS` in [`extras.ts`](../skyblock/extras.ts) lists a recipe for each: eight drops around a framework. A model starts at the lowest tier that works, and training in the chamber improves it.
- Farmer's Delight references a missing add-on. The pack supplies pork and leather for hoglins and quartz for the missing barter entry.
- A hopper fills the first free slot of a Powah furnator or a Simulation Chamber, which is not the slot for fuel or matrices. The quests say so.
- Powah overlaps with Mekanism's generators on purpose: it adds an optional power chapter with a reactor. The uraninite tree replaces its ore.

## Mob drops, Nether and End

- Leather, bones, slime, gunpowder, ender pearls and blaze rods grow on trees. Monsters also spawn on dark platforms.
- The obsidian tree gives the blocks for a Nether portal.
- A void world has no stronghold. The End Gate replaces it: use an ender eye on it and it becomes one End portal block.
  Survival players cannot remove that portal.
- The way back from the End is vanilla's: beat the dragon or die.

## Decisions

- Build a new single-player pack for Horizon. Do not port an existing pack. Horizon does not run Java mods.
- Resource trees drive progression: saplings yield dirt, stone and metals, then machines automate them.
- The void start, recipes, drops and quests are a datapack. A small mod adds the trees. Existing Horizon mods supply the machines.
- Keep it light. Nothing may run on every tick. Growth uses vanilla's random ticks, quests are advancements, and a machine works when an item arrives.
- One mod per job. Tom's Storage joins chests, Mekanism moves items between machines, and AE2 autocrafts later.
- The pack adds cheap recipes for the first storage blocks. The mods' own need leather, ender pearls, diamonds or glowstone.
- Use a separate Horizon instance. Back up a world before you open it with a new mod set or a newer Horizon.

## Mods

Checked in the [Horizon registry](https://github.com/horizon-rust/horizon-mods) on 2026-12-26. Descriptions are the authors' own.

| Mod | Role | Status |
| --- | --- | --- |
| [Mekanism: Horizon Edition](https://playhorizon.dev/mods/mekanism_horizon) | Power, ore processing, logistics | Built for 26.4.1. Its page asks for testers. Native mod: runs with the player's rights |
| [Applied Energistics 2](https://playhorizon.dev/mods/ae2_horizon) | Storage and autocrafting | Preview for 26.4.1, tested by its author on `nightly-2026-12-25-0342a42` |
| [Sophisticated Backpacks and Storage](https://playhorizon.dev/mods/sophisticatedcore) | Backpacks, tiered chests and barrels | Built for 26.4.1. Native mod. The [local build](#local-builds) adds cooking to carried storage. Tanks remain inactive |
| [Tom's Storage](https://playhorizon.dev/mods/toms_storage) | Cables and one searchable terminal before AE2 | Built for 26.4.1. Native mod. Filters, level emitter and its hopper do nothing yet |
| [JEI](https://playhorizon.dev/mods/jei_horizon) | Recipe lookup | Built for 26.4.1 |
| [Farmer's Delight](https://playhorizon.dev/mods/farmersdelight) | Cooking | Built for 26.4.1. Native mod. Nearly complete |
| [Powah! Horizon](https://playhorizon.dev/mods/powah_horizon) | Generators, solar, reactor | Built for 26.4.1. Native mod. Not the registry's `powah`, which has the same ids and only the first machines |
| [Construction Sticks](https://playhorizon.dev/mods/constructionstick) | Places rows of blocks | Built for 26.4.1. Native mod. No upgrades yet |
| [Elevators](https://playhorizon.dev/mods/elevatorid) | Moves the player between floors | Built for 26.4.1. Native mod |
| [Carry On](https://playhorizon.dev/mods/carryon) | Carries full chests and animals | Built for 26.4.1. Native mod |
| [Flux Networks](https://playhorizon.dev/mods/fluxnetworks) | Power without cables | Built for 26.4.1. Native mod. Partial port: no settings screen |
| [Apothic Spawners](https://playhorizon.dev/mods/apothic_spawners) | Spawners to move and tune | Native mod. Use the [Capturing fix](#capturing-on-horizon-0342a42) |
| [Hostile Neural Networks](https://playhorizon.dev/mods/hostilenetworks) | Monster drops from power | Built for 26.4.1. Native mod. Partial port: both machines work, without the Deep Learner |
| [Tinkers' Construct](https://playhorizon.dev/mods/tconstruct) | Tools and smeltery | Left out: the listed build is for 26.3, and its ore generation is inactive |

Many other tech ports cover only one or a few machines. Read the "Not yet ported" part of a page before using one.

### Equipment and maps

These optional mods run on the current build. Apply the [key bindings](#keys) before playing.

- [Trinkets](https://playhorizon.dev/mods/trinkets) 0.4.4 adds equipment slots in a separate menu. It requires a native build.
  Press **N** and click a backpack in your inventory to put it in **Back**. Click the worn backpack to take it off.
  Take it off before removing Trinkets. **J** opens the worn backpack first.
- [Chunk Map](https://playhorizon.dev/mods/chunkmap) 0.3.0 adds a minimap and a full map on **M**.
  Press **Ctrl+M** to toggle the minimap. Press **Y** to mark your position.
  Use **W** on the map for waypoints. **Explore area** generates terrain in the save.
  Force-loaded chunks keep ticking while you are away. Neither feature is needed for navigation.

### Building blocks

These optional Mod API 0.2 packs contain no native code. Install them from the Horizon registry in the Skyblock instance.
Each has one optional quest in the building chapter. Without the mod, that quest cannot be completed.

- [Factory Blocks](https://playhorizon.dev/mods/factory_blocks) 1.4.2 adds 49 industrial blocks, including fans, grates and hazard stripes.
- [Xtones Reworked](https://playhorizon.dev/mods/xtonesreworked) 1.1.1-1.21.1 adds 34 families of 16 decorative blocks each, plus the xtone tile and flat lamp.
- [Simply Light](https://playhorizon.dev/mods/simplylight) 0.2.3 adds 160 lighting blocks in 16 colours. The port does not support redstone switching.
- [Additional Lights](https://playhorizon.dev/mods/additional_lights) 3.1.5 adds 24 lamps, 28 floor torches and 28 wall torches.

### More optional mods

All are sandboxed or content only. They need no native build.

- [Right-Click Crops](https://playhorizon.dev/mods/right_click_crops) 2.0.1 adds bamboo, kelp, melon, pumpkin, torchflower, pitcher crop and hanging or twisting vines.
  Sky Trees keeps the plants it already harvests, because it drops them at the player. The installer turns those off in the mod unless you set them.
- [Villagers in a Box](https://playhorizon.dev/mods/villagers_in_a_box) 0.20.4 carries villagers as items and puts them to work. Its iron farm competes with the Iron Tree.
- [Extended Crafting](https://playhorizon.dev/mods/extendedcrafting) 0.1.2 adds tables up to 9x9 and singularities. No quest uses them.
  The log reports `extendedcrafting:feature_flag` recipes as left out while Horizon preloads. They exist once the world is open.
- [Energized Power](https://playhorizon.dev/mods/energizedpower) 0.3.1 adds generators and machines that share FE with Mekanism.
  Its cables need insulators, which only an Electrician villager sells. Mekanism's cables do the same job.
- [Macaw's Fences and Walls](https://playhorizon.dev/mods/mcwfences) 1.0.1 and [Macaw's Paths and Pavings](https://playhorizon.dev/mods/mcwpaths) 0.1.0 add decorative blocks.
- [Clumps](https://playhorizon.dev/mods/clumps) 26.3.2 merges experience orbs.
- [Refined Storage Horizon](https://github.com/redere1234/refined-storage-horizon) 2.4.3 is a second storage network beside AE2.
  The registry's 2.1.9 does not run on 0342a42. Use the author's build for it:

```sh
gh release download v2.4.3 -R redere1234/refined-storage-horizon -p '*-nightly-2026-12-25.hmod' -O "$HORIZON_GAME_HOME/horizon-mods/refined_storage_horizon.hmod"
echo 'mod.refined_storage_horizon:true' >>"$HORIZON_GAME_HOME/horizon-mods.txt"
uv run --no-project tools/mod_scan.py "$HORIZON_GAME_HOME"
```

The scan compares the file with its [reviewed checksum](../tools/mod-scan.toml). Do not open a world if it fails.
A Mekanism energy cube powers the Controller only through its front.

### Moving items

Press **J** to open a backpack. All tiers show every storage slot, the upgrades and the crafting grid on one screen.
The page counter at the top right belongs to JEI, not the bag.
Every slot works as in a chest: left or right click, drag, double click, number keys and **Q** use the cursor.
Only a Shift-click moves a stack straight across.

**Upgrade a backpack:** Take it off with **N** first. Hover over it in your inventory and press **U** for uses.
Click a higher tier in JEI to see its recipe. **+** fills the backpack's own grid, a crafting table or, for small recipes, the inventory.
Surround the basic backpack with eight iron or copper ingots. Copper takes four iron ingots in a cross to reach iron.
Surround iron with gold ingots, then gold with diamonds. Use the smithing table for netherite.
The bag keeps its contents and upgrades.

| Shift-click on | Goes to |
| --- | --- |
| An inventory stack | the storage. An upgrade goes to a free upgrade slot first |
| A stored stack or an upgrade | your inventory, one normal stack for each click |
| A cell of the crafting grid | the storage, then your inventory |
| The crafting result | your inventory, as a batch |

**Install an upgrade:** Put it in a slot at the lower left, or Shift-click it. Right-click an installed upgrade for its settings.
In the settings, click a filter slot with an item. The slot copies the item and does not use it up.
While a page is open, the other upgrades stay at the left. A click opens their page.

**Improve an upgrade:** Its page shows the next tier at the right, with the cost and what you have. A click pays from the backpack, then your inventory.
The upgrade keeps its list and switches. This works for the furnaces and for each upgrade with an advanced version.
The build reads the costs from the recipes, see `tiers()` in [`prepare.py`](../skyblock/compat/prepare.py).
Backpacks reject other backpacks and shulker boxes.

**Cook from storage:** Carry the backpack with a smelting, smoking or blasting upgrade installed.
While its list is empty, the upgrade cooks raw ores and food. It leaves equipment, logs and cobblestone alone.
Right-click the upgrade for its page. It names the item it cooks, the progress and the fuel left.
The list on the page is a queue. The first item cooks first:

| On the page | Does |
| --- | --- |
| Shift-click an item below | adds it at the end, or cooks it next if it is listed |
| Click a listed item | cooks it next |
| Click a place with an item in hand | puts it at that place |
| Right-click a listed item | takes it off the list |

The wool switches between the list first, only the list, and all but the list. After the list, other raw ores and food cook.
A list from before the queue still cooks only its items, until you click the wool.
If it stops, the page gives the reason, such as missing fuel or no room.
Both regular and automatic upgrades work automatically. A blocklist can let them melt equipment into nuggets.
The standard recipe takes 200 ticks to smelt or 100 to smoke or blast. One coal cooks eight items.
The Iron, Gold, Diamond and Netherite Furnace Upgrades are faster and use less fuel. Each is made from the one before and keeps its list.
A backpack takes one cooking upgrade.
The filter controls inputs, not fuel. Switches on the upgrade's page turn on leaves, wood, coal and lava.
Only coal and charcoal are on at first, so building blocks stay whole. A switch that is on shines. The weakest fuel burns first.
Two leaves smelt one item. A lava bucket smelts 100, and the empty bucket stays in the bag. `FUELS` in [`fuel.rs`](../skyblock/compat/fuel.rs) sets the burn times.
The upgrade keeps unused burn time. It spends nothing unless the result fits.
Its tooltip shows the same status as the page. Sky tools show their level, experience and bonuses after earning XP.

**Craft from storage:**

1. Install a Crafting Upgrade. Without one the grid at the lower right stays grey.
2. Put ingredients in the grid, or open a recipe in JEI and click **+**. Shift and **+** fills in as many sets as it can.
   This takes from the bag first, then from your inventory. A failed transfer changes nothing.
   This includes recipes in a mod's own format, such as Mekanism's Wind Generator. For ingredients with special data, place items by hand.
3. Click the result for one craft on the cursor, or Shift-click it for a batch. A batch stops when your inventory is full.
   The bag refills the grid from its storage and then from your inventory, with a complete set or not at all. The barrier empties the grid into the bag.

Sophisticated chests and barrels use the same clicks. Their grid is a separate view behind the crafting table button.

Tom's terminals use the same clicks. With an empty cursor, the list gives a stack, or half with a right click.
With a full cursor, a click on the list stores it. The list keeps its order until you search, sort or reopen it. In the Crafting Terminal, place items from the cursor in the grid.
JEI **+** does not work there. It works on AE2's crafting and pattern encoding terminals.

[Item Scroller](https://playhorizon.dev/mods/item_scroller), [Jade](https://playhorizon.dev/mods/jade_horizon), [Zoom](https://playhorizon.dev/mods/zoom) and [AppleSkin Plus](https://playhorizon.dev/mods/appleskin_plus) are optional client mods from the registry.
Horizon has no built-in zoom. With the mod, hold `Z` and turn the wheel to change the zoom.
Item Scroller starts switched off: turn on **Enable gameplay shortcuts** in its config.

The installer replaces whole-backpack exclusions in `config/item_scroller/rules.txt` with slot rules.
Scroll and drag over storage and player slots. The backpack handles controls, upgrades and crafting slots.
The four- and six-row menus stay excluded, because Tom's terminals and Sophisticated chests have buttons among their slots.
Double chests share the six-row menu. The rebuilt Item Scroller knows them by their title, so the shortcuts below work there.
A double chest that was renamed in an anvil keeps only the normal Shift-click.

| Over a slot | Moves |
| --- | --- |
| Option + click | all stacks of that item |
| Shift + Option + click | everything |
| Shift + drag | each stack you pass |

A middle click over a chest, a backpack or the inventory sorts it ([`sort.rs`](../skyblock/mod/src/sort.rs)). The hotbar stays as it is.
Sorting a chest needs a vanilla container under the crosshair, because the screen of Tom's terminal looks the same.
In backpacks and Sophisticated chests it presses their own sort button. Item Scroller also sorts with a key.
Its sort key `R` is also JEI's recipe key. Set it to `G` in `horizon-mod-data/item_scroller/keybinds.txt`: `sort`, a tab, `g`, a tab, `0`.

### Mining several blocks

[Vein Miner](https://playhorizon.dev/mods/gearbox_veinminer) breaks all connected blocks of one kind while you hold its key, up to 64.
A connected trunk of one log type counts as well, and so do leaves: with a crook, each leaf gives its drops. The wheel changes the shape while the key is held. Its limits are in `config/gearbox_veinminer-common.toml`.

### Keys

Mods ship with keys that clash. Close the game and put these lines into the instance's `horizon-mods.txt`, or set them in Controls:

```text
key.gearbox_veinminer.activate:key.keyboard.c
key.gearbox_veinminer.cycle_shape:key.keyboard.unknown
key.mekanism_horizon.chest_mode:key.keyboard.k
key.mekanism_horizon.key_hud:key.keyboard.right
key.mekanism_horizon.head_mode:key.keyboard.up
key.mekanism_horizon.legs_mode:key.keyboard.left
key.mekanism_horizon.feet_mode:key.keyboard.down
key.trinkets.open:key.keyboard.n
key.mekanism_horizon.mode:key.keyboard.period
key.chunkmap.add_waypoint:key.keyboard.y
key.jade_horizon.toggle:key.keyboard.unknown
key.refined_storage_horizon.abrir_panel_inalambrico:key.keyboard.i
```

- `C`: Vein Miner's own key, the grave accent, is hard to reach on a German keyboard. Unbind the creative-only **Save Hotbar Activator**, which uses `C`.
- `N` opens Trinkets instead of sharing `G` with quick actions. Mekanism's mode key moves to `.`.
- `Y` adds a waypoint. Horizon opens the emote wheel on `B`.
- Mekanism uses `K` for chest mode. Horizon also uses `K` to toggle shaders.
  To keep both controls, set `shaderPackKey:key.keyboard.f8` in `horizon-extras.txt` with the game closed.
- The arrows control head mode (up), leg mode (left), feet mode (down) and HUD (right).
  This leaves `V` for cave mode, `J` for the backpack, `M` for the map and `H` for quests.
- `I` opens the Refined Storage wireless grid, which ships on `G` like quick actions.
- Jade's toggle needs a number pad.

## Findings

Measured 2026-12-26 with Mekanism 0.6.0, AE2 0.8.7-preview.12.1 and JEI 0.5.0 on `nightly-2026-12-25-0342a42`.
The instance now runs the `target` in [`native-build.sh`](../skyblock/native-build.sh) with Mekanism 0.7.0. The figures were not measured again.

- The mods load in one world with Sky Trees. Mekanism's heat generator heats up beside lava and stores energy. No other machine was tested.
- All saplings grew their own tree by random ticks. All tree recipes loaded, and every tree dropped its resource.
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
- In a test world the End Gate led to the End, and a Nether portal opened. 39 monsters spawned on a dark 25x25 platform within 12 seconds.
- Keep the void pack out of `datapacks/packs/`. `tools/install-packs.sh` installs every pack there by default,
  which would put the void dimension into an existing world.
- Horizon's `match_tool` loot condition never matches a list of items. One item or a tag works, so the pack uses tags.
- A random tick cannot reach a block's slots, so [`pots.rs`](../skyblock/mod/src/pots.rs) notes what grew and stores it at the next server tick.
  Older worlds have one pot block for each tree. Each becomes a Tree Pot with its contents when it grows, is used or is placed. Their blocks and items stay registered for that.
  `set_item_slot` answers false when a slot stays the same. `random()` is a copy, so draw with `with_random`.
- A block's `insert_any` puts items into one stack at a time, so a pour repeats until it answers 0.
- The API's bucket helper serves containers of other mods, but refuses the game's own buckets to a wasm mod.
  [`crucible.rs`](../skyblock/mod/src/crucible.rs) swaps those itself. A bucket click that does nothing must still answer, or the lava lands beside the block.
- Numbers for a block's screen need `data_slots` in the menu file. Without it the screen gets none, and there is no error.
- A pot set by command needs its `Items` in the order of their slots, or it does not grow. The game saves them in that order.
- Measured on 2026-12-28 in a copy of a played world, 20 pots for each soil over the same ticks: 215 raw gold with dirt, 484 with rich soil and 924 with living soil.
  Pots with four trees gave what [`balance.ts`](../skyblock/balance.ts) calculates: 23.1 raw gold for each harvest of two gold trees at 8 times the speed.
- `horizon-ctl screenshot` fails while another window covers the game. The other commands still work.
- With both storage mods, Sky Trees 0.1.0 and an empty island: 17 % of one core and about 1,700 MB once settled.
- With the five mods for food, building and power, 55 trees and 128 quests, in a new world on 2026-12-26: 19 to 20 % of one core and 2,243 MB, 20 seconds after the start.
  100 pots on 100 hoppers added about 4 points, still at 60 fps. Two 10-second samples each.
- With Hostile Neural Networks, the crown and 145 quests, in a played world on 2026-12-27: 19 to 20 % of one core and 2,275 MB. Two 8-second samples.
- The first load after installing new mods used 3,235 MB. The next start did not.
- AE2's inscriber presses come from the mysterious cube of a meteorite. The pack adds a recipe for the cube.
- Mekanism's heat generator gives power only from its front. An infuser, inscriber or charger there takes it without a cable. The charger takes none through its open front.
- Mekanism's heat generator needs iron, copper, osmium, planks and a furnace. It is the first power target.

## Plans

### Ideas to borrow

Ideas only: no quest, text, recipe or picture of these packs goes into this repository. [CREDITS.md](../CREDITS.md#ideas-taken-from-other-work) names each source that is used.

- **Longer production lines**: a few parts that only a chain of machines can make, so that automation pays off. From [GregTech CEu Modern](https://github.com/GregTechCEu/GregTech-Modern) and [GT New Horizons](https://github.com/GTNewHorizons/GT-New-Horizons-Modpack). Not their scale: this pack stays short. Wait until the pack has been played further, because long lines get tedious.
  [Masterful Machinery](https://github.com/BOLTMAGIC/MasterfulMachinery) (MIT) defines multiblock machines in data files and has no Horizon port. It is the first candidate if this idea goes ahead.

### Mods to try next

Checked in the registry on 2026-12-31. All are sandboxed and pass `tools/mod_scan.py`. None was tested in game with this pack.
Try them in a copy of the instance and a disposable world, in this order.

| Order | Mod | What it adds here | Check first |
| --- | --- | --- | --- |
| 1 | [Applied Energistics 2](https://playhorizon.dev/mods/ae2_horizon) 0.8.7-preview.14 | Fixes for Shift deposits and cable arms in a mod we use | Terminals now need a cable behind them. Recipes changed, so check the quests and JEI pages |
| 2 | [Mob Grinding Utils](https://playhorizon.dev/mods/mob_grinding_utils) 0.1.1 | Fan, masher, absorption hopper and XP tank for a monster farm | Whether Dreadful Dirt spawns monsters near a Mega Torch |
| 3 | [Compact Machines](https://playhorizon.dev/mods/compact_machines) 0.2.1 | Rooms inside a block, with item, fluid and power tunnels | Whether Mekanism and AE2 work through a tunnel |

[Hostile Neural Networks](https://playhorizon.dev/mods/hostile_neural_networks) 0.1.0 by Simopich is a rewrite with the Deep Learner and models from kills.
Its ids differ from the port we use. A switch breaks the lab quests and the machines in existing worlds. Decide before the lab chapter is balanced.

[SkyForge](https://playhorizon.dev/mods/skyforge_horizon) is a sandboxed skyblock pack with a similar goal. Its [mod list](https://github.com/Simopich/horizon-skyforge) shows which mods load together.
Left out from it: Ex Deorum, Botany Pots, Simple Drawers, Torchmaster and Progression Book do jobs this pack already covers. Apotheosis overlaps with Apothic Spawners.

### Help with ports

These registry ports by AdLf0208 are first parts of large mods. Changes go to the author's repository as an issue or a pull request, because only an entry's owner can publish a new version
([rules](https://github.com/horizon-rust/horizon-mods/blob/main/CONTRIBUTING.md)). Ask the author first: whether they take changes is unverified.

| Order | Port | What is missing for this pack | Why this place |
| --- | --- | --- | --- |
| 1 | [Apothic Spawners](https://github.com/AdLf0208/apothic_spawners) | Load the Capturing tag with its enchantment | One data file. A fix would replace the [local build](#capturing-on-horizon-0342a42) |
| 2 | [Flux Networks](https://github.com/AdLf0208/flux_networks) | Leave clicks on other blocks alone | [`prepare.py`](../skyblock/compat/prepare.py) holds the fix |
| 3 | Flux Networks | A screen to choose the network | It would replace `flux.rs` |
| 4 | [Hostile Neural Networks](https://github.com/AdLf0208/hostile_neural_networks) | Models from kills, and the Deep Learner | Only if the pack stays on this port, see [above](#mods-to-try-next) |
| 5 | [Mystical Agriculture](https://github.com/AdLf0208/mystical_agriculture) | Every crop above inferium | Large, and the trees do this job |

On 2026-12-31 neither of the first two repositories had an issue or a pull request.

Not planned, because another mod here does the job and each needs most of its content first: [Ender IO](https://github.com/AdLf0208/ender_io), [XNet](https://github.com/AdLf0208/xnet), [LaserIO](https://github.com/AdLf0208/laserio),
[PneumaticCraft](https://github.com/AdLf0208/pneumaticcraft_repressurized), [Industrial Foregoing](https://github.com/AdLf0208/industrial_foregoing), [Modern Industrialization](https://github.com/AdLf0208/modern_industrialization) and [GregTech](https://github.com/AdLf0208/gregtech_ceu_modern).

Not in the registry on 2026-12-26:

- [Woot](https://github.com/Ipsis/Woot) is LGPL-3.0, so a port is allowed. Apothic Spawners does the same job here.
- [Avaritia](https://github.com/Morpheus1101/Avaritia): GitHub finds no licence. [Re:Avaritia](https://github.com/Nova-Committee/Re-Avaritia) has MIT code, but its textures are all rights reserved. The Crown and Extended Crafting do this job here.

## Open

- [ ] Play from the island to the first generator, then to autocrafting. Adjust the drop chances in `trees.ts`.
- [ ] Play the kitchen, building, power and lab chapters. In a test world every recipe a quest asks for was made in a Crafter, and every kind of machine in these chapters ran once.
- [ ] Play to the Crown of the Sky, and tune the parts of its seals.
- [x] Tested all six cooking upgrades on carried backpacks in a disposable world.
  Retest with one coal and nine raw iron on the allowlist. Expect eight ingots.
  With only bamboo, with the fuel switched off or without room for the result, input and fuel must stay untouched.
  An empty list must leave an iron pickaxe intact even with coal in the bag.
- [ ] Test the upgrade page with a full bag and on a placed backpack. An empty list cooks raw ores and food, stops without coal and leaves wood alone.
- [x] Tested Tom's crafting and refill from a chest, backpack crafting, Pickup and Stack upgrades, and AE2 recipe transfer.
  To retest [Shift-click](#moving-items), hold Shift and use `click-at`. `click-slot … shift` bypasses Item Scroller.
- [ ] Look at the Crucible's JEI page: press U over a Crucible. The page builds, but nobody has seen it on screen.
- [ ] Cook with the Gold and Diamond Furnace Upgrades, and open Energized Power's JEI tabs. They were not tested in game.
- [ ] Play with pot levels and fertilizer. The yields are measured, but the pace of ten hours to level 10 is a guess.
- [ ] Play from the island to the Heart of the Sky, and tune the drop rates and costs.
- [x] Measured frame and tick costs with the three extra packs and a powered AE2 network.

Left out: [Create for Horizon](https://playhorizon.dev/mods/create_rs) asks for a throwaway world. Bridging Mod's version for this build fails the mod scan, and the sticks do its job.
[FTB Quests](https://github.com/FTBTeam/FTB-Quests) is All Rights Reserved, so it cannot be ported. [Heracles](https://github.com/terrarium-earth/Heracles) is MIT, but written in Java for 1.21.1. Our own quest book does the job.
Mods that may come later are under [Plans](#plans).
Storage Drawers, Modular Routers and Iron Furnaces are listed for 26.3. Functional Storage has only 1x1 drawers
without a count on the front. Botany Pots has one pot, without hopper output.
