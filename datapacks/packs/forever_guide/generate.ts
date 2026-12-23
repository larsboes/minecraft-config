#!/usr/bin/env bun
/**
 * Emits the Forever Quest Book: an advancement tab, and a dialog book with rewards to claim.
 *
 * Run: bun generate.ts
 *
 * State: one score per player and quest, `quests.<id>` (STATE below). An advancement completes the
 * quest and its reward function sets the score to `ready`. The claim sets `claimed` before it pays.
 *
 * Before the claims, the advancement paid at once and set no score. So a finished advancement
 * without a score was paid by the old pack, and `migrate` marks it claimed. Two rules keep that
 * true: every advancement keeps its id and its criterion name CRITERION (the game drops the
 * progress of a renamed one), and only the reward function sets `ready`.
 */
import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta, every } from "../../lib/datapack.ts";
import { ITEM_TABLE, SPRITES } from "../../lib/items.generated.ts";
import { CHAPTERS, QUESTS, VILLAGE_REACH, type Quest } from "./quests.manifest.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);
const NS = "forever_guide";
const CRITERION = "completed";

/** The trigger objective, and what each value asks for. */
const MENU = "quests";
const ASK = { main: 1, claimAll: 2, chapterBase: 10, claimBase: 100 } as const;
/** Unset: open. */
const STATE = { ready: 1, claimed: 2 } as const;
const CALC = "quests.calc";
const VIEW = `${NS}:view`;
const ARG = `${NS}:arg`;
/** Ticks between two looks at the trigger. */
const TRIGGER_TICKS = 4;
const WIDTH = 310;

const NAMES = Object.fromEntries(ITEM_TABLE.map(([item, name]) => [item, name]));
const T = (text: string, color = "white", extra: object = {}) => ({ text, color, ...extra });
const icon = (item: string) => {
  const sprite = SPRITES[item];
  if (!sprite) throw new Error(`No sprite for ${item}: run bun tools/item-table.ts`);
  return { object: "atlas", sprite };
};
const state = (q: Quest) => `quests.${q.id}`;
const adv = (q: Quest) => `${NS}:${q.id}`;
const rewardText = (q: Quest) =>
  [`${q.reward.xp} XP`, ...(q.reward.items ?? []).map(([item, n]) => {
    if (!NAMES[item]) throw new Error(`Unknown reward item ${item}`);
    return `${n} × ${NAMES[item]}`;
  })].join(", ");
const fn = (path: string, lines: string[]) => emit(`${NS}/function/${path}.mcfunction`, lines.join("\n"));
const call = (path: string) => `function ${NS}:${path}`;
const ask = (value: number) => `/trigger ${MENU} set ${value}`;
const OPEN_LINK = T("[Open the Quest Book]", "green", { click_event: { action: "run_command", command: ask(ASK.main) } });

await writeFile(
  join(ROOT, "pack.mcmeta"),
  `${JSON.stringify(createPackMeta("Forever Quest Book — five chapters of quests with rewards to claim"), null, 2)}\n`,
);
await clean();

// ----------------------------------------------------------- advancements --

await emit(`${NS}/advancement/root.json`, {
  display: {
    icon: { id: "minecraft:compass" },
    title: { text: "Forever Quest Book" },
    description: { text: "Open the Quest Book from the inventory or with G to claim your rewards." },
    background: "minecraft:gui/advancements/backgrounds/adventure",
    frame: "task",
    show_toast: false,
    announce_to_chat: false,
  },
  criteria: { joined: { trigger: "minecraft:tick" } },
});
for (const q of QUESTS) {
  await emit(`${NS}/advancement/${q.id}.json`, {
    parent: `${NS}:${q.parent}`,
    display: {
      icon: { id: `minecraft:${q.icon}` },
      title: { text: q.title },
      description: { text: `${q.how}\nReward: ${rewardText(q)}` },
      frame: q.frame ?? "task",
      show_toast: true,
      announce_to_chat: false,
    },
    // The `players` loop grants a quest without a trigger.
    criteria: { [CRITERION]: "trigger" in q.done ? q.done : { trigger: "minecraft:impossible" } },
    rewards: { function: `${NS}:done/${q.id}` },
  });
  await fn(`done/${q.id}`, [
    `execute if score @s ${state(q)} matches 1.. run return 0`,
    `scoreboard players set @s ${state(q)} ${STATE.ready}`,
    `tellraw @s ${JSON.stringify([
      T("Quest done: ", "gold"), T(q.title, "yellow"), T(`. Reward: ${rewardText(q)}. `, "gray"), OPEN_LINK,
    ])}`,
  ]);
}

// ------------------------------------------------------------------ loops --

const checks = QUESTS.flatMap((q) => ("trigger" in q.done ? [] : [{ q, done: q.done }]));
const objectives = checks.flatMap(({ done }) => ("objective" in done ? [`${done.objective} ${done.criterion}`] : []));

await emit("minecraft/tags/function/load.json", { values: [`${NS}:load`] });
await fn("load", [
  `scoreboard objectives add ${MENU} trigger`,
  `scoreboard objectives add ${CALC} dummy`,
  "scoreboard objectives add quests.migrated dummy",
  ...QUESTS.map((q) => `scoreboard objectives add ${state(q)} dummy`),
  ...objectives.map((o) => `scoreboard objectives add ${o}`),
  every(`${NS}:asked`, TRIGGER_TICKS),
  every(`${NS}:players`, 20),
]);
await fn("asked", [
  every(`${NS}:asked`, TRIGGER_TICKS),
  `execute as @a[scores={${MENU}=1..}] at @s run ${call("trigger")}`,
]);
await fn("trigger", [
  call("menu"),
  `scoreboard players set @s ${MENU} 0`,
  `scoreboard players enable @s ${MENU}`,
]);
await fn("players", [
  every(`${NS}:players`, 20),
  `scoreboard players enable @a ${MENU}`,
  `execute as @a unless score @s quests.migrated matches 1 run ${call("migrate")}`,
  ...checks.map(({ q, done }) => {
    const open = `advancements={${adv(q)}=false}`;
    const grant = `run advancement grant @s only ${adv(q)}`;
    return "objective" in done
      ? `execute as @a[${open},scores={${done.objective}=1..}] ${grant}`
      : `execute as @a[${open},gamemode=!spectator] at @s if entity @e[type=minecraft:marker,tag=vl.village,scores={vl.level=${done.villageLevel}..},distance=..${VILLAGE_REACH}] ${grant}`;
  }),
]);
await fn("migrate", [
  "# Finished without a score: the old pack paid it when it was finished.",
  ...QUESTS.map((q) =>
    `execute if entity @s[advancements={${adv(q)}=true}] unless score @s ${state(q)} matches 1.. run scoreboard players set @s ${state(q)} ${STATE.claimed}`),
  "scoreboard players set @s quests.migrated 1",
  call("count/all"),
  `execute if score #done ${CALC} matches 1.. run tellraw @s ${JSON.stringify([
    T("The Quest Book is new. ", "gold"),
    T("Quests you finished before are marked as claimed: you already got their rewards. ", "gray"), OPEN_LINK,
  ])}`,
]);

// ----------------------------------------------------------------- claims --

await fn("menu", [
  `execute if score @s ${MENU} matches ${ASK.main} run return run ${call("view/main")}`,
  ...CHAPTERS.map((c, i) => `execute if score @s ${MENU} matches ${ASK.chapterBase + i} run return run ${call(`view/chapter/${c.id}`)}`),
  `execute if entity @s[gamemode=spectator] run return run title @s actionbar ${JSON.stringify(T("Leave Spectator mode to claim rewards.", "red"))}`,
  `execute if score @s ${MENU} matches ${ASK.claimAll} run return run ${call("claim_all")}`,
  ...QUESTS.map((q, i) => `execute if score @s ${MENU} matches ${ASK.claimBase + i} run return run ${call(`claim_one/${q.id}`)}`),
]);
await fn("claim_all", [...QUESTS.map((q) => call(`claim/${q.id}`)), call("view/main")]);
for (const c of CHAPTERS) for (const q of c.quests) {
  await fn(`claim_one/${q.id}`, [call(`claim/${q.id}`), call(`view/chapter/${c.id}`)]);
  await fn(`claim/${q.id}`, [
    `execute unless score @s ${state(q)} matches ${STATE.ready} run return 0`,
    `scoreboard players set @s ${state(q)} ${STATE.claimed}`,
    `experience add @s ${q.reward.xp} points`,
    ...(q.reward.items ?? []).map(([item, n]) => `give @s minecraft:${item} ${n}`),
    `tellraw @s ${JSON.stringify([T("Reward claimed: ", "gold"), T(q.title, "yellow"), T(` (${rewardText(q)})`, "gray")])}`,
    "playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2",
  ]);
}

// --------------------------------------------------------------- the book --
//
// Built in storage and shown through a macro: Horizon refuses a dialog id in a function and
// resolves no scores in a dialog (datapacks/README.md, Horizon differences).

const snbt = JSON.stringify;
const begin = (title: unknown) =>
  `data modify storage ${VIEW} d set value ${snbt({
    type: "minecraft:multi_action", title, columns: 1, pause: false, can_close_with_escape: true, body: [], actions: [],
  })}`;
const add = (list: "body" | "actions", part: unknown) => `data modify storage ${VIEW} d.${list} append value ${snbt(part)}`;
const msg = (contents: unknown) => ({ type: "minecraft:plain_message", contents, width: WIDTH });
const button = (label: unknown, value: number, tooltip?: string) => ({
  label, width: WIDTH, action: { type: "minecraft:run_command", command: ask(value) },
  ...(tooltip ? { tooltip: T(tooltip, "gray") } : {}),
});
const toArg = (key: string, holder: string) => `execute store result storage ${ARG} ${key} int 1 run scoreboard players get ${holder} ${CALC}`;
const setArg = (key: string, value: string) => `data modify storage ${ARG} ${key} set value ${snbt(value)}`;
/** A part with $(arg) placeholders: emits part/<name> and returns the line that calls it. */
async function addMacro(name: string, list: "body" | "actions", part: unknown) {
  await fn(`part/${name}`, [`$${add(list, part)}`]);
  return `${call(`part/${name}`)} with storage ${ARG}`;
}
await fn("view/show", ["$dialog show @s $(d)"]);
const SHOW = `${call("view/show")} with storage ${VIEW}`;

// #cdone and #cready: the player's finished quests of a chapter, and those with a waiting reward.
for (const c of CHAPTERS) {
  await fn(`count/${c.id}`, [
    `scoreboard players set #cdone ${CALC} 0`,
    `scoreboard players set #cready ${CALC} 0`,
    ...c.quests.flatMap((q) => [
      `execute if score @s ${state(q)} matches 1.. run scoreboard players add #cdone ${CALC} 1`,
      `execute if score @s ${state(q)} matches ${STATE.ready} run scoreboard players add #cready ${CALC} 1`,
    ]),
    `scoreboard players operation #done ${CALC} += #cdone ${CALC}`,
    `scoreboard players operation #ready ${CALC} += #cready ${CALC}`,
  ]);
}
await fn("count/all", [
  `scoreboard players set #done ${CALC} 0`,
  `scoreboard players set #ready ${CALC} 0`,
  ...CHAPTERS.map((c) => call(`count/${c.id}`)),
]);

const openRow = (q: Quest, lead: unknown[] = []) => msg([
  "", ...lead, icon(q.icon), T(` ${q.title}\n`, "yellow"), T(`${q.how}\n`, "gray"), T("Reward: ", "gold"), T(rewardText(q)),
]);

await fn("view/next", [
  ...QUESTS.map((q) => `execute unless score @s ${state(q)} matches 1.. run return run ${add("body", openRow(q, [T("Next: ", "aqua")]))}`),
  add("body", msg(T("You finished every quest. Well done!", "green"))),
]);

const chapterButtons: string[] = [];
for (const [i, c] of CHAPTERS.entries()) {
  chapterButtons.push(
    call(`count/${c.id}`),
    toArg("n", "#cdone"),
    setArg("mark", " "),
    `execute if score #cready ${CALC} matches 1.. run ${setArg("mark", "  Reward waiting!")}`,
    `execute if score #cready ${CALC} matches 0 if score #cdone ${CALC} matches ${c.quests.length} run ${setArg("mark", "  ✔")}`,
    await addMacro(`chapter/${c.id}`, "actions", button(
      ["", icon(c.icon), T(` ${c.title}  `), T(`$(n)/${c.quests.length}`, "yellow"), T("$(mark)", "green")],
      ASK.chapterBase + i, c.quests.map((q) => q.title).join(", "),
    )),
  );
}
await fn("view/main", [
  begin(["", icon("written_book"), T(" Quest Book", "gold")]),
  call("count/all"),
  toArg("done", "#done"),
  toArg("ready", "#ready"),
  await addMacro("progress", "body", msg(["", T("$(done)", "yellow"), T(` of ${QUESTS.length} quests done`, "gray")])),
  call("view/next"),
  `execute if score #ready ${CALC} matches 1.. run ${await addMacro("claim_all", "actions",
    button(T("Claim all rewards ($(ready))", "green"), ASK.claimAll, "Puts every waiting reward into your inventory."))}`,
  ...chapterButtons,
  SHOW,
]);

for (const c of CHAPTERS) {
  await fn(`view/chapter/${c.id}`, [
    begin(["", icon(c.icon), T(` ${c.title}`, "gold")]),
    ...c.quests.flatMap((q) => {
      const mine = `score @s ${state(q)} matches`;
      return [
        `execute unless ${mine} 1.. run ${add("body", openRow(q))}`,
        `execute if ${mine} ${STATE.ready} run ${add("body", msg([
          "", icon(q.icon), T(` ${q.title}  done\n`, "green"), T("Reward: ", "gold"), T(rewardText(q)),
        ]))}`,
        `execute if ${mine} ${STATE.claimed} run ${add("body", msg(["", icon(q.icon), T(` ${q.title}`, "gray"), T("  ✔ reward claimed", "dark_green")]))}`,
        `execute if ${mine} ${STATE.ready} run ${add("actions", button(
          T(`Claim: ${q.title}`, "green"), ASK.claimBase + QUESTS.indexOf(q), rewardText(q)))}`,
      ];
    }),
    add("actions", button(T("‹ All chapters", "aqua"), ASK.main)),
    SHOW,
  ]);
}

console.log(`Generated the Quest Book: ${QUESTS.length} quests in ${CHAPTERS.length} chapters.`);
