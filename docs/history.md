# History

How the setup got here. Current state is in [Minecraft.md](Minecraft.md).

| When | What |
| --- | --- |
| Before 2026 | Separate worlds on 1.18.2, 1.19 and 1.19.2, a 1.21.10 server world, and two modded 1.21.1 packs (ATM10, StoneBlock) |
| 2026-08-08 | Vanilla datapacks on 26.2 instead of a NeoForge 1.21.1 modpack (below) |
| 2026-10 | The 26.2 server went offline |
| 2026-12-16 | Datapacks moved to 26.3. Four worlds merged into one world, `Forever`. Horizon became the only client. |
| 2026-12-16 to 2026-12-21 | Shader chain: Photon, Lumina, Softlight, then Forever Woods ([measurements](setup.md#settings)). Sack UI grew from a prototype to the main sack screen. Play moved to a dedicated Horizon server. |

## Why datapacks, not a modpack

The first plan was a curated NeoForge modpack around Create: physical automation, physical
storage, co-op mechanics, and no kitchen-sink packs. It was dropped on 2026-08-08 for three
reasons:

- A modpack is locked to one loader and one game version, and NeoForge could not follow the
  server past 1.21.x.
- Every player must install the same mod set.
- Datapacks travel with the world, need no client install, and break less often on updates.

The trade-off is real: no Create, no magic mods, no quest mods. The design rules survived and
still guide the datapacks: no "magic block" that replaces a build, reward instead of punish, co-op
first.
