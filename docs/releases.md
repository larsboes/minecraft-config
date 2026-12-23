# Local builds

This repository publishes source and generated datapacks. CI runs [the gate](../check.sh) on GitHub-hosted runners.
Neither CI nor the local builder uploads releases. Do not upload world-specific builds or guest profiles.

## Assets

```sh
uv run tools/release.py build vYYYY.MM.DD
```

Replace the date with the build date. The output under `.local/release/` contains a ZIP of tracked datapack files,
Forever Nature, a manifest and SHA-256 checksums. The builder reads working files, including local Travel destinations.
It omits untracked chest overrides. Install those directly into your own world.
Pass `--softlight <archive>` for Forever Woods or `--mods <directory>` for a local guest profile.
The latter requires exact package and source matches to the [build configuration](../release/release.toml).
Check [third-party terms](../CREDITS.md#local-builds) before sharing any build.

## Reproducible mod builds

A build depends on the folder it runs in. `cargo horizon-mod` stages the mod in its own Cargo
workspace, outside of which the SDK crates in `.horizon/sdk/` lie. Cargo hashes the absolute path
of such a path dependency into its `-Cmetadata`, and so into every symbol name of `horizon_core`,
`mod_api` and the other SDK crates. Two checkouts gave two `mod.wasm` files with different export
sections, and two clean builds in one folder gave the same file
in the original build comparison. The tool's own flags already make everything else fixed:
one codegen unit, no incremental build, remapped paths and a fixed date in the package.

So [`tools/release.py`](../tools/release.py) builds every mod in the folder `STAGE`, from the
working tree's files. `mods/<mod>/build.sh` uses the same path. macOS resolves `/tmp` to
`/private/tmp`, so a Mac build never equals the Linux build; only Linux builds reproduce the pins.
`release.toml` also pins the `cargo-horizon-mod` commit (`horizon.tool`), because the tool sets
the compiler flags. [`tools/mod-toolchain.sh`](../tools/mod-toolchain.sh) installs it.

Use **Actions → Verify UI mods → Run workflow** on the branch you want to check.
The [manual job](../.github/workflows/mods.yml) compares two clean Linux builds.
It runs the Rust tests once per mod in the build folder, where Cargo can find the pinned SDK.
It checks both package hashes, SDK, WASM, embedded source and README. It uploads nothing.
Ordinary pushes and pull requests run the fast gate only.

After changing a mod, check its generated table and README too. Both are part of the archive.
If the two clean builds agree but a pin fails, review the changed inputs.
Update only the affected hashes in [release.toml](../release/release.toml) and rerun the workflow.
Never copy the hashes from a Mac build.

Run `uv run tools/release.py mods --twice` locally for a clean build comparison.
For local development, follow [Sack UI](../mods/sack_ui/README.md) and [Village UI](../mods/village_ui/README.md).
