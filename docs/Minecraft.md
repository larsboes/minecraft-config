# Project notes

[Install](../README.md#install) · [Packs](../datapacks/README.md) · [Setup](setup.md) · [Skyblock](skyblock.md) · [Benchmarks](benchmarks.md) · [History](history.md)

## Decisions

- Forever and Skyblock target Minecraft Java 26.4.1 on the [same Horizon build](../release/release.toml).
  Keep [Skyblock’s native mods](skyblock.md#local-builds) in a separate instance. Back up a world before an upgrade that could break it.
- Run [Linux mod verification](releases.md#reproducible-mod-builds) manually. Only missing packages need a worker.
  A new package must match a second clean build. Keep the candidate artifact for the pin check.
  The [Linux package pins](../release/release.toml) cover the embedded README as well as code and generated tables.
- Publish source, generated datapacks and [releases built by GitHub](releases.md#publish-a-release). A release holds nothing about one world.
  Keep destinations, chest tables and operational records outside this repository. A [private world pack](releases.md#private-world-pack) adds them.
- Keep gameplay in datapacks. The optional Horizon screens use triggers.
  [Tickets](../datapacks/README.md#stations) remembers registered stations across chunk unloads.
  Only the typed hopper name needs function permission. Village requests use the sack before inventory.
- [Travel](../datapacks/README.md#utility) has no default destinations. Configure it for each world.
- Run periodic work in scheduled loops. Horizon parses each function line on each run ([measurements](benchmarks.md#server-tick-cost)).
- [Village Life](../datapacks/README.md#village_life) offers an alternative to building resource farms.
  Buildings, contracts and progression work without the mod.

## Forever Atlas

Run `tools/atlas.sh "World folder"` from the checkout on macOS or Linux with uv.
Open [localhost:8734](http://localhost:8734). Stop the process with Ctrl+C after any copy finishes.
With a local world open and Horizon Agent Control enabled, you can omit the folder name.

- **Inspect** shows the last saved chunks, not live terrain. Drag to pan and scroll to zoom.
  Zoom in with **Surface** on for individual blocks. **Fit** returns to the overview.
  If a saved surface heightmap is missing, Atlas finds the highest non-air block in each column.
  It draws the result in memory without writing terrain. Chunks awaiting terrain updates stay protected.
  **Places** lists saved villages, proposals, stations, spawn points and other landmarks.
- **Village** compares saved villages by population, estimated daily output, work waiting and shortages.
  Older villages need a panel refresh and save before their worker counts appear.
  Selecting a saved village only inspects it. **Jobs** and **Trades** control the village you stand in.
  Stand still when confirming a change. Moving or spending stock can invalidate the preview.
  Install the matching [Village Life pack](../datapacks/README.md#village_life) and keep the game unpaused.
  Choose a building and preview an automatic plot or click a centre block with **Choose on the map**.
  Horizon checks the ground, entrance, clearance and village boundary. **Confirm plot** starts construction immediately.
  Actions use the pack's normal level, resource and proposal rules. They affect the running world, not a copy.
- **Imported terrain** protects a fixed set of chunk coordinates, even after Horizon updates them.
  Close the game before exploring a newly imported 26.4.1 save.
  Run `tools/atlas.sh "World folder" --protect-import` once. Then start Atlas normally.
  The command records every existing terrain chunk in all three standard dimensions.
  It does not convert worlds or distinguish earlier imports from later exploration.
  Keep the save's hidden `.forever-atlas/` folder with its backups. Edited copies inherit it.
  If the file is damaged, restore that folder from a matching backup. Do not delete it to bypass the error.
  Atlas evaluates newly generated coordinates normally.
- **Plan** shows the chunk overlay. Drag **Select box** or **Remove box** to edit the selection.
  **Keep** excludes chunks with detected builds, persistent entities, significant activity or uncertain data.
  Atlas also protects areas around landmarks. **Review** means brief activity. **Cold** means no recorded activity
  and no detected build signals. Neither proves a chunk is untouched. Check the terrain and protect your own sites.
  Export the plan before changing dimensions or leaving the page.
- **Create edited copy** removes the selected terrain, entity and POI records in one dimension.
  Close the world, rescan, and check the remaining selection before confirming. Atlas locks the source
  and verifies the scan revision. It stages outside the saves list and verifies retained region records.
  The new folder ends in `- Atlas` and a unique suffix. The in-game name can match the original.
  Check the folder before opening it. Pass that folder to the launcher to manage the copy.
  The original keeps its chunks. The copy rebuilds distant terrain caches and regenerates missing chunks on demand.
  Regeneration uses the installed generator and packs. Terrain can change at chunk boundaries.

## Development checks

[`./forever dev`](../README.md#develop) generates the selected packs and runs their contract checks.
The [release configuration](../release/release.toml) links each mod to the packs that supply its tables or controls.
The local cache verifies source, generated inputs, tool pins and package bytes. Linux verification never uses this cache.

A disposable single-player game loads the complete pack set and the selected screens.
It checks station stock, quest claims, village founding, mixed payments and a live Atlas trade after a stock change.
The runner closes its own client even on failure. It cannot take a player save as input.
Set `HORIZON_LAUNCHER_HOME` if the prepared client is outside the default launcher directory.

### Try a reviewed upgrade

Prepare the [pinned Horizon version](../release/release.toml) with the launcher first. On macOS or Linux:

```sh
./forever upgrade 26.4.1
./forever play
```

The first command checks the installed jar, runs the gate and tests gameplay.
It then creates a separate Survival profile under `.local/previews/` by Horizon tag.
It never converts saves or updates pins. It refuses to overwrite a preview.
The second command opens only that preview.
Back up existing saves before you move them to a newer version.
To repeat an upgrade, close the preview and move its entire folder out of the checkout first.

### Convert older packs

The [converter](../tools/upgrade-26.3/upgrade.py) takes a folder of 26.2 packs, not a world save.
Write to a separate directory. Inspect the result before installing it.

```sh
uv run tools/upgrade-26.3/upgrade.py .local/packs-26.2 .local/packs-26.3
```

To compare the conversion rules with vanilla data, run these optional checks.
The first command downloads Mojang's server archives, extracts the data and removes the jars.
It does not start a server.

```sh
tools/upgrade-26.3/fetch-vanilla.sh 26.2 26.3
uv run tools/upgrade-26.3/rosetta.py --vanilla .local/vanilla advancement loot_table recipe enchantment
```

## Local checks

**Verified in a disposable 26.3 world.** A reassigned fisherman restocked at the working barrel next to a decorative barrel.
The claim and offer survived a reload. Overflow reached an owned sack when the storehouse was full.
Village UI founded a post with **Build here**, adopted an existing bell and paid a request from both stores.
Narrow Atlas layouts allow scrolling through Jobs and Trades to the confirmation controls.

Survival Tickets placed a named hopper, issued a ticket while riding and returned it after arrival.
A full inventory or missing material spent no stock. Sack UI showed the withdrawal result and shortcuts together.
The Quest Book opened in Survival and Spectator. Claiming worked. Migration marked old rewards claimed without paying twice.

**26.4.1 is the default for new worlds.** Use a [separate pinned instance](setup.md#game-instances).
A fresh world loaded the generated packs and all three local UI mods.
The installer and Atlas reject older saves. [Structure packs](setup.md#world-generation-datapacks) have their own versions for 26.4.1.
See [Horizon differences](../datapacks/README.md#horizon-differences) for the updated command checks.

[Shader checks](benchmarks.md#hand-pass-and-water-comparison-2026-12-23) did not establish a frame-time gain from hiding the hand.

## Open

- [ ] Release the sack changes to the server: auto-store switch, survival pick, menu trigger. The Sack UI build must match on both ends.
- [ ] Move the [Horizon pin](../release/release.toml) to a newer build. AppleSkin + 2.0.4 needs it.
  The [test runner](../tools/gameplay.py) starts the client directly. Horizon `0ee5716` refuses that and asks for the launcher, so change the runner first.
  Then rebuild the [mod pins](releases.md#reproducible-mod-builds) and back up worlds.
- [ ] Check [Forever UI](../mods/forever_ui/README.md) on the live server after the sack release. All of it works on a local dedicated server.
- [ ] Play through the [Skyblock tech pack](skyblock.md) and balance the drops.
  Use the [local builds and world pack](skyblock.md#local-builds) together for backpacks, buckets, loot and Capturing.
  [Backpacks](skyblock.md#moving-items) support crafting, filtered cooking and Item Scroller on storage slots.
  [Island safety](skyblock.md#island-safety) and a powered AE2 order passed isolated tests.
  [Check the instance](skyblock.md#check-an-instance) after copying settings. Enable [automatic backups](skyblock.md#automatic-backups) separately.

## Village management

[Village UI](../mods/village_ui/README.md#controls) and Atlas use the same [Village Life rules](../datapacks/README.md#village_life).
Install the pack and matching mod together. The game checks the offer, stock and village before spending.
The generated catalogue identifies the actions, prices and yields. A mismatch disables management rather than guessing indices.

**Protect offers before changing jobs.** Name or trade with any novice whose offers you want to keep.
Horizon can generate offers before a first trade. A job change can reset those unused offers.
Limits correct claims after assignment. A blocked job can appear briefly. Storage marks never change claims.

Village UI asks before marking a workstation decorative or lowering a limit below the current worker count.
The count includes protected workers. It cannot predict how many novices will lose offers.
