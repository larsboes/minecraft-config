# Forever

[Install](../README.md#install) · [Packs](../datapacks/README.md) · [Setup](setup.md) · [Benchmarks](benchmarks.md) · [History](history.md)

## Decisions

- Target Minecraft Java 26.3 on the [pinned Horizon build](../release/release.toml). Do not upgrade existing worlds for a test.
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
- **Village** controls the live village you are in or your current founding proposal.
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
  The new folder ends in `- Atlas` and a unique suffix. Check the folder name before opening it.
  The original keeps its chunks. The copy rebuilds distant terrain caches and regenerates missing chunks on demand.
  Regeneration uses the installed generator and packs. Terrain can change at chunk boundaries.

## Open

- [ ] Verify first entry into an Atlas copy on a disposable world. Check the chunk border and distant terrain.
  Test a plot across an unloaded chunk edge. Confirm that construction waits without taking materials.
- [ ] Plan [village management](#village-management-proposals) after the Atlas checks.
- [x] Tested in Horizon: the sack quest granted torches, a wheat contract gave bone meal, and supplying a Granary completed it.
  The storehouse detected six containers. The Settings toggle changed both ways.
- [ ] Verify actual Collect routing with a full storehouse and an owned sack. Test passive construction separately.
- [ ] Check **Build here**, adopting an existing bell and delivering a mixed sack and inventory request in Village UI.
  Refresh the Linux Village UI pin before publishing the new labels.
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

## Village management proposals

1. **Jobs in [Village UI](../mods/village_ui/README.md#controls).** Test actual workstation claims before building a quota screen.
   The [pack](../datapacks/packs/village_life/generate.ts) counts professions. Horizon assigns them.
   Check whether the pinned build can exclude a particular workstation before a villager claims it.
   A production cap alone leaves decorative barrels available to fishermen.
   Try one approved barrel beside the [Granary](../datapacks/packs/village_life/buildings.manifest.ts).
   With a limit of one, verify the approved site wins after restocking and reloading.
   Preserve existing trades. Show occupied slots, the limit and a way to locate claimed blocks.
   Keep storehouse eligibility separate so decorative containers need not receive goods either.
2. **Trade Board.** The generator advances `vl.trade_offset` but never uses it to select offers.
   Decide between a permanent catalogue and rotating offers before redesigning the screen.
   Show cost, reward, available stock and missing items together. Keep the selected row after a trade.
   Consider sack-first payment and previewing the total before a bulk trade. Recheck the offer and stock on payment.
3. **Production.** The [manifest](../datapacks/packs/village_life/village_life.manifest.ts) raises rolls per worker and banked days.
   Stack sizes and relative weights stay fixed. Compare expected units per worker and collection at each level.
   Test larger common stacks and better rare-item odds against the per-profession roll cap and full storage.
   Show the next level's gain and when extra workers stop adding output.
