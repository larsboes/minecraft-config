# Forever

A collection of datapacks and optional tools for Minecraft Java 26.4.1 on [Horizon](https://github.com/horizon-rust/horizon).
Store resources in a sack, grow villages through building projects and trade, or follow the Quest Book.
[Browse the packs](datapacks/README.md) for crafting, cooking, seasons and world generation.

Not an official Minecraft product. Not approved by or associated with Mojang or Microsoft.

## Install

1. Own [Minecraft Java Edition](https://www.minecraft.net/en-us/store/minecraft-java-bedrock-edition-pc).
   Use a separate game directory and a fresh world. Do not open a 26.3 save.
   Launch 26.4.1 once in the official launcher.
2. Install [Horizon](https://playhorizon.dev/docs/install) and select the [tested build](release/release.toml).
   Prepare it, create a world and close the game. Do not open an existing world in a newer version.
3. Clone this repository or download and extract the source ZIP. In the repository root, run:

   ```sh
   export HORIZON_GAME_HOME="/path/to/separate/game-folder"
   HORIZON_WORLD="My World" tools/install-packs.sh
   ```

   Use the fresh world’s folder name. The script checks its saved version with Python 3 before replacing any packs.
   To install without Bash, copy each folder's `pack.mcmeta` and `data/` from
   [datapacks/packs](datapacks/packs/) into `saves/<world>/datapacks/<pack>/` in the [game folder](docs/setup.md).
4. Open the world and press **G**. The quick menu should show the sack, cookbook and settings.
   Press G and open the Quest Book to see quests and claim rewards.

The generated packs work without the UI mods. They are tested only on Horizon.
[Travel](datapacks/README.md#utility) has no preset destinations.
[Optional chest changes](datapacks/README.md#forever_loot) need your own game jar.

| Quick menu | Village Trade Board |
| --- | --- |
| ![Quick menu with no preset destinations](docs/images/quick-menu.jpg) | ![Trade wheat for bone meal at the village](docs/images/trade-board.jpg) |

## Optional extras

[Forever Atlas](docs/Minecraft.md#forever-atlas) maps a local save, manages the nearby village and resets selected chunks in a new copy.

- [Sack UI](mods/sack_ui/README.md) and [Village UI](mods/village_ui/README.md) replace dialogs with Horizon screens.
- [Forever Woods and Forever Nature](docs/setup.md#forever-woods-and-forever-nature) add seasonal lighting and plant variants.
- [Registry mods](docs/setup.md#mods) and [multiplayer setup](docs/setup.md#play-together) are separate from the datapacks.

```sh
tools/install-mods.sh                  # registry mods, not the two custom screens
tools/install-shader.sh                # requires uv
HORIZON_WORLD="My World" tools/setup.sh --skip-mods  # datapacks and client packs
```

## Develop

Use Bash, Bun, jq, Python 3.11+, Ruff, ShellCheck, typos and lychee.
Run from a Git checkout. Keep private world inputs outside the checkout.

```sh
datapacks/generate.sh utility  # regenerate one pack, or omit its name for all
./check.sh                     # compare generated data, run tests and check links
```

### Convert older packs

The [converter](tools/upgrade-26.3/upgrade.py) takes a folder of 26.2 packs, not a world save.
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

[Project notes](docs/Minecraft.md) · [Releases](docs/releases.md) · [Contributor rules](AGENTS.md)

Original work: [MIT](LICENSE). See [credits and licences](CREDITS.md) for other work and game data.
