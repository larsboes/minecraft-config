import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta } from "../../lib/datapack.ts";

const ROOT = dirname(fileURLToPath(import.meta.url));
const emitter = createEmitter(ROOT);

interface QuestReward {
  xp?: number;
  items?: Array<{ id: string; count: number }>;
  note?: string;
}

interface Quest {
  id: string;
  parent: string;
  icon: string;
  title: string;
  description: string;
  frame?: "task" | "goal" | "challenge";
  trigger: "minecraft:inventory_changed" | "minecraft:changed_dimension" | "minecraft:tick";
  items?: string;
  toDimension?: string;
  reward?: QuestReward;
}

const QUESTS: Quest[] = [
  // ---- Chapter 1: Getting Started & QoL ----
  {
    id: "sacks",
    parent: "root",
    icon: "minecraft:bundle",
    title: "Universal Sack",
    description:
      "Craft a Sack (string, chest, string / leather, bundle, leather / leather) to bank bulk items. Right-click or press G.",
    trigger: "minecraft:inventory_changed",
    items: "minecraft:leather",
    reward: { xp: 30, items: [{ id: "minecraft:torch", count: 16 }], note: "Starter torches" }
  },
  {
    id: "timber",
    parent: "sacks",
    icon: "minecraft:iron_axe",
    title: "Timber & Leaf Decay",
    description:
      "Break a natural log with an axe to fell the tree and replant its stump. Sneak for one log. Toggle in G -> Settings.",
    trigger: "minecraft:inventory_changed",
    items: "#minecraft:axes",
    reward: { xp: 20, items: [{ id: "minecraft:bread", count: 8 }] }
  },
  {
    id: "replant",
    parent: "timber",
    icon: "minecraft:wheat_seeds",
    title: "Auto Replant",
    description:
      "Break a crop and it replants itself at age 0 using one seed from its drop.",
    trigger: "minecraft:inventory_changed",
    items: "minecraft:wheat_seeds",
    reward: { xp: 20, items: [{ id: "minecraft:bone_meal", count: 8 }] }
  },
  {
    id: "seasons",
    parent: "replant",
    icon: "minecraft:oak_sapling",
    title: "Seasons",
    description:
      "Eight days per season with woodland petals, fireflies, falling leaves and snow. Use /tag @s add seasons.off to opt out.",
    trigger: "minecraft:tick",
    reward: { xp: 10 }
  },

  // ---- Chapter 2: Village Builder (Farm-Free Path) ----
  {
    id: "village_life",
    parent: "root",
    icon: "minecraft:bell",
    title: "Village Life",
    description:
      "Three villagers with claimed beds form a Hamlet. Confirm the bell spot to collect daily goods from their work.",
    trigger: "minecraft:inventory_changed",
    items: "minecraft:bell",
    reward: { xp: 50, items: [{ id: "minecraft:emerald", count: 4 }] }
  },
  {
    id: "granary",
    parent: "village_life",
    icon: "minecraft:barrel",
    title: "Granary Storage",
    description:
      "Place up to 6 barrels or chests near the bell (162 slots), or keep Direct-to-Sack on in G -> Settings.",
    trigger: "minecraft:inventory_changed",
    items: "minecraft:barrel",
    reward: { xp: 40, items: [{ id: "minecraft:chest", count: 2 }, { id: "minecraft:oak_log", count: 16 }] }
  },
  {
    id: "farm_free_greens",
    parent: "granary",
    icon: "minecraft:moss_block",
    title: "No Duping Needed",
    description:
      "Level up Farmers, Masons and Shepherds to produce cactus, bamboo, moss, sand, gravel, clay and wool passively.",
    trigger: "minecraft:inventory_changed",
    items: "minecraft:moss_block",
    reward: { xp: 60, items: [{ id: "minecraft:emerald", count: 8 }, { id: "minecraft:bone_meal", count: 16 }] }
  },
  {
    id: "foundry_metals",
    parent: "farm_free_greens",
    icon: "minecraft:iron_ingot",
    title: "Iron & Gold Without Farms",
    description:
      "Toolsmiths and Armorers scale iron, copper and gold output as your village grows toward Chartered City (Lv 5) and Grand Haven (Lv 6).",
    frame: "goal",
    trigger: "minecraft:inventory_changed",
    items: "minecraft:iron_block",
    reward: { xp: 100, items: [{ id: "minecraft:emerald", count: 12 }, { id: "minecraft:iron_ingot", count: 8 }] }
  },

  // ---- Chapter 3: Classic Milestones ----
  {
    id: "diamonds",
    parent: "root",
    icon: "minecraft:diamond",
    title: "Deep Delves",
    description:
      "Mine diamonds underground. Deep Ores boosts raw ore fortune yield from deepslate veins.",
    trigger: "minecraft:inventory_changed",
    items: "minecraft:diamond",
    reward: { xp: 80, items: [{ id: "minecraft:golden_apple", count: 1 }] }
  },
  {
    id: "nether",
    parent: "diamonds",
    icon: "minecraft:obsidian",
    title: "Into the Nether",
    description:
      "Cross into the Nether. High-level Clerics can later supply quartz, glowstone, nether wart and magma cream.",
    trigger: "minecraft:changed_dimension",
    toDimension: "minecraft:the_nether",
    reward: { xp: 100, items: [{ id: "minecraft:gold_ingot", count: 8 }] }
  },
  {
    id: "blaze",
    parent: "nether",
    icon: "minecraft:blaze_rod",
    title: "Blaze & Brewing",
    description:
      "Collect a Blaze Rod. Unlocking witch_brewer drops and higher-tier Clerics eases brewing reagent farming.",
    trigger: "minecraft:inventory_changed",
    items: "minecraft:blaze_rod",
    reward: { xp: 120, items: [{ id: "minecraft:glass_bottle", count: 12 }, { id: "minecraft:emerald", count: 6 }] }
  },
  {
    id: "netherite",
    parent: "blaze",
    icon: "minecraft:netherite_ingot",
    title: "Netherite",
    description:
      "Forge a Netherite Ingot. Endless anvil repairs keep your gear upgradeable forever.",
    frame: "challenge",
    trigger: "minecraft:inventory_changed",
    items: "minecraft:netherite_ingot",
    reward: { xp: 250, items: [{ id: "minecraft:emerald", count: 16 }, { id: "minecraft:golden_apple", count: 2 }] }
  },
  {
    id: "elytra",
    parent: "nether",
    icon: "minecraft:elytra",
    title: "Wings of the End",
    description:
      "Obtain an Elytra. Ender Dragon re-fights also drop a Dragon Egg and Elytra for multiplayer.",
    frame: "challenge",
    trigger: "minecraft:inventory_changed",
    items: "minecraft:elytra",
    reward: { xp: 250, items: [{ id: "minecraft:firework_rocket", count: 32 }] }
  },

  // ---- Chapter 4: Cooking & Relics ----
  {
    id: "cooking",
    parent: "root",
    icon: "minecraft:pumpkin_pie",
    title: "Cooking",
    description:
      "Open the Cookbook from the G menu for 23 dishes that add status effects while keeping vanilla hunger.",
    trigger: "minecraft:inventory_changed",
    items: "minecraft:honey_bottle",
    reward: { xp: 40, items: [{ id: "minecraft:sugar", count: 8 }, { id: "minecraft:egg", count: 4 }] }
  },
  {
    id: "blessings",
    parent: "cooking",
    icon: "minecraft:enchanted_book",
    title: "Relic Books",
    description:
      "Open Relic Books from the G menu to craft multi-enchantment mythological books.",
    frame: "goal",
    trigger: "minecraft:inventory_changed",
    items: "minecraft:book",
    reward: { xp: 60, items: [{ id: "minecraft:lapis_lazuli", count: 16 }, { id: "minecraft:experience_bottle", count: 4 }] }
  },

  // ---- Chapter 5: Explorer & World ----
  {
    id: "waystones",
    parent: "root",
    icon: "minecraft:lodestone",
    title: "Lodestone Waystones",
    description:
      "Stand on a lodestone holding a compass tuned to another lodestone to travel there.",
    trigger: "minecraft:inventory_changed",
    items: "minecraft:lodestone",
    reward: { xp: 60, items: [{ id: "minecraft:compass", count: 1 }, { id: "minecraft:emerald", count: 4 }] }
  },
  {
    id: "archaeology",
    parent: "waystones",
    icon: "minecraft:brush",
    title: "Brush & Discover",
    description:
      "Brush suspicious sand and gravel for upgraded archaeology_plus loot.",
    trigger: "minecraft:inventory_changed",
    items: "minecraft:brush",
    reward: { xp: 40, items: [{ id: "minecraft:emerald", count: 6 }] }
  },
  {
    id: "fishing",
    parent: "archaeology",
    icon: "minecraft:fishing_rod",
    title: "Tide Fishing",
    description:
      "Fish in open water for rebalanced tide_fishing treasure catches.",
    trigger: "minecraft:inventory_changed",
    items: "minecraft:fishing_rod",
    reward: { xp: 40, items: [{ id: "minecraft:cod", count: 8 }] }
  }
];

await emitter.clean();
await writeFile(
  join(ROOT, "pack.mcmeta"),
  JSON.stringify(
    createPackMeta("Forever Quest Book — 5-chapter advancement guide with one-shot rewards"),
    null,
    2
  ) + "\n"
);

await emitter.emit("forever_guide/advancement/root.json", {
  display: {
    icon: { id: "minecraft:compass" },
    title: { text: "Forever Quest Book" },
    description: {
      text: "Vanilla-plus milestones, village building and farm-free progression. Press G for the Quick Menu."
    },
    background: "minecraft:gui/advancements/backgrounds/adventure",
    frame: "task",
    show_toast: false,
    announce_to_chat: false
  },
  criteria: {
    joined: {
      trigger: "minecraft:tick"
    }
  }
});

for (const quest of QUESTS) {
  let criterion: Record<string, unknown>;
  if (quest.trigger === "minecraft:inventory_changed" && quest.items) {
    criterion = {
      trigger: "minecraft:inventory_changed",
      conditions: { items: [{ items: quest.items }] }
    };
  } else if (quest.trigger === "minecraft:changed_dimension" && quest.toDimension) {
    criterion = {
      trigger: "minecraft:changed_dimension",
      conditions: { to: quest.toDimension }
    };
  } else {
    criterion = { trigger: quest.trigger };
  }

  const adv: Record<string, unknown> = {
    parent: `forever_guide:${quest.parent}`,
    display: {
      icon: { id: quest.icon },
      title: { text: quest.title },
      description: { text: quest.description },
      frame: quest.frame ?? "task",
      show_toast: true,
      announce_to_chat: false
    },
    criteria: {
      completed: criterion
    }
  };

  if (quest.reward && (quest.reward.xp || quest.reward.items?.length)) {
    adv.rewards = {
      ...(quest.reward.xp ? { experience: quest.reward.xp } : {}),
      ...(quest.reward.items?.length ? { function: `forever_guide:reward/${quest.id}` } : {})
    };
  }

  await emitter.emit(`forever_guide/advancement/${quest.id}.json`, adv);

  if (quest.reward?.items?.length) {
    const lines = [
      ...quest.reward.items.map((it) => `give @s ${it.id} ${it.count}`),
      `tellraw @s ${JSON.stringify([
        { text: "Quest complete: ", color: "gold" },
        { text: quest.title, color: "yellow" },
        ...(quest.reward.note ? [{ text: ` (${quest.reward.note})`, color: "gray" }] : [])
      ])}`
    ];
    await emitter.emit(`forever_guide/function/reward/${quest.id}.mcfunction`, lines.join("\n"));
  }
}
