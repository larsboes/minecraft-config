/**
 * The information pages JEI shows for an item: where it comes from and what it is for.
 * JEI reads them from the language file, so they follow the tables without any code.
 */
import { CORES, CROWN, HEART, ISLANDS, MACHINES, MODELS, SEALS, SOILS } from "./extras.ts";
import { BUCKETS, COMPOST, POT_FOOD, POT_LEVELS, POT_RANKS, CRUSH, HEAT, MELTS, STONES, FURNACES, perCoal, POT_MAX, SIEVE, TOOLS } from "./gear.ts";
import names from "./names.generated.json";
import { TIERS, TREES } from "./trees.ts";

/** JEI has its own page for these. Two mods must not set the same text. */
const TAKEN = ["cobblestone", "obsidian", "slime_ball", "ender_pearl", "blaze_rod"].map((id) => `minecraft:${id}`);

/** The game's name of an item. names.ts lists those that do not follow from the id. */
export const named = (id: string) =>
  (names as Record<string, string>)[id] ?? spelled(id);
export const spelled = (id: string) =>
  id
    .split(":")[1]
    .replace("ts.", "")
    .replace(/^(ingot|block)_(\w+)$/, "$2_$1")
    .split("_")
    .map((word) => word[0].toUpperCase() + word.slice(1))
    .join(" ");
/** No percent signs: the game can read them as placeholders. */
const odds = (chance: number) => `1 in ${Math.round(1 / chance)}`;

/**
 * Where each item comes from and what it is for, by item, for the Quest Map.
 * JEI has tabs for trees, the sieve and the hammer (pages.ts), so `tabs` leaves those lines out.
 */
export function sources(ns: string, tabs = false): Map<string, string[]> {
  const pages = new Map<string, string[]>();
  const say = (id: string, text: string) => pages.set(id, [...(pages.get(id) ?? []), text]);
  const drawn = (id: string, text: string) => tabs || say(id, text);
  const own = (id: string) => `${ns}:${id}`;

  for (const tree of TREES) {
    const drop = named(tree.drop);
    drawn(tree.drop, `${tree.name} Tree (${TIERS[tree.tier].name.toLowerCase()}): ${odds(tree.chance)} leaves. Also from its pot.`);
    say(own(`${tree.id}_sapling`), `Grows a tree whose leaves drop ${drop}. Use a crook to get more. Crouch again and again beside it to make it grow.`);
    say(own(`${tree.id}_leaves`), `Drop ${drop}, ${odds(tree.chance)}. A crook rolls twice and gives more saplings.`);
    say(own(`${tree.id}_pot`), `An older pot for the ${tree.name} Tree. Place it, and it becomes a Tree Pot with dirt and the sapling in it.`);
  }
  for (const [input, results] of Object.entries(SIEVE)) {
    drawn(input, `Sieve it for ${results.map(([item]) => named(item)).join(", ")}.`);
    for (const [item, chance] of results) drawn(item, `Sieve ${named(input)}: ${odds(chance)}.`);
  }
  for (const [input, result] of CRUSH) {
    drawn(input, `A hammer turns it into ${named(result)}.`);
    drawn(result, `Break ${named(input)} with a hammer.`);
  }
  for (const tool of TOOLS) {
    say(own(tool.id), tool.kind === "crook" ? "Break leaves with it for more drops, saplings and string." : "Crushes Cobblestone to Gravel, Gravel to Sand and Sand to Dust.");
  }
  say(own("tree_pot"), `Grows a tree in one block. Right-click it with dirt and a sapling, or put them in on its screen. It holds up to ${POT_MAX} of each item, and a right-click takes them. A hopper in it fills the container below. Better soil and fertilizer make it faster, and each harvest teaches it a little, up to level ${POT_LEVELS}. Its screen upgrades it to hold ${POT_RANKS.length + 1} trees. You get everything back when you break it, and the pot keeps its level.`);
  say(own(COMPOST.id), `Feeds a Tree Pot for ${POT_FOOD[0][1]} harvests. Right-click the pot with it, or let a hopper put it in. Bone Meal lasts for ${POT_FOOD[1][1]}.`);
  say(own("crucible"), `Melts stone to lava. Put it over a ${HEAT.map((h) => h.name).join(", ")}, from slow to fast. Right-click it with ${MELTS.map(named).join(", ")}, then with an empty bucket. ${STONES} make a bucket, and it holds ${BUCKETS}. Hoppers put stone in, and pipes take the lava out. An empty hand shows what is in it.`);
  for (const f of FURNACES) {
    say(own(f.id), `Cooks in the backpack ${f.speed} times as fast as a furnace. One coal cooks ${perCoal(f)} items. Right-click it in the backpack to burn leaves, wood or lava too. A backpack takes one furnace.`);
  }
  say(own("sieve"), `Right-click it with ${Object.keys(SIEVE).map(named).join(", ")}.`);
  for (const m of MACHINES) {
    const does = m.id === "auto_sieve" ? "Sieves" : "Hammers";
    say(own(m.id), `${does} what a hopper or pipe puts in. The result goes into the container or machine below. It waits while there is no room. Other items pass through. Needs no power.`);
  }
  for (const soil of SOILS) {
    say(own(soil.id), `Use it on a pot: the tree grows ${soil.speed} times as fast. You get it back when you break the pot.`);
  }
  for (const i of ISLANDS) {
    say(own(`${i.id}_island`), "Place it away from home and right-click it with an empty hand. It becomes a 9x9 island with its own biome, plants and animals. It fills only air.");
  }
  say(own("mega_torch"), "No monsters appear within 64 blocks. Spawners still work.");
  say(own("quest_book"), "Opens the Quest Map with all steps, recipes and rewards. H and /quests open it too.");
  for (const core of CORES) say(own(core.id), `One of the three cores of the ${HEART.name}.`);
  say(own(HEART.id), `The first goal of the pack, and the middle of the ${CROWN.name}.`);
  for (const seal of SEALS) say(own(seal.id), `One of the ${SEALS.length} seals of the ${CROWN.name}.`);
  say(own(CROWN.id), "Right-click it to fly as in creative mode, and again to stop. It is never used up.");
  say("hostilenetworks:data_model", `Craft it from a Model Framework and 8 drops of the monster: ${MODELS.map((m) => m.name).join(", ")}.`);
  say(own("end_gate"), "Use an ender eye on it to open a portal to the End. The portal can never be removed.");

  return pages;
}

export function guide(ns: string): Record<string, string> {
  return Object.fromEntries(
    [...sources(ns, true)].filter(([id]) => !TAKEN.includes(id)).map(([id, lines]) => [`jei_horizon.info.${id.replace(":", ".")}`, lines.join(" ")]),
  );
}
