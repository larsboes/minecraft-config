export interface BlessingBook {
  id: string;
  name: string;
  rarity: "common" | "uncommon" | "rare" | "epic";
  loreText: string;
  loreColor: string;
  enchantments: Record<string, number>;
  ingredients: string[];
}

export const BLESSINGS: BlessingBook[] = [
  {
    id: "blessing_daedalus",
    name: "Blessing of Daedalus",
    rarity: "rare",
    loreText: "Architect's Masterwork — Efficiency & Durability",
    loreColor: "gold",
    enchantments: {
      "minecraft:efficiency": 3,
      "minecraft:unbreaking": 3
    },
    ingredients: ["minecraft:book", "minecraft:diamond", "minecraft:amethyst_shard"]
  },
  {
    id: "blessing_ares",
    name: "Blessing of Ares",
    rarity: "rare",
    loreText: "Fierce Martial Supremacy — Sharpness, Breach & Lunge",
    loreColor: "red",
    enchantments: {
      "minecraft:sharpness": 3,
      "minecraft:breach": 2,
      "minecraft:lunge": 2
    },
    ingredients: ["minecraft:book", "minecraft:breeze_rod", "minecraft:iron_block"]
  },
  {
    id: "blessing_yamm",
    name: "Blessing of Yamm",
    rarity: "epic",
    loreText: "Dominion Over the Depths — Oceanic Mastery",
    loreColor: "dark_aqua",
    enchantments: {
      "minecraft:depth_strider": 2,
      "minecraft:riptide": 1,
      "minecraft:aqua_affinity": 1,
      "minecraft:respiration": 2
    },
    ingredients: ["minecraft:book", "minecraft:heart_of_the_sea", "minecraft:nautilus_shell"]
  },
  {
    id: "blessing_icarus",
    name: "Blessing of Icarus",
    rarity: "rare",
    loreText: "Defiance of Gravity — Feather Falling & Wind Burst",
    loreColor: "yellow",
    enchantments: {
      "minecraft:feather_falling": 3,
      "minecraft:wind_burst": 1
    },
    ingredients: ["minecraft:book", "minecraft:phantom_membrane", "minecraft:feather"]
  },
  {
    id: "blessing_lu_ban",
    name: "Blessing of Lu Ban",
    rarity: "epic",
    loreText: "Eternal Craft Repair — Mending & Unbreaking",
    loreColor: "green",
    enchantments: {
      "minecraft:mending": 1,
      "minecraft:unbreaking": 3
    },
    ingredients: ["minecraft:book", "minecraft:emerald_block", "minecraft:lapis_block"]
  },
  {
    id: "blessing_yama",
    name: "Blessing of Yama",
    rarity: "rare",
    loreText: "Infernal Ward & Flame — Fire Aspect & Fire Protection",
    loreColor: "gold",
    enchantments: {
      "minecraft:flame": 1,
      "minecraft:fire_aspect": 2,
      "minecraft:fire_protection": 3
    },
    ingredients: ["minecraft:book", "minecraft:blaze_rod", "minecraft:magma_cream"]
  },
  {
    id: "blessing_glaucus",
    name: "Blessing of Glaucus",
    rarity: "rare",
    loreText: "Fisherman's Divine Grace — Luck of the Sea & Lure",
    loreColor: "aqua",
    enchantments: {
      "minecraft:luck_of_the_sea": 3,
      "minecraft:lure": 3,
      "minecraft:loyalty": 1
    },
    ingredients: ["minecraft:book", "minecraft:pufferfish", "minecraft:prismarine_crystals"]
  },
  {
    id: "blessing_talos",
    name: "Blessing of Talos",
    rarity: "rare",
    loreText: "Unstoppable Kinetic Force — Density & Knockback",
    loreColor: "gray",
    enchantments: {
      "minecraft:density": 3,
      "minecraft:knockback": 2,
      "minecraft:punch": 2
    },
    ingredients: ["minecraft:book", "minecraft:iron_ingot", "minecraft:heavy_core"]
  },
  {
    id: "blessing_apollo",
    name: "Blessing of Apollo",
    rarity: "rare",
    loreText: "Radiant Solar Precision — Power, Impaling & Piercing",
    loreColor: "yellow",
    enchantments: {
      "minecraft:power": 3,
      "minecraft:impaling": 3,
      "minecraft:piercing": 2
    },
    ingredients: ["minecraft:book", "minecraft:glowstone_dust", "minecraft:arrow"]
  }
];
