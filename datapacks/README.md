# Datapacks

33 vanilla datapacks for Minecraft 26.4.1, generated from TypeScript with [Bun](https://bun.sh).
They are plain JSON and functions that the game reads from the world folder, so vanilla clients
join without installing anything, and the packs travel with the world. They are tested in
[Horizon](https://github.com/horizon-rust/horizon), which differs from vanilla in a few places
([Horizon differences](#horizon-differences)).

```sh
./generate.sh [pack ...]   # regenerate every pack, or the named ones
bash verify.sh             # output is deterministic, JSON and dialog targets are valid, quests pay once
```

Each pack lives in `packs/<pack>/`: `generate.ts` (and usually a `<pack>.manifest.ts` with the
numbers and lists), and the generated `pack.mcmeta` and `data/`. Never edit `data/` by hand.
`lib/` holds the shared emitter. Install into a world with
[`../tools/install-packs.sh`](../tools/install-packs.sh).

## The 26.x `pack.mcmeta` schema

From 26.x on, `pack_format` alone is invalid. Use `min_format` (`[major, minor]`) and
`max_format` (an int), as Mojang's built-in packs do. `MC_DATA_MAJOR` and `MC_DATA_MINOR` in
`lib/datapack.ts` hold the current pair; `../tools/upgrade-26.3/fetch-vanilla.sh 26.4.1` prints it
from the server jar. Directory names are singular: `recipe/`, `loot_table/`, `advancement/`.
Dialogs do not hot-reload: a new or changed dialog needs a restart, and until then `/dialog show`
reports `Can't find element`.

## The 26.3 upgrade

26.3 reworked loot conditions, and every advancement, loot table and enchantment that uses one
must change. A pack written for 26.2 fails to load on 26.3 and later, and the game offers only
Safe Mode. The rules, each one taken from vanilla's own 26.2-to-26.3 data:

| 26.2 | 26.3 |
| :--- | :--- |
| `conditions: [ … ]` on a loot entry, pool or modifier; a list under a criterion field such as `player` | one `condition` object; several are wrapped in `minecraft:all_of` |
| `"condition": "minecraft:…"` | `"type": "minecraft:…"` |
| `block_state_property` with `block`, `properties` | `match_block` with `blocks`, `state` |
| `functions: [{ "function": … }]` | `modifier`, a single object when there is one, with `type` |
| criterion fields `block`, `recipe`, `recipe_id`, `loot_table` | `blocks`, `recipes`, `recipes`, `loot_tables` |
| damage-type tag ids in `tags` (`"minecraft:is_fire"`) | `"#minecraft:is_fire"` |
| block states `{Name, Properties}` | `{id, properties}` |
| `cookingtime` of smoking and blasting recipes: the real time | the base time; smokers and blast furnaces apply a 2× multiplier, so the value doubles |

[`tools/upgrade-26.3/`](../tools/upgrade-26.3/) converts a folder of 26.2 packs (`upgrade.py`) and
checks the converter against Mojang's data (`rosetta.py`). The generators here emit the 26.3 form
directly.

Fixing the format also exposed four packs that never did what they claimed. `timber`,
`fast_leaf_decay` and `replant` were rewritten (below). `silk_spawners` spelled its enchantment
key `enchantment`, so any enchanted tool picked up spawners; it is now `enchantments`.
`waystones` wrote `stepping_on: {blocks}` without the `block` wrapper; it now needs the lodestone.

## Packs

### `utility`

The quick menu. Press **G** (Horizon's and vanilla's Quick Actions key) or open it from the pause
menu: it links the sack, *Store everything*, sack upgrades, the Quest Book, the cookbook and the relic books. The
dialog is in the `minecraft:quick_actions` and `minecraft:pause_screen_additions` dialog tags.
**Settings** controls Timber mode, sack auto-store, the sack magnet and village delivery to the sack.

**Travel** is off by default. To enable it, put an array like this outside the checkout:

```json
[{"name":"Harbour","x":120,"z":-80}]
```

Set `HORIZON_TRAVEL_FILE` to its absolute path and run `datapacks/generate.sh utility`.
Install the regenerated pack. All players can use the destinations without operator permissions.
**Back** returns to the previous position in any dimension. A second Back reverses the trip.
Regenerate without the variable before committing. Generated commands contain the coordinates.

Leather from rotten flesh lives in `rotten_farming`; `utility` had a copy of the same two recipes.

### `sacks`

One sack collects raw materials as you pick them up, so bulk never needs a chest or shulker box.
Craft the **Sack** once (string, chest, string / leather, bundle, leather / leather in the bottom
middle); from then on 109 materials on 8 pages bank into per-player counters. Right-click the sack,
or run `/trigger sack.menu`, for the menu. Design and costs: [docs/sacks.md](../docs/sacks.md);
everything is generated from [`sacks.manifest.ts`](packs/sacks/sacks.manifest.ts).

- **What stays in the inventory:** a material in a hand keeps one stack, and the sack refills it
  below 16 while you build. What you withdraw stays with you until you use it up. Everything else
  is banked. *Store everything* in the menu banks all but what is in your hands, plus every plain
  item in the inventory rows as a count, and every item with its own data (enchanted, named,
  damaged) whole into **Gear**. The hotbar stays.
- **Vault:** every other survival item (about 1,400) has a counter too, sorted into 11 groups
  (Colors, Wood, Bricks & Tiles, Stone, Glass & Light, Nature, Redstone & Rails, Workstations &
  Storage, Tools & Combat, Food & Potions, Everything else), each kind with its variants. The sack
  does not collect vault items on pickup; *Store everything* and *Import* fill them. Only plain
  stacks become counts; an item with data goes to Gear. A dyed shulker box is stored as a plain
  one (`ALIASES` in the manifest).
- **Gear** keeps items with their own data whole, per player (storage `sacks:gear`). Click one to
  take it out.
- **Find** lists the stored items with a word that starts with a picked letter. A player cannot
  send typed text to a datapack: `/trigger` takes only numbers, and a dialog's text field can only
  run `/function`, which needs operator rights.
- **Import** empties every shulker box in the inventory and the ender chest, and plain stacks lying
  loose in the ender chest, up to the capacity. Every box becomes a plain shulker box; an emptied
  one is stored.
- **Import nearby chests** (Vault) empties chests, trapped chests, barrels and copper chests within
  8 blocks across and 4 up and down, up to 20 chests per click (`NEAR` in `generate.ts`). Items
  with data go to Gear; a filled shulker box stays in its chest.
- **Hotbar loadouts:** 4 sets per player. Picking a set puts the hotbar away in the active set and
  takes out the picked one; the sack stays in its slot. Items keep all their data. Open them from
  the sack menu or the G menu.
- **Capacity** is per material: 1,728 at tier 1, ×4 per tier, up to tier 11. The **Upgrades** page
  shows the next cost and takes it from the sack first, then the inventory.
- **Unlocks:** Magnet (drops within 6 blocks fly to you, thrown items stay), Smelter (raw ores
  bank as ingots for 1 coal per 8), Mob Drops page, Nether & End page.
- **Auto-store** (Settings, or Sack UI → Settings) turns the collection on pickup off per player (`sack.auto_off`).
  *Store everything* and *Put back* still store.
- **Counts belong to the player**, in the world scoreboard: losing the sack loses nothing.
  v1 owners were moved to tier 2 with the new sack; their counts kept their objectives. The old v1
  sack items are cleared from each player once.

**Menus.** Every screen is a list of icon buttons that opens a detail page with one main action:

| Screen | Shows | Main action |
|---|---|---|
| Sack (main) | tier, capacity, total stored; one button per page with its total; locked pages | Store everything; Upgrades shows `· N ready` when something is affordable |
| Page | only the materials it holds, coloured yellow, gold from 75 %, red when full; the empty ones in one hover line | a material opens its item page |
| Vault | total stored, one button per group with its count; Import | a group opens its page |
| Vault group | the stored kinds, sorted by kind and then variant | a kind opens its item page |
| Gear | each item with its icon, name, count and ✦ when enchanted | an item drops into your inventory |
| Find | the letters A to Z, grey when nothing stored starts with it | a letter lists the matching items |
| Loadouts | each set with its items as icons, the active one marked ▶ | a set switches the hotbar to it |
| Item | count of capacity, a fill bar, what you carry | Take 1 / 16 / 64; Put back what you carry |
| Upgrades | capacity and each unlock, each with "ready to buy", "N of M costs met" or "✔ unlocked" | an entry opens its detail page |
| Upgrade detail | what it does, each cost as have / need in green or red | Unlock / Upgrade (grey while a cost is missing) |

Every action reopens the screen it came from and reports in the action bar ("Took 16 Cobblestone ·
5,284 left"). A pickup reports what went into the sack. Hovering a button explains it.

Opening: the `using_item` advancement fires every tick while the button is held, so `open` shows
the menu only on a fresh press (score `sack.hold`); one click opens it once, and Esc closes it.

How it is built: each screen is one dialog compound in storage `sacks:view`, filled by plain
commands and by small macro functions for the parts with numbers (`ui/part/*`), then shown by
`ui/show` as an inline dialog. Literal numbers are needed because Horizon does not resolve score
components in dialogs; `fmt` adds the thousands separators. Item icons are inline sprites
(`{object:"atlas",sprite:…}`) from `lib/items.generated.ts`, which `bun tools/item-table.ts`
writes from the 26.4.1 client jar and the vanilla item tags: every survival item with its name,
sprite and tags. Run it after a Minecraft update.

One table drives every item: `init` writes an entry per item to storage `sacks:items` (`i<index>`:
objective, name, sprite, page, withdraw codes) and an id index to `sacks:idx`. The item page, the
takes, Put back, page rows and banking are single macro functions that load an entry, so the pack
does not grow with the item count. Moving item data (a box's contents, a loadout) goes through the
hand of an invisible marker armor stand, because Horizon has no `contents` slot on item displays.

The generator also writes `mod-table.generated.rs` (groups and entries) for the
[Sack UI mod](../mods/sack_ui/README.md), so the mod and the pack read one list. `verify.sh` checks it.
For that mod the pack has three hooks: `sacks.modui` (the right-click and `/trigger sack.menu set 1` set `sack.uiopen` instead
of showing the menu), `sacks.quiet` (every `view/*` function returns at once; the tick removes
the tag), and `sack.ab_hold` (ticks during which the pickup line leaves the actionbar alone;
`timber` sets it so its log count stays readable).

### `cooking`

Cooking recipes (several dish names from Matcha Flavoured, see [credits](../CREDITS.md#ideas-taken-from-other-work)), keeping standard vanilla hunger and saturation intact while adding status effects via item components (`minecraft:consumable` and `minecraft:lore`).
The Utility dashboard opens a cookbook, and each dish button opens a native detail screen with its
recipe and effects.

| Category | Dishes | Highlights |
| :--- | :--- | :--- |
| Early Snacks | Baked Apple, Steamed Carrots, Grilled Melon, Crispy Kelp, Toasted Bread | Short regen, night vision, fire resistance, gills, maleffect cleanse |
| Mid-Game Treats | Honey Toast, Honey Ginger Tea, Rich Chocolate Cookies, Sweet Berry Jam, Pickled Beetroots, Pickled Mushrooms | Speed I, Haste I, Max Health boost, Strength I, Resistance I |
| Hearty Feasts | Spiced Pumpkin Pie, Fisherman's Chowder, Supreme Rabbit Stew, Warped Stroganoff, Chorus Mochi | Conduit Power, Dolphin's Grace, Satiation II + Jump II, Invisibility + Fire Res |
| Endgame Delicacies | Golden Pumpkin Pie, Golden Apple Empanada, Savory Pork Ramen Feast, Golden Fiery Curry Bowl | Absorption II, Haste II (20m), Strength II + Speed II (15m) |

`cooking.manifest.ts` defines all dishes and effects; the generator emits 23 recipes and 23 detail
dialogs.

```bash
./generate.sh cooking
```

### `anvil_repair`

Endless anvil repairs. Resets an item's `repair_cost` to 0 when it enters the inventory, so the anvil never shows "Too Expensive!". Tested in Horizon on 2026-12-16.

```bash
cd packs/anvil_repair && bun generate.ts
```

### `stonecutter`

Stonecutter Everything. 205 recipes covering wood logs -> planks, slabs, stairs, doors, fences, gates, trapdoors; stone & wood slab/stair uncrafting back to full blocks; raw wool -> 4 string; clay blocks -> 4 clay balls; and copper shortcuts.

```bash
cd packs/stonecutter && bun generate.ts
```

### `blessings`

Mythological Relic Books. Craftable thematic enchanted books combining multiple complementary enchantments with styled lore and rarity tags (Daedalus, Ares, Yamm, Icarus, Lu Ban, Yama, Glaucus, Talos, Apollo).
The guide menu now opens one detail screen per relic instead of calling trigger objectives that do
not exist.

```bash
./generate.sh blessings
```

### `stations`

Open **Tickets** in the [Forever UI](../mods/forever_ui/README.md) inventory or use `/trigger tickets`, even while riding.
Choose a destination to turn one paper from the sack into a ticket. Keep the ticket in your inventory.
Leave a slot free. Neither tickets nor station hoppers cost XP.

1. Select **New station**, type a name and choose **Make hopper**. If Horizon asks, verify the name and select **Run Command**.
   This uses one hopper from the sack. The text field needs permission to run `/function`. Without it, name a hopper in an anvil.
2. Place the hopper on a solid block within 8 blocks of the track. Chat confirms the station.
3. Put a comparator behind the hopper. Lead its signal to your junction. The signal stays on while the hopper holds a ticket.

The directory remembers stations after their chunks unload. Visit older stations once to add them.
If a named hopper has no marker, an operator can look at it and run `/function stations:register`.
Right-click a hopper with a renamed name tag to name or rename it. Anvil-named paper still works.

Ride past with the paper: it jumps into the hopper before you reach the junction, and returns to you after 6 seconds.
Without it, the cart stays on the line. Names must match exactly.

- A rider must come from more than 16 blocks away. So a departure from the platform takes no ticket.
- One ticket at a time: while a paper lies in the hopper, the next rider keeps theirs.
- Keep the junction at least 4 blocks behind the hopper, seen from the arriving cart.

### `waystones`

Stand on a lodestone while holding a compass tuned to another lodestone to travel there. The target
comes from the compass's `minecraft:lodestone_tracker` component, which is part of the item-component
format documented in Mojang's
[1.20.5 notes](https://www.minecraft.net/en-us/article/minecraft-java-edition-1-20-5).
Travel is refused if the target is no longer a lodestone or either of the two blocks above it is
blocked. A successful trip lands at the center of the safe block above the lodestone.

```bash
./generate.sh waystones
```

### `timber`

Break a log with an axe and the rest of the tree falls, with normal drops; sneak to break one log
only. Each player picks a mode in the quick menu's Settings (`MODES` in `timber.manifest.ts`):
Always (the default), Only while sneaking, or Off. Each extra log costs the axe one durability
point (Unbreaking is ignored), and the pack stops one point before the axe breaks
(`axe_budget`). The actionbar reports the log count. When the stump stands on soil, the pack
plants that tree's sapling there, paid from the inventory first and then from the sack
(`REPLANT` in the manifest; dark oak and pale oak need four saplings and are skipped). Builds are safe by
construction: the pack fells a trunk only when the top of it touches leaves that grew there
(`persistent=false`), it follows natural logs only (`timber:natural_logs`), never goes below the
broken log, and stops after `maxLogsPerChop` in `timber.manifest.ts`. Vanilla has no trigger for
breaking a block, so the pack watches each log's `minecraft.mined` statistic and finds the block
from the log item that dropped since the last tick (`atBrokenLog` in `lib/logs.ts`). Sneaking is
the `sneak_time` statistic, not a predicate: see [Horizon differences](#horizon-differences).

### `fast_leaf_decay`

After a player breaks a natural log, leaves around it that vanilla would decay anyway
(`persistent=false`, `distance=7`) drop within a few seconds instead of minutes. Placed leaves and
leaves of other trees stay. A marker at the broken log clears them at the ticks in
`fast_leaf_decay.manifest.ts`.

### `replant`

Break a crop and it replants itself at age 0, paid with one seed from its own drop. Wheat,
carrots, potatoes and beetroots replant on farmland, nether wart on soul sand. An unripe crop
replants too, so a wrong click costs nothing. A right-click cannot trigger it: clicking a crop with
an empty hand fires no advancement and moves no statistic, in vanilla as in Horizon. The pack uses
the same "dropped since the last tick" check as `timber`, on each crop's `minecraft.mined` statistic.

### `forever_wilds`

[Forever Wilds](packs/forever_wilds/generate.ts) changes the decoration of newly generated chunks.
It keeps Tectonic's landforms and the vanilla biome IDs. It adds branching oaks, taller birches,
pine and spruce profiles, fallen logs, stumps, mossy boulders, patchy grass, moss, flowers, gravel banks and occasional driftwood.
Some vanilla placement slots serve several biomes. For example, windswept savanna shares a grass
slot with swamps. Compare changes on the same seed and locations using the [generation test](../docs/benchmarks.md#forever-wilds-generation).
Do not stack another pack that replaces the same slots. Removing the pack does not undo saved chunks.
No tick functions, new blocks or client downloads are required.

### `seasons`

[Seasons](packs/seasons/generate.ts) follows the Overworld clock, including sleep. Eight days per season.
Every two seconds it checks for players outdoors in temperate biomes. Spring brings petals,
summer nights bring fireflies, autumn brings falling leaves and winter brings snowflakes.
Each player hears occasional quiet sounds. No changes to weather, crops, blocks or biome colours.
Use `tag @s add seasons.off` to opt out or `tag @s remove seasons.off` to resume.

### `village_life`

The [day market](packs/village_life/data/village_life/function/market/check.mcfunction)
appears near a player at a built bell post, never an adopted bell. Leave three blocks of air
above a level three-block strip four blocks north of the post. A Village has a produce counter.
A Town adds a striped canopy. A Market Town adds lamps. These are display entities, not containers
or light sources. They disappear at dusk or when the site is blocked. Run
`kill @e[type=minecraft:block_display,tag=vl.market]` in loaded villages before removing the pack.

Villagers work for you, and villages grow through what you do there. No bell is needed to start.

- **Detection:** every two seconds the pack checks each player. If at least `MIN_VILLAGERS`
  villagers with a home (a claimed bed) live within `SCAN_RADIUS`, it offers a village. Homes
  within `CLUSTER` blocks of the home nearest the player belong together. Villagers deep underground
  (`BURIED`), such as in an iron farm, never count.
- **The bell spot:** the pack takes the middle of those homes and scores every column within
  `SITE_SEARCH` blocks. A spot must have flat solid ground (`GROUND`, `PATHS`), clear air for the
  whole post (`CLEAR`) and no room under it (not a roof). It scores higher beside paths and in the
  open, and lower near water, with a post on a path, and further from the middle.
- **The offer:** a glowing preview of the bell post stands at the best spot, and a dialog asks:
  *Build the bell post*, *Show another spot*, *Build it where I stand* or *Not now* (quiet for
  `SNOOZE_DAYS`). If the villagers already gather at a bell, or a player rings a bell outside
  every village, the dialog offers that bell instead.
- **The post style:** every style in `POST_STYLES` (spruce with deepslate tiles, oak with
  cobblestone, dark oak with stone bricks) has the same shape: posts, a roof, the bell, two
  lanterns and a barrel. `style/pick` counts the blocks of each style's `match` list on a grid
  around the spot (`STYLE_SAMPLE`); the most wins, and spruce wins a tie or an empty count. The
  offer names the style, and the preview and the post use it. An adopted bell gets no post and
  keeps style 0. Villages from before styles get theirs from the first post block
  (`style/detect`).
- **The village:** a marker at the bell holds its state. The radius is half the spread of the
  homes plus `MARGIN`, between `MIN_RADIUS` and `MAX_RADIUS`. Ringing the bell grows it to every
  claimed bed and workstation within `KEEP_APART` blocks of its edge, step by step. A villager without
  a bed counts where they stand. Guards count too. A floating sign above the bell shows the name, level and population.
- **The panel:** ringing the bell opens it: level and progress bars to the next level, the
  population with the guards, the jobs with icons (hover for what each makes), the work waiting,
  the storehouse and the request. *Collect* uses the current workers, limits and bonuses for all banked days.
  Each profession gets its eligible workers × days × rolls per worker, up to `MAX_ROLLS_PER_PROFESSION`.
  With no eligible workers, the days stay banked.
- **Jobs:** [Village UI](../mods/village_ui/README.md#jobs) and [Atlas](../docs/Minecraft.md#forever-atlas)
  can limit a profession or exclude an individual workstation. [The pack](packs/village_life/workforce.ts)
  checks claims after Horizon assigns them. A villager can briefly take a blocked job between checks.
  The pack releases surplus novice claims and looks for a free alternative nearby.
  Name villagers or trade with them before changing limits to protect offers you want to keep.
  A protected villager counts against the limit, but nobody over the limit adds production.
- **Production:** [the economy table](packs/village_life/economy.ts) sets stack ranges, weights and unlocks by level.
  Focus doubles one weight before the game rolls. A specialty adds a roll per matching worker per day.
  A completed building adds its benefit once. The Granary adds shared storage. Other buildings add rolls.
  Building benefits and specialties stack before the roll cap.
- **The border:** *Show border* in the panel marks the radius with glowing pillars for `BORDER_SECONDS`.
- **The storehouse:** the pack checks explicitly shared containers in the village before nearby chests and barrels.
  `STOREHOUSE_MAX_CONTAINERS` sets the base limit. A job route tries its own container before normal collection.
  A missing, private, full or unloaded destination falls back to normal collection.
  Storage marks apply to one block, independently of decorative workstations. Mark both halves of a double chest.
  When the player owns a Sack and keeps *Village collect to Sack* on in `G → Settings`
  (`vl.to_sack` != 1), collected work drops at the player so `sacks` banks raw materials directly.
  Otherwise *Collect* fills the storehouse containers and drops only overflow at the player's feet.
- **Guards** from Guard Villagers (`GUARD_TAGS`) count as guards, not as villagers or workers.
- **Requests** are optional deliveries for emeralds and XP. They count toward the next level.
  **Deliver** uses plain stock from the sack first, then takes the difference from your inventory.
  Beds, logs and small flowers can mix variants. Gear and construction supplies follow separate rules.
- **Levels** (1–6: Hamlet → Village → Town → Market Town → Chartered City → Grand Haven) need
  villagers and delivered requests. They raise output (`perDay` up to 5×), waiting days (up to 14),
  and grant perks. Profession loot tables include farm-replacement goods (iron/copper/gold,
  logs/bamboo/charcoal, cactus/sugar cane/moss/bone meal,
  sand/gravel/clay/glass/quartz, wool/string/carpet, gunpowder/slime/ender pearl/phantom membrane,
  blaze/ghast/magma/nether wart/glowstone, ink/prismarine/nautilus shell). Each level's `perks` list adds:
  - `golem`: an iron golem comes to the bell when none is within the village, at most once in
    `GOLEM_GAP_DAYS` (Village).
  - `trader`: a wandering trader comes to the bell now and then (Town).
  - `effect`: players inside the village get the effect, here Hero of the Village for better
    trades, renewed every pass (Town).
  - `decor`: banners in the style's colour on the post and two more lanterns, only into air
    (Market Town).

  A level-up sets off fireworks above the post and names the new perks.
- **Buildings** ([`buildings.manifest.ts`](packs/village_life/buildings.manifest.ts)): 8 style-aware
  structures (`granary`, `sawmill`, `greenhouse`, `foundry`, `quarry`, `barracks`, `alchemist`, `harbor`).
  Choose **Buildings** inside the village. The search samples loaded sites in widening rings around the bell.
  It favours paths at the north entrance among the first clear sites. It never falls back to your position.
  Check the glowing footprint before confirming. Choose **Another plot** to exclude the current preview.
  If nothing fits, clear flat ground or [choose a site on the map](../docs/Minecraft.md#forever-atlas).
  Confirmation places the foundation. The remaining stages advance over in-game days or with **Supply materials**.
  An occupied or blocked site pauses construction before the next stage takes materials.
  Cancelling stops future work. It does not remove finished blocks or refund supplies.
- **Trade Board:** staples stay available. Two specials rotate every `TRADE_REFRESH_DAYS` once the village unlocks them.
  The game clock sets the rotation. Reopening the board does not change it.
  The board takes sack stock first, then inventory. Village UI and Atlas also offer bulk trades.
  The pack checks the offer and the full cost again before charging. A contract does not use a villager's trades.
- **The Village UI mod** ([`mods/village_ui`](../mods/village_ui/README.md)) shows the panel and
  the offer as Horizon screens. For a player tagged `vl.modui`, `panel/mod` and `proposal/mod`
  write one view into storage `village_life:ui p<vl.pid>` and set `vl.uiopen` instead of showing
  a dialog. Each action sets `vl.uiopen` to 3 first; a failed action runs `note/<name>`, which
  shows the actionbar or chat message to everyone and sets a note code for the mod. After a
  founding, a mod player sees the new village's panel. The generator also writes the mod's table
  (`mod-table.generated.rs`: levels with their perks, jobs, requests, styles, codes, notes);
  `verify.sh` checks it.

All numbers, goods, requests, names, perks and post styles are in
[`village_life.manifest.ts`](packs/village_life/village_life.manifest.ts). Days come from the
overworld clock (`time query time` / 24000). In 26.3, `time query day` is the tick inside the day,
not a day count. Horizon reads villager memories (`Brain.memories."minecraft:home"`,
`job_site`, `meeting_point`) through `nbt=` selectors and `data get`. A meeting point outlives a
removed bell, so the pack checks the block.

Tested in Horizon on 2026-12-17: detection, the offer, *Show another spot*, *Not now*, Collect,
the panel, the sign, the storehouse (full and not full), Hero of the Village, the golem limit, a
level-up with decor, style detection and the Village UI screens. Not tested yet: *Build it where I
stand*, adopting an existing bell, a delivered request, and a real level-up from play.

### `enchantments`

Native data-driven enchantments:
* **Reach**: Extra block and entity interaction range.
* **Haste**: Increased tool mining speed.
* **Bloodrage**: Increased attack damage as player health decreases.
* **Riposte**: Counter-attack armor effectiveness.
* **Freezing Protection**: Protection against Powder Snow freezing damage.

```bash
cd packs/enchantments && bun generate.ts
```

### `loot_tables`

Structure and Mob Drop Rebalance:
* **Shulker**: Guaranteed 2 Shulker Shells per drop.
* **Elder Guardian**: Drops Wet Sponge, Heart of the Sea, and Trident.
* **Desert Well & Jungle Temple**: Added rare material loot pools (Diamonds, Emeralds, Enchanted Golden Apples, Breeze Rods).

```bash
cd packs/loot_tables && bun generate.ts
```

### `forever_loot`

[Forever Loot](packs/forever_loot/generate.ts) adds mob drops to structure chests and widens the
wandering trader's stock, after an idea from Matcha Flavoured ([credits](../CREDITS.md#ideas-taken-from-other-work)).

- **Optional chests.** Six vanilla chest tables keep their pools and gain one extra pool of mob drops:
  dungeon, stronghold corridor, mineshaft, pillager outpost, shipwreck supply and igloo.
  Dungeons and Taverns dungeons use `simple_dungeon`, and Towns and Towers outposts use `pillager_outpost`, so they inherit it.
  Structory, Towns and Towers villages and most Dungeons and Taverns chests use their own tables and stay unchanged.
- **Why whole tables.** 26.3 cannot inject a pool, so the pack overrides each table.
  Set `MINECRAFT_26_4_1_JAR` to the absolute path of your own 26.4.1 client jar.
  Run `datapacks/generate.sh forever_loot` before local installation.
  These generated tables stay out of Git and source archives. Without the jar, only trades change.
- **Overlaps.** Do not add a table that `loot_tables` or a structure pack already overrides; the last pack would win.
- **Trader.** Nine trades join the vanilla trade tags; no vanilla file is overridden.
  The trader still shows 5 common, 2 uncommon and 2 buying offers per visit.
  New offers are leather, string and feathers (common), a name tag, a saddle and an ender pearl (uncommon), and it buys rotten flesh, bones and spider eyes.

### Recipe and recycling packs

Small crafting and stonecutter packs that add no tick functions. Each can be dropped independently:

- **`block_crushing`** — Five stonecutter recipes crushing stone down the chain (cobblestone → gravel → sand, sandstone → sand, red sandstone → red sand, quartz block → quartz).
- **`block_deconstruction`** — Twelve crafting and stonecutter recipes to break compressed blocks back into components (amethyst, glowstone, honeycomb, nether bricks, red nether bricks, prismarine).
- **`disc_crafting`** — Five crafting recipes for rare music discs (`creator`, `otherside`, `pigstep`, `precipice`, `relic`) from disc fragments and amethyst shards.
- **`dye_recycling`** — 48 recipes to wash dyed wool, stained glass and terracotta back to plain blocks, plus terracotta → clay.
- **`rotten_farming`** — Smelt or campfire-cook rotten flesh into leather, and craft bone meal from rotten flesh.
- **`slab_recycling`** — 27 crafting recipes turning two matching slabs back into one full block.
- **`smithing_recycling`** — 16 smelting/recycling recipes recovering ingots or diamonds from damaged iron and diamond tools and armor.

### Loot and drop packs

Override specific vanilla loot tables with zero tick functions:

- **`archaeology_plus`** — Rebalances brushing loot for desert pyramid, desert well and rare trail ruins suspicious sand/gravel.
- **`deep_ores`** — Increases raw ore yield on the eight deepslate ore blocks.
- **`dragon_rewards`** — Ender Dragon re-fights drop a Dragon Egg and Elytra for multiplayer progression.
- **`mob_heads`** — Rare collectible head drops for creeper, piglin, skeleton, wither skeleton and zombie.
- **`piglin_bartering`** — Rebalanced Nether barter pool favoring exploration and crafting supplies.
- **`silk_spawners`** — Silk Touch picks up mob spawners and budding amethyst intact (using the 26.3 `enchantments` key).
- **`tide_fishing`** — Overhauled fishing treasure table for ocean catches.
- **`witch_brewer`** — Expanded brewing reagent drops from drowned, husk, stray and witch.

### `forever_guide`

The **Forever Quest Book**: 18 quests in 5 chapters, each with a reward to claim. The table is
[`quests.manifest.ts`](packs/forever_guide/quests.manifest.ts).

- **Open it** with the Quest Book button in the inventory ([Forever UI](../mods/forever_ui/README.md)),
  from the quick menu (**G**) or with `/trigger quests`. It works in every game mode.
- **The book** shows the next quest, the progress of each chapter and every reward before you earn it.
  *Claim all rewards* or *Claim* pays into the inventory. In Spectator you can read but not claim.
- **The advancement tab** stays as the overview. It also shows each reward.
- **What completes a quest:** an advancement trigger, or a check once a second. The checks read scores
  that other packs count (`timber.trees`, `replant.crops`, `waystones.trips`, `vl.built`), the sleep
  statistic, and the level of a village near the player. A quest whose pack is missing stays open.
- **State:** the score `quests.<id>` is unset (open), 1 (ready to claim) or 2 (claimed).
- **Players from before the claims:** the old pack paid when an advancement finished and set no score.
  So the first run marks a finished quest without a score as claimed. It is not paid again.
  Finished quests stay finished, also where the goal is now harder.
- **Never** rename a quest id or the criterion `completed`. The game drops the progress of a renamed
  one, and the player could finish the quest and claim again.

There is no tick function. A loop looks at the trigger every 4 ticks (`TRIGGER_TICKS`). The book is
built like the sack's menus, so a reload is enough after a change.
[`test-quests.ts`](test-quests.ts) plays the migration, the claims and every page; `verify.sh` runs it.

## Installing

`HORIZON_WORLD="My World" ../tools/install-packs.sh [pack ...]` copies each generated pack into the
Horizon world and reloads it in the running game. A new or changed dialog needs the world
reopened. For a server, copy each pack's `pack.mcmeta` and `data/` into
`<world>/datapacks/<pack>/` while the server is stopped.

## Verifying

Run `HORIZON_WORLD="My World" ../tools/install-packs.sh <pack>` with the game open. It reloads, and exits 1 if Horizon
could not load a function or refused the whole reload. A data file that does not parse (a
predicate, an advancement) fails the reload, and the game then keeps the old data without an
error on screen. In vanilla 26.3, a pack that fails to parse stops the world with the Safe Mode
screen, and `logs/latest.log` names it under `Errors in`.

### Horizon differences

Checked on the [pinned 26.4.1 nightly](../release/release.toml) in a fresh single-player world.

- **Selector predicates can miss players.** An always-true predicate passed with `execute if predicate`
  from chat, a tick function and a scheduled function. The same test with `@s[predicate=…]` and
  `@a[predicate=…]` failed in all three contexts. Keep the score and `if items` checks.
- **Check for fresh drops by tag.** The tick function saw a new item at Age 0. `lib/logs.ts` therefore tags every item it has seen at the end of each scan, and an
  untagged item is a fresh drop.
- **Every command line is parsed again each time it runs** ([function loop](https://github.com/horizon-rust/horizon/blob/fe2aeab55844548807f4d4569ef6d4eae54906b1/crates/horizon-client/src/game/administration/functions.rs#L1282),
  [command parser](https://github.com/horizon-rust/horizon/blob/fe2aeab55844548807f4d4569ef6d4eae54906b1/crates/horizon-client/src/game/administration/commands/execute.rs#L497-L500)).
  A tick-tag line costs parse time on every tick, even when its selector matches nothing.
  About 95 tick lines cost 16.4 ms per tick on the dedicated server.
  Packs therefore run periodic work in loops scheduled with `every()` from `lib/datapack.ts`.
  The tick tag keeps only trigger handlers and per-tick timers. Each handler resets and enables its own trigger.
  [Measurements](../docs/benchmarks.md#server-tick-cost).
- **A dialog id in a function fails the load check**, because functions are checked before
  data-pack dialogs register. Build the dialog inline with a macro (`sacks`), or put it in a
  dialog tag (`utility`).
- **The `location` trigger checks about once a second**, as in vanilla: walk onto a waystone and stop.
- **A repair cost range cannot reliably filter `inventory_changed`.** A minimum of one matched both a plain sword
  and a sword with a penalty. An exact component check distinguished them. `anvil_repair` checks each slot
  with `if items … *[!minecraft:repair_cost=0]`.
- **A dialog cannot send text through a numeric trigger.** [New station](#stations) uses `/function` for players with permission.
  The sack's Find works by letter (see [`sacks`](#sacks)).

Remember that a new or changed **dialog needs a full restart**, not a reload.

### Testing in game with horizon-ctl

With Agent Control on, `horizon-ctl` gives commands, keys, mouse buttons, the crosshair target and
the chat log, so the player paths need no second person. Pitfalls found on 2026-12-16:

- `horizon-ctl break` releases Shift. For a sneak-break, hold Shift, `look-at-block`, then
  `mouse left down`, wait, `mouse left up`.
- An item in hand keeps its own use: a water bucket on a crop is a bucket click.
- Build the test area large enough to stand on; a fall makes every later click miss.
- `horizon-ctl launch --world "My World"` looks in `~/.local/share/horizon` unless
  `HORIZON_HOME` is set: set it to `~/Library/Application Support/horizon`.
- `horizon-ctl ui` lists no dialog contents. To check a dialog built in storage, turn
  `send_command_feedback` on for one `data get storage …` and read `logs/latest.log`, then turn
  it off again.
- `horizon-ctl screenshot` fails with `occluded` while the game window is hidden behind others.
- `horizon-ctl interact` on a ceiling bell did not ring it (2026-12-17).
  `look-at-block <x> <y> <z>`, then `mouse right click`, did.
- `B` opens Horizon's emote wheel, so a mod key on `B` never fires.
- An `nbt` text component (entity or storage) prints empty in Horizon. Read values with
  `execute store result score … run data get …` and print the score.
- `block_display` takes the 26.3 block state `{id, properties}`; the old `{Name, Properties}` is
  converted on load.
- A dialog that runs `/trigger` must set `pause: false`, or the world is paused in singleplayer
  and the next page opens only after the menu closes.
- `horizon-ctl select` changes only the client's hotbar slot. The server keeps the old slot, so
  `if items entity @s weapon.mainhand` fails. Press the hotbar key instead: `horizon-ctl key 1 tap`.
- `horizon-ctl break` fails when leaves block every face. Clear the line of sight first.
- `horizon-ctl quit` closes the game. Use `disconnect` to return to the title screen.
- `place feature` finds only vanilla features. Test a data-pack feature in new chunks, then check blocks with `find-block`.

**A footgun when testing from the console:** `forceload add ~ ~` marks the chunk at the command's
own position, which from a function or the server console is world spawn, not wherever your test block is. Force-load the test
coordinates explicitly and never suppress the output of the `setblock` that follows, or a silently
failed setup reads exactly like a failed assertion.
