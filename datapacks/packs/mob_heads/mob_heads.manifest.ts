export interface MobHeadDrop {
  mob: string;
  headItem: string;
  chance: number; // e.g. 0.05 for 5%
}

export const MOB_HEADS: MobHeadDrop[] = [
  { mob: "zombie", headItem: "minecraft:zombie_head", chance: 0.05 },
  { mob: "skeleton", headItem: "minecraft:skeleton_skull", chance: 0.05 },
  { mob: "creeper", headItem: "minecraft:creeper_head", chance: 0.05 },
  { mob: "piglin", headItem: "minecraft:piglin_head", chance: 0.05 },
  { mob: "wither_skeleton", headItem: "minecraft:wither_skeleton_skull", chance: 0.10 }
];
