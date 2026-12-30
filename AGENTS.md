# Contributor rules

- Read [the owner note](docs/Minecraft.md). Keep it current with code changes.
- This is a public repository. Keep player identities, host settings, destinations and personal paths out of every commit.
- Target Minecraft Java 26.4.1 and the Horizon build in [release.toml](release/release.toml).
  Existing worlds may open in newer versions. If the update could break something, make and verify a backup first.
  Never open a world in an older version than the one that last saved it.
- Generate packs with `datapacks/generate.sh`. Never edit generated data by hand.
  Clear local input variables before staging. Check the generated diff.
- Never commit game jars, saves, extracted game content, third-party packs or compiled mods.
  Document dependencies, ideas and licences in [CREDITS.md](CREDITS.md).
- Run `./check.sh`. Test changed packs in any local world, also the played one, with `HORIZON_WORLD="My World" tools/install-packs.sh <pack>`.
  Closing and starting the game needs no question, also while it is being played. Use `tools/game.sh close <instance-id>`
  and `tools/game.sh start <instance-id> "World folder"`. Closing is a normal quit that saves. Never kill the game.
  After an install, start the world again if it was open.
  Leave the player where they were. Do not start a dedicated server or accept the EULA for anyone.
- Use Python with uv, TypeScript with Bun and shell scripts checked by ShellCheck.
- Use only GitHub-hosted CI. Only the [release workflow](docs/releases.md#publish-a-release) publishes builds.
  Never upload a local build, a [world pack](docs/releases.md#private-world-pack) or anything made from the game jar.
- Before you add or update a shipped dependency, check its terms in [CREDITS.md](CREDITS.md#releases).
- **Already there:** look in [the pack list](datapacks/README.md), `mods/`, `skyblock/` and `tools/` before you write a pack, mod or script.
  The installed game and the played worlds hold the current state. Never replace a world or a build that somebody made. Keep both.
