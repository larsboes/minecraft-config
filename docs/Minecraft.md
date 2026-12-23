# Forever

[Install](../README.md#install) · [Packs](../datapacks/README.md) · [Setup](setup.md) · [Benchmarks](benchmarks.md) · [History](history.md)

## Decisions

- Target Minecraft Java 26.3 on the [pinned Horizon build](../release/release.toml). Do not upgrade existing worlds for a test.
- Run [Linux mod verification](releases.md#reproducible-mod-builds) manually. The job tests each mod with its pinned SDK, compares two clean builds and keeps no packages.
  The [Linux package pins](../release/release.toml) cover the embedded README as well as code and generated tables.
- Publish source, generated datapacks and [releases built by GitHub](releases.md#publish-a-release). A release holds nothing about one world.
  Keep destinations, chest tables and operational records outside this repository. A [private world pack](releases.md#private-world-pack) adds them.
- Keep the gameplay in datapacks. The two optional Horizon screens set trigger scores instead of running pack functions.
- [Travel](../datapacks/README.md#utility) has no default destinations. Configure it for each world.
- Run periodic work in scheduled loops. Horizon parses each function line on each run ([measurements](benchmarks.md#server-tick-cost)).
- [Village Life](../datapacks/README.md#village_life) offers an alternative to building resource farms.
  Buildings, contracts and progression work without the mod.

## Open

- [x] Tested in Horizon: the sack quest granted torches, a wheat contract gave bone meal, and supplying a Granary completed it.
  The storehouse detected six containers. The Settings toggle changed both ways.
- [ ] Verify actual Collect routing with a full storehouse and an owned sack. Test passive construction separately.
- [ ] Check **Build here**, adopting an existing bell and delivering a request in Village UI.
- [ ] The hand pass took 1.3 ms at 2560 × 1440. Find out whether the shader or the game causes it. The other parts of the shader
  [are measured](benchmarks.md#where-the-frame-goes) and have no cheap gain left.
- [ ] Release the sack changes to the server: auto-store switch, survival pick, menu trigger. The Sack UI build must match on both ends.
- [ ] Check [Forever UI](../mods/forever_ui/README.md) on the live server after the sack release. All of it works on a local dedicated server.
- [ ] Withdraw from Sack UI with the pointer over the row. Check the result header and shortcut strip together.
- [ ] Compare [Shallows and Forever Woods](benchmarks.md#shallows-against-forever-woods-2026-12-21) at a lake and river.
  Check distant foliage shimmer, seasonal ambience and the daytime market in motion.
- [ ] Test the [Quest Book](../datapacks/README.md#forever_guide) in the game: the inventory button in Survival and Spectator,
  a claim, and a player with quests from before the claims. Put the new pack on the server before the new Forever UI on a client.
- [ ] The sack's craft advancement uses the 26.2 field `recipe_id`. Horizon reads `recipes`, so by its source any crafted recipe
  starts the sack at tier 1. Fix it in the `sacks` generator and test it with a new player.
- [ ] After a Horizon update, recheck the [known differences](../datapacks/README.md#horizon-differences).
