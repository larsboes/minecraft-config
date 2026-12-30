# Forever and Skyblock

Two ways to play Minecraft Java 26.4.1 on [Horizon](https://github.com/horizon-rust/horizon), a Rust version of the game.

| | Forever | Skyblock |
| --- | --- | --- |
| You start | in a normal world | on an empty island |
| You play | building, villages and exploring | automation, from resource trees to AE2 autocrafting |
| Made of | [datapacks](datapacks/README.md), with optional screens, shader and plants | registry tech mods, our Sky Trees mod and a quest line |
| Needs | Horizon | Horizon, its registry mods and a local native build |
| State | The packs and screens load in a fresh 26.4.1 world | Playable. [Nobody has played it through](docs/skyblock.md) |
| Start here | [Install Forever](#install) | [Install Skyblock](docs/skyblock.md#install) |

Not an official Minecraft product. Not approved by or associated with Mojang or Microsoft.

## Forever

Store resources in a sack, grow villages through building projects and trade, or follow the Quest Book.
[Browse the packs](datapacks/README.md) for crafting, cooking, seasons and world generation.

| Quick menu | Village Trade Board |
| --- | --- |
| ![Quick menu with no preset destinations](docs/images/quick-menu.jpg) | ![Trade wheat for bone meal at the village](docs/images/trade-board.jpg) |

### Install

You need your own copy of [Minecraft Java Edition](https://www.minecraft.net/en-us/store/minecraft-java-bedrock-edition-pc).
Back up an existing world before you open it in a newer version. Do not open it in an older one afterwards.

1. Launch 26.4.1 once in the official launcher.
2. Install [Horizon](https://playhorizon.dev/docs/install). Create a [separate instance](docs/setup.md#game-instances) pinned to the [tested build](release/release.toml).
   Create a world in it and close the game.
3. Clone this repository or extract its source ZIP. In the repository root, run:

   ```sh
   export HORIZON_GAME_HOME="/path/to/separate/game-folder"
   HORIZON_WORLD="My World" tools/install-packs.sh
   ```

   Use the name of the world's folder. The script checks the saved version with Python 3 before it replaces any pack.
   Without Bash, copy `pack.mcmeta` and `data/` of each [pack](datapacks/packs/) into `saves/<world>/datapacks/<pack>/`.
4. Open the world and press **G**. The quick menu shows the sack, the cookbook, the settings and the Quest Book.

Without a checkout, [install a release](docs/releases.md#install-a-release). The notes of each [release](https://github.com/larsboes/minecraft-config/releases) name its Minecraft version.

### Optional extras

The packs work without any of these.

| Extra | What it does | Install |
| --- | --- | --- |
| [Sack UI](mods/sack_ui/README.md), [Village UI](mods/village_ui/README.md) | Full screens instead of dialogs | In each README |
| [Forever UI](mods/forever_ui/README.md) | Inventory buttons and smaller hands | In its README |
| [Steady Scroll](mods/steady_scroll/README.md) | A hotbar that doesn't skip slots on macOS | In its README |
| [Forever Woods and Forever Nature](docs/setup.md#forever-woods-and-forever-nature) | Seasonal light and plant variants | `tools/install-shader.sh` (needs uv) |
| [Registry mods](docs/setup.md#mods) | Mods by other authors | `tools/install-mods.sh` |
| [Forever Atlas](docs/Minecraft.md#forever-atlas) | A map of a local save that also manages villages and resets chunks in a copy | `tools/atlas.sh "World folder"` |

[Travel](datapacks/README.md#utility) starts with no destinations. [Chest changes](datapacks/README.md#forever_loot) need your own game jar.
To play with others, see [Play together](docs/setup.md#play-together).

## Skyblock

Grow trees that give resources, sieve for more, then build up to machines, storage networks and a final goal.
A Quest Map leads the way.

| The start | Quest Map | Crafting from a backpack |
| --- | --- | --- |
| ![A small island with one tree and a chest in an empty sky](docs/images/skyblock-island.jpg) | ![Quest chapters on the left and the first steps as a tree](docs/images/skyblock-quest-map.jpg) | ![A backpack with its storage, upgrades and crafting grid on one screen](docs/images/skyblock-backpack.jpg) |

Backpacks and Tom's storage terminals work like chests, with crafting on the same screen.

The [Skyblock guide](docs/skyblock.md#install) covers the install, [automatic backups](docs/skyblock.md#automatic-backups), [keys](docs/skyblock.md#keys) and [open work](docs/skyblock.md#open).
Use its own instance, with the native mods built for it.

## Develop

| Folder | Holds |
| --- | --- |
| [`datapacks/`](datapacks/README.md) | Forever's packs and the TypeScript that generates them |
| [`mods/`](mods/) | Forever's Horizon mods |
| [`skyblock/`](docs/skyblock.md) | The Skyblock world pack, the Sky Trees mod and fixes for registry mods |
| [`client-packs/`](client-packs/) | The shader and the plant textures |
| [`tools/`](tools/) | Installers, Atlas, benchmarks and release scripts |
| [`docs/`](docs/Minecraft.md) | Project notes, setup and measurements |

You need Bash, uv, Python 3.11+, Bun and jq. The full gate also uses rustc, Ruff, ShellCheck, typos and lychee.
Install rustup for mod builds.

```sh
./forever toolchain          # install the pinned builder under .local, not over another profile's tool
./forever build village_ui   # regenerate its table, check the contract and build the mod
./forever dev village_life   # also exercise the selected changes in a temporary game
./forever test gameplay      # all packs and all local screens
./forever check              # full repository gate for both packs, no game needed
./forever ci status          # latest Verify mods jobs on this branch, via gh
```

Pass pack or mod names to `build` and `dev`. Without names they take everything.
`main` accepts changes only through a pull request. Read the [contributor rules](AGENTS.md) first and keep private inputs out of the checkout.

[Project notes](docs/Minecraft.md) · [Upgrades](docs/Minecraft.md#try-a-reviewed-upgrade) · [Releases](docs/releases.md) · [Benchmarks](docs/benchmarks.md) · [History](docs/history.md)

## Licence

Original work is under the [MIT License](LICENSE). The [credits](CREDITS.md) list other work, its licences and the game data.
