/**
 * Emits the quests of trees.ts: one achievement each, the reward to claim, and the goal at the top of the screen.
 * mapTable() hands the same quests, with their steps, to the Quest Map in mod/src/map.rs.
 *
 * State is one score per player and quest, `sq.<id>`: unset is open, then READY, then CLAIMED. The quest's
 * advancement sets READY. Nothing runs between two uses: the mod calls claim/ and pick/ when the player clicks.
 * A hidden advancement in had/ remembers each item a step asks for. The first open step is the goal, shown in a boss bar.
 * Quest ids name the advancement and the score of each player. Never rename one.
 */
import { named, sources } from "./guide.ts";
import { STEPS, type Step } from "./steps.ts";
import { CHAPTERS, OFFERS, QUESTS, TREES, coins, type Quest } from "./trees.ts";

/** Optional quests wait until the way to the last block is done. */
export const isSide = (q: Quest) => q.side ?? CHAPTERS.find((c) => c.id === q.chapter)!.side ?? false;
const GOALS = [...QUESTS.filter((q) => !isSide(q)), ...QUESTS.filter(isSide)];

const READY = 1;
const CLAIMED = 2;
const CALC = "sq.calc";

/** The number a score uses for a quest. */
const number = (q: Quest) => QUESTS.indexOf(q) + 1;
const T = (text: string, color = "white", extra: object = {}) => ({ text, color, ...extra });
const score = (q: Quest) => `@s sq.${q.id}`;
export const rewardText = (q: Quest) => {
  const items = q.reward.map(([item, n]) => `${n} × ${named(item)}`);
  return [`${q.xp} XP`, `${coins(q)} ${coins(q) === 1 ? "coin" : "coins"}`, ...(q.choose ? [items.join(" or ")] : items)].join(", ");
};
const link = (words: string, color: string, command: string) => T(words, color, { underlined: true, click_event: { action: "run_command", command } });

/** What the advancement runs when the quest is done. */
export const questDone = (sky: string, q: Quest) => `${sky}:quests/done/${q.id}`;

const had = (s: Step) => (s.own ?? s.when ?? s.items[0]).replace(":", "/");
/** What finishes a step. */
const criterion = (s: Step) =>
  s.own ? { trigger: "minecraft:impossible" } : s.when ? { trigger: s.when } : { trigger: "minecraft:inventory_changed", conditions: { items: [{ items: s.items }] } };
/** What finishes a quest: its last step, or every one. */
export const criteria = (q: Quest) =>
  q.all ? Object.fromEntries(STEPS[q.id].map((s) => [had(s).replace("/", "_"), criterion(s)])) : { has: criterion(STEPS[q.id].at(-1)!) };
/** The player's own choice of goal, by its place in QUESTS. */
const PICKED = "sq.goal";
const HIDDEN = "sq.bar";
const COINS = "sq.coins";

/** A guide must not ask for a tree before the ones it is made of. */
function checkOrder(quests: Quest[]) {
  const grown = new Set<string>(["oak"]);
  const got = new Set<string>();
  for (const q of quests) {
    if (!STEPS[q.id]) throw new Error(`steps.ts has no steps for ${q.id}`);
    const bare = STEPS[q.id].find((s) => s.does.startsWith("Craft ") && !s.tip);
    if (bare) throw new Error(`${q.id}: "${bare.does}" does not say what it takes`);
    for (const { tree, items } of STEPS[q.id]) {
      items.forEach((item) => got.add(item));
      if (!tree) continue;
      const { from, ring } = TREES.find((t) => t.id === tree)!;
      const metal = /^\w+:(\w+)_ingot$|^mekanism:ingot_(\w+)$/.exec(ring);
      const drops = metal && `raw_${metal[1] ?? metal[2]}`;
      const source = TREES.find((t) => t.drop === ring || (drops && t.drop.endsWith(`:${drops}`)));
      const needs = [from.split(":")[1].replace("_sapling", ""), ...(source && source.id !== tree && !got.has(ring) ? [source.id] : [])];
      // The chest holds the first dirt saplings.
      const missing = needs.filter((id) => id !== "dirt" && !grown.has(id));
      if (missing.length) throw new Error(`${q.id}: the ${tree} tree comes before ${missing.join(", ")}`);
      grown.add(tree);
    }
  }
  const lost = TREES.filter((t) => !grown.has(t.id) && t.id !== "dirt");
  if (quests === QUESTS && lost.length) throw new Error(`No quest leads to these trees: ${lost.map((t) => t.id).join(", ")}`);
}

/**
 * The place of each quest on its chapter's page, in steps: a tree from left to right.
 * Quests that hang on another chapter and lead nowhere fill a grid below the trees.
 */
function places(): Map<string, [number, number]> {
  const at = new Map<string, [number, number]>();
  for (const { id } of CHAPTERS) {
    const quests = QUESTS.filter((q) => q.chapter === id);
    const after = (q: Quest) => quests.filter((c) => c.parent === q.id);
    let row = 0;
    const put = (q: Quest, x: number): number => {
      const rows = after(q).map((c) => put(c, x + 1));
      const y = rows.length ? (rows[0] + rows.at(-1)!) / 2 : row++;
      at.set(q.id, [x, y]);
      return y;
    };
    const roots = quests.filter((q) => !quests.some((p) => p.id === q.parent));
    roots.filter((q) => after(q).length).forEach((q) => put(q, 0));
    const wide = Math.max(3, ...[...at].filter(([q]) => quests.some((c) => c.id === q)).map(([, [x]]) => x + 1));
    roots.filter((q) => !after(q).length).forEach((q, n) => at.set(q.id, [n % wide, row + Math.floor(n / wide)]));
  }
  return at;
}

/** The Rust tables of the Quest Map. */
export function mapTable(ns: string): string {
  const s = JSON.stringify;
  const at = places();
  const real = (n: number) => (Number.isInteger(n) ? `${n}.0` : `${n}`);
  const list = (name: string, type: string, rows: string[]) => `pub const ${name}: [${type}; ${rows.length}] = [\n${rows.map((r) => `    ${r},\n`).join("")}];\n`;
  return [
    "// Written by skyblock/generate.ts from trees.ts, steps.ts and guide.ts.\n",
    list("CHAPTERS", "Chapter", CHAPTERS.map((c) => `Chapter { title: ${s(c.title)}, item: ${s(c.item)}, side: ${c.side ?? false} }`)),
    list("QUESTS", "Quest", QUESTS.map((q) =>
      `Quest { id: ${s(q.id)}, parent: ${s(q.parent)}, side: ${isSide(q)}, all: ${q.all ?? false}, chapter: ${CHAPTERS.findIndex((c) => c.id === q.chapter)}, item: ${s(q.item)}, title: ${s(q.title)}, how: ${s(q.how)}, at: [${at.get(q.id)!.map(real).join(", ")}], big: ${QUESTS.filter((c) => c.parent === q.id).length > 2 || (q.all ?? false)}, xp: ${q.xp}, coins: ${coins(q)}, choose: ${q.choose ?? false}, reward: &[${q.reward.map(([item, n]) => `(${s(item)}, ${n})`).join(", ")}], learn: &[${(q.learn ?? []).map((l) => s(l)).join(", ")}], steps: &[${
        STEPS[q.id].map((x) => `Step { item: ${s(x.items[0])}, had: ${s(had(x))}, does: ${s(x.does)}, tip: ${s(x.tip ?? "")} }`).join(", ")}] }`)),
    list("OFFERS", "Offer", OFFERS.map((o) => `Offer { id: ${s(o.id)}, item: ${s(o.item)}, name: ${s(o.name ?? "")}, count: ${o.count}, price: ${o.price}, after: ${s(o.after ?? "")} }`)),
    "/// Where an item comes from and what it is for.\n",
    list("SOURCES", "(&str, &str)", [...sources(ns)].map(([id, lines]) => `(${s(id)}, ${s(lines.join("\n"))})`)),
  ].join("");
}

type Emit = (path: string, content: string | object) => Promise<unknown>;

export async function questBook(sky: string, emit: Emit) {
  checkOrder(QUESTS);
  // Someone who ignores every optional quest must get there too.
  checkOrder(QUESTS.filter((q) => !isSide(q)));
  const fn = (path: string, lines: string[]) => emit(`${sky}/function/quests/${path}.mcfunction`, lines.join("\n"));
  const call = (path: string) => `function ${sky}:quests/${path}`;
  const has = (s: Step) => `@s[advancements={${sky}:had/${had(s)}=true}]`;

  await fn("load", [
    `scoreboard objectives add ${CALC} dummy`,
    `scoreboard objectives add ${PICKED} dummy`,
    `scoreboard objectives add ${HIDDEN} dummy`,
    `scoreboard objectives add ${COINS} dummy "Coins"`,
    `bossbar add ${sky}:goal ""`,
    `bossbar set ${sky}:goal color green`,
    ...QUESTS.map((q) => `scoreboard objectives add sq.${q.id} dummy`),
  ]);
  await fn("sync", [
    "# Done without a score: the quest was finished before the book existed.",
    ...QUESTS.map((q) =>
      `execute if entity @s[advancements={${sky}:${q.id}=true}] unless score ${score(q)} matches 1.. run scoreboard players set ${score(q)} ${q.paidBefore ? CLAIMED : READY}`),
    `execute unless score @s ${COINS} matches 0.. run ${call("first_coins")}`,
  ]);
  // Rewards that were claimed before there were coins count too.
  await fn("first_coins", [
    `scoreboard players set @s ${COINS} 0`,
    ...QUESTS.map((q) => `execute if score ${score(q)} matches ${CLAIMED} run scoreboard players add @s ${COINS} ${coins(q)}`),
  ]);
  for (const o of OFFERS) {
    if (o.after && !QUESTS.some((q) => q.id === o.after)) throw new Error(`The offer ${o.id} waits for an unknown quest: ${o.after}`);
    await fn(`buy/${o.id}`, [
      ...(o.after ? [`execute unless score @s sq.${o.after} matches 1.. run return 0`] : []),
      `execute unless score @s ${COINS} matches ${o.price}.. run return 0`,
      `scoreboard players remove @s ${COINS} ${o.price}`,
      `give @s ${o.item}${o.extra ?? ""} ${o.count}`,
      "playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 1.4",
    ]);
  }
  for (const q of QUESTS) {
    const steps = STEPS[q.id];
    await fn(`done/${q.id}`, [
      `execute if score ${score(q)} matches 1.. run return 0`,
      `scoreboard players set ${score(q)} ${READY}`,
      call(`had/${q.id}`),
      call("goal"),
      `tellraw @s ${JSON.stringify([T("Quest done: ", "gold"), T(q.title, "yellow"), T(`. Reward: ${rewardText(q)}. `, "gray"),
        link(q.choose ? "[Choose]" : "[Claim]", "aqua", `/quests ${q.id}`), T(" "), link("[Quest Map]", "green", "/quests")])}`,
    ]);
    const claim = (path: string, items: Quest["reward"]) =>
      fn(`claim/${path}`, [
        `execute unless score ${score(q)} matches ${READY} run return 0`,
        `scoreboard players set ${score(q)} ${CLAIMED}`,
        `experience add @s ${q.xp} points`,
        `scoreboard players add @s ${COINS} ${coins(q)}`,
        ...items.map(([item, n]) => `give @s ${item} ${n}`),
        "playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2",
      ]);
    // With a choice there is one function for each item, and none for the quest itself.
    if (q.choose) for (const [n, gift] of q.reward.entries()) await claim(`${q.id}/${n}`, [gift]);
    else await claim(q.id, q.reward);
    await fn(`pick/${q.id}`, [`scoreboard players set @s ${PICKED} ${number(q)}`, call("goal")]);
    await fn(`had/${q.id}`, steps.map((s) => `advancement grant @s only ${sky}:had/${had(s)}`));
    // The last line that runs wins, so the first open step comes last.
    await fn(`bar/${q.id}`, [
      `bossbar set ${sky}:goal max ${steps.length}`,
      `scoreboard players set #have ${CALC} 0`,
      ...steps.map((s) => `execute if entity ${has(s)} run scoreboard players add #have ${CALC} 1`),
      `execute store result bossbar ${sky}:goal value run scoreboard players get #have ${CALC}`,
      ...steps.toReversed().map((s) => `execute unless entity ${has(s)} run bossbar set ${sky}:goal name ${JSON.stringify(["", T(`${q.title}: `, "yellow"), T(s.does)])}`),
    ]);
  }
  await fn("claim_all", QUESTS.filter((q) => !q.choose).map((q) => call(`claim/${q.id}`)));
  // #goal: the picked quest while it is open, else the first open one, else 0.
  await fn("find", [
    `scoreboard players set #goal ${CALC} 0`,
    ...QUESTS.map((q) => `execute if score @s ${PICKED} matches ${number(q)} unless score ${score(q)} matches 1.. run return run scoreboard players set #goal ${CALC} ${number(q)}`),
    ...GOALS.map((q) => `execute unless score ${score(q)} matches 1.. run return run scoreboard players set #goal ${CALC} ${number(q)}`),
  ]);
  await fn("goal", [
    `bossbar set ${sky}:goal players`,
    call("find"),
    `execute if score @s ${HIDDEN} matches 1 run return 0`,
    `execute if score #goal ${CALC} matches 0 run return 0`,
    ...QUESTS.map((q) => `execute if score #goal ${CALC} matches ${number(q)} run ${call(`bar/${q.id}`)}`),
    `bossbar set ${sky}:goal players @s`,
  ]);
  await fn("toggle_bar", [
    `execute store success score #off ${CALC} if score @s ${HIDDEN} matches 1`,
    `execute if score #off ${CALC} matches 0 run scoreboard players set @s ${HIDDEN} 1`,
    `execute if score #off ${CALC} matches 1 run scoreboard players set @s ${HIDDEN} 0`,
    call("goal"),
  ]);

  const items = new Map(QUESTS.flatMap((q) => STEPS[q.id]).map((s) => [had(s), s]));
  for (const [name, s] of items) {
    await emit(`${sky}/advancement/had/${name}.json`, {
      criteria: { has: criterion(s) },
      rewards: { function: `${sky}:quests/goal` },
    });
  }
  // Once per player and version of the list: catch up with a world that is older than the steps.
  await emit(`${sky}/advancement/hello_${items.size}.json`, { criteria: { joined: { trigger: "minecraft:tick" } }, rewards: { function: `${sky}:quests/hello` } });
  await fn("hello", [
    call("sync"),
    ...QUESTS.map((q) => `execute if score ${score(q)} matches 1.. run ${call(`had/${q.id}`)}`),
    // The picked goal is a place in the list, and the list has changed.
    `scoreboard players reset @s ${PICKED}`,
    ...[...items].filter(([, s]) => !s.when && !s.own).flatMap(([name, s]) => s.items.map((item) => `execute if items entity @s container.* ${item} run advancement grant @s only ${sky}:had/${name}`)),
    call("goal"),
  ]);

  // The Quick Actions key (G) opens this one.
  await emit(`${sky}/dialog/quick.json`, {
    type: "minecraft:multi_action",
    title: T("Skyblock", "gold"),
    columns: 1,
    pause: false,
    body: [{ type: "minecraft:plain_message", width: 300, contents: ["", ...[
      ["H", "Quest Map with all steps, recipes, rewards and the shop"],
      ["Hold C", "mine all connected blocks, with a crook all leaves"], ["Hold Z", "zoom"], ["Crouch again and again", "grow plants nearby"],
      ["Right-click a ripe crop or tall cane", "harvest it, also with bone meal"],
      ["Middle-click in a chest or your inventory", "sort it"], ["Sneak + right-click with empty hands", "carry a chest or an animal"],
      ["R and U over an item", "recipes and uses"], ["Option + click in a chest", "move all stacks of an item"],
    ].flatMap(([key, does]) => [T(key, "yellow"), T(`: ${does}\n`, "gray")])] }],
    actions: [{ label: T("Quest Map", "green"), width: 300, action: { type: "minecraft:run_command", command: "/quests" } }],
  });
  await emit("minecraft/tags/dialog/quick_actions.json", { values: [`${sky}:quick`] });
}
