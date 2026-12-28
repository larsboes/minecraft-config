/**
 * The pages that JEI shows for trees, pots, the sieve and the hammer: what comes out, and how likely.
 * compat/jei.rs draws them. It leaves out items of mods that are not installed.
 */
import { SOILS } from "./extras.ts";
import { CROOK_STRING, CRUSH, LEAVES, potYields, SAPLING_CHANCE, SIEVE, STICK_CHANCE, TICKS_PER_HOUR } from "./gear.ts";
import { TREES } from "./trees.ts";

interface Page {
  cat: string;
  id: string;
  /** One item for each slot, or a list to choose from. */
  in: (string | string[])[];
  out: { id: string; says: string }[];
  note?: string;
}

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
    note: `In dirt. ${soils}.`,
  }));
  const sieve = Object.entries(SIEVE).map(([input, results]) => ({
    cat: `${ns}:sieve`,
    id: `${ns}:sieve/${input.split(":")[1]}`,
    in: [input],
    out: results.map(([id, chance]) => ({ id, says: percent(chance) })),
  }));
  const hammer = CRUSH.map(([input, id]) => ({ cat: `${ns}:hammer`, id: `${ns}:hammer/${input.split(":")[1]}`, in: [input], out: [{ id, says: "" }] }));
  return [...trees, ...pots, ...sieve, ...hammer];
}

/** The names of the tabs. */
export const TITLES = { tree: "Tree Leaves", pot: "Tree Pot", sieve: "Sieve", hammer: "Hammer" };
