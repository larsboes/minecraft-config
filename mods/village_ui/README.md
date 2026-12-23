# Village UI

A Horizon wasm mod that shows the [`village_life`](../../datapacks/README.md#village_life)
datapack's village panel and village offer as screens in the style of [Sack UI](../sack_ui/README.md).
The datapack still owns every village. The mod reads one view the datapack writes, and sets the
same trigger score the dialog buttons set.

## Controls

| Input | Effect |
|---|---|
| Ring a village bell, or **J** | open the village panel (J is in Controls as "Open village"). Outside every village, J opens your open village offer. |
| Header | name, level, distance, villagers, guards (Guard Villagers) and the village's reach |
| *Overview* | population, the jobs with their counts, and the jobs nobody has yet. Hover a job: what it makes, and the header's villager wears its clothes. |
| *Work* | the days of work waiting (one pip per day the level keeps), *Collect*, the storehouse with its used slots (or how to get one), and the average units each job brings, item by item. A job at the roll cap says so. The next level's rolls and days stand above the jobs. |
| *Jobs* | the specialty, the marks for the block at your feet, a limit per job and the building benefits. See [Jobs](#jobs). |
| *Trades* | the offers with their price, what you have and what is missing. See [Trades](#trades). |
| *Request* | the item, why the village wants it, your total in the sack and inventory, the reward, and *Deliver* (sack first) |
| *Levels* | the roadmap: requirements, output and perks of every level, the current one highlighted. Hover a level for what its perks do. |
| *Buildings*, *Border* | *Buildings* opens the datapack's menu (preview + confirm + supply). *Border* closes the panel and marks the village's edge in the world. Narrow windows move both buttons to the footer. |
| Village offer | opens when villagers form a village: a compass that turns with you and points to the spot, and names the post's style, then *Build the post*, *Another spot*, *Build here* (where you stand) or *Not now* |
| *Close*, Esc | close |

The tab bar shows the result of your last action (collected with how many stacks went into the
storehouse and how many dropped, delivered, traded, level up, or why an action failed). A result too long for
the tab bar takes the strip at the bottom for a moment. Otherwise the strip says what the thing under the mouse is or does.
The panel keeps its tab, open row and scroll position until you open another village.

Players without the mod get the datapack dialogs: the client sends a hello when it joins a world,
and only then does the server tag the player `vl.modui`.

### Jobs

- **Limit:** *-* and *+* change how many villagers may have a job. *No limit* and *Off* are in the open row.
  A count above its limit is gold. Extra workers do not add production.
  Lowering the limit below the worker count shows how many could lose the job. Confirm or cancel.
  Marking a workstation as decorative also asks first.
  **Name or trade with villagers first to keep their jobs.** A novice can lose unused offers on reassignment.
- **Focus:** *Next focus* steps through the job's items. A focus doubles one item's weight. The row shows the chance with and without it.
- **Odds:** the open row lists units per roll and chance, now and at the next level, with the items a later level adds.
- **Sites:** *Find sites* writes the claimed workstations to the chat and closes the panel.
- **Storage:** *Store here* sends one job's goods to the container you stand on. *Usual storage* ends that.
  A full, unloaded, missing or excluded container falls back to normal collection.
- **The block at your feet:** stand on a workstation and choose *Decorative* to keep it out of the jobs.
  The datapack corrects a claim afterwards. It does not prevent one.
  *Use as storage* and *Not storage* set a container's use as shared storage. That mark is separate from *Decorative*.
- **Building benefits:** a tick marks each benefit the village has earned.

### Trades

Click an offer to see its amounts. *Trade 1×*, *Trade 5×* and *Max* each show the full price and the full return before you click.
*Max* trades as often as your goods allow, up to 64 times. The datapack checks the offer and the goods again when you trade.
It refuses *Max* when your goods changed since the panel showed them, and the panel shows the new amounts.
The top line says when the offers change. Trades that need a higher level or are out of rotation are listed below.

### A datapack of another version

The Jobs and Trades tabs need the job and trade lists this build was made with. Otherwise they say that the datapack does not match.
The Trades tab then opens the datapack's own Trade Board. The other tabs still work.
The buttons work again after five seconds when the server does not answer.

## How it works

- For a `vl.modui` player, the datapack's `panel/open` and `proposal/dialog` write one flat
  compound into storage `village_life:ui p<vl.pid>` and set `vl.uiopen` (1 panel, 2 offer)
  instead of showing a dialog. Every action sets `vl.uiopen` 3 (done, close) first; a failed
  action sets a note code (4 and up). The codes, notes, levels, jobs and requests come from the
  datapack generator (`datapacks/packs/village_life/mod-table.generated.rs`), with the perks per
  level, the goods per level, the trades, the specialties and the building benefits; the build copies
  the file into `src/`, because the mod build sees only this folder.
- The client sends one payload, `Act { kind, arg }`: hello, or a `vl.act` code. The payload
  handler only queues it. The server half drops codes that no button has. The server tick sets the player's `vl.act` score, and the datapack's
  own tick runs the action in the same tick.
- Each tick the server half checks `vl.uiopen` for each player who said hello, one
  `execute if score <uuid> …` each. When it is set, it reads the code and the view (one
  `data get`, under 2 KB), clears the score and sends `State { code, view }`.
- Limits that shape this (Horizon, 2026-12): a call into the mod may run about 100 ms; a command's
  captured output keeps at most 256 lines of 4096 bytes. So the mod never runs datapack functions
  and reads one view per player and action. `scoreboard players get` and `data get` print only
  while the world sends command feedback, so a read turns `send_command_feedback` on and off in
  the same tick.
- Found on 2026-12-17 in a signed-in session: a selector check from the mod
  (`execute if entity @a[scores={…}]`) followed by `server_players()` never cleared the score.
  Checking each hello'd player by UUID and sending through `host.player(uuid)` works. The cause
  is unverified.

## Build and install

Install rustup, then run `tools/mod-toolchain.sh` from the repository root.
It installs the pinned build tool. The [build folder](../../docs/releases.md#reproducible-mod-builds)
holds the SDK and generated table for the tests. This repository does not publish binaries.
The install example below uses the macOS game folder.

```sh
mods/village_ui/build.sh  # builds and runs cargo test --locked with the pinned SDK
H="$HOME/Library/Application Support/horizon"
cp mods/village_ui/target/horizon-mod/village_ui.hmod "$H/horizon-mods/"
grep -q '^mod.village_ui:' "$H/horizon-mods.txt" || echo 'mod.village_ui:true' >> "$H/horizon-mods.txt"
```

After a datapack change, run `datapacks/generate.sh village_life` and
`HORIZON_WORLD="My World" tools/install-packs.sh village_life` first. The game loads mods at start: save and quit with
`horizon-ctl quit`, then start it signed in with
`"/Applications/Horizon.app/Contents/MacOS/horizon-launcher" play --world "My World"`.
`logs/latest.log` lists the loaded wasm mods.

After a Horizon update, `cargo horizon-mod update` in this folder moves the SDK pin; then build
and install again.
