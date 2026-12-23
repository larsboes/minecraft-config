export interface SpecialCatch {
  id: string;
  weight: number;
}

export const OCEAN_CATCHES: SpecialCatch[] = [
  { id: "minecraft:nautilus_shell", weight: 10 },
  { id: "minecraft:heart_of_the_sea", weight: 2 },
  { id: "minecraft:prismarine_crystals", weight: 15 },
  { id: "minecraft:enchanted_book", weight: 5 }
];
