/**
 * Emits the Quest Book: a dialog that lists the quests of trees.ts and pays their rewards.
 *
 * State is one score per player and quest, `sq.<id>`: unset is open, then READY, then CLAIMED. The quest's
 * advancement sets READY. Nothing runs between two uses: the mod's `/quests` command calls a function in do/.
 * Quest ids name the advancement and the score of each player. Never rename one.
 */
import { named } from "./guide.ts";
import { CHAPTERS, QUESTS, type Quest } from "./trees.ts";

const READY = 1;
const CLAIMED = 2;
const WIDTH = 300;
const CALC = "sq.calc";

type Emit = (path: string, content: string | object) => Promise<unknown>;

const T = (text: string, color = "white", extra: object = {}) => ({ text, color, ...extra });
const score = (q: Quest) => `@s sq.${q.id}`;
const rewardText = (q: Quest) => [`${q.xp} XP`, ...q.reward.map(([item, n]) => `${n} × ${named(item)}`)].join(", ");
const run = (page = "") => ({ type: "minecraft:run_command", command: `/quests${page && ` ${page}`}` });
const OPEN = T("[Open the Quest Book]", "green", { click_event: { action: "run_command", command: "/quests" } });

/** In the text, because buttons stand below all quests of a chapter. */
const claim = (q: Quest) => T("[Claim]", "aqua", { underlined: true, click_event: { action: "run_command", command: `/quests ${q.id}` } });

/** What the advancement runs when the quest is done. */
export const questDone = (sky: string, q: Quest) => `${sky}:quests/done/${q.id}`;

export async function questBook(sky: string, emit: Emit) {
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
  const openRow = (q: Quest, lead = "") =>
    row(q, ["", T(lead, "aqua"), T(`${q.title}\n`, "yellow"), T(`${q.how}\n`, "gray"), T("Reward: ", "gold"), T(rewardText(q))]);

  // A dialog has no scores, and a function cannot name one that is not on disk. So the page is built in storage.
  await fn("show", ["$dialog show @s $(d)"]);
  const SHOW = `${call("show")} with storage ${VIEW}`;

  await fn("load", [`scoreboard objectives add ${CALC} dummy`, ...QUESTS.map((q) => `scoreboard objectives add sq.${q.id} dummy`)]);
  await fn("sync", [
    "# Done without a score: the quest was finished before the book existed.",
    ...QUESTS.map((q) =>
      `execute if entity @s[advancements={${sky}:${q.id}=true}] unless score ${score(q)} matches 1.. run scoreboard players set ${score(q)} ${q.paidBefore ? CLAIMED : READY}`),
  ]);
  for (const q of QUESTS) {
    await fn(`done/${q.id}`, [
      `execute if score ${score(q)} matches 1.. run return 0`,
      `scoreboard players set ${score(q)} ${READY}`,
      `tellraw @s ${JSON.stringify([T("Quest done: ", "gold"), T(q.title, "yellow"), T(`. Reward: ${rewardText(q)}. `, "gray"), OPEN])}`,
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
    for (const q of quests) await fn(`do/${q.id}`, [call("sync"), call(`claim/${q.id}`), call(`do/c_${c.id}`)]);
  }
  await fn("next", [
    ...QUESTS.map((q) => `execute unless score ${score(q)} matches 1.. run return run ${add("body", openRow(q, "Next: "))}`),
    add("body", text(T("You finished every quest. Well done!", "green"))),
  ]);
  const ready = QUESTS.map((q) => `execute if score ${score(q)} matches ${READY} run return run ${add("actions", button(T("Claim all rewards", "green"), "all"))}`);
  await fn("claim_button", ready);
  await fn("total", [`$${add("body", text(["", T("$(done)", "yellow"), T(` of ${QUESTS.length} quests done`, "gray")]))}`]);
  await fn("do/main", [
    call("sync"),
    begin("Quest Book"),
    `scoreboard players set #done ${CALC} 0`,
    call("next"),
    call("claim_button"),
    ...chapters,
    `execute store result storage ${VIEW} a.done int 1 run scoreboard players get #done ${CALC}`,
    `${call("total")} with storage ${VIEW} a`,
    SHOW,
  ]);

  // The Quick Actions key (G) opens this one.
  await emit(`${sky}/dialog/quick.json`, {
    type: "minecraft:multi_action",
    title: T("Skyblock", "gold"),
    columns: 1,
    pause: false,
    body: [text(["", ...[
      ["Hold C", "mine all connected blocks, with a crook all leaves"], ["Hold Z", "zoom"], ["Crouch again and again", "grow plants nearby"],
      ["R and U over an item", "recipes and uses"], ["Option + click in a chest", "move all stacks of an item"],
    ].flatMap(([key, does]) => [T(key, "yellow"), T(`: ${does}\n`, "gray")])])],
    actions: [button(T("Quest Book", "green"), "main")],
  });
  await emit("minecraft/tags/dialog/quick_actions.json", { values: [`${sky}:quick`] });
}
