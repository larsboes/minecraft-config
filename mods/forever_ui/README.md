# Forever UI

A client-only Horizon wasm mod. It makes the items in both hands smaller and adds two buttons to
the inventory: beside the recipe book in Survival, left of the panel in Creative. The server needs no copy.

| Button | Opens |
|---|---|
| Sack | the sack, through the [sacks](../../datapacks/README.md#sacks) datapack's `/trigger sack.menu set 1` |
| Quest Book | the advancements screen with the [Forever Quest Book](../../datapacks/README.md#forever_guide) tab |

## Settings

Open Options → Mods → Forever UI → Config. The defaults are in [lib.rs](src/lib.rs).

- **Held item size** applies to both hands. 100 is vanilla.
- **Empty hand size** applies to the bare main hand.
- **Inventory buttons** shows or hides the two buttons.

A held map keeps its size. With the main hand set to left, the hands shrink towards the wrong corners.

## Build and install

Install the build tool with `tools/mod-toolchain.sh`. Then run this from the repository root.
It uses the macOS game folder.

```sh
cd mods/forever_ui
cargo horizon-mod build --wasm
cargo test --locked --target-dir target/native
H="$HOME/Library/Application Support/horizon"
cp target/horizon-mod/forever_ui.hmod "$H/horizon-mods/"
grep -q '^mod.forever_ui:' "$H/horizon-mods.txt" || echo 'mod.forever_ui:true' >> "$H/horizon-mods.txt"
```

Restart the game. The mod is not in the guest ZIP or in the release pins.
