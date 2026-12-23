/**
 * Log blocks that trees grow on their own in 26.3, without bark-on-all-sides wood or stripped
 * variants. A player breaking one raises its `minecraft.mined` statistic, which is how a pack
 * learns that a log was broken: vanilla has no advancement trigger for breaking a block.
 */
export const NATURAL_LOGS = [
  "oak_log",
  "spruce_log",
  "birch_log",
  "jungle_log",
  "acacia_log",
  "dark_oak_log",
  "mangrove_log",
  "cherry_log",
  "pale_oak_log",
  "poplar_log",
  "crimson_stem",
  "warped_stem",
] as const;

/** Scoreboard objective that counts how often a player broke `log`. */
export function minedObjective(namespace: string, log: string): string {
  return `${namespace}.mined.${log}`;
}

/** Commands that create one mined-statistic objective per natural log. */
export function minedObjectiveSetup(namespace: string): string[] {
  return NATURAL_LOGS.map(
    (log) => `scoreboard objectives add ${minedObjective(namespace, log)} minecraft.mined:minecraft.${log}`,
  );
}

/**
 * Selects the log item that dropped near the executing player since the last scan, then runs
 * `command` as that item, at the centre of the block it came from. A block drop spawns inside
 * its block. "Since the last scan" means the item lacks the tag `<namespace>.seen`, which
 * `markItemsSeen` adds at the end of every scan. Item age does not work for this: Horizon ticks
 * entities before tick functions, so a fresh drop can be Age 0 or 1. Predicates do not work
 * either: Horizon fails every predicate check in a tick or scheduled function (nightly 2026-12-13).
 */
export function atBrokenLog(namespace: string, command: string): string {
  return (
    `execute as @e[type=minecraft:item,distance=..8,tag=!${namespace}.seen,sort=nearest,limit=1] ` +
    `if items entity @s contents #minecraft:logs at @s align xyz positioned ~0.5 ~ ~0.5 run ${command}`
  );
}

/** The last line of a scan that uses `atBrokenLog`: every item that exists now is old at the next scan. */
export function markItemsSeen(namespace: string): string {
  return `tag @e[type=minecraft:item,tag=!${namespace}.seen] add ${namespace}.seen`;
}

/**
 * Ticks between scans for broken logs and crops. A player cannot pick up a block drop for its
 * first 10 ticks, so a scan every 4 ticks still finds the drop on the ground.
 */
export const SCAN_TICKS = 4;
