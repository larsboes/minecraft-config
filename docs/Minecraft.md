# Forever

[Install](../README.md#install) · [Packs](../datapacks/README.md) · [Setup](setup.md) · [Benchmarks](benchmarks.md) · [History](history.md)

## Decisions

- Target Minecraft Java 26.3 on the [pinned Horizon build](../release/release.toml). Do not upgrade existing worlds for a test.
- Run [Linux mod verification](releases.md#reproducible-mod-builds) manually. The job tests each mod with its pinned SDK, compares two clean builds and keeps no packages.
  The [Linux package pins](../release/release.toml) cover the embedded README as well as code and generated tables.
- Publish source and generated datapacks. The [local builder](releases.md) cannot upload releases. Keep world configuration, guest profiles and operational records outside this repository.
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
- [ ] Check [Forever UI](../mods/forever_ui/README.md) in game: the sack and quest book buttons, in Survival and Creative. The smaller items in both hands work.
- [ ] Withdraw from Sack UI with the pointer over the row. Check the result header and shortcut strip together.
- [ ] Compare [Shallows and Forever Woods](benchmarks.md#shallows-against-forever-woods-2026-12-21) at a lake and river.
  Check distant foliage shimmer, seasonal ambience and the daytime market in motion.
- [ ] After a Horizon update, recheck the [known differences](../datapacks/README.md#horizon-differences).
- [ ] Before distributing binaries, verify the [licence and rebuild requirements](../CREDITS.md#local-builds).
