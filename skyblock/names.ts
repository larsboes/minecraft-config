/**
 * Writes names.generated.json: the items in quests and guides whose name in the game does not follow from their id.
 * The names come from an instance with every mod of the pack and from the game's own language file.
 * Run it after a quest names a new item: bun names.ts <instance folder> <minecraft en_us.json>, then bun generate.ts.
 */
import { $ } from "bun";
import { sources, spelled } from "./guide.ts";
import { STEPS } from "./steps.ts";
import { OFFERS, QUESTS, TREES } from "./trees.ts";

const [instance, game] = process.argv.slice(2);
if (!instance || !game) throw new Error("Usage: bun names.ts <instance folder> <minecraft en_us.json>");
const words: Record<string, string> = await Bun.file(game).json();
for await (const mod of new Bun.Glob("horizon-*mods/*.hmod").scan({ cwd: instance, absolute: true })) {
  const files = (await $`unzip -Z1 ${mod}`.quiet().text()).split("\n").filter((name) => /^assets\/\w+\/lang\/en_us\.json$/.test(name));
  for (const file of files) Object.assign(words, JSON.parse(await $`unzip -p ${mod} ${file}`.quiet().text()));
}
/** Every item id in a table, wherever it stands. */
const ids = JSON.stringify([QUESTS, STEPS, OFFERS, TREES, [...sources("sky_trees")]]).match(/(?<=")[a-z0-9_]+:[a-z0-9_.]+(?=")/g)!;
// Our own older pots are named after their tree, and no text mentions them.
const found = [...new Set(ids)].filter((id) => !/^sky_trees:\w+(?<!tree)_pot$/.test(id)).sort().flatMap((id) => {
  const path = id.replace(":", ".");
  const name = words[`item.${path}`] ?? words[`block.${path}`];
  return name && name !== spelled(id) ? [[id, name]] : [];
});
await Bun.write(`${import.meta.dir}/names.generated.json`, `${JSON.stringify(Object.fromEntries(found), null, 2)}\n`);
console.log(`${found.length} names differ from their id.`);
