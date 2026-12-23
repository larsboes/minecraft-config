# Sacks: design

The user guide and the menus are in the [datapacks README](../datapacks/README.md#sacks). This note
holds the design choices and the numbers to tune. Every number is in
[`sacks.manifest.ts`](../datapacks/packs/sacks/sacks.manifest.ts).

Goal: bulk materials never need a chest or shulker box again, with less clicking than chests.

## Choices

- **One universal sack.** Craft it once. The old themes became menu pages.
- **Counts belong to the player**, in the world scoreboard. Losing the sack loses nothing.
- **Capacity per material**, so one busy material cannot block the others. Tiers grow without an
  end, and the cost comes from what the sack already holds. Upgrading is a by-product of play, not
  a grind.
- **Features unlock once each**: held reserve (free), magnet, smelter, Mob Drops page, Nether & End
  page.
- **Raw bulk is collected on pickup.** Crafted building blocks are not: a player made them on
  purpose. Other plain items go into the Vault only through *Store everything* and *Import*.
- **Plain stacks become counts.** A stack with a component patch (enchanted, damaged, named) is
  kept whole in Gear.
- **Find works by letter**: a non-operator cannot send typed text to a datapack.
- **Import is not a dry run.** It moves only plain stacks, and every item stays retrievable.
- **Loadouts copy the hotbar out before anything is overwritten**, so an item cannot be lost
  halfway.

## Capacity tiers

| Tier | Per material | Cost |
| --- | --- | --- |
| 1 | 1,728 (one chest) | the craft |
| 2 | 6,912 | 32 iron ingots, 8 redstone |
| 3 | 27,648 | 64 iron ingots, 16 gold ingots, 4 diamonds |
| n ≥ 4 | ×4 per tier | the tier-3 cost × (n − 2) |

## Open

- Costs are a first guess. Tune them after a week of play.
- Items land in groups by name rules in the manifest. Move a surprising one by changing its rule.

## Tested

On 2026-12-16 in Horizon: collection, reserve, refill, withdraw, *Store everything*, magnet,
smelter, buying, the v1 migration, Import, Import nearby chests and a loadout round trip. A
per-item count before and after a real import of about 14,000 items showed no item lost or gained.
