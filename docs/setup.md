# Client setup

One client: **Horizon**, the Rust rewrite of Java Edition 26.4.1. The [README](../README.md#install)
has the short install path. This guide holds the settings, mods and packs in detail.

| What | Where (macOS; Linux uses `~/.local/share/horizon`, Windows `%APPDATA%\horizon`) |
| --- | --- |
| Game folder | `~/Library/Application Support/horizon`: `saves/`, `options.txt`, `horizon-mods/`, `shaderpacks/`, `resourcepacks/` |
| Game versions and `horizon-ctl` | `~/Library/Application Support/horizon-launcher/versions/<version>/` |
| Game version tested | The Horizon tag in [`release/release.toml`](../release/release.toml) (`horizon-launcher settings` shows `selected`) |

The sign-in is Microsoft's device-code flow. Horizon never sees the password and asks only for
`XboxLive.signin offline_access`. Revoke it at account.live.com/consent.

## Game instances

Use `horizon-launcher instance list` to see which instance Play starts and where it stores saves.
Pin the old instance to its original build with `horizon-launcher instance version INSTANCE TAG`.
Create a separate Horizon instance without copying worlds. Pin it to the [tested tag](../release/release.toml).
Select it with `horizon-launcher instance select INSTANCE`. Check `horizon-launcher worlds list` before opening a world.

Atlas and the pack installers use the selected Horizon instance when the launcher is available.
Set `HORIZON_GAME_HOME` to override the folder or to use them without the launcher.
The launcher's selected instance controls registry mod installation. The environment variable does not change it.
Keep older saves in the original instance. Switch instances to play them without changing either version pin.

## Settings

Agent Control (Horizon Settings → AI Agent) lets an agent read and change these through `horizon-ctl`.

| Setting | Value | Why |
| --- | --- | --- |
| Graphics | Quality preset: full detail 12 chunks, LOD 16 chunks, Far Detail `reduced` ([measured](benchmarks.md#where-the-frame-goes)), simulation 10, resolution scale 100 %, FXAA, leaf culling `hollow`, frame cap 60 (`maxFps`, `targetFps`), frame pacing `efficient` | A 60 FPS cap put every frame on time (1 % low 59 instead of 44–52 uncapped) and cut game CPU. 120 FPS is the later goal ([benchmarks](benchmarks.md#forest-playtest)). |
| Shader pack | [Forever Woods](#forever-woods-and-forever-nature) | Softlight is the unmodified fallback. Bloom and Water Mirror are off to save GPU time ([measured](benchmarks.md#lower-gpu-load)) |
| Discrete scrolling | On (`discrete_mouse_scroll`) | A trackpad or Magic Mouse sends fractional scroll steps, so the hotbar skipped slots |
| Toggle crouch | On (`toggleCrouch`) | macOS turns Shift plus the mouse wheel into a sideways scroll, which Minecraft reads as a reversed hotbar scroll |

### Keybinds

These form one chain, so nothing overlaps:

| Action | Key | Vanilla default |
| --- | --- | --- |
| Sprint (toggle) | F | Left Control |
| Swap item to offhand | Tab | F |
| Player list | L | Tab |
| Advancements | H | L |

Horizon's own keys stay at their defaults: Friends `O`, Quick Actions `G`, hotbar toolbars `C`
and `X`. World Atlas uses M for the map and N for the minimap. Our mods use V (Sack UI) and J
(Village UI). `B` opens Horizon's emote wheel, so a mod key on `B` never fires. Check Controls
before remapping. Horizon's shader pack toggle defaults to `K`, so keep Advancements off that key.

## Mods

Horizon does not run Fabric or Forge mods; its registry has its own `.hmod` format. Rule: no
**native** mods (compiled into the game, full access to the computer) where a content or
WebAssembly mod does the job.

| Mod | Registry slug | Why |
| --- | --- | --- |
| World Atlas | `world_atlas` | Map and minimap |
| Guard Villagers | `guard_villagers` | Armed guards in every village; `village_life` counts them |
| Item Scroller | `item_scroller` | Inventory transfers. In Mods → Item Scroller → Config, turn on **Enable gameplay shortcuts** where server rules permit. The mod alone leaves them off. In Survival, scroll over a slot for one item or hold Shift for a stack. Ctrl + scroll moves matching stacks. Shift + left-drag moves stacks across slots. |
| AppleSkin + | `appleskin_plus` | Food values. Horizon `0342a42` refuses version 2.0.4 (2026-12-30). A [local rebuild](#when-a-registry-build-fails) of 1.1.0 loads. |
| Jade for Horizon | `jade_horizon` | Block and entity tooltips |
| Zoom | `zoom` | Zoom key |

[`tools/install-mods.sh`](../tools/install-mods.sh) installs this list. By hand:

```sh
horizon-launcher mods search <text> --kind mod --source horizon
horizon-launcher mods install <slug> --source horizon   # checksum checked
horizon-launcher mods update
horizon-launcher mods list
```

### Scan installed mods

```sh
tools/mod_scan.py "<instance folder>"   # horizon-launcher instance list shows the folder
```

[`tools/mod_scan.py`](../tools/mod_scan.py) only reads files. `install-mods.sh` and `skyblock/install.sh` run it at the end. It fails when a mod:

- differs from every registry build, or the registry revoked it
- asks for more than content registries, or imports system functions
- is native and its source uses the network, files, other programs, unsafe code or extra dependencies
- is native and ships programs, encoded data, invisible characters or code in another file type
- locks a crate with a known vulnerability (needs `osv-scanner`, which sends crate names to osv.dev)

Registry content packs need no Rust source when they contain only data or assets and declare no code.
The scan still checks their archive contents and permissions. A native declaration always requires source.

Read each finding, then record the package in [`tools/mod-scan.toml`](../tools/mod-scan.toml). A new version is checked again.
The source check is a text search. It can miss code that is hidden well, and it cannot prove that `mod.wasm` came from the source beside it.

Our own mods build with `cargo horizon-mod`: [Sack UI](../mods/sack_ui/README.md) (V) and
[Village UI](../mods/village_ui/README.md) (J, and a ring of a village bell).
[Steady Scroll](../mods/steady_scroll/README.md) is client-only: one hotbar slot per wheel turn on macOS.

[Forever UI](../mods/forever_ui/README.md) is client-only: smaller held items, and Sack, Quest Book and Tickets
buttons in the inventory. The datapacks work without them; the mods replace the datapack dialogs with Horizon screens.

### A saved mod version differs

A world saved with Village UI 0.1.0 can warn after installing 0.2.0.
Check the game version and the entire mod list first. If only Village UI changed on the same game build,
**Back Up and Open** records the current mod version on the next save.
This worked on a disposable 26.3 copy. It does not test a Minecraft upgrade.
If Horizon lists missing mods or a different game version, cancel and use the original profile.

### When a registry build fails

A registry mod is built for one Horizon SDK. After a Horizon update, the game can refuse it
(for example `imports env.… which no earlier member has`). Rebuild a trusted package locally:

```sh
unzip <mod>.hmod -d <dir> && cd <dir>
# set [package.metadata.horizon] sdk in Cargo.toml to the installed build's commit
cargo horizon-mod build --wasm      # → target/horizon-mod/<mod>.hmod
```

`mods list` shows registry checksums, not the hashes of local rebuilds. `mods update` replaces a
local rebuild when the author publishes a new version. Check `logs/latest.log` after either.
World Atlas 0.4.1 also needs the `atlas-explore/` crate from the
[author's matching release](https://github.com/publicusr/atlas/tree/4ae6942c424c89d5134f4dc145a5107fb2b433d9/atlas-explore)
beside the unpacked `atlas/` folder.

## Datapacks in Horizon

Set `HORIZON_GAME_HOME` to the separate game directory for every install. The launcher manages registry mods separately.
Skip registry installation unless the launcher also points to the test profile.

[`tools/install-packs.sh`](../tools/install-packs.sh) checks the saved data version with Python before replacing packs.
With jq and Agent Control, it can reload a local world with the matching name. Otherwise restart the world. Horizon
differs from vanilla in a few places; the packs work around each one
([Horizon differences](../datapacks/README.md#horizon-differences)).

### Optional game control

For manual checks, run the `horizon-ctl` that ships with the selected build.
Use `status` to confirm the client is running. Use `screen` to inspect the open dialog.
A reload can leave an old dialog on screen. Restart the client before testing menu changes.

To connect an MCP client, configure the local Horizon launcher executable with the single argument `mcp`.
Run `horizon-launcher mcp --help` to check availability. Horizon refuses this command when **No AI** is on.
Keep machine-specific paths and control permissions in your local settings.

## World-generation datapacks

These come from Modrinth as release zips. They are never committed. Put them in
`<world>/datapacks/` before the chunks you want them in generate. They change only chunks
generated from then on. Removing one leaves built structures as blocks.

| Pack | Version | Licence |
| --- | --- | --- |
| [Tectonic](https://modrinth.com/datapack/tectonic) | 3.0.29, for 26.3 only | MIT |
| [Towns and Towers](https://modrinth.com/mod/towns-and-towers) | 26.3-datapack, for 26.3 and 26.4 | CC-BY-NC-SA-4.0 |
| [Dungeons and Taverns](https://modrinth.com/mod/dungeons-and-taverns) | 6.2.0, for 26.3 and 26.4 | All rights reserved |
| [Structory](https://modrinth.com/mod/structory) | 1.3.18+26.3, or 1.3.18+26.4 for 26.4.1 | [Stardust Labs License](https://github.com/Stardust-Labs-MC/license/blob/main/license.txt) |

SHA-512 of the tested files:

```text
49d52b3dc11439d87c6b01b0cbaed9b9f15a27c1db709d66970892eeb558fbc64bc7ff160199e361a936a6f1479c438faf94576d9723c0e2eed35fca85d6896b  t_and_t-datapack-26.3.zip
baadb520b0c5b8c6265291841927ad0ff7de58c814b7592e219ce7d6fa72ddb5a67f5e657413eeaa5818c3146e16087712976dae9b3dfa0d3cbae9e3672d072b  Dungeons and Taverns v6.2.0.zip
7f1a8d98726383250e42e294ffd690b7ac26cb1ae860a83b9b74d2d374d9e50bd1b9563acfee0f2ddc70eb683f85fd5e6ed0c4062076b2eac7792e0f9d2cbb52  Structory_v1.3.18+26.3.zip
b7f17abb4e3d7c2f4b559406df4d6b7bbea5cb4611953009ea8501f266262590a19cac89142edf588de0da7a71c8cd89f17fb91e410c19b41a4a734f6dc723e7  Structory_v1.3.18+26.4.zip
```

Check Tectonic against its [Modrinth record](https://api.modrinth.com/v2/version/pxgiJaJp). An existing 26.4.1 world opened with the last three packs on Horizon `0342a42` (2026-12-30).
Its log names structure tags with missing references. New terrain was not tested there. Tested in Horizon on 26.3:

- All four generate. `locate structure` finds their structures. Dungeons and Taverns' taverns are
  structure tags: `locate structure #nova_structures:tavern_classic`.
- The log lists their structure tags as "files the generator does not read". Locating through
  those tags still works.
- Chunk generation costs the same with and without the three structure packs (CPU seconds in 60 s
  after a teleport to new land, three spots: 50, 65, 59 without; 48, 67, 67 with).
- One isolated village search stalled for 24 seconds. Avoid large structure searches during play.

[Forever Wilds](../datapacks/README.md#forever_wilds) adds forest detail on top of Tectonic's
landforms.

Packs left out, with the reason:

| Pack | Why not |
| --- | --- |
| [Geophilic](https://modrinth.com/mod/geophilic) 3.7 | Its features use the pre-26.3 format. Its 26.3 overlay replaces only the biome files, so new chunks get a changed vanilla mix without its own features. Forever Wilds adds stumps and mossy boulders instead. |
| [Terralith](https://modrinth.com/mod/terralith) | [Horizon skips new biomes](https://github.com/horizon-rust/horizon/blob/c666da0ce8ba97d5542e9d321d40f9df10455e29/docs/world-generation.md#data-packs) |
| [Villages Revamped](https://modrinth.com/mod/villages-revamped) | Overlaps Towns and Towers |
| Matcha Flavoured | A full overhaul that overlaps our packs and ships its own textures. Ideas taken ([credits](../CREDITS.md#ideas-taken-from-other-work)). |
| MineColonies (Horizon port) | Unsigned native code, mostly unported |

## Candidates (2026-12-21)

Checked through the GitHub API. Nothing from these is used yet.

| Project | Licence | Fit | Verdict |
| --- | --- | --- | --- |
| [Shallows](https://github.com/HellOwhatAs/Shallows) | MIT | Light shader for Shader API 0.2: natural light and water, vanilla look. Release 0.3.52 targets Horizon `11cd443` and also loads on `c666da0`. | Top candidate. Same cost as Forever Woods ([bench](benchmarks.md#shallows-against-forever-woods-2026-12-21)); water look still to compare. Its water code could be borrowed with attribution. |
| [RPhoton](https://github.com/Reset171/RPhoton) | Photon Shaders License Agreement (not OSI; read before any reuse) | Port of Photon. About 4–5 ms of shader passes on an RTX 4060 Ti, optional hardware ray tracing. | Likely too heavy for 60 FPS on a Mac. One bench at most, no code reuse. |
| [horizon-simple-voice-port](https://github.com/v1nx0/horizon-simple-voice-port) | None (all rights reserved by default) | Proximity voice (Simple Voice Chat protocol) as server and client `.hmod`. Client Windows-only, server Linux. Not in the registry (unverified). | Not usable now: no macOS client, no licence, outside the registry. |
| [Hydrology / Big Skies](https://github.com/Dangerousbros/horizons-big-skies) | MIT | Three native mods: Ranges terrain (new worlds only), Big Skies regional weather (about 2 ms per frame), Horizon Wilds ambience. Pinned to Horizon `fdc87ae`, Windows-only, outside the registry. | Watch Wilds ambience and Big Skies for seasonal ambience, once they reach the registry and our Horizon pin. Ranges: no, it conflicts with Tectonic and saved terrain. |

## Forever Woods and Forever Nature

Two client packs, built locally by [`client-packs/forever_nature.py`](../client-packs/forever_nature.py):

- **Forever Nature** (resource pack) varies grass, fern, flower, mushroom and seagrass models,
  grass-block edges and stone rotations. Use it with
  [Motschen's Better Leaves](https://modrinth.com/resourcepack/better-leaves).
- **Forever Woods** (shader) is our own [fork](../client-packs/forever_woods/README.md) of Softlight 2.3.2.
  It adds a [seasonal tint](../client-packs/forever_woods/woods.wgsl) to deciduous leaves and green ground cover, using
  Horizon's [world day](https://github.com/horizon-rust/horizon/blob/c666da0ce8ba97d5542e9d321d40f9df10455e29/crates/horizon-shader-api/src/inputs.rs).
  Options → Shaders → Terrain & Lighting has Moving Leaves & Grass and Moving Water Surface.
  The shader and the [Seasons](../datapacks/README.md#seasons) pack share
  [one calendar](../datapacks/packs/seasons/calendar.json).
- [Clear water](../client-packs/forever_woods/water.wgsl) replaces Softlight's blended water above the surface. It
  refracts the terrain behind the water and absorbs light by path length. Still water mirrors the
  shore through Horizon's water mirror. Options → Shaders → Water has Clear Water, Water Mirror and
  Water Clarity. Water Mirror draws the world a second time at half resolution: turn it off first
  if GPU time is too high. Next, lower Shadow Distance under Terrain & Lighting (default 64 blocks,
  [measurements](benchmarks.md#lighter-forever-woods)). The Water Mirror toggle ignores clicks in Horizon's settings screen
  (2026-12-21).

```sh
tools/install-shader.sh
```

It builds both packs into `.local/nature/` and copies them into the game folder. Select both and
reload resources. Never commit the built packs.
To validate the WGSL as the game does, build `horizon-shader` from Horizon's
`crates/horizon-shader-api` at the game's commit and run
`horizon-shader check .local/nature/forever_woods.hshader`.

## Play together

Join a server on Horizon's **Join a friend** screen with its invite code, or by address. Match the
server's mods: the same registry mods and the same build of Sack UI and Village UI. The server
supplies the datapacks. To host one, follow
[Horizon's hosting guide](https://playhorizon.dev/docs/hosting). Do not open a world in a newer
game version: worlds cannot be converted back.
