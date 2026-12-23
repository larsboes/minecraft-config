export interface ArchSite {
  id: string;
  items: { name: string; weight: number }[];
}

export const ARCH_SITES: ArchSite[] = [
  {
    id: "desert_pyramid",
    items: [
      { name: "minecraft:sniffer_egg", weight: 5 },
      { name: "minecraft:dune_armor_trim_smithing_template", weight: 10 },
      { name: "minecraft:diamond", weight: 15 },
      { name: "minecraft:emerald", weight: 20 },
      { name: "minecraft:gold_nugget", weight: 30 }
    ]
  },
  {
    id: "desert_well",
    items: [
      { name: "minecraft:arms_up_pottery_sherd", weight: 15 },
      { name: "minecraft:brewer_pottery_sherd", weight: 15 },
      { name: "minecraft:emerald", weight: 30 },
      { name: "minecraft:gold_ingot", weight: 20 }
    ]
  },
  {
    id: "trail_ruins_rare",
    items: [
      { name: "minecraft:wayfinder_armor_trim_smithing_template", weight: 15 },
      { name: "minecraft:raiser_armor_trim_smithing_template", weight: 15 },
      { name: "minecraft:music_disc_relic", weight: 10 },
      { name: "minecraft:sniffer_egg", weight: 10 }
    ]
  }
];
