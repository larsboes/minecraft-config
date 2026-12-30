# Forever UI

A client-only Horizon wasm mod. It makes the items in both hands smaller and adds three buttons to
the inventory: beside the recipe book in Survival, left of the panel in Creative. The server needs no copy.

| Button | Opens |
|---|---|
| Sack | the sack, through the [sacks](../../datapacks/README.md#sacks) datapack's `/trigger sack.menu set 1` |
| Tickets | the [station directory](../../datapacks/README.md#stations), through `/trigger tickets set 1` |
| Quest Book | the [Forever Quest Book](../../datapacks/README.md#forever_guide), through its datapack's `/trigger quests set 1` |

A button closes the inventory and sends its trigger one tick later. The datapack answers with the
screen, so the buttons work in every game mode. A server without the pack answers with an error in chat.
Do not open a screen through `open_inventory()`: Horizon refuses it in Spectator and in a portal, and on
a tamed mount or a chest boat it opens the mount's inventory.

## Settings

Open Options → Mods → Forever UI → Config. The defaults are in [lib.rs](src/lib.rs).

- **Held item size** applies to both hands. 100 is vanilla.
- **Empty hand size** applies to the bare main hand.
- **Inventory buttons** shows or hides the three buttons.
- **Middle-click sort** sorts vanilla containers (`chest`, `barrel`, `shulker_box`, `hopper`, `dispenser`, `dropper`) and the main inventory when you middle-click a slot. The hotbar stays as it is. It clicks the Sort button in Sophisticated containers when present.

A held map keeps its size. With the main hand set to left, the hands shrink towards the wrong corners.

## Build and install

Use the [development toolchain](../../README.md#develop). Close the matching game before installation.

```sh
./forever build forever_ui
H="${HORIZON_GAME_HOME:?Set the separate game directory}"
cp mods/forever_ui/target/horizon-mod/forever_ui.hmod "$H/horizon-mods/"
grep -q '^mod.forever_ui:' "$H/horizon-mods.txt" || echo 'mod.forever_ui:true' >> "$H/horizon-mods.txt"
```

Restart the game. Each [release](../../docs/releases.md#install-a-release) holds the mod as a single file. It is not in the guest ZIP.
