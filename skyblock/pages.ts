/**
 * The pages that JEI shows for trees, pots, the sieve and the hammer: what comes out, and how likely.
 * AE2 keeps the recipes of its inscriber and charger in code, so they are listed here too.
 * compat/jei.rs draws them. It leaves out items of mods that are not installed.
 */
import { SOILS } from "./extras.ts";
import { HEAT, lavaRate, MELTS, STONES, CROOK_STRING, CRUSH, LEAVES, potYields, SAPLING_CHANCE, SIEVE, STICK_CHANCE, TICKS_PER_HOUR, FOOD_BONUS, LEVEL_BONUS } from "./gear.ts";
import { TREES } from "./trees.ts";

interface Page {
  cat: string;
  id: string;
  /** One item for each slot, or a list to choose from. */
  in: (string | string[])[];
  out: { id: string; says: string }[];
  note?: string;
}

const PRESSES = [["logic", "minecraft:gold_ingot"], ["calculation", "ae2:certus_quartz_crystal"], ["engineering", "minecraft:diamond"]];
/** From `inscriber.rs` of AE2: the result, then the slots from top to bottom without the empty ones. */
const INSCRIBER: [id: string, ...parts: string[]][] = [
  ...PRESSES.map(([name, metal]): [string, ...string[]] => [`ae2:printed_${name}_processor`, `ae2:${name}_processor_press`, metal]),
  ["ae2:printed_silicon", "ae2:silicon_press", "ae2:silicon"],
  ...PRESSES.map(([name]): [string, ...string[]] => [`ae2:${name}_processor`, `ae2:printed_${name}_processor`, "minecraft:redstone", "ae2:printed_silicon"]),
  ...[...PRESSES.map(([name]) => `ae2:${name}_processor_press`), "ae2:silicon_press"].map((press): [string, ...string[]] => [press, press, "minecraft:iron_block"]),
  ["ae2:certus_quartz_dust", "ae2:certus_quartz_crystal"],
  ["ae2:fluix_dust", "ae2:fluix_crystal"],
  ["ae2:ender_dust", "minecraft:ender_pearl"],
  ["ae2:sky_dust", "ae2:sky_stone_block"],
];
/** From `crystal_processing.rs` of AE2. */
const CHARGER = [["ae2:charged_certus_quartz_crystal", "ae2:certus_quartz_crystal"], ["ae2:meteorite_compass", "minecraft:compass"]];

const round = (n: number) => (n >= 10 ? Math.round(n) : Number(n.toFixed(1)));
const percent = (chance: number) => `${Number((chance * 100).toFixed(1))} %`;
/** The ingot of a raw metal, so that a search for it finds the tree. */
function smelted(raw: string) {
  const [, mod, metal] = /^(\w+):raw_(\w+)$/.exec(raw) ?? [];
  if (!metal) return [];
  return [{ id: mod === "minecraft" ? `minecraft:${metal}_ingot` : `${mod}:ingot_${metal}`, says: "smelt" }];
}

export function pages(ns: string): Page[] {
  const trees = TREES.map((tree) => {
    const each = LEAVES * tree.chance;
    return {
      cat: `${ns}:tree`,
      id: `${ns}:tree/${tree.id}`,
      in: [`${ns}:${tree.id}_sapling`],
      out: [
        { id: tree.drop, says: percent(tree.chance) },
        { id: `${ns}:${tree.id}_sapling`, says: percent(SAPLING_CHANCE[0]) },
        { id: "minecraft:stick", says: percent(STICK_CHANCE[0]) },
        { id: "minecraft:string", says: percent(CROOK_STRING) },
        ...smelted(tree.drop),
      ],
      note: `For each leaf. One tree gives about ${round(each)}, with a crook ${round(2 * each)}. String needs a crook.`,
    };
  });
  const soils = SOILS.map((soil) => `${soil.name.replace(" Pot", "")}: ${soil.speed} times`).join(", ");
  const pots = TREES.map((tree) => ({
    cat: `${ns}:pot`,
    id: `${ns}:pot/${tree.id}`,
    in: [`${ns}:${tree.id}_sapling`, ["minecraft:dirt", ...SOILS.map((soil) => `${ns}:${soil.id}`)]],
    out: [...potYields(tree).map(([id, count]) => ({ id, says: `${round(count * TICKS_PER_HOUR)}/h` })), ...smelted(tree.drop)],
    note: `One tree in dirt. ${soils}. A level adds ${LEVEL_BONUS / 10}, fertilizer ${FOOD_BONUS / 10}.`,
  }));
  const sieve = Object.entries(SIEVE).map(([input, results]) => ({
    cat: `${ns}:sieve`,
    id: `${ns}:sieve/${input.split(":")[1]}`,
    in: [input],
    out: results.map(([id, chance]) => ({ id, says: percent(chance) })),
  }));
  const hammer = CRUSH.map(([input, id]) => ({ cat: `${ns}:hammer`, id: `${ns}:hammer/${input.split(":")[1]}`, in: [input], out: [{ id, says: "" }] }));
  const inscriber = INSCRIBER.map(([id, ...parts]) => ({
    cat: `${ns}:inscriber`,
    id: `${ns}:inscriber/${id.split(":")[1]}${parts[1] === "minecraft:iron_block" ? "_copy" : ""}`,
    in: parts,
    out: [{ id, says: "" }],
    note: parts[1] === "minecraft:iron_block" ? "Copies the press. You keep the old one." : parts[0].endsWith("_press") ? "Press on top, material in the middle. You keep the press." : undefined,
  }));
  const charger = CHARGER.map(([id, input]) => ({ cat: `${ns}:charger`, id: `${ns}:charger/${id.split(":")[1]}`, in: [input], out: [{ id, says: "" }] }));
  const crucible = MELTS.map((input) => ({
    cat: `${ns}:crucible`,
    id: `${ns}:crucible/${input.split(":")[1]}`,
    in: [input],
    out: [{ id: "minecraft:lava_bucket", says: `1 for ${STONES}` }],
    note: `Buckets in an hour, by what is below. ${HEAT.map((h) => `${h.name}: ${lavaRate(h.stones)}`).join(", ")}.`,
  }));
  return [...crucible, ...trees, ...pots, ...sieve, ...hammer, ...inscriber, ...charger];
}

/** The names of the tabs that no block names. */
export const TITLES = { water: "Drop into Water", tree: "Tree Leaves", pot: "Tree Pot", sieve: "Sieve", hammer: "Hammer" };
