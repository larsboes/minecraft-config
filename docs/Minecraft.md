# Forever

[Install](../README.md#install) · [Packs](../datapacks/README.md) · [Setup](setup.md) · [Benchmarks](benchmarks.md) · [History](history.md)

## Decisions

- Target Minecraft Java 26.4.1 on the [pinned Horizon build](../release/release.toml). Do not upgrade existing worlds for a test.
- Run [Linux mod verification](releases.md#reproducible-mod-builds) manually. The job tests each mod with its pinned SDK, compares two clean builds and keeps no packages.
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
  **Places** lists saved villages, proposals, stations, spawn points and other landmarks.
- **Village** compares saved villages by population, estimated daily output, work waiting and shortages.
  Older villages need a panel refresh and save before their worker counts appear.
  Selecting a saved village only inspects it. **Jobs** and **Trades** control the village you stand in.
  Stand still when confirming a change. Moving or spending stock can invalidate the preview.
  Install the matching [Village Life pack](../datapacks/README.md#village_life) and keep the game unpaused.
  Choose a building and preview an automatic plot or click a centre block with **Choose on the map**.
  Horizon checks the ground, entrance, clearance and village boundary. **Confirm plot** starts construction immediately.
  Actions use the pack's normal level, resource and proposal rules. They affect the running world, not a copy.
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

## Open

- [x] Tested in Horizon: the sack quest granted torches, a wheat contract gave bone meal, and supplying a Granary completed it.
  The storehouse detected six containers. The Settings toggle changed both ways.
- [ ] Verify restocking after reassignment in a disposable world. Keep one working barrel beside a decorative one.
  Check the claimed block and the protected trader's offers after a workday and a reload.
- [ ] Check the Atlas village controls at the [narrow layout breakpoint](../tools/atlas/style.css).
  Verify that the Jobs and Trades tables scroll and that the confirmation buttons stay reachable.
- [ ] Verify automatic sack pickup with a full storehouse and an owned sack.
- [ ] Check **Build here**, adopting an existing bell and delivering a mixed sack and inventory request in Village UI.
- [ ] Refresh the [Linux Village UI pin](releases.md#reproducible-mod-builds) before the next release.
- [ ] In survival, make and place a station hopper, issue a ticket while riding and check its return.
  Check a full inventory and a missing material without spending stock.
- [ ] The hand pass took 1.3 ms at 2560 × 1440. Find out whether the shader or the game causes it. The other parts of the shader
  [are measured](benchmarks.md#where-the-frame-goes) and have no cheap gain left.
- [ ] Release the sack changes to the server: auto-store switch, survival pick, menu trigger. The Sack UI build must match on both ends.
- [ ] Check [Forever UI](../mods/forever_ui/README.md) on the live server after the sack release. All of it works on a local dedicated server.
- [ ] Withdraw from Sack UI with the pointer over the row. Check the result header and shortcut strip together.
- [ ] Compare [Shallows and Forever Woods](benchmarks.md#shallows-against-forever-woods-2026-12-21) at a lake and river.
  Check distant foliage shimmer, seasonal ambience and the daytime market in motion.
- [ ] Test the [Quest Book](../datapacks/README.md#forever_guide) in the game: the inventory button in Survival and Spectator,
  a claim, and a player with quests from before the claims. Put the new pack on the server before the new Forever UI on a client.
- [ ] After a Horizon update, recheck the [known differences](../datapacks/README.md#horizon-differences).

## Village management

[Village UI](../mods/village_ui/README.md#controls) and Atlas use the same [Village Life rules](../datapacks/README.md#village_life).
Install the pack and matching mod together. The game checks the offer, stock and village before spending.
The generated catalogue identifies the actions, prices and yields. A mismatch disables management rather than guessing indices.

**Protect offers before changing jobs.** Name or trade with any novice whose offers you want to keep.
Horizon can generate offers before a first trade. A job change can reset those unused offers.
Limits correct claims after assignment. A blocked job can appear briefly. Storage marks never change claims.

Should Village UI show how many novices could lose offers before applying a lower limit?
Atlas asks for confirmation. Village UI applies the limit immediately and shows a warning in the Jobs tab.
