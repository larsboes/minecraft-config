export interface EffectDefinition {
  id: string;
  amplifier?: number;
  duration: number; // in ticks (20 ticks = 1 second)
  show_particles?: boolean;
  show_icon?: boolean;
}

export interface RemoveEffectDefinition {
  type: "minecraft:remove_effects";
  effects: string[];
}

export interface ApplyEffectDefinition {
  type: "minecraft:apply_effects";
  effects: EffectDefinition[];
  probability?: number;
}

export type ConsumableEffect = ApplyEffectDefinition | RemoveEffectDefinition;

export interface FoodRecipe {
  id: string;
  type: "crafting_shapeless" | "crafting_shaped" | "smelting" | "campfire_cooking";
  cookingtime?: number;
  experience?: number;
  ingredients?: (string | string[])[];
  pattern?: string[];
  key?: Record<string, string>;
  result: {
    id: string;
    count?: number;
    itemName: string;
    itemColor?: string;
    lore: { text: string; color: string }[];
    nutrition: number;
    saturation: number;
    canAlwaysEat?: boolean;
    consumeSeconds?: number;
    animation?: "eat" | "drink";
    sound?: string;
    useRemainder?: string;
    onConsumeEffects: ConsumableEffect[];
  };
}

export const DISHES: FoodRecipe[] = [
  // --------------------------------------------------------------------------
  // Category A: Simple Smelted & Campfire Snacks (Early Game)
  // --------------------------------------------------------------------------
  {
    id: "baked_apple",
    type: "smelting",
    cookingtime: 200,
    experience: 0.35,
    ingredients: ["minecraft:apple"],
    result: {
      id: "minecraft:apple",
      itemName: "Baked Apple",
      itemColor: "gold",
      lore: [
        { text: "❤❤", color: "red" },
        { text: "❤ Regen (0:10)", color: "#e85e8f" }
      ],
      nutrition: 4,
      saturation: 4.0,
      canAlwaysEat: true,
      onConsumeEffects: [
        {
          type: "minecraft:apply_effects",
          effects: [
            { id: "minecraft:regeneration", amplifier: 2, duration: 48, show_particles: false, show_icon: false },
            { id: "minecraft:regeneration", duration: 200, show_particles: false, show_icon: true }
          ]
        }
      ]
    }
  },
  {
    id: "baked_apple_campfire",
    type: "campfire_cooking",
    cookingtime: 600,
    experience: 0.35,
    ingredients: ["minecraft:apple"],
    result: {
      id: "minecraft:apple",
      itemName: "Baked Apple",
      itemColor: "gold",
      lore: [
        { text: "❤❤", color: "red" },
        { text: "❤ Regen (0:10)", color: "#e85e8f" }
      ],
      nutrition: 4,
      saturation: 4.0,
      canAlwaysEat: true,
      onConsumeEffects: [
        {
          type: "minecraft:apply_effects",
          effects: [
            { id: "minecraft:regeneration", amplifier: 2, duration: 48, show_particles: false, show_icon: false },
            { id: "minecraft:regeneration", duration: 200, show_particles: false, show_icon: true }
          ]
        }
      ]
    }
  },
  {
    id: "steamed_carrots",
    type: "campfire_cooking",
    cookingtime: 400,
    experience: 0.2,
    ingredients: ["minecraft:carrot"],
    result: {
      id: "minecraft:carrot",
      itemName: "Steamed Carrots",
      itemColor: "gold",
      lore: [
        { text: "❤❤", color: "red" },
        { text: "👁 Night Vision (0:30)", color: "yellow" }
      ],
      nutrition: 4,
      saturation: 4.8,
      onConsumeEffects: [
        {
          type: "minecraft:apply_effects",
          effects: [
            { id: "minecraft:regeneration", amplifier: 2, duration: 24, show_particles: false, show_icon: false },
            { id: "minecraft:night_vision", duration: 600, show_particles: false, show_icon: true }
          ]
        }
      ]
    }
  },
  {
    id: "grilled_melon",
    type: "campfire_cooking",
    cookingtime: 400,
    experience: 0.2,
    ingredients: ["minecraft:melon_slice"],
    result: {
      id: "minecraft:melon_slice",
      itemName: "Grilled Melon Slice",
      itemColor: "red",
      lore: [
        { text: "❤❣", color: "red" },
        { text: "🔥 Fire Resistance (0:30)", color: "gold" }
      ],
      nutrition: 3,
      saturation: 3.0,
      onConsumeEffects: [
        {
          type: "minecraft:apply_effects",
          effects: [
            { id: "minecraft:fire_resistance", duration: 600, show_particles: false, show_icon: true }
          ]
        }
      ]
    }
  },
  {
    id: "crispy_kelp",
    type: "smelting",
    cookingtime: 100,
    experience: 0.1,
    ingredients: ["minecraft:kelp"],
    result: {
      id: "minecraft:dried_kelp",
      itemName: "Crispy Kelp Snack",
      itemColor: "dark_green",
      lore: [
        { text: "❤", color: "red" },
        { text: "🌊 Gills (0:15)", color: "dark_aqua" }
      ],
      nutrition: 2,
      saturation: 2.0,
      onConsumeEffects: [
        {
          type: "minecraft:apply_effects",
          effects: [
            { id: "minecraft:water_breathing", duration: 300, show_particles: false, show_icon: true }
          ]
        }
      ]
    }
  },
  {
    id: "toast",
    type: "campfire_cooking",
    cookingtime: 400,
    experience: 0.2,
    ingredients: ["minecraft:bread"],
    result: {
      id: "minecraft:bread",
      itemName: "Toasted Bread",
      itemColor: "yellow",
      lore: [
        { text: "❤❤❤", color: "red" },
        { text: "✨ Cleanse Maleffects", color: "gray" }
      ],
      nutrition: 6,
      saturation: 7.2,
      onConsumeEffects: [
        {
          type: "minecraft:apply_effects",
          effects: [
            { id: "minecraft:regeneration", amplifier: 2, duration: 24, show_particles: false, show_icon: false }
          ]
        },
        {
          type: "minecraft:remove_effects",
          effects: [
            "minecraft:poison",
            "minecraft:mining_fatigue",
            "minecraft:wither",
            "minecraft:weakness",
            "minecraft:slowness",
            "minecraft:nausea"
          ]
        }
      ]
    }
  },

  // --------------------------------------------------------------------------
  // Category B: Honeyed & Flavored Mid-Game Treats
  // --------------------------------------------------------------------------
  {
    id: "honey_toast",
    type: "crafting_shapeless",
    ingredients: ["minecraft:bread", "minecraft:honey_bottle", "minecraft:sugar"],
    result: {
      id: "minecraft:bread",
      itemName: "Honey-Glazed Toast",
      itemColor: "gold",
      lore: [
        { text: "❤❤❤❤", color: "red" },
        { text: "🏃 Speed I (3:00)", color: "#37cafb" },
        { text: "✨ Cleanse Maleffects", color: "gray" }
      ],
      nutrition: 8,
      saturation: 9.6,
      useRemainder: "minecraft:glass_bottle",
      onConsumeEffects: [
        {
          type: "minecraft:apply_effects",
          effects: [
            { id: "minecraft:regeneration", amplifier: 2, duration: 48, show_particles: false, show_icon: false },
            { id: "minecraft:speed", duration: 3600, show_particles: false, show_icon: true }
          ]
        },
        {
          type: "minecraft:remove_effects",
          effects: [
            "minecraft:poison",
            "minecraft:mining_fatigue",
            "minecraft:wither",
            "minecraft:weakness",
            "minecraft:slowness",
            "minecraft:nausea"
          ]
        }
      ]
    }
  },
  {
    id: "honey_ginger_tea",
    type: "smelting",
    cookingtime: 200,
    experience: 0.35,
    ingredients: ["minecraft:honey_bottle"],
    result: {
      id: "minecraft:honey_bottle",
      itemName: "Honey Ginger Tea",
      itemColor: "gold",
      lore: [
        { text: "❤❤", color: "red" },
        { text: "🏃 Speed I (0:45)", color: "#37cafb" },
        { text: "✨ Cleanse Maleffects", color: "gray" }
      ],
      nutrition: 4,
      saturation: 4.0,
      canAlwaysEat: true,
      consumeSeconds: 1.2,
      animation: "drink",
      sound: "minecraft:entity.generic.drink",
      useRemainder: "minecraft:glass_bottle",
      onConsumeEffects: [
        {
          type: "minecraft:apply_effects",
          effects: [
            { id: "minecraft:regeneration", amplifier: 2, duration: 24, show_particles: false, show_icon: false },
            { id: "minecraft:speed", duration: 900, show_particles: false, show_icon: true }
          ]
        },
        {
          type: "minecraft:remove_effects",
          effects: [
            "minecraft:poison",
            "minecraft:mining_fatigue",
            "minecraft:wither",
            "minecraft:weakness",
            "minecraft:bad_omen",
            "minecraft:blindness",
            "minecraft:darkness",
            "minecraft:slowness"
          ]
        }
      ]
    }
  },
  {
    id: "chocolate_cookies",
    type: "crafting_shapeless",
    ingredients: ["minecraft:cookie", "minecraft:sugar", "minecraft:cocoa_beans"],
    result: {
      id: "minecraft:cookie",
      count: 4,
      itemName: "Rich Chocolate Cookie",
      itemColor: "gold",
      lore: [
        { text: "❤❤", color: "red" },
        { text: "⛏ Haste I (5:00)", color: "yellow" }
      ],
      nutrition: 4,
      saturation: 4.0,
      onConsumeEffects: [
        {
          type: "minecraft:apply_effects",
          effects: [
            { id: "minecraft:regeneration", amplifier: 2, duration: 24, show_particles: false, show_icon: false },
            { id: "minecraft:haste", duration: 6000, show_particles: false, show_icon: true }
          ]
        }
      ]
    }
  },
  {
    id: "sweet_berry_jam",
    type: "crafting_shapeless",
    ingredients: ["minecraft:sweet_berries", "minecraft:sugar", "minecraft:glass_bottle"],
    result: {
      id: "minecraft:honey_bottle",
      itemName: "Sweet Berry Jam Jar",
      itemColor: "red",
      lore: [
        { text: "❤❤❣", color: "red" },
        { text: "❤ Health Boost (5:00)", color: "#e85e8f" }
      ],
      nutrition: 5,
      saturation: 6.0,
      useRemainder: "minecraft:glass_bottle",
      onConsumeEffects: [
        {
          type: "minecraft:apply_effects",
          effects: [
            { id: "minecraft:regeneration", amplifier: 2, duration: 48, show_particles: false, show_icon: false },
            { id: "minecraft:health_boost", amplifier: 0, duration: 6000, show_particles: false, show_icon: true }
          ]
        }
      ]
    }
  },
  {
    id: "pickled_beetroot",
    type: "crafting_shapeless",
    ingredients: ["minecraft:beetroot", "minecraft:sugar", "minecraft:glass_bottle"],
    result: {
      id: "minecraft:honey_bottle",
      itemName: "Jar of Pickled Beetroots",
      itemColor: "dark_red",
      lore: [
        { text: "❤❤❣", color: "red" },
        { text: "🗡 Strength I (5:00)", color: "red" }
      ],
      nutrition: 5,
      saturation: 6.0,
      useRemainder: "minecraft:glass_bottle",
      onConsumeEffects: [
        {
          type: "minecraft:apply_effects",
          effects: [
            { id: "minecraft:regeneration", amplifier: 2, duration: 48, show_particles: false, show_icon: false },
            { id: "minecraft:strength", amplifier: 0, duration: 6000, show_particles: false, show_icon: true }
          ]
        }
      ]
    }
  },
  {
    id: "pickled_mushrooms",
    type: "crafting_shapeless",
    ingredients: ["minecraft:brown_mushroom", "minecraft:red_mushroom", "minecraft:glass_bottle"],
    result: {
      id: "minecraft:honey_bottle",
      itemName: "Jar of Pickled Mushrooms",
      itemColor: "dark_purple",
      lore: [
        { text: "❤❤❣", color: "red" },
        { text: "🛡 Resistance I (5:00)", color: "blue" }
      ],
      nutrition: 5,
      saturation: 6.0,
      useRemainder: "minecraft:glass_bottle",
      onConsumeEffects: [
        {
          type: "minecraft:apply_effects",
          effects: [
            { id: "minecraft:regeneration", amplifier: 2, duration: 48, show_particles: false, show_icon: false },
            { id: "minecraft:resistance", amplifier: 0, duration: 6000, show_particles: false, show_icon: true }
          ]
        }
      ]
    }
  },

  // --------------------------------------------------------------------------
  // Category C: Hearty Pies & Stews (Upper Mid-Game)
  // --------------------------------------------------------------------------
  {
    id: "spiced_pumpkin_pie",
    type: "crafting_shapeless",
    ingredients: ["minecraft:pumpkin_pie", "minecraft:sugar", "minecraft:glowstone_dust"],
    result: {
      id: "minecraft:pumpkin_pie",
      itemName: "Spiced Pumpkin Pie",
      itemColor: "gold",
      lore: [
        { text: "❤❤❤❤❤", color: "red" },
        { text: "🛡 Resistance I (8:00)", color: "blue" }
      ],
      nutrition: 10,
      saturation: 12.0,
      onConsumeEffects: [
        {
          type: "minecraft:apply_effects",
          effects: [
            { id: "minecraft:regeneration", amplifier: 2, duration: 96, show_particles: false, show_icon: false },
            { id: "minecraft:resistance", amplifier: 0, duration: 9600, show_particles: false, show_icon: true }
          ]
        }
      ]
    }
  },
  {
    id: "fishermans_chowder",
    type: "crafting_shapeless",
    ingredients: ["minecraft:bowl", "minecraft:cooked_cod", "minecraft:cooked_salmon", "minecraft:dried_kelp"],
    result: {
      id: "minecraft:mushroom_stew",
      itemName: "Fisherman's Hearty Chowder",
      itemColor: "aqua",
      lore: [
        { text: "❤❤❤❤❤", color: "red" },
        { text: "🌊 Conduit Power (10:00)", color: "dark_aqua" },
        { text: "🐬 Dolphin's Grace (3:00)", color: "aqua" }
      ],
      nutrition: 10,
      saturation: 12.0,
      useRemainder: "minecraft:bowl",
      onConsumeEffects: [
        {
          type: "minecraft:apply_effects",
          effects: [
            { id: "minecraft:regeneration", amplifier: 2, duration: 96, show_particles: false, show_icon: false },
            { id: "minecraft:conduit_power", duration: 12000, show_particles: false, show_icon: true },
            { id: "minecraft:dolphins_grace", duration: 3600, show_particles: false, show_icon: true }
          ]
        }
      ]
    }
  },
  {
    id: "rabbit_stew_supreme",
    type: "crafting_shapeless",
    ingredients: ["minecraft:bowl", "minecraft:cooked_rabbit", "minecraft:brown_mushroom", "minecraft:baked_potato", "minecraft:golden_carrot"],
    result: {
      id: "minecraft:rabbit_stew",
      itemName: "Supreme Rabbit Stew",
      itemColor: "gold",
      lore: [
        { text: "❤❤❤❤❤❤❤", color: "red" },
        { text: "🍖 Satiation II (2:00)", color: "green" },
        { text: "🦘 Jump Boost II & Haste (10:00)", color: "yellow" }
      ],
      nutrition: 14,
      saturation: 16.0,
      useRemainder: "minecraft:bowl",
      onConsumeEffects: [
        {
          type: "minecraft:apply_effects",
          effects: [
            { id: "minecraft:saturation", amplifier: 1, duration: 2400, show_particles: false },
            { id: "minecraft:jump_boost", amplifier: 1, duration: 12000, show_particles: false, show_icon: true },
            { id: "minecraft:haste", amplifier: 0, duration: 12000, show_particles: false, show_icon: true }
          ]
        }
      ]
    }
  },
  {
    id: "warped_stroganoff",
    type: "crafting_shapeless",
    ingredients: ["minecraft:bowl", "minecraft:warped_fungus", "minecraft:crimson_fungus", "minecraft:cooked_beef"],
    result: {
      id: "minecraft:beetroot_soup",
      itemName: "Warped Fungus Stroganoff",
      itemColor: "dark_aqua",
      lore: [
        { text: "❤❤❤❤❤", color: "red" },
        { text: "👻 Invisibility (8:00)", color: "gray" },
        { text: "🔥 Fire Resistance (8:00)", color: "gold" }
      ],
      nutrition: 10,
      saturation: 12.0,
      useRemainder: "minecraft:bowl",
      onConsumeEffects: [
        {
          type: "minecraft:apply_effects",
          effects: [
            { id: "minecraft:regeneration", amplifier: 2, duration: 96, show_particles: false, show_icon: false },
            { id: "minecraft:invisibility", duration: 9600, show_particles: false, show_icon: true },
            { id: "minecraft:fire_resistance", duration: 9600, show_particles: false, show_icon: true }
          ]
        }
      ]
    }
  },
  {
    id: "chorus_mochi",
    type: "crafting_shapeless",
    ingredients: ["minecraft:popped_chorus_fruit", "minecraft:sugar", "minecraft:wheat"],
    result: {
      id: "minecraft:cookie",
      itemName: "Chorus Mochi",
      itemColor: "light_purple",
      lore: [
        { text: "❤❤❤", color: "red" },
        { text: "🪶 Slow Falling (2:00)", color: "white" }
      ],
      nutrition: 6,
      saturation: 7.0,
      onConsumeEffects: [
        {
          type: "minecraft:apply_effects",
          effects: [
            { id: "minecraft:slow_falling", duration: 2400, show_particles: false, show_icon: true }
          ]
        }
      ]
    }
  },

  // --------------------------------------------------------------------------
  // Category D: Feasts & Golden Delicacies (Endgame)
  // --------------------------------------------------------------------------
  {
    id: "golden_pumpkin_pie",
    type: "crafting_shaped",
    pattern: [
      " G ",
      "GPI",
      " G "
    ],
    key: {
      "G": "minecraft:gold_ingot",
      "P": "minecraft:pumpkin_pie",
      "I": "minecraft:gold_nugget"
    },
    result: {
      id: "minecraft:pumpkin_pie",
      itemName: "Golden Pumpkin Pie",
      itemColor: "gold",
      lore: [
        { text: "❤❤❤❤❤❤", color: "red" },
        { text: "💛 Absorption II (10:00)", color: "yellow" },
        { text: "🛡 Resistance II (5:00)", color: "blue" }
      ],
      nutrition: 12,
      saturation: 14.0,
      canAlwaysEat: true,
      onConsumeEffects: [
        {
          type: "minecraft:apply_effects",
          effects: [
            { id: "minecraft:absorption", amplifier: 1, duration: 12000, show_particles: false, show_icon: true },
            { id: "minecraft:resistance", amplifier: 1, duration: 6000, show_particles: false, show_icon: true },
            { id: "minecraft:regeneration", amplifier: 1, duration: 600, show_particles: false, show_icon: true }
          ]
        }
      ]
    }
  },
  {
    id: "golden_empanada",
    type: "crafting_shapeless",
    ingredients: ["minecraft:golden_apple", "minecraft:bread", "minecraft:sugar"],
    result: {
      id: "minecraft:golden_apple",
      itemName: "Golden Apple Empanada",
      itemColor: "gold",
      lore: [
        { text: "❤❤❤❤❤", color: "red" },
        { text: "❤ Regen II (0:45)", color: "#e85e8f" },
        { text: "💛 Absorption II (4:00)", color: "yellow" },
        { text: "🏃 Speed II (3:00)", color: "#37cafb" }
      ],
      nutrition: 10,
      saturation: 12.0,
      canAlwaysEat: true,
      onConsumeEffects: [
        {
          type: "minecraft:apply_effects",
          effects: [
            { id: "minecraft:regeneration", amplifier: 1, duration: 900, show_particles: false, show_icon: true },
            { id: "minecraft:absorption", amplifier: 1, duration: 4800, show_particles: false, show_icon: true },
            { id: "minecraft:speed", amplifier: 1, duration: 3600, show_particles: false, show_icon: true }
          ]
        }
      ]
    }
  },
  {
    id: "ramen_feast",
    type: "crafting_shapeless",
    ingredients: ["minecraft:bowl", "minecraft:cooked_porkchop", "minecraft:egg", "minecraft:wheat", "minecraft:dried_kelp"],
    result: {
      id: "minecraft:mushroom_stew",
      itemName: "Savory Pork Ramen Feast",
      itemColor: "gold",
      lore: [
        { text: "❤❤❤❤❤❤❤❤", color: "red" },
        { text: "⛏ Haste II (20:00)", color: "yellow" },
        { text: "🗡 Strength I (10:00)", color: "red" }
      ],
      nutrition: 16,
      saturation: 20.0,
      useRemainder: "minecraft:bowl",
      onConsumeEffects: [
        {
          type: "minecraft:apply_effects",
          effects: [
            { id: "minecraft:regeneration", amplifier: 2, duration: 240, show_particles: false, show_icon: false },
            { id: "minecraft:haste", amplifier: 1, duration: 24000, show_particles: false, show_icon: true },
            { id: "minecraft:strength", amplifier: 0, duration: 12000, show_particles: false, show_icon: true }
          ]
        }
      ]
    }
  },
  {
    id: "golden_curry",
    type: "crafting_shapeless",
    ingredients: ["minecraft:bowl", "minecraft:golden_carrot", "minecraft:cooked_beef", "minecraft:baked_potato", "minecraft:blaze_powder"],
    result: {
      id: "minecraft:rabbit_stew",
      itemName: "Golden Fiery Curry Bowl",
      itemColor: "gold",
      lore: [
        { text: "❤❤❤❤❤❤❤❤", color: "red" },
        { text: "🗡 Strength II & Speed II (15:00)", color: "gold" },
        { text: "🔥 Fire Resistance (15:00)", color: "red" }
      ],
      nutrition: 16,
      saturation: 20.0,
      useRemainder: "minecraft:bowl",
      onConsumeEffects: [
        {
          type: "minecraft:apply_effects",
          effects: [
            { id: "minecraft:regeneration", amplifier: 2, duration: 240, show_particles: false, show_icon: false },
            { id: "minecraft:strength", amplifier: 1, duration: 18000, show_particles: false, show_icon: true },
            { id: "minecraft:speed", amplifier: 1, duration: 18000, show_particles: false, show_icon: true },
            { id: "minecraft:fire_resistance", duration: 18000, show_particles: false, show_icon: true }
          ]
        }
      ]
    }
  },
  {
    id: "glow_berry_jam",
    type: "crafting_shapeless",
    ingredients: ["minecraft:glass_bottle", "minecraft:glow_berries", "minecraft:glow_berries", "minecraft:sugar"],
    result: {
      id: "minecraft:honey_bottle",
      itemName: "Glow Berry Jam",
      itemColor: "gold",
      lore: [
        { text: "❤❤❤", color: "yellow" },
        { text: "👁 Night Vision (2:00)", color: "aqua" },
        { text: "✨ Glowing (1:00)", color: "gold" }
      ],
      nutrition: 6,
      saturation: 8.0,
      useRemainder: "minecraft:glass_bottle",
      onConsumeEffects: [
        {
          type: "minecraft:apply_effects",
          effects: [
            { id: "minecraft:night_vision", duration: 2400, show_particles: false, show_icon: true },
            { id: "minecraft:glowing", duration: 1200, show_particles: false, show_icon: true }
          ]
        }
      ]
    }
  },
  {
    id: "apple_empanada",
    type: "crafting_shapeless",
    ingredients: ["minecraft:wheat", "minecraft:apple", "minecraft:sugar"],
    result: {
      id: "minecraft:bread",
      itemName: "Warm Apple Empanada",
      itemColor: "gold",
      lore: [
        { text: "❤❤❤❤", color: "yellow" },
        { text: "⚡ Speed I (1:30)", color: "aqua" },
        { text: "⛏ Haste I (1:30)", color: "yellow" }
      ],
      nutrition: 8,
      saturation: 10.0,
      onConsumeEffects: [
        {
          type: "minecraft:apply_effects",
          effects: [
            { id: "minecraft:speed", amplifier: 0, duration: 1800, show_particles: false, show_icon: true },
            { id: "minecraft:haste", amplifier: 0, duration: 1800, show_particles: false, show_icon: true }
          ]
        }
      ]
    }
  }
];
