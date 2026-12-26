/**
 * Emits the Quest Book: a dialog that lists the quests of trees.ts and pays their rewards.
 *
 * State is one score per player and quest, `sq.<id>`: unset is open, then READY, then CLAIMED. The quest's
 * advancement sets READY. Nothing runs between two uses: the mod's `/quests` command calls a function in do/.
 * A hidden advancement in had/ remembers each item a step asks for. The first open step is the goal, shown in a boss bar.
 * Quest ids name the advancement and the score of each player. Never rename one.
 */
import { named } from "./guide.ts";
import { STEPS, type Step } from "./steps.ts";
import { CHAPTERS, QUESTS, TREES, type Quest } from "./trees.ts";

const READY = 1;
const CLAIMED = 2;
const WIDTH = 300;
const CALC = "sq.calc";

const had = (s: Step) => s.items[0].replace(":", "/");
/** The player's own choice of goal, by its place in QUESTS. */
const PICKED = "sq.goal";
const HIDDEN = "sq.bar";

/** A guide must not ask for a tree before the ones it is made of. */
function checkOrder() {
  const grown = new Set<string>(["oak"]);
  const got = new Set<string>();
  for (const q of QUESTS) {
    if (!STEPS[q.id]) throw new Error(`steps.ts has no steps for ${q.id}`);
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
}

type Emit = (path: string, content: string | object) => Promise<unknown>;

/** The number a score uses for a quest. */
const number = (q: Quest) => QUESTS.indexOf(q) + 1;
const T = (text: string, color = "white", extra: object = {}) => ({ text, color, ...extra });
const score = (q: Quest) => `@s sq.${q.id}`;
export const rewardText = (q: Quest) => [`${q.xp} XP`, ...q.reward.map(([item, n]) => `${n} × ${named(item)}`)].join(", ");
const run = (page = "") => ({ type: "minecraft:run_command", command: `/quests${page && ` ${page}`}` });
const OPEN = T("[Open the Quest Book]", "green", { click_event: { action: "run_command", command: "/quests" } });

/** In the text, because buttons stand below all quests of a chapter. */
const claim = (q: Quest) => T("[Claim]", "aqua", { underlined: true, click_event: { action: "run_command", command: `/quests ${q.id}` } });

/** What the advancement runs when the quest is done. */
export const questDone = (sky: string, q: Quest) => `${sky}:quests/done/${q.id}`;

export async function questBook(sky: string, emit: Emit) {
  checkOrder();
  const VIEW = `${sky}:quests`;
  const fn = (path: string, lines: string[]) => emit(`${sky}/function/quests/${path}.mcfunction`, lines.join("\n"));
  const call = (path: string) => `function ${sky}:quests/${path}`;
  const begin = (title: string) =>
    `data modify storage ${VIEW} d set value ${JSON.stringify({
      type: "minecraft:multi_action", title: T(title, "gold"), columns: 1, pause: false, body: [], actions: [],
    })}`;
  const add = (list: "body" | "actions", part: object) => `data modify storage ${VIEW} d.${list} append value ${JSON.stringify(part)}`;
  const text = (contents: unknown) => ({ type: "minecraft:plain_message", contents, width: WIDTH });
  const button = (label: unknown, page: string, tooltip?: string) => ({
    label, width: WIDTH, action: run(page), ...(tooltip ? { tooltip: T(tooltip, "gray") } : {}),
  });
  /** The quest's item with its text beside it. */
  const row = (q: Quest, contents: unknown) => ({
    type: "minecraft:item", item: { id: q.item }, show_decorations: false, description: { contents, width: WIDTH - 40 },
  });
  const link = (words: string, color: string, page: string) => T(words, color, { underlined: true, click_event: { action: "run_command", command: `/quests ${page}` } });
  const openRow = (q: Quest) =>
    row(q, ["", T(q.title, "yellow"), T("  "), link("[Steps]", "aqua", `q_${q.id}`), T(`\n${q.how}\n`, "gray"), T("Reward: ", "gold"), T(rewardText(q))]);
  const has = (s: Step) => `@s[advancements={${sky}:had/${had(s)}=true}]`;
  const line = (s: Step, done: boolean) =>
    done ? T(`\n✔ ${s.does}`, "dark_green") : ["", T(`\n○ ${s.does}`, "white"), ...(s.tip ? [T(`\n   ${s.tip}`, "gray")] : [])];

  // A dialog has no scores, and a function cannot name one that is not on disk. So the page is built in storage.
  await fn("show", ["$dialog show @s $(d)"]);
  const SHOW = `${call("show")} with storage ${VIEW}`;

  await fn("load", [`scoreboard objectives add ${CALC} dummy`, 
    `scoreboard objectives add ${PICKED} dummy`,
    `scoreboard objectives add ${HIDDEN} dummy`,
    `bossbar add ${sky}:goal ""`,
    `bossbar set ${sky}:goal color green`,
    ...QUESTS.map((q) => `scoreboard objectives add sq.${q.id} dummy`),
  ]);
  await fn("sync", [
    "# Done without a score: the quest was finished before the book existed.",
    ...QUESTS.map((q) =>
      `execute if entity @s[advancements={${sky}:${q.id}=true}] unless score ${score(q)} matches 1.. run scoreboard players set ${score(q)} ${q.paidBefore ? CLAIMED : READY}`),
  ]);
  for (const q of QUESTS) {
    await fn(`done/${q.id}`, [
      `execute if score ${score(q)} matches 1.. run return 0`,
      `scoreboard players set ${score(q)} ${READY}`,
      call(`had/${q.id}`),
      call("goal"),
      `tellraw @s ${JSON.stringify([T("Quest done: ", "gold"), T(q.title, "yellow"), T(`. Reward: ${rewardText(q)}. `, "gray"), claim(q), T(" "), OPEN])}`,
    ]);
    await fn(`claim/${q.id}`, [
      `execute unless score ${score(q)} matches ${READY} run return 0`,
      `scoreboard players set ${score(q)} ${CLAIMED}`,
      `experience add @s ${q.xp} points`,
      ...q.reward.map(([item, n]) => `give @s ${item} ${n}`),
      "playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2",
    ]);
  }
  await fn("do/all", [call("sync"), ...QUESTS.map((q) => call(`claim/${q.id}`)), call("do/main")]);

  const chapters: string[] = [];
  for (const c of CHAPTERS) {
    const quests = QUESTS.filter((q) => q.chapter === c.id);
    const count = (holder: string, range: string) => [
      `scoreboard players set ${holder} ${CALC} 0`,
      ...quests.map((q) => `execute if score ${score(q)} matches ${range} run scoreboard players add ${holder} ${CALC} 1`),
      `execute store result storage ${VIEW} a.${holder.slice(1)} int 1 run scoreboard players get ${holder} ${CALC}`,
    ];
    const label = (mark: object) => ["", T(`${c.title}  `), T(`$(n)/${quests.length}`, "yellow"), mark];
    const tip = quests.map((q) => q.title).join(", ");
    await fn(`part/${c.id}`, [`$${add("actions", button(label(T("")), `c_${c.id}`, tip))}`]);
    await fn(`part/${c.id}_ready`, [`$${add("actions", button(label(T("  $(r) to claim", "green")), `c_${c.id}`, tip))}`]);
    chapters.push(
      ...count("#n", "1.."), ...count("#r", String(READY)),
      `scoreboard players operation #done ${CALC} += #n ${CALC}`,
      `execute if score #r ${CALC} matches 0 run ${call(`part/${c.id}`)} with storage ${VIEW} a`,
      `execute if score #r ${CALC} matches 1.. run ${call(`part/${c.id}_ready`)} with storage ${VIEW} a`,
    );
    await fn(`do/c_${c.id}`, [
      call("sync"),
      begin(c.title),
      ...quests.flatMap((q) => [
        `execute unless score ${score(q)} matches 1.. run ${add("body", openRow(q))}`,
        `execute if score ${score(q)} matches ${READY} run ${add("body", row(q, ["", T(`${q.title}  `, "green"), claim(q), T("\nReward: ", "gold"), T(rewardText(q))]))}`,
        `execute if score ${score(q)} matches ${CLAIMED} run ${add("body", row(q, ["", T(q.title, "gray"), T("  ✔ reward claimed", "dark_green")]))}`,
      ]),
      add("actions", button(T("‹ All chapters", "aqua"), "main")),
      SHOW,
    ]);
    for (const q of quests) {
      await fn(`do/q_${q.id}`, [
        call("sync"),
        call("find"),
        begin(q.title),
        call(`page/${q.id}`),
        `execute unless score #goal ${CALC} matches ${number(q)} unless score ${score(q)} matches 1.. run ${add("actions", button(T("Make this my goal", "green"), `g_${q.id}`))}`,
        add("actions", button(T(`‹ ${c.title}`, "aqua"), `c_${c.id}`)),
        add("actions", button(T("‹ Quest Book", "aqua"), "main")),
        SHOW,
      ]);
      await fn(`do/g_${q.id}`, [`scoreboard players set @s ${PICKED} ${number(q)}`, call("goal"), call("do/main")]);
    }
    for (const q of quests) await fn(`do/${q.id}`, [call("sync"), call(`claim/${q.id}`), call(`do/c_${c.id}`)]);
  }
  await fn("next", [
    call("find"),
    ...QUESTS.map((q) => `execute if score #goal ${CALC} matches ${number(q)} run return run ${call(`page/${q.id}`)}`),
    add("body", text(T("You finished every quest. Well done!", "green"))),
  ]);
  // #goal: the picked quest while it is open, else the first open one, else 0.
  await fn("find", [
    `scoreboard players set #goal ${CALC} 0`,
    ...QUESTS.map((q) => `execute if score @s ${PICKED} matches ${number(q)} unless score ${score(q)} matches 1.. run return run scoreboard players set #goal ${CALC} ${number(q)}`),
    ...QUESTS.map((q) => `execute unless score ${score(q)} matches 1.. run return run scoreboard players set #goal ${CALC} ${number(q)}`),
  ]);
  await fn("goal", [
    `bossbar set ${sky}:goal players`,
    `execute if score @s ${HIDDEN} matches 1 run return 0`,
    call("find"),
    `execute if score #goal ${CALC} matches 0 run return 0`,
    ...QUESTS.map((q) => `execute if score #goal ${CALC} matches ${number(q)} run ${call(`bar/${q.id}`)}`),
    `bossbar set ${sky}:goal players @s`,
  ]);
  for (const q of QUESTS) {
    const steps = STEPS[q.id];
    await fn(`had/${q.id}`, steps.map((s) => `advancement grant @s only ${sky}:had/${had(s)}`));
    await fn(`page/${q.id}`, [
      add("body", row(q, ["", T(`${q.title}\n`, "yellow"), T(q.how, "gray")])),
      add("body", text([""])),
      ...steps.flatMap((s) => {
        const append = (done: boolean) => `run data modify storage ${VIEW} d.body[-1].contents append value ${JSON.stringify(line(s, done))}`;
        return [`execute if entity ${has(s)} ${append(true)}`, `execute unless entity ${has(s)} ${append(false)}`];
      }),
      add("body", text(["", T("Reward: ", "gold"), T(rewardText(q))])),
      `execute if score ${score(q)} matches ${READY} run ${add("body", text(claim(q)))}`,
    ]);
    // The last line that runs wins, so the first open step comes last.
    await fn(`bar/${q.id}`, [
      `bossbar set ${sky}:goal max ${steps.length}`,
      `scoreboard players set #have ${CALC} 0`,
      ...steps.map((s) => `execute if entity ${has(s)} run scoreboard players add #have ${CALC} 1`),
      `execute store result bossbar ${sky}:goal value run scoreboard players get #have ${CALC}`,
      ...steps.toReversed().map((s) => `execute unless entity ${has(s)} run bossbar set ${sky}:goal name ${JSON.stringify(["", T(`${q.title}: `, "yellow"), T(s.does)])}`),
    ]);
  }
  const items = new Map(QUESTS.flatMap((q) => STEPS[q.id]).map((s) => [had(s), s]));
  for (const [name, s] of items) {
    await emit(`${sky}/advancement/had/${name}.json`, {
      criteria: { has: { trigger: "minecraft:inventory_changed", conditions: { items: [{ items: s.items }] } } },
      rewards: { function: `${sky}:quests/goal` },
    });
  }
  // Once per player: catch up with a world that is older than the steps.
  await emit(`${sky}/advancement/hello.json`, { criteria: { joined: { trigger: "minecraft:tick" } }, rewards: { function: `${sky}:quests/hello` } });
  await fn("hello", [
    call("sync"),
    ...QUESTS.map((q) => `execute if score ${score(q)} matches 1.. run ${call(`had/${q.id}`)}`),
    ...[...items].flatMap(([name, s]) => s.items.map((item) => `execute if items entity @s container.* ${item} run advancement grant @s only ${sky}:had/${name}`)),
    call("goal"),
  ]);
  await fn("do/bar", [
    `execute store success score #off ${CALC} if score @s ${HIDDEN} matches 1`,
    `execute if score #off ${CALC} matches 0 run scoreboard players set @s ${HIDDEN} 1`,
    `execute if score #off ${CALC} matches 1 run scoreboard players set @s ${HIDDEN} 0`,
    call("goal"),
    call("do/main"),
  ]);
  const ready = QUESTS.map((q) => `execute if score ${score(q)} matches ${READY} run return run ${add("actions", button(T("Claim all rewards", "green"), "all"))}`);
  await fn("claim_button", ready);
  await fn("total", [`$${add("body", text(["", T("$(done)", "yellow"), T(` of ${QUESTS.length} quests done. `, "gray"), { keybind: "key.advancements", color: "yellow" }, T(" shows them as a map, in the Skyblock Tech tab", "gray")]))}`]);
  await fn("do/main", [
    call("sync"),
    begin("Quest Book"),
    `scoreboard players set #done ${CALC} 0`,
    call("next"),
    call("claim_button"),
    ...chapters,
    `execute store result storage ${VIEW} a.done int 1 run scoreboard players get #done ${CALC}`,
    `${call("total")} with storage ${VIEW} a`,
    add("actions", button(T("Goal on screen: on or off", "gray"), "bar")),
    SHOW,
  ]);

  // The Quick Actions key (G) opens this one.
  await emit(`${sky}/dialog/quick.json`, {
    type: "minecraft:multi_action",
    title: T("Skyblock", "gold"),
    columns: 1,
    pause: false,
    body: [text(["", ...[
      ["Hold C", "mine all connected blocks, with a crook all leaves"], ["Hold Z", "zoom"], ["Crouch again and again", "grow plants nearby"], ["Right-click a ripe crop", "harvest and replant it, also with bone meal"],
      ["R and U over an item", "recipes and uses"], ["Option + click in a chest", "move all stacks of an item"],
    ].flatMap(([key, does]) => [T(key, "yellow"), T(`: ${does}\n`, "gray")])])],
    actions: [button(T("Quest Book", "green"), "main")],
  });
  await emit("minecraft/tags/dialog/quick_actions.json", { values: [`${sky}:quick`] });
}
