export interface LootTableEntry {
  path: string; // e.g. "minecraft/loot_table/chests/desert_well.json"
  content: Record<string, unknown>;
}

export const LOOT_TABLES: LootTableEntry[] = [
  // 1. Shulker Guaranteed 2 Shells Drop
  {
    path: "minecraft/loot_table/entities/shulker.json",
    content: {
      type: "minecraft:entity",
      pools: [
        {
          rolls: 1,
          entries: [
            {
              type: "minecraft:item",
              name: "minecraft:shulker_shell",
              modifier: {
                type: "minecraft:set_count",
                count: {
                  type: "minecraft:uniform",
                  min: 2,
                  max: 2
                }
              }
            }
          ]
        }
      ]
    }
  },

  // 2. Elder Guardian Trident & Heart of the Sea Drop
  {
    path: "minecraft/loot_table/entities/elder_guardian.json",
    content: {
      type: "minecraft:entity",
      pools: [
        {
          rolls: 1,
          entries: [
            {
              type: "minecraft:item",
              name: "minecraft:wet_sponge"
            }
          ]
        },
        {
          rolls: 1,
          entries: [
            {
              type: "minecraft:item",
              name: "minecraft:heart_of_the_sea"
            }
          ]
        },
        {
          rolls: 1,
          entries: [
            {
              type: "minecraft:item",
              name: "minecraft:trident"
            }
          ]
        }
      ]
    }
  },

  // 3. Desert Well Treasure Loot
  {
    path: "minecraft/loot_table/chests/desert_well.json",
    content: {
      type: "minecraft:chest",
      pools: [
        {
          rolls: {
            type: "minecraft:uniform",
            min: 2,
            max: 4
          },
          entries: [
            {
              type: "minecraft:item",
              name: "minecraft:emerald",
              weight: 5
            },
            {
              type: "minecraft:item",
              name: "minecraft:gold_ingot",
              weight: 5
            },
            {
              type: "minecraft:item",
              name: "minecraft:diamond",
              weight: 2
            },
            {
              type: "minecraft:item",
              name: "minecraft:golden_apple",
              weight: 3
            }
          ]
        }
      ]
    }
  },

  // 4. Enhanced Jungle Temple Chests
  {
    path: "minecraft/loot_table/chests/jungle_temple.json",
    content: {
      type: "minecraft:chest",
      pools: [
        {
          rolls: {
            type: "minecraft:uniform",
            min: 3,
            max: 6
          },
          entries: [
            {
              type: "minecraft:item",
              name: "minecraft:diamond",
              weight: 4
            },
            {
              type: "minecraft:item",
              name: "minecraft:emerald",
              weight: 5
            },
            {
              type: "minecraft:item",
              name: "minecraft:gold_ingot",
              weight: 10
            },
            {
              type: "minecraft:item",
              name: "minecraft:breeze_rod",
              weight: 3
            },
            {
              type: "minecraft:item",
              name: "minecraft:enchanted_golden_apple",
              weight: 1
            }
          ]
        }
      ]
    }
  }
];
