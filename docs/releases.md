# Releases

[GitHub releases](https://github.com/larsboes/minecraft-config/releases) hold the datapacks, Forever Nature, Forever Woods,
our four mods and a guest ZIP. [GitHub Actions](../.github/workflows/release.yml) builds every file from the tagged commit.
A release holds nothing about one world.

## Install a release

This needs no source checkout and no build. On macOS, close the game and use a [separate instance](setup.md#game-instances)
on the Horizon build that `manifest.json` names. Back up an existing world first: `horizon-launcher worlds backup "My World" --instance my-instance`.
Run the block in an empty folder. It needs `gh` and `jq`. You can also download the files from the release page.

```sh
set -e
id=my-instance world="My World"   # horizon-launcher instance list, horizon-launcher worlds list
game="$HOME/Library/Application Support/horizon/instances/$id"
test -f "$game/saves/$world/level.dat"
gh release download --repo larsboes/minecraft-config --pattern '*'
shasum -a 256 -c SHA256SUMS
packs="$game/saves/$world/datapacks"
jq -r '.datapacks[]' manifest.json | while read -r pack; do rm -rf "${packs:?}/$pack"; done
unzip -q -o forever-datapacks-*.zip -d "$packs"
unzip -q -o Forever-guest-*.zip 'horizon-mods/*' -d "$game"
cp forever_ui.hmod steady_scroll.hmod "$game/horizon-mods/"
mkdir -p "$game/resourcepacks" "$game/shaderpacks"
cp Forever-Nature.zip "$game/resourcepacks/"
cp forever_woods.hshader "$game/shaderpacks/"
for mod in guard_villagers jade_horizon sack_ui village_ui forever_ui steady_scroll; do
  grep -q "^mod.$mod:" "$game/horizon-mods.txt" 2>/dev/null || echo "mod.$mod:true" >> "$game/horizon-mods.txt"
done
for mod in world_atlas item_scroller zoom; do
  test -f "$game/horizon-mods/$mod.hmod" || horizon-launcher mods install "$mod" --source horizon --instance "$id"
done
```

The block replaces only the packs that the release names. It keeps [a private world pack](#private-world-pack) and structure packs.
It leaves out [AppleSkin +](setup.md#mods), because the current registry build needs a newer Horizon.
Select the resource pack and the shader in the game. [Setup](setup.md#settings) lists the settings.

## Publish a release

1. If a mod, its generated table or its README changed, run [the mod check](#reproducible-mod-builds) and update the pins.
   It builds only the changed mods.
2. If a shipped dependency changed, check its terms and update [CREDITS.md](../CREDITS.md#releases)
   and the [guest notices](../release/guest-notices.txt).
3. Merge to `main`. Wait for the gate.
4. Run **Actions → Release → Run workflow** on `main` with the version `vYYYY.MM.DD`.

The job stops if a mod does not match its pin or if a linked library has no licence text.
It takes each mod from the latest release or a recent mod check, if the file equals its pin and holds the tagged source.
It builds only what it does not find. `mod-licences.json` keeps the licence texts of each build for this.

For a local test, run `uv run tools/release.py build vYYYY.MM.DD`. It writes to `.local/release/`, without mods.
Never upload a local build.

## Private world pack

Destinations and [chest loot](../datapacks/README.md#forever_loot) belong to one world. Build them as one extra pack:

```sh
HORIZON_TRAVEL_FILE=/path/travel.json MINECRAFT_26_4_1_JAR=/path/26.4.1.jar tools/world-pack.py /path/forever_world.zip
```

Use the checkout of the release that the world runs. The pack `forever_world` holds only the changed files.
It must load after the other Forever packs. A pack that is new to a world loads last.
Never publish it: it contains coordinates and game data.

## Rebuild a mod

Each `.hmod` is a ZIP with its source, `Cargo.lock` and the Horizon commit in `Cargo.toml`.

1. Install Rust and the build tool with [`tools/mod-toolchain.sh`](../tools/mod-toolchain.sh).
2. Unpack the `.hmod` into an empty folder.
3. To use a changed Horizon, replace the SDK in `.horizon/sdk/` after the first build, or set another commit as `sdk` in `Cargo.toml`.
4. Run `cargo horizon-mod build --wasm`. The result is in `target/horizon-mod/`.

## Reproducible mod builds

A build depends on the folder it runs in. `cargo horizon-mod` stages the mod in its own Cargo
workspace, outside of which the SDK crates in `.horizon/sdk/` lie. Cargo hashes the absolute path
of such a path dependency into its `-Cmetadata`, and so into every symbol name of `horizon_core`,
`mod_api` and the other SDK crates. Two checkouts gave two `mod.wasm` files with different export
sections, and two clean builds in one folder gave the same file
in the original build comparison. The tool's own flags already make everything else fixed:
one codegen unit, no incremental build, remapped paths and a fixed date in the package.

So [`tools/release.py`](../tools/release.py) builds every mod in the folder `STAGE`, from the
working tree's files, or from the pinned commit of another author's mod. `mods/<mod>/build.sh` uses the same path. macOS resolves `/tmp` to
`/private/tmp`, so a Mac build never equals the Linux build; only Linux builds reproduce the pins.
`release.toml` also pins the `cargo-horizon-mod` commit (`horizon.tool`), because the tool sets
the compiler flags. [`tools/mod-toolchain.sh`](../tools/mod-toolchain.sh) installs it.

Use **Actions → Verify mods → Run workflow** on the branch you want to check.
The [manual workflow](../.github/workflows/mods.yml) reuses verified packages and builds missing mods in parallel.
The plan job saves the pinned build tool before package verification. Each worker uses the same fixed directory for both builds.
The worker tests local mods once. It compares two clean builds even when the first matches its pin.
Select **Rebuild all packages** to test a cold package build without discarding the compiler cache.
When every package matches, no workers start. The final job checks the single reused artifact directly.
Otherwise it combines the workers’ packages and linked licences with any reused packages.
Both paths reject missing or duplicate packages before checking hashes, SDK and source.
Use `./forever ci status` for the latest run on the current branch. It reports the active step of each worker.
A finished failure returns a nonzero exit code. Check the reported commit before using any candidate hashes.
Its artifact `mods` holds the builds for the next release. A new build stops at the pin check: take its hash from the log.
Ordinary pushes and pull requests run the fast gate only.

After changing a mod, check its generated table and README too. Both are part of the archive.
If the two clean builds agree but a pin fails, review the changed inputs.
Update only the affected hashes in [release.toml](../release/release.toml) and rerun the workflow.
Never copy the hashes from a Mac build.

Run `uv run tools/release.py mods --twice` locally for a clean build comparison.
For local development, follow [Sack UI](../mods/sack_ui/README.md) and [Village UI](../mods/village_ui/README.md).
