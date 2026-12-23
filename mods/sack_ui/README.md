# Sack UI

A Horizon wasm mod that shows the sack in the style of Horizon's settings screens: groups in a
sidebar, a row per stored item with its count on the right, and a strip that describes the row
under the mouse. The sacks datapack still stores everything; the mod reads the scores and asks the
datapack's functions to move items.

## Controls

Gear, Hotbar loadouts and Store all stay below search when you scroll through categories.
The header shows the result of your last action. The strip below the list shows what a click will do.

| Input | Effect |
|---|---|
| Right-click with the sack, or **V** | open the screen (V is in Controls as "Open sack") |
| Type, Backspace | search every stored item by name |
| Click a row | take 64; Shift-click 16, right-click 1 |
| Middle-click a row | store that item from your inventory |
| *Gear* | items with their own data; click one to take it out |
| *Hotbar loadouts* | the four sets with their items; click a set to swap your hotbar for it |
| Left-click *Store all* | store inventory items, including Gear. This can also take materials from the hotbar. |
| Left-click *Import chests* or *Import boxes* | import from nearby chests and barrels, or from shulker boxes and the ender chest |
| Middle-click a block in Survival | take up to 64 of it from the sack into your hand, if you carry none |
| *Settings* | Timber mode, sack magnet and auto-store, the same scores as the quick menu's Settings |

Players without the mod get the datapack dialogs: the client sends a hello when it joins a world,
and only then does the server tag the player `sacks.modui`.

## How it works

- The client sends one payload, `Act { kind, arg }` (hello, refresh, withdraw, run an action,
  set Timber, magnet or auto-store, pick a block, a menu code). The payload handler only queues it.
- The server tick sets the trigger score a dialog button would set (`sack.withdraw` or
  `sack.menu`) and tags the player `sacks.quiet`. The datapack's own tick does the work in the
  same tick, builds no dialog for a quiet player, and removes the tag.
- Use matching builds on both ends. Protocol 3 adds auto-store and the pick.
  Opening is separate from reading.
  V opens locally. Right-click sets `sack.uiopen` and the server sends an open signal without scanning the sack.
  The client shows cached rows but disables transfers until the visible section arrives.
  Disconnecting clears the cache. Other groups can show the last known contents until selected.
- [SackRead](src/lib.rs) shares one read batch per tick across all players. Search reads every count.
  Gear and hotbar sets load separately. A material transfer refreshes only that score.
  Bulk imports and Store all refresh everything. Without a previous full count, check the datapack's action bar for totals.
- Limits that shape this (Horizon, 2026-12): a call into the mod may run about 100 ms, or Horizon
  stops the mod's server half and a payload failure disconnects the player. A command's
  captured output keeps at most 256 lines of 4096 bytes (`MAX_FEEDBACK_LINES`,
  `MAX_FEEDBACK_LINE_BYTES` in Horizon's `native_console.rs`). So the mod never runs datapack
  functions itself, reads one score or one item field per command, and splits a read over ticks.
- `scoreboard players get` and `data get` print their values only while the world sends command
  feedback. Each batch restores the previous rule before it yields. After a timeout, check
  `gamerule minecraft:send_command_feedback` because an interrupted call can skip that step.
- Test on a dedicated server (`horizon-server` ships with the game). In a single-player world the server half does not answer.
- Keep the version in `horizon-mod.toml`. A world saved with another version does not open without a confirmation.
- The item list and the groups come from the datapack generator
  (`datapacks/packs/sacks/mod-table.generated.rs`). The build copies the file into `src/`,
  because the mod build sees only this folder.

## Build and install

Install rustup, then run `tools/mod-toolchain.sh` from the repository root.
It installs the pinned build tool. The [build folder](../../docs/releases.md#reproducible-mod-builds)
holds the SDK and generated table for the tests. This repository does not publish binaries.
The install example below uses the macOS game folder.

```sh
mods/sack_ui/build.sh  # builds and runs cargo test --locked with the pinned SDK
H="$HOME/Library/Application Support/horizon"
cp mods/sack_ui/target/horizon-mod/sack_ui.hmod "$H/horizon-mods/"
grep -q '^mod.sack_ui:' "$H/horizon-mods.txt" || echo 'mod.sack_ui:true' >> "$H/horizon-mods.txt"
```

For multiplayer, install the same package in the server's tagged mod directory.
Restart the server and client. Join the server rather than opening the local save.
`horizon-ctl launch` starts it without the account: the world then loads an offline guest
player with an empty sack.

After a Horizon update, `cargo horizon-mod update` in this folder moves the SDK pin; then build
and install again.
