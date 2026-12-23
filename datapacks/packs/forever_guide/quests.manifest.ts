/**
 * The Forever Quest Book: chapters, quests, what completes each one, and its reward.
 * The book, the advancement tab, the claims and the migration are all generated from this table.
 *
 * Quest ids are saved: they name the advancement and the score of each player. Never rename one.
 */
import { BLESSINGS } from "../blessings/blessings.manifest.ts";
import { DISHES } from "../cooking/cooking.manifest.ts";

export interface Reward {
  xp: number;
  /** Item id without namespace, and count. */
  items?: [item: string, count: number][];
}

/** What completes a quest: a vanilla advancement trigger, or a check that runs once a second. */
export type Done =
  | { trigger: string; conditions: object }
  /** A score of 1 or more. `criterion` is the objective's criterion; other packs count in "dummy" ones. */
  | { objective: string; criterion: string }
  /** Standing within `VILLAGE_REACH` blocks of the bell of a village of this level or more. */
  | { villageLevel: number };

export interface Quest {
  id: string;
  /** The advancement above this one in the tab. */
  parent: string;
  icon: string;
  title: string;
  /** What to do, in one or two short sentences. */
  how: string;
  frame?: "goal" | "challenge";
  done: Done;
  reward: Reward;
}

export interface Chapter {
  id: string;
  icon: string;
  title: string;
  quests: Quest[];
}

export const VILLAGE_REACH = 48;

const holds = (items: string): Done => ({ trigger: "minecraft:inventory_changed", conditions: { items: [{ items }] } });
const crafts = (recipes: string[]): Done => ({ trigger: "minecraft:recipe_crafted", conditions: { recipes } });

export const CHAPTERS: Chapter[] = [
  {
    id: "start", icon: "bundle", title: "Getting Started",
    quests: [
      {
        id: "sacks", parent: "root", icon: "bundle", title: "Universal Sack",
        how: "Craft a Sack. Top row: string, chest, string. Middle row: leather, bundle, leather. Leather in the bottom middle.",
        done: crafts(["sacks:sack"]),
        reward: { xp: 30, items: [["torch", 16]] },
      },
      {
        id: "timber", parent: "sacks", icon: "iron_axe", title: "Timber",
        how: "Fell a whole tree: break its lowest log with an axe. Sneak to break one log only.",
        done: { objective: "timber.trees", criterion: "dummy" },
        reward: { xp: 20, items: [["bread", 8]] },
      },
      {
        id: "replant", parent: "timber", icon: "wheat_seeds", title: "Auto Replant",
        how: "Break a crop. It plants itself again with one seed from its drop.",
        done: { objective: "replant.crops", criterion: "dummy" },
        reward: { xp: 20, items: [["bone_meal", 8]] },
      },
      {
        id: "seasons", parent: "replant", icon: "oak_sapling", title: "Seasons",
        how: "Sleep in a bed. A season lasts eight days, and each night brings the next one closer.",
        done: { objective: "quests.slept", criterion: "minecraft.custom:minecraft.sleep_in_bed" },
        reward: { xp: 10 },
      },
    ],
  },
  {
    id: "village", icon: "bell", title: "Village Builder",
    quests: [
      {
        id: "village_life", parent: "root", icon: "bell", title: "Village Life",
        how: "Find three villagers with beds and give their village a bell post. Then stand near its bell.",
        done: { villageLevel: 1 },
        reward: { xp: 50, items: [["emerald", 4]] },
      },
      {
        id: "granary", parent: "village_life", icon: "barrel", title: "Granary",
        how: "Ring the bell, open Buildings and place a Granary or another building. Stay near until it is finished.",
        done: { objective: "vl.built", criterion: "dummy" },
        reward: { xp: 40, items: [["chest", 2], ["oak_log", 16]] },
      },
      {
        id: "farm_free_greens", parent: "granary", icon: "moss_block", title: "Goods Without Farms",
        how: "Grow a village to level 2. Farmers bring cactus, bamboo and moss, so you need no farms for them.",
        done: { villageLevel: 2 },
        reward: { xp: 60, items: [["emerald", 8], ["bone_meal", 16]] },
      },
      {
        id: "foundry_metals", parent: "farm_free_greens", icon: "iron_ingot", title: "Metals Without Farms",
        how: "Grow a village to level 3. It can build a Foundry, and its smiths bring twice the iron, copper and gold.",
        frame: "goal",
        done: { villageLevel: 3 },
        reward: { xp: 100, items: [["emerald", 12], ["iron_ingot", 8]] },
      },
    ],
  },
  {
    id: "milestones", icon: "diamond", title: "Classic Milestones",
    quests: [
      {
        id: "diamonds", parent: "root", icon: "diamond", title: "Deep Delves",
        how: "Get a diamond. Deepslate ores drop more here.",
        done: holds("minecraft:diamond"),
        reward: { xp: 80, items: [["golden_apple", 1]] },
      },
      {
        id: "nether", parent: "diamonds", icon: "obsidian", title: "Into the Nether",
        how: "Build a Nether portal and step through.",
        done: { trigger: "minecraft:changed_dimension", conditions: { to: "minecraft:the_nether" } },
        reward: { xp: 100, items: [["gold_ingot", 8]] },
      },
      {
        id: "blaze", parent: "nether", icon: "blaze_rod", title: "Blaze & Brewing",
        how: "Get a blaze rod from a Nether fortress. You need it to brew.",
        done: holds("minecraft:blaze_rod"),
        reward: { xp: 120, items: [["glass_bottle", 12], ["emerald", 6]] },
      },
      {
        id: "netherite", parent: "blaze", icon: "netherite_ingot", title: "Netherite",
        how: "Get a netherite ingot. Anvil repairs never get too expensive here, so your gear lasts.",
        frame: "challenge",
        done: holds("minecraft:netherite_ingot"),
        reward: { xp: 250, items: [["emerald", 16], ["golden_apple", 2]] },
      },
      {
        id: "elytra", parent: "nether", icon: "elytra", title: "Wings of the End",
        how: "Get an elytra from an End ship. Later dragon fights drop one too.",
        frame: "challenge",
        done: holds("minecraft:elytra"),
        reward: { xp: 250, items: [["firework_rocket", 32]] },
      },
    ],
  },
  {
    id: "kitchen", icon: "pumpkin_pie", title: "Cooking & Relics",
    quests: [
      {
        id: "cooking", parent: "root", icon: "pumpkin_pie", title: "Cooking",
        how: "Make a dish in a crafting table or furnace. Press G and open the Cookbook for the recipes.",
        // Horizon fires no recipe trigger for a campfire.
        done: crafts(DISHES.filter((d) => d.type !== "campfire_cooking").map((d) => `cooking:${d.id}`)),
        reward: { xp: 40, items: [["sugar", 8], ["egg", 4]] },
      },
      {
        id: "blessings", parent: "cooking", icon: "enchanted_book", title: "Relic Books",
        how: "Craft a relic book. Press G and open Relic books for the recipes.",
        frame: "goal",
        done: crafts(BLESSINGS.map((b) => `blessings:${b.id}`)),
        reward: { xp: 60, items: [["lapis_lazuli", 16], ["experience_bottle", 4]] },
      },
    ],
  },
  {
    id: "explorer", icon: "lodestone", title: "Explorer & World",
    quests: [
      {
        id: "waystones", parent: "root", icon: "lodestone", title: "Lodestone Travel",
        how: "Place two lodestones. Use a compass on one, then hold it and stand on the other to travel.",
        done: { objective: "waystones.trips", criterion: "dummy" },
        reward: { xp: 60, items: [["compass", 1], ["emerald", 4]] },
      },
      {
        id: "archaeology", parent: "waystones", icon: "brush", title: "Brush & Discover",
        how: "Brush suspicious sand or gravel in a desert temple, desert well, ocean ruin or trail ruin.",
        done: {
          trigger: "minecraft:player_generates_container_loot",
          conditions: {
            loot_tables: ["desert_pyramid", "desert_well", "ocean_ruin_cold", "ocean_ruin_warm", "trail_ruins_common", "trail_ruins_rare"]
              .map((t) => `minecraft:archaeology/${t}`),
          },
        },
        reward: { xp: 40, items: [["emerald", 6]] },
      },
      {
        id: "fishing", parent: "archaeology", icon: "fishing_rod", title: "Tide Fishing",
        how: "Catch a fish. Treasure from open water is better here.",
        done: { trigger: "minecraft:fishing_rod_hooked", conditions: { item: { items: "#minecraft:fishes" } } },
        reward: { xp: 40, items: [["cod", 8]] },
      },
    ],
  },
];

export const QUESTS = CHAPTERS.flatMap((c) => c.quests);
