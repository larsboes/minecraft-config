export interface CustomEnchantment {
  id: string;
  name: string;
  supportedItems: string;
  weight: number;
  maxLevel: number;
  minCost: { base: number; perLevelAboveFirst: number };
  maxCost: { base: number; perLevelAboveFirst: number };
  anvilCost: number;
  slots: string[];
  effects: Record<string, unknown>;
}

export const CUSTOM_ENCHANTMENTS: CustomEnchantment[] = [
  {
    id: "reach",
    name: "Reach",
    supportedItems: "#minecraft:enchantable/mining",
    weight: 5,
    maxLevel: 3,
    minCost: { base: 15, perLevelAboveFirst: 10 },
    maxCost: { base: 65, perLevelAboveFirst: 10 },
    anvilCost: 4,
    slots: ["mainhand"],
    effects: {
      "minecraft:attributes": [
        {
          id: "enchantments:reach_block",
          attribute: "minecraft:block_interaction_range",
          operation: "add_value",
          amount: {
            type: "minecraft:linear",
            base: 1.0,
            per_level_above_first: 1.0
          }
        },
        {
          id: "enchantments:reach_entity",
          attribute: "minecraft:entity_interaction_range",
          operation: "add_value",
          amount: {
            type: "minecraft:linear",
            base: 0.5,
            per_level_above_first: 0.5
          }
        }
      ]
    }
  },
  {
    id: "haste",
    name: "Haste",
    supportedItems: "#minecraft:enchantable/mining",
    weight: 5,
    maxLevel: 3,
    minCost: { base: 10, perLevelAboveFirst: 10 },
    maxCost: { base: 60, perLevelAboveFirst: 10 },
    anvilCost: 2,
    slots: ["mainhand"],
    effects: {
      "minecraft:attributes": [
        {
          id: "enchantments:haste",
          attribute: "minecraft:mining_efficiency",
          operation: "add_value",
          amount: {
            type: "minecraft:linear",
            base: 4.0,
            per_level_above_first: 4.0
          }
        }
      ]
    }
  },
  {
    id: "bloodrage",
    name: "Bloodrage",
    supportedItems: "#minecraft:enchantable/weapon",
    weight: 3,
    maxLevel: 3,
    minCost: { base: 20, perLevelAboveFirst: 15 },
    maxCost: { base: 70, perLevelAboveFirst: 15 },
    anvilCost: 8,
    slots: ["mainhand"],
    effects: {
      "minecraft:damage": [
        {
          effect: {
            type: "minecraft:add",
            value: {
              type: "minecraft:linear",
              base: 1.5,
              per_level_above_first: 1.5
            }
          }
        }
      ]
    }
  },
  {
    id: "riposte",
    name: "Riposte",
    supportedItems: "#minecraft:enchantable/weapon",
    weight: 2,
    maxLevel: 2,
    minCost: { base: 25, perLevelAboveFirst: 20 },
    maxCost: { base: 75, perLevelAboveFirst: 20 },
    anvilCost: 8,
    slots: ["mainhand", "offhand"],
    effects: {
      "minecraft:armor_effectiveness": [
        {
          effect: {
            type: "minecraft:add",
            value: {
              type: "minecraft:linear",
              base: 0.2,
              per_level_above_first: 0.2
            }
          }
        }
      ]
    }
  },
  {
    id: "freezing_protection",
    name: "Freezing Protection",
    supportedItems: "#minecraft:enchantable/foot_armor",
    weight: 5,
    maxLevel: 2,
    minCost: { base: 10, perLevelAboveFirst: 10 },
    maxCost: { base: 50, perLevelAboveFirst: 10 },
    anvilCost: 2,
    slots: ["feet"],
    effects: {
      "minecraft:damage_protection": [
        {
          effect: {
            type: "minecraft:add",
            value: {
              type: "minecraft:linear",
              base: 2.0,
              per_level_above_first: 2.0
            }
          }
        }
      ]
    }
  }
];
