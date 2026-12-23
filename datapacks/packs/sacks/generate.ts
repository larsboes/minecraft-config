#!/usr/bin/env bun
/**
 * Emits the whole `data/` tree of the sacks pack from sacks.manifest.ts (v2).
 *
 * Run: bun generate.ts. `data/` is generated but committed, so installing never
 * requires running this first. Design: docs/sacks.md.
 *
 * Menus are inline dialogs shown by macro functions, not files in data/<ns>/dialog/.
 * The macro puts literal numbers into the dialog, so every client shows the counts
 * (Horizon does not resolve score components in dialogs), and nothing depends on the
 * dialog registry, which Horizon checks before data-pack dialogs exist.
 */

import { mkdir, rm, writeFile } from "node:fs/promises";
import { dirname, join } from "node:path";
import { createPackMeta, every } from "../../lib/datapack.ts";
import { ITEM_TABLE, SPRITES } from "../../lib/items.generated.ts";
import {
  ALL, BASE_CAPACITY, CAPACITY_ICON, SACK_ICON, type Cost, FUELS, type Material, VAULT_GROUPS, VAULT_ICON, ALIASES, HELD_RESERVE, MAGNET_RADIUS, HANDS_TICKS, MAX_TIER, NS, PAGES,
  REFILL_BELOW, SMELTS, TIER2_COST, TIER3_COST, TIER_FACTOR, UPGRADES, V1_SACKS, WITHDRAW_AMOUNTS,
} from "./sacks.manifest.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const DATA = join(ROOT, "data");
const HEADER = "# generated from sacks.manifest.ts - do not edit";

await rm(DATA, { recursive: true, force: true });
await writeFile(
  join(ROOT, "pack.mcmeta"),
  JSON.stringify(createPackMeta("Sacks — one sack collects raw materials, with upgrades and a menu."), null, 2) + "\n",
);

const written: string[] = [];
async function emit(relPath: string, body: string | string[]) {
  const text = Array.isArray(body) ? body.join("\n") : body;
  const full = join(DATA, relPath);
  await mkdir(dirname(full), { recursive: true });
  await writeFile(full, text.endsWith("\n") ? text : `${text}\n`);
  written.push(relPath);
}
/** A view only builds a dialog; for a sacks.quiet caller (the Sack UI mod) it does nothing. */
const QUIET_RETURN = `execute if entity @s[tag=${NS}.quiet] run return 0`;
const fn = (name: string, lines: string[]) =>
  emit(`${NS}/function/${name}.mcfunction`, [HEADER, ...(name.startsWith("view/") ? [QUIET_RETURN] : []), ...lines]);
const json = (o: unknown) => JSON.stringify(o, null, 2);

// ------------------------------------------------------------------ names --

const CALC = `${NS}.calc`;
const store = (id: string) => `sack.${id}`;
const keep = (id: string) => `sack.k_${id}`;
const owned = (upgrade: string) => `sack.u_${upgrade}`;
const mc = (item: string) => `minecraft:${item}`;
const isMaterial = new Set(ALL.map(({ mat }) => mat.item));
const matByItem = new Map(ALL.map(({ mat }) => [mat.item, mat]));

/** sack.menu codes. detailBase is the capacity page; detailBase + 1 + i is unlock i. */
const MENU = { main: 1, upgrades: 2, deposit: 3, vault: 4, import: 5, loadouts: 6, gear: 7, find: 8, importNear: 9, pageBase: 10, detailBase: 30, vaultBase: 60, loadoutBase: 70, findBase: 100, gearBase: 1000 } as const;
/** Hotbar loadout sets; menu codes loadoutBase + 1 .. + LOADOUTS. */
const LOADOUTS = 4;
const BUY_CAPACITY = 1;
const buyCode = (ui: number) => ui + 2;
/** sack.withdraw: (material index + 1) * 10 opens its page, + 1..3 takes an amount. */
const wBase = (gi: number) => (gi + 1) * 10;
/** sack.withdraw offset that puts what the player carries of a material back in the sack. */
const PUT_BACK = WITHDRAW_AMOUNTS.length + 1;

/**
 * Everything the sack can hold, one index per entry: the materials first (collected on pickup,
 * index = position in ALL, so their withdraw codes stay), then every other item as a vault entry.
 */
/** Variant words: a group lists every kind together (all concrete, then all wool), each kind by variant. */
const VARIANT = /^(white|light_gray|gray|black|brown|red|orange|yellow|lime|green|cyan|light_blue|blue|purple|magenta|pink|oak|spruce|birch|jungle|acacia|dark_oak|pale_oak|mangrove|cherry|bamboo|crimson|warped|stripped)_/;
const kindOf = (item: string): string => (VARIANT.test(item) ? kindOf(item.replace(VARIANT, "")) : item);
const byKind = ([a]: [string, ...unknown[]], [b]: [string, ...unknown[]]) =>
  kindOf(a).localeCompare(kindOf(b)) || a.localeCompare(b);
type Entry = {
  gi: number; id: string; item: string; label: string; color: string;
  back: number; backLabel: string; collect: boolean; vaultGroup?: number;
};
const ENTRIES: Entry[] = [
  ...ALL.map(({ page, mat }, gi) => ({
    gi, id: mat.id, item: mat.item, label: mat.label, color: page.color,
    back: 10 + PAGES.indexOf(page), backLabel: page.label, collect: true,
  })),
  ...ITEM_TABLE.filter(([item]) => !isMaterial.has(item) && !(item in ALIASES)).sort(byKind).map(([item, label, , tags], k) => {
    const gk = VAULT_GROUPS.findIndex((g) => g.match(item, tags));
    return {
      gi: ALL.length + k, id: item, item, label, color: VAULT_GROUPS[gk].color,
      back: 60 + gk, backLabel: VAULT_GROUPS[gk].label, collect: false, vaultGroup: gk,
    };
  }),
];
if (new Set(ENTRIES.map((e) => e.id)).size !== ENTRIES.length) throw new Error("Two sack entries share an id");
const groupEntries = (gk: number) => ENTRIES.filter((e) => e.vaultGroup === gk);
const sumIds = (holder: string, entries: Entry[]) => [
  `scoreboard players set ${holder} ${CALC} 0`,
  ...entries.map((e) => `scoreboard players operation ${holder} ${CALC} += @s ${store(e.id)}`),
];
const VAULT_ENTRIES = ENTRIES.filter((e) => e.vaultGroup !== undefined);

const SACK_ITEM = mc("bundle");
const SACK_COMPONENTS = {
  "minecraft:item_name": { text: "Sack", italic: false, color: "gold" },
  "minecraft:custom_data": { sack: "universal" },
  "minecraft:lore": [
    { text: "Collects raw materials as you pick them up.", italic: false, color: "gray" },
    { text: "Right-click in hand to open the menu.", italic: false, color: "gold" },
    { text: "/trigger sack.menu", italic: false, color: "dark_gray" },
  ],
};
const SACK_IDS = ["universal"];
const BUNDLES = ["bundle", "gray_bundle", "brown_bundle", "green_bundle", "yellow_bundle"].map(mc);

const capAt = (tier: number) => BASE_CAPACITY * TIER_FACTOR ** (tier - 1);

const VIEW = `${NS}:view`;
const ARG = `${NS}:arg`;

/** A text component. */
const T = (text: string, color = "white", extra: object = {}) => ({ text, color, ...extra });
/** An item drawn inline in text, from the blocks atlas (sprites from tools/item-table.ts). */
function icon(item: string) {
  const sprite = SPRITES[item];
  if (!sprite) throw new Error(`No sprite for ${item}: run bun tools/item-table.ts`);
  return { object: "atlas", sprite };
}
const score = (name: string, objective: string, color: string) => ({ score: { name, objective }, color });
/** A placeholder that a macro fills with a list or compound, not a string: written unquoted. */
const RAW = (key: string) => `$RAW(${key})`;
/** JSON is valid SNBT; RAW placeholders lose their quotes. */
const snbt = (value: unknown) => JSON.stringify(value).replace(/"\$RAW\((\w+)\)"/g, "$($1)");
const actionbar = (parts: unknown[]) => snbt(["", ...parts]);
const argSet = (key: string, value: string) => `data modify storage ${ARG} ${key} set value ${JSON.stringify(value)}`;
const runTrigger = (objective: string, value: number) => ({
  type: "minecraft:run_command",
  command: `/trigger ${objective} set ${value}`,
});

// ------------------------------------------------------------- shared helpers --

await fn("take", [`$execute store result score #got ${CALC} run clear @s $(item) $(n)`]);
await fn("give", [`$give @s $(item) $(n)`]);
await fn("set_cap", [
  ...Array.from({ length: MAX_TIER }, (_, i) =>
    `execute if score @s sack.tier matches ${i + 1} run scoreboard players set @s sack.cap ${capAt(i + 1)}`),
]);
await emit(`${NS}/tags/item/materials.json`, json({ values: ALL.map(({ mat }) => mc(mat.item)) }));

// ------------------------------------------------------------- per material --

for (const [gi, { page, mat }] of ALL.entries()) {
  await emit(
    `${NS}/advancement/collect/${mat.id}.json`,
    json({
      criteria: {
        picked_up: { trigger: "minecraft:inventory_changed", conditions: { items: [{ items: mc(mat.item) }] } },
      },
      rewards: { function: `${NS}:collect/${mat.id}` },
    }),
  );

  const smelt = SMELTS.find((s) => s.raw === mat.item);
  // Bank everything above the reserve, up to the capacity. The reserve is what the
  // player kept on purpose (withdrawn, sack.k_*) or one stack while it is in a hand.
  await fn(`collect/${mat.id}`, [
    `advancement revoke @s only ${NS}:collect/${mat.id}`,
    `execute unless score @s sack.tier matches 1.. run return 0`,
    // Auto-store off stops the pickup only. Store everything and Put back set #asked.
    `execute if score @s sack.auto_off matches 1 unless score #asked ${CALC} matches 1 run return 0`,
    ...(page.unlock ? [`execute unless score @s ${owned(page.unlock)} matches 1 run return 0`] : []),
    `execute store result score #have ${CALC} run clear @s ${mc(mat.item)} 0`,
    `execute if score #have ${CALC} < @s ${keep(mat.id)} run scoreboard players operation @s ${keep(mat.id)} = #have ${CALC}`,
    `scoreboard players operation #keep ${CALC} = @s ${keep(mat.id)}`,
    `execute if items entity @s weapon.* ${mc(mat.item)} run scoreboard players operation #keep ${CALC} > #reserve ${CALC}`,
    `scoreboard players operation #bank ${CALC} = #have ${CALC}`,
    `scoreboard players operation #bank ${CALC} -= #keep ${CALC}`,
    `execute if score #bank ${CALC} matches ..0 run return 0`,
    `scoreboard players operation #space ${CALC} = @s sack.cap`,
    `scoreboard players operation #space ${CALC} -= @s ${store(mat.id)}`,
    `execute if score #space ${CALC} matches ..0 run return run title @s actionbar ${actionbar([T("Sack full: ", "gold"), icon(mat.item), T(` ${mat.label}`, "white"), T(". Upgrades raise the capacity.", "gray")])}`,
    `scoreboard players operation #bank ${CALC} < #space ${CALC}`,
    `data modify storage ${NS}:tmp item set value "${mc(mat.item)}"`,
    `execute store result storage ${NS}:tmp n int 1 run scoreboard players get #bank ${CALC}`,
    `function ${NS}:take with storage ${NS}:tmp`,
    `scoreboard players operation @s ${store(mat.id)} += #got ${CALC}`,
    `execute unless score @s sack.ab_hold matches 1.. run title @s actionbar ${actionbar([T("+", "green"), score("#got", CALC, "green"), T(" "), icon(mat.item), T(` ${mat.label}`, "white"), T(" to the sack  ", "gray"), score("@s", store(mat.id), "yellow")])}`,
    ...(smelt ? [`execute if score @s ${owned("smelter")} matches 1 run function ${NS}:smelt/${smelt.raw}`] : []),
  ]);

  // Refill the held stack from the sack while building. `give` fires the collect
  // advancement, but the material is in a hand, so the reserve keeps it.
  await fn(`refill/${mat.id}`, [
    `execute store result score #have ${CALC} run clear @s ${mc(mat.item)} 0`,
    `execute if score #have ${CALC} matches ${REFILL_BELOW}.. run return 0`,
    `execute unless score @s ${store(mat.id)} matches 1.. run return 0`,
    `scoreboard players operation #n ${CALC} = #reserve ${CALC}`,
    `scoreboard players operation #n ${CALC} -= #have ${CALC}`,
    `scoreboard players operation #n ${CALC} < @s ${store(mat.id)}`,
    `scoreboard players operation @s ${store(mat.id)} -= #n ${CALC}`,
    `data modify storage ${NS}:tmp item set value "${mc(mat.item)}"`,
    `execute store result storage ${NS}:tmp n int 1 run scoreboard players get #n ${CALC}`,
    `function ${NS}:give with storage ${NS}:tmp`,
  ]);

}

// ---------------------------------------------------------------- smelter --

for (const { raw, ingot } of SMELTS) {
  const r = store(matByItem.get(raw)!.id);
  const g = store(matByItem.get(ingot)!.id);
  await fn(`smelt/${raw}`, [
    `scoreboard players set #fuel ${CALC} 0`,
    ...FUELS.map((f) => `scoreboard players operation #fuel ${CALC} += @s ${store(f)}`),
    `scoreboard players operation #can ${CALC} = #fuel ${CALC}`,
    `scoreboard players operation #can ${CALC} *= #8 ${CALC}`,
    `scoreboard players operation #can ${CALC} < @s ${r}`,
    `scoreboard players operation #room ${CALC} = @s sack.cap`,
    `scoreboard players operation #room ${CALC} -= @s ${g}`,
    `scoreboard players operation #can ${CALC} < #room ${CALC}`,
    `execute if score #can ${CALC} matches ..0 run return 0`,
    `scoreboard players operation @s ${r} -= #can ${CALC}`,
    `scoreboard players operation @s ${g} += #can ${CALC}`,
    `scoreboard players operation #burn ${CALC} = #can ${CALC}`,
    `scoreboard players add #burn ${CALC} 7`,
    `scoreboard players operation #burn ${CALC} /= #8 ${CALC}`,
    ...FUELS.flatMap((f) => [
      `scoreboard players operation #from ${CALC} = #burn ${CALC}`,
      `scoreboard players operation #from ${CALC} < @s ${store(f)}`,
      `scoreboard players operation @s ${store(f)} -= #from ${CALC}`,
      `scoreboard players operation #burn ${CALC} -= #from ${CALC}`,
    ]),
  ]);
}

// ---------------------------------------------------------------- payments --

/**
 * Check a list of costs times #mult, without taking anything. Leaves #short at 1 when the
 * player lacks something, and writes per-cost display values to `sacks:arg`: h<i> (have,
 * at most the need), n<i> (need), col<i> (green or red) and st<i> (" ✔" when enough).
 * Materials count what is in the sack plus the inventory.
 */
function checkLines(costs: Cost[]): string[] {
  const lines = [`scoreboard players set #short ${CALC} 0`, `scoreboard players set #met ${CALC} 0`];
  costs.forEach((cost, i) => {
    const need = `#need${i}`;
    const have = `#have${i}`;
    lines.push(
      `scoreboard players set ${need} ${CALC} ${cost.count}`,
      `scoreboard players operation ${need} ${CALC} *= #mult ${CALC}`,
      `execute store result score ${have} ${CALC} run clear @s ${mc(cost.item)} 0`,
      ...(isMaterial.has(cost.item)
        ? [`scoreboard players operation ${have} ${CALC} += @s ${store(matByItem.get(cost.item)!.id)}`] : []),
      `execute store result storage ${ARG} n${i} int 1 run scoreboard players get ${need} ${CALC}`,
      `scoreboard players operation #show ${CALC} = ${have} ${CALC}`,
      `scoreboard players operation #show ${CALC} < ${need} ${CALC}`,
      `execute store result storage ${ARG} h${i} int 1 run scoreboard players get #show ${CALC}`,
      argSet(`col${i}`, "green"),
      argSet(`st${i}`, " ✔"),
      `execute if score ${have} ${CALC} < ${need} ${CALC} run ${argSet(`col${i}`, "red")}`,
      `execute if score ${have} ${CALC} < ${need} ${CALC} run ${argSet(`st${i}`, "")}`,
      `execute if score ${have} ${CALC} < ${need} ${CALC} run scoreboard players set #short ${CALC} 1`,
      `execute if score ${have} ${CALC} >= ${need} ${CALC} run scoreboard players add #met ${CALC} 1`,
    );
  });
  lines.push(
    `execute store result storage ${ARG} met int 1 run scoreboard players get #met ${CALC}`,
    `data modify storage ${ARG} costs set value ${costs.length}`,
  );
  lines.push(`execute if score #short ${CALC} matches 1 run return 0`, `return 1`);
  return lines;
}

/** Take a list of costs times #mult: from the sack first, then the inventory. Check first. */
function takeLines(costs: Cost[]): string[] {
  return costs.flatMap((cost, i) => {
    const need = `#need${i}`;
    const fromSack = isMaterial.has(cost.item)
      ? (() => {
        const s = store(matByItem.get(cost.item)!.id);
        return [
          `scoreboard players operation #from ${CALC} = ${need} ${CALC}`,
          `scoreboard players operation #from ${CALC} < @s ${s}`,
          `scoreboard players operation @s ${s} -= #from ${CALC}`,
          `scoreboard players operation ${need} ${CALC} -= #from ${CALC}`,
        ];
      })()
      : [];
    return [
      ...fromSack,
      `data modify storage ${NS}:tmp item set value "${mc(cost.item)}"`,
      `execute store result storage ${NS}:tmp n int 1 run scoreboard players get ${need} ${CALC}`,
      `execute if score ${need} ${CALC} matches 1.. run function ${NS}:take with storage ${NS}:tmp`,
    ];
  });
}

/** The capacity cost for the player's current tier: TIER2_COST at tier 1, else TIER3_COST x (tier - 1). */
await fn("check/tier2", [`scoreboard players set #mult ${CALC} 1`, ...checkLines(TIER2_COST)]);
await fn("check/tier3", [
  `scoreboard players operation #mult ${CALC} = @s sack.tier`,
  `scoreboard players remove #mult ${CALC} 1`,
  ...checkLines(TIER3_COST),
]);
await fn("check/capacity", [
  `execute if score @s sack.tier matches ${MAX_TIER}.. run return 0`,
  `execute if score @s sack.tier matches 1 run return run function ${NS}:check/tier2`,
  `return run function ${NS}:check/tier3`,
]);
await fn("buy/capacity", [
  `execute if score @s sack.tier matches ${MAX_TIER}.. run return 0`,
  `execute store result score #ok ${CALC} run function ${NS}:check/capacity`,
  `execute unless score #ok ${CALC} matches 1 run title @s actionbar ${actionbar([T("Not enough materials yet: the red costs are missing.", "red")])}`,
  `execute unless score #ok ${CALC} matches 1 run return run playsound minecraft:entity.villager.no player @s ~ ~ ~ 0.5 1.2`,
  // check/* left #need<i> and #mult for this tier's cost list.
  `execute if score @s sack.tier matches 1 run function ${NS}:pay/tier2`,
  `execute if score @s sack.tier matches 2.. run function ${NS}:pay/tier3`,
  `scoreboard players add @s sack.tier 1`,
  `function ${NS}:set_cap`,
  `playsound minecraft:block.anvil.use player @s ~ ~ ~ 0.6 1.4`,
  `playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.5 1.6`,
  `title @s actionbar ${actionbar([T("Sack upgraded to tier ", "green"), score("@s", "sack.tier", "gold"), T(": ", "green"), score("@s", "sack.cap", "gold"), T(" of each material.", "green")])}`,
]);
await fn("pay/tier2", takeLines(TIER2_COST));
await fn("pay/tier3", takeLines(TIER3_COST));

for (const up of UPGRADES) {
  await fn(`check/${up.id}`, [`scoreboard players set #mult ${CALC} 1`, ...checkLines(up.costs)]);
  await fn(`buy/${up.id}`, [
    `execute if score @s ${owned(up.id)} matches 1 run return 0`,
    `execute store result score #ok ${CALC} run function ${NS}:check/${up.id}`,
    `execute unless score #ok ${CALC} matches 1 run title @s actionbar ${actionbar([T("Not enough materials yet: the red costs are missing.", "red")])}`,
    `execute unless score #ok ${CALC} matches 1 run return run playsound minecraft:entity.villager.no player @s ~ ~ ~ 0.5 1.2`,
    ...takeLines(up.costs),
    `scoreboard players set @s ${owned(up.id)} 1`,
    `playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.6 1.2`,
    `title @s actionbar ${actionbar([T("Unlocked: ", "green"), icon(up.icon), T(` ${up.label}`, "gold")])}`,
  ]);
}

// ------------------------------------------------------- number formatting --

/**
 * fmt: #v sacks.calc -> storage sacks:fmt out, with thousands separators ("1,811,939,328").
 * Groups g0..g3 of three digits; p0..p2 are the lower groups padded with zeros.
 */
await fn("fmt", [
  `execute if score #v ${CALC} matches ..999 run return run execute store result storage ${NS}:fmt out int 1 run scoreboard players get #v ${CALC}`,
  `scoreboard players operation #t ${CALC} = #v ${CALC}`,
  ...[0, 1, 2].flatMap((g) => [
    `scoreboard players operation #g ${CALC} = #t ${CALC}`,
    `scoreboard players operation #g ${CALC} %= #1000 ${CALC}`,
    `scoreboard players operation #t ${CALC} /= #1000 ${CALC}`,
    `execute store result storage ${NS}:fmt x int 1 run scoreboard players get #g ${CALC}`,
    `data modify storage ${NS}:fmt k set value "p${g}"`,
    `execute if score #g ${CALC} matches ..9 run function ${NS}:fmt/pad with storage ${NS}:fmt`,
    `execute if score #g ${CALC} matches 10..99 run function ${NS}:fmt/pad1 with storage ${NS}:fmt`,
    `execute if score #g ${CALC} matches 100.. run function ${NS}:fmt/pad0 with storage ${NS}:fmt`,
    `execute store result storage ${NS}:fmt g${g + 1} int 1 run scoreboard players get #t ${CALC}`,
  ]),
  `execute if score #v ${CALC} matches ..999999 run return run function ${NS}:fmt/join2 with storage ${NS}:fmt`,
  `execute if score #v ${CALC} matches ..999999999 run return run function ${NS}:fmt/join3 with storage ${NS}:fmt`,
  `function ${NS}:fmt/join4 with storage ${NS}:fmt`,
]);
await fn("fmt/pad", [`$data modify storage ${NS}:fmt $(k) set value "00$(x)"`]);
await fn("fmt/pad1", [`$data modify storage ${NS}:fmt $(k) set value "0$(x)"`]);
await fn("fmt/pad0", [`$data modify storage ${NS}:fmt $(k) set value "$(x)"`]);
// After the loop, g<n> holds what is left above group n-1, so g1 is the thousands group only
// when the number is below a million: join2 uses g1, join3 g2, join4 g3.
await fn("fmt/join2", [`$data modify storage ${NS}:fmt out set value "$(g1),$(p0)"`]);
await fn("fmt/join3", [`$data modify storage ${NS}:fmt out set value "$(g2),$(p1),$(p0)"`]);
await fn("fmt/join4", [`$data modify storage ${NS}:fmt out set value "$(g3),$(p2),$(p1),$(p0)"`]);

/** Lines that put the formatted value of a score into sacks:arg <key>. */
const fmtTo = (key: string, holder: string, objective: string) => [
  `scoreboard players operation #v ${CALC} = ${holder} ${objective}`,
  `function ${NS}:fmt`,
  `data modify storage ${ARG} ${key} set from storage ${NS}:fmt out`,
];

// ------------------------------------------------------------------- menus --
//
// Every screen is built in storage sacks:view `d` (one dialog compound) and shown by
// ui/show. Static parts are appended with plain commands; parts with numbers go through a
// small macro function per part, called with storage sacks:arg.

// A player tagged sacks.quiet gets the action without the dialog after it: the Sack UI mod
// (mods/sack_ui) tags the player around the functions it calls and draws its own screen.
await fn("ui/show", [QUIET_RETURN, `$dialog show @s $(d)`]);
const SHOW = `function ${NS}:ui/show with storage ${VIEW}`;

const begin = (title: unknown, columns: number) =>
  `data modify storage ${VIEW} d set value ${snbt({
    type: "minecraft:multi_action", title, columns, pause: false, can_close_with_escape: true, body: [], actions: [],
  })}`;
const add = (list: "body" | "actions", part: unknown) =>
  `data modify storage ${VIEW} d.${list} append value ${snbt(part)}`;
/** A part with $(arg) placeholders: emits ui/part/<name> and returns the line that calls it. */
async function addMacro(name: string, list: "body" | "actions", part: unknown) {
  await fn(`ui/part/${name}`, [`$data modify storage ${VIEW} d.${list} append value ${snbt(part)}`]);
  return `function ${NS}:ui/part/${name} with storage ${ARG}`;
}
const msg = (contents: unknown, width = 300) => ({ type: "minecraft:plain_message", contents, width });
const button = (label: unknown, width: number, action: object, tooltip?: unknown) =>
  ({ label, width, action, ...(tooltip ? { tooltip } : {}) });
const toMenu = (code: number) => runTrigger("sack.menu", code);
const remember = (code: number) => `scoreboard players set @s sack.last ${code}`;
const sumInto = (holder: string, mats: Material[]) => [
  `scoreboard players set ${holder} ${CALC} 0`,
  ...mats.map((mat) => `scoreboard players operation ${holder} ${CALC} += @s ${store(mat.id)}`),
];
const unlockIndex = (id: string) => UPGRADES.findIndex((up) => up.id === id);
const BACK = (to: string, code: number, width = 150) => button(T(`‹ ${to}`, "aqua"), width, toMenu(code));
const STORE_ALL = button(
  T("Store everything", "green"), 150, toMenu(MENU.deposit),
  T("Banks every material you carry except what is in your hands, and everything in your inventory rows: plain items as counts, tools and other items with data in Gear. The hotbar stays.", "gray"),
);
const STORE_ALL_WIDE = { ...STORE_ALL, width: 200 };
/** Count the upgrades the player can buy now into #ready. */
await fn("count_ready", [
  `scoreboard players set #ready ${CALC} 0`,
  `execute store result score #ok ${CALC} run function ${NS}:check/capacity`,
  `scoreboard players operation #ready ${CALC} += #ok ${CALC}`,
  ...UPGRADES.flatMap((up) => [
    `scoreboard players set #ok ${CALC} 0`,
    `execute unless score @s ${owned(up.id)} matches 1 store result score #ok ${CALC} run function ${NS}:check/${up.id}`,
    `scoreboard players operation #ready ${CALC} += #ok ${CALC}`,
  ]),
]);

// Main: status, one button per page with what it holds, then Store everything and Upgrades.
{
  const lines = [
    remember(MENU.main),
    begin([icon(SACK_ICON), T(" Sack", "gold")], 2),
    `execute store result storage ${ARG} tier int 1 run scoreboard players get @s sack.tier`,
    ...fmtTo("cap", "@s", "sack.cap"),
    ...sumInto("#tot", ALL.map((e) => e.mat)),
    ...fmtTo("total", "#tot", CALC),
    await addMacro("main_status", "body", msg([
      T("Tier $(tier)", "gold"), T("  ·  ", "dark_gray"), T("$(cap)", "yellow"), T(" of each material", "gray"),
      T("  ·  ", "dark_gray"), T("$(total)", "yellow"), T(" stored", "gray"),
    ])),
  ];
  for (const [pi, p] of PAGES.entries()) {
    const names = p.materials.map((mat) => mat.label).join(", ");
    const open = await addMacro(`main_page/${p.id}`, "actions", button(
      [icon(p.icon), T(` ${p.label} `, p.color), T("$(n)", "$(col)")], 150, toMenu(MENU.pageBase + pi),
      [T(`${p.label}: `, p.color), T(names, "gray")],
    ));
    const pageLines = [
      ...sumInto("#pt", p.materials),
      ...fmtTo("n", "#pt", CALC),
      argSet("col", "yellow"),
      `execute if score #pt ${CALC} matches 0 run ${argSet("col", "dark_gray")}`,
      open,
    ];
    if (!p.unlock) {
      lines.push(...pageLines);
      continue;
    }
    const up = UPGRADES[unlockIndex(p.unlock)];
    const locked = add("actions", button(
      [icon(p.icon), T(` ${p.label} `, "dark_gray"), T("locked", "dark_gray", { italic: true })], 150,
      toMenu(MENU.detailBase + 1 + unlockIndex(p.unlock)),
      [T(`Unlock it in Upgrades for ${up.costs.map((c) => `${c.count} ${c.label}`).join(", ")}.\n`, "gray"), T(names, "dark_gray")],
    ));
    lines.push(`execute unless score @s ${owned(p.unlock)} matches 1 run ${locked}`);
    await fn(`view/main_page/${p.id}`, pageLines);
    lines.push(`execute if score @s ${owned(p.unlock)} matches 1 run function ${NS}:view/main_page/${p.id}`);
  }
  lines.push(
    ...sumIds("#vt", VAULT_ENTRIES),
    ...fmtTo("n", "#vt", CALC),
    await addMacro("main_vault", "actions", button(
      [icon(VAULT_ICON), T(" Vault ", "gold"), T("$(n)", "yellow")], 150, toMenu(MENU.vault),
      T("Building blocks and everything else, by group. Import your shulker boxes here.", "gray"),
    )),
    add("actions", button([icon("iron_pickaxe"), T(" Hotbar loadouts", "aqua")], 150, toMenu(MENU.loadouts),
      T("Swap your whole hotbar between sets: building, mining, fighting.", "gray"))),
    add("actions", button([icon("diamond_pickaxe"), T(" Gear", "dark_aqua")], 150, toMenu(MENU.gear),
      T("Tools, armour and other items with their own data, kept whole.", "gray"))),
    add("actions", button([icon("spyglass"), T(" Find", "yellow")], 150, toMenu(MENU.find), T("Find a stored item by a letter of its name.", "gray"))),
    add("actions", STORE_ALL),
    `function ${NS}:count_ready`,
    `execute store result storage ${ARG} ready int 1 run scoreboard players get #ready ${CALC}`,
    `execute if score #ready ${CALC} matches 0 run ${add("actions", button(T("Upgrades", "gold"), 150, toMenu(MENU.upgrades), T("Capacity and unlocks", "gray")))}`,
    `execute if score #ready ${CALC} matches 1.. run ${await addMacro("main_upgrades_ready", "actions", button(
      [T("Upgrades ", "gold"), T("· $(ready) ready", "green")], 150, toMenu(MENU.upgrades),
      T("You can buy an upgrade now.", "green"),
    ))}`,
    SHOW,
  );
  await fn("view/main", lines);
}

// Pages: what is stored, as buttons; the empty materials fold into one line.
for (const [pi, p] of PAGES.entries()) {
  const lines = [
    ...(p.unlock
      ? [`execute unless score @s ${owned(p.unlock)} matches 1 run return run function ${NS}:view/up/${p.unlock}`]
      : []),
    remember(MENU.pageBase + pi),
    begin([icon(p.icon), T(` ${p.label}`, p.color)], 2),
    ...sumInto("#pt", p.materials),
    ...fmtTo("total", "#pt", CALC),
    ...fmtTo("cap", "@s", "sack.cap"),
    `execute if score #pt ${CALC} matches 1.. run ${await addMacro(`page_status/${p.id}`, "body", msg([
      T("$(total)", "yellow"), T(" stored", "gray"), T("  ·  ", "dark_gray"), T("up to $(cap) of each", "gray"),
    ]))}`,
    `execute if score #pt ${CALC} matches 0 run ${add("body", msg(T(`Nothing stored here yet. Pick up any of these and it goes into the sack.`, "gray")))}`,
    `data modify storage ${ARG} empty set value []`,
    `scoreboard players set #empty ${CALC} 0`,
    // A quarter below the capacity counts as nearly full.
    `scoreboard players operation #q ${CALC} = @s sack.cap`,
    `scoreboard players operation #q ${CALC} /= #4 ${CALC}`,
    `scoreboard players operation #q ${CALC} *= #3 ${CALC}`,
  ];
  for (const mat of p.materials) {
    const gi = ALL.findIndex((e) => e.mat.id === mat.id);
    lines.push(
      `execute if score @s ${store(mat.id)} matches 1.. run function ${NS}:ui/row {i:${gi}}`,
      `execute unless score @s ${store(mat.id)} matches 1.. run data modify storage ${ARG} empty append value ${snbt(T(`\n${mat.label}`, "gray"))}`,
      `execute unless score @s ${store(mat.id)} matches 1.. run scoreboard players add #empty ${CALC} 1`,
    );
  }
  lines.push(
    `execute store result storage ${ARG} e int 1 run scoreboard players get #empty ${CALC}`,
    `execute if score #empty ${CALC} matches 1.. run ${await addMacro(`page_empty/${p.id}`, "actions", button(
      T("+ $(e) more it collects", "dark_gray"), 150, toMenu(MENU.pageBase + pi),
      [T("Not collected yet:", "white"), RAW("empty")],
    ))}`,
    add("actions", BACK("All pages", MENU.main)),
    add("actions", STORE_ALL),
    SHOW,
  );
  await fn(`view/page/${p.id}`, lines);
}

// Item: how full, a bar, and the takes. One path for every entry, driven by sacks:items.
//
// item/load copies entry i<gi> to sacks:arg it: id (objective suffix), item, label, sprite,
// color, back (menu code of its page), backl (page label), t1..t3 and pb (withdraw codes), c
// (1b when the sack collects it on pickup, so it has a keep score).
const BAR = 20;
/** Fits the longest names (Light Gray Concrete Powder) with a five-digit count. */
const ROW_WIDTH = 200;
await fn("ui/bar", [
  ...Array.from({ length: BAR + 1 }, (_, n) =>
    `execute if score #cells ${CALC} matches ${n} run data modify storage ${ARG} it.on set value "${"█".repeat(n)}"`),
  ...Array.from({ length: BAR + 1 }, (_, n) =>
    `execute if score #cells ${CALC} matches ${n} run data modify storage ${ARG} it.off set value "${"█".repeat(BAR - n)}"`),
]);
await fn("item/load", [`$data modify storage ${ARG} it set from storage ${NS}:items i$(i)`]);
await fn("item/count", [`$scoreboard players operation #c ${CALC} = @s sack.$(id)`]);
await fn("item/sub", [`$scoreboard players operation @s sack.$(id) -= #n ${CALC}`]);
await fn("item/add", [`$scoreboard players operation @s sack.$(id) += #take ${CALC}`]);
await fn("item/keep_add", [`$scoreboard players operation @s sack.k_$(id) += #n ${CALC}`]);
await fn("item/keep_clear", [
  `$scoreboard players set @s sack.k_$(id) 0`,
  `scoreboard players set #asked ${CALC} 1`,
  `$function ${NS}:collect/$(id)`,
  `scoreboard players set #asked ${CALC} 0`,
]);
await fn("item/give", [`$give @s $(item) $(n)`]);
await fn("item/carry", [`$execute store result score #carry ${CALC} run clear @s $(item) 0`]);
const itemIcon = { object: "atlas", sprite: "$(sprite)" };
const fmtIt = (key: string, holder: string, objective: string) => [
  `scoreboard players operation #v ${CALC} = ${holder} ${objective}`,
  `function ${NS}:fmt`,
  `data modify storage ${ARG} it.${key} set from storage ${NS}:fmt out`,
];
const itSet = (key: string, value: string) => `data modify storage ${ARG} it.${key} set value ${JSON.stringify(value)}`;
/** #q: three quarters of the capacity, the "nearly full" line. */
const QUARTERS = [
  `scoreboard players operation #q ${CALC} = @s sack.cap`,
  `scoreboard players operation #q ${CALC} /= #4 ${CALC}`,
  `scoreboard players operation #q ${CALC} *= #3 ${CALC}`,
];

// A page row: the entry's icon, name and count. Called as `function sacks:ui/row {i:<gi>}`.
await fn("ui/row", [
  `$data modify storage ${NS}:tmp i set value $(i)`,
  `function ${NS}:item/load with storage ${NS}:tmp`,
  `function ${NS}:item/count with storage ${ARG} it`,
  ...fmtIt("cnt", "#c", CALC),
  itSet("col", "yellow"),
  itSet("tip", "Click to take some out."),
  `execute if score #c ${CALC} >= #q ${CALC} run ${itSet("col", "gold")}`,
  `execute if score #c ${CALC} >= #q ${CALC} run ${itSet("tip", "Nearly full: Upgrades raise the capacity.")}`,
  `execute if score #c ${CALC} >= @s sack.cap run ${itSet("col", "red")}`,
  `execute if score #c ${CALC} >= @s sack.cap run ${itSet("tip", "Full: Upgrades raise the capacity.")}`,
  `execute if score #c ${CALC} matches 0 run ${itSet("col", "dark_gray")}`,
  `execute if score #c ${CALC} matches 0 run ${itSet("tip", "None stored.")}`,
  `function ${NS}:ui/row_add with storage ${ARG} it`,
]);
await fn("ui/row_add", [`$data modify storage ${VIEW} d.actions append value ${snbt(button(
  [itemIcon, T(" $(label) "), T("$(cnt)", "$(col)")], ROW_WIDTH,
  { type: "minecraft:run_command", command: "/trigger sack.withdraw set $(w)" }, T("$(tip)", "gray"),
))}`]);

await fn("view/item", [
  `function ${NS}:item/begin with storage ${ARG} it`,
  `function ${NS}:item/count with storage ${ARG} it`,
  `function ${NS}:item/carry with storage ${ARG} it`,
  ...fmtIt("c", "#c", CALC),
  ...fmtIt("cap", "@s", "sack.cap"),
  ...fmtIt("carry", "#carry", CALC),
  // Fill: cells of the bar and percent. Divide the capacity first; it can be near 2^31.
  `scoreboard players operation #d ${CALC} = @s sack.cap`,
  `scoreboard players operation #d ${CALC} /= #${BAR} ${CALC}`,
  `scoreboard players operation #cells ${CALC} = #c ${CALC}`,
  `scoreboard players operation #cells ${CALC} /= #d ${CALC}`,
  `execute if score #cells ${CALC} matches 0 if score #c ${CALC} matches 1.. run scoreboard players set #cells ${CALC} 1`,
  `execute if score #cells ${CALC} matches ${BAR + 1}.. run scoreboard players set #cells ${CALC} ${BAR}`,
  `function ${NS}:ui/bar`,
  `scoreboard players operation #d ${CALC} = @s sack.cap`,
  `scoreboard players operation #d ${CALC} /= #100 ${CALC}`,
  `scoreboard players operation #pct ${CALC} = #c ${CALC}`,
  `scoreboard players operation #pct ${CALC} /= #d ${CALC}`,
  `execute store result storage ${ARG} it.pct int 1 run scoreboard players get #pct ${CALC}`,
  `execute if score #pct ${CALC} matches 0 if score #c ${CALC} matches 1.. run ${itSet("pct", "<1")}`,
  ...QUARTERS,
  itSet("bc", "green"),
  `execute if score #c ${CALC} >= #q ${CALC} run ${itSet("bc", "gold")}`,
  `execute if score #c ${CALC} >= @s sack.cap run ${itSet("bc", "red")}`,
  itSet("tc", "yellow"),
  `execute if score #c ${CALC} matches 0 run ${itSet("tc", "dark_gray")}`,
  `function ${NS}:item/body with storage ${ARG} it`,
  `execute if score #c ${CALC} >= @s sack.cap run ${add("body", msg(T("Full: what you pick up stays in your inventory until you upgrade the capacity.", "red")))}`,
  `function ${NS}:item/takes with storage ${ARG} it`,
  `execute if score #carry ${CALC} matches 1.. run function ${NS}:item/put_back_button with storage ${ARG} it`,
  `function ${NS}:item/back with storage ${ARG} it`,
  SHOW,
]);
await fn("item/begin", [`$data modify storage ${VIEW} d set value ${snbt({
  type: "minecraft:multi_action", title: [itemIcon, T(" $(label)", "$(color)")], columns: 3, pause: false,
  can_close_with_escape: true, body: [], actions: [],
})}`]);
await fn("item/body", [
  `$data modify storage ${VIEW} d.body append value ${snbt(msg([T("$(c)", "yellow"), T(" stored of ", "gray"), T("$(cap)", "white")]))}`,
  `$data modify storage ${VIEW} d.body append value ${snbt(msg([T("$(on)", "$(bc)"), T("$(off)", "dark_gray"), T("  $(pct)%", "gray")]))}`,
  `$data modify storage ${VIEW} d.body append value ${snbt(msg([T("You carry ", "gray"), T("$(carry)", "white"), T(".", "gray")]))}`,
]);
await fn("item/takes", WITHDRAW_AMOUNTS.map((amount, ai) =>
  `$data modify storage ${VIEW} d.actions append value ${snbt(button(
    T(`Take ${amount}`, "$(tc)"), 96, { type: "minecraft:run_command", command: `/trigger sack.withdraw set $(t${ai + 1})` },
    T(`Moves ${amount} into your inventory.`, "gray"),
  ))}`));
await fn("item/put_back_button", [`$data modify storage ${VIEW} d.actions append value ${snbt(button(
  T("Put back $(carry)", "aqua"), 96, { type: "minecraft:run_command", command: "/trigger sack.withdraw set $(pb)" },
  T("Puts what you carry back in the sack.", "gray"),
))}`]);
await fn("item/back", [`$data modify storage ${VIEW} d.actions append value ${snbt(button(
  T("‹ $(backl)", "aqua"), 96, { type: "minecraft:run_command", command: "/trigger sack.menu set $(back)" },
))}`]);

// Take #n of the loaded entry. A collected material remembers it as kept out, so the next
// pickup does not bank it again.
await fn("item/take", [
  `function ${NS}:item/count with storage ${ARG} it`,
  `scoreboard players operation #n ${CALC} < #c ${CALC}`,
  `execute if score #n ${CALC} matches ..0 run function ${NS}:item/none with storage ${ARG} it`,
  `execute if score #n ${CALC} matches ..0 run return run function ${NS}:view/item`,
  `function ${NS}:item/sub with storage ${ARG} it`,
  `execute if data storage ${ARG} it{c:1b} run function ${NS}:item/keep_add with storage ${ARG} it`,
  `execute store result storage ${ARG} it.n int 1 run scoreboard players get #n ${CALC}`,
  `function ${NS}:item/give with storage ${ARG} it`,
  `function ${NS}:item/took with storage ${ARG} it`,
  `playsound minecraft:entity.item.pickup player @s ~ ~ ~ 0.4 1`,
  `function ${NS}:view/item`,
]);
await fn("item/none", [
  `$title @s actionbar ${actionbar([T("The sack has no ", "gray"), itemIcon, T(" $(label)", "white"), T(".", "gray")])}`,
  `playsound minecraft:entity.villager.no player @s ~ ~ ~ 0.5 1.2`,
]);
await fn("item/took", [`$title @s actionbar ${actionbar([
  T("Took ", "gray"), score("#n", CALC, "yellow"), T(" "), itemIcon, T(" $(label)", "white"),
  T("  ·  ", "dark_gray"), score("@s", "sack.$(id)", "yellow"), T(" left in the sack", "gray"),
])}`]);

// Put back: a collected material stops being kept out and is collected again; any other
// item is banked up to the capacity.
await fn("item/put_back", [
  `function ${NS}:item/count with storage ${ARG} it`,
  `scoreboard players operation #before ${CALC} = #c ${CALC}`,
  `execute if data storage ${ARG} it{c:1b} run function ${NS}:item/keep_clear with storage ${ARG} it`,
  `execute if data storage ${ARG} it{c:0b} run function ${NS}:item/bank_carried`,
  `function ${NS}:item/count with storage ${ARG} it`,
  `execute if score #c ${CALC} > #before ${CALC} run playsound minecraft:item.bundle.insert player @s ~ ~ ~ 0.6 1`,
  `function ${NS}:view/item`,
]);
await fn("item/bank_carried", [
  `function ${NS}:item/carry with storage ${ARG} it`,
  `scoreboard players operation #take ${CALC} = @s sack.cap`,
  `scoreboard players operation #take ${CALC} -= #c ${CALC}`,
  `scoreboard players operation #take ${CALC} < #carry ${CALC}`,
  `execute if score #take ${CALC} matches ..0 run return 0`,
  `execute store result storage ${ARG} it.n int 1 run scoreboard players get #take ${CALC}`,
  `function ${NS}:item/clear with storage ${ARG} it`,
  `function ${NS}:item/add with storage ${ARG} it`,
]);
await fn("item/clear", [`$clear @s $(item) $(n)`]);

// ------------------------------------------------------------------ banking --
//
// bank/stack banks the stack in sacks:tmp st ({id, count, components?}) up to the capacity.
// Out: #take (banked) and #left (stays). A stack with a component patch (enchanted, damaged,
// named, filled) is never banked: the sack keeps counts, not item data.
await fn("bank/stack", [
  `scoreboard players set #take ${CALC} 0`,
  `execute store result score #left ${CALC} run data get storage ${NS}:tmp st.count`,
  `execute if score #left ${CALC} matches 0 run scoreboard players set #left ${CALC} 1`,
  `execute if data storage ${NS}:tmp st.components run return run function ${NS}:bank/gear`,
  `data modify storage ${NS}:tmp key set string storage ${NS}:tmp st.id 10`,
  `execute store result score #found ${CALC} run function ${NS}:bank/find with storage ${NS}:tmp`,
  `execute unless score #found ${CALC} matches 1 run return 0`,
  `function ${NS}:item/load with storage ${NS}:tmp`,
  `function ${NS}:item/count with storage ${ARG} it`,
  `scoreboard players operation #take ${CALC} = @s sack.cap`,
  `scoreboard players operation #take ${CALC} -= #c ${CALC}`,
  `scoreboard players operation #take ${CALC} < #left ${CALC}`,
  `execute if score #take ${CALC} matches ..0 run return run scoreboard players set #take ${CALC} 0`,
  `function ${NS}:item/add with storage ${ARG} it`,
  `scoreboard players operation #left ${CALC} -= #take ${CALC}`,
  `scoreboard players operation #imported ${CALC} += #take ${CALC}`,
]);
await fn("bank/find", [
  `$execute unless data storage ${NS}:idx m.$(key) run return 0`,
  `$data modify storage ${NS}:tmp i set from storage ${NS}:idx m.$(key)`,
  `return 1`,
]);
const SET_LEFT = `{type:"minecraft:set_count",count:{type:"minecraft:score",target:{type:"minecraft:fixed",name:"#left"},score:"${CALC}"}}`;
/** Bank the stack in a player slot (`hotbar.N`, `inventory.N`, `enderchest.N`) whose NBT is in st. */
await fn("bank/slot_apply", [
  `$execute if score #take ${CALC} matches 1.. if score #left ${CALC} matches 0 run item replace entity @s $(slot) with minecraft:air`,
  `$execute if score #take ${CALC} matches 1.. if score #left ${CALC} matches 1.. run item modify entity @s $(slot) ${SET_LEFT}`,
]);
// The inventory rows (not the hotbar): Store everything banks every plain item there.
await fn("bank/inventory_slot", [
  `$execute unless data entity @s Inventory[{Slot:$(nbt)b}] run return 0`,
  `$data modify storage ${NS}:tmp st set from entity @s Inventory[{Slot:$(nbt)b}]`,
  `function ${NS}:bank/stack`,
  `function ${NS}:bank/slot_apply with storage ${NS}:tmp`,
]);
await fn("bank/inventory", Array.from({ length: 27 }, (_, s) =>
  `data modify storage ${NS}:tmp slot set value "inventory.${s}"\nfunction ${NS}:bank/inventory_slot {nbt:${s + 9},slot:"inventory.${s}"}`).join("\n").split("\n"));

// Upgrades: capacity and each unlock as one button with its state; detail pages buy.
await fn("view/upgrades", [
  remember(MENU.upgrades),
  begin([icon(CAPACITY_ICON), T(" Sack upgrades", "gold")], 1),
  add("body", msg(T("Pick one to see what it does and what it costs. Costs come from the sack first, then your inventory.", "gray"))),
  `execute store result storage ${ARG} tier int 1 run scoreboard players get @s sack.tier`,
  `scoreboard players operation #t ${CALC} = @s sack.tier`,
  `scoreboard players add #t ${CALC} 1`,
  `execute store result storage ${ARG} next int 1 run scoreboard players get #t ${CALC}`,
  `execute store result score #ok ${CALC} run function ${NS}:check/capacity`,
  `function ${NS}:ui/progress`,
  `execute if score @s sack.tier matches ${MAX_TIER}.. run ${add("actions", button(
    [icon(CAPACITY_ICON), T(" Capacity  ", "white"), T(`tier ${MAX_TIER}, the largest`, "dark_green")], 300, toMenu(MENU.detailBase),
  ))}`,
  `execute unless score @s sack.tier matches ${MAX_TIER}.. run ${await addMacro("upgrades_capacity", "actions", button(
    [icon(CAPACITY_ICON), T(" Capacity  ", "white"), T("tier $(tier) → $(next)  ", "gold"), T("$(st)", "$(stc)")], 300, toMenu(MENU.detailBase),
  ))}`,
  ...UPGRADES.flatMap((up, ui) => {
    const row = (state: unknown) => button([icon(up.icon), T(` ${up.label}  `, "white"), state], 300, toMenu(MENU.detailBase + 1 + ui), T(up.description, "gray"));
    return [
      `execute if score @s ${owned(up.id)} matches 1 run ${add("actions", row(T("✔ unlocked", "dark_green")))}`,
      `execute unless score @s ${owned(up.id)} matches 1 run function ${NS}:view/upgrade_row/${up.id}`,
    ];
  }),
  add("actions", BACK("Sack", MENU.main, 300)),
  SHOW,
]);
/** After a check: st and stc say "ready", or how many of the costs are met. */
await fn("ui/progress", [
  `execute if score #ok ${CALC} matches 1 run ${argSet("stc", "green")}`,
  `execute if score #ok ${CALC} matches 1 run return run ${argSet("st", "ready to buy")}`,
  argSet("stc", "gray"),
  `function ${NS}:ui/progress_text with storage ${ARG}`,
]);
await fn("ui/progress_text", [`$data modify storage ${ARG} st set value "$(met) of $(costs) costs met"`]);
for (const [ui, up] of UPGRADES.entries()) {
  await fn(`view/upgrade_row/${up.id}`, [
    `execute store result score #ok ${CALC} run function ${NS}:check/${up.id}`,
    `function ${NS}:ui/progress`,
    await addMacro(`upgrade_row/${up.id}`, "actions", button(
      [icon(up.icon), T(` ${up.label}  `, "white"), T("$(st)", "$(stc)")], 300, toMenu(MENU.detailBase + 1 + ui), T(up.description, "gray"),
    )),
  ]);
}

/** Body lines that list each cost with have/need, using check's values in sacks:arg. */
async function costLines(key: string, costs: Cost[]) {
  return Promise.all(costs.map((cost, i) => addMacro(`cost/${key}/${i}`, "body", msg([
    icon(cost.item), T(` ${cost.label}  `, "white"), T(`$(h${i}) / $(n${i})$(st${i})`, `$(col${i})`),
  ], 260))));
}
const buyButton = (label: string, code: number) => [
  `execute if score #ok ${CALC} matches 1 run ${add("actions", button(T(label, "green"), 300, runTrigger("sack.buy", code), T("Takes the costs above: the sack first, then your inventory.", "gray")))}`,
  `execute if score #ok ${CALC} matches 0 run ${add("actions", button(T(`${label}: costs missing`, "dark_gray"), 300, runTrigger("sack.buy", code), T("Collect the costs shown in red first.", "gray")))}`,
];

await fn("view/up/capacity", [
  remember(MENU.detailBase),
  begin([icon(CAPACITY_ICON), T(" Capacity", "gold")], 1),
  add("body", msg(T("How much of each material the sack holds. Every tier holds four times more.", "gray"))),
  `execute store result storage ${ARG} tier int 1 run scoreboard players get @s sack.tier`,
  ...fmtTo("cap", "@s", "sack.cap"),
  `execute if score @s sack.tier matches ${MAX_TIER}.. run ${await addMacro("cap_max", "body", msg([
    T("Tier $(tier): ", "gold"), T("$(cap)", "yellow"), T(" of each material. This is the largest tier.", "gray"),
  ]))}`,
  `execute if score @s sack.tier matches ${MAX_TIER}.. run ${add("actions", BACK("Upgrades", MENU.upgrades, 300))}`,
  `execute if score @s sack.tier matches ${MAX_TIER}.. run return run ${SHOW}`,
  `scoreboard players operation #t ${CALC} = @s sack.tier`,
  `scoreboard players add #t ${CALC} 1`,
  `execute store result storage ${ARG} next int 1 run scoreboard players get #t ${CALC}`,
  `scoreboard players operation #n ${CALC} = @s sack.cap`,
  `scoreboard players operation #n ${CALC} *= #factor ${CALC}`,
  ...fmtTo("ncap", "#n", CALC),
  await addMacro("cap_next", "body", msg([
    T("Tier $(tier) → $(next): ", "gold"), T("$(cap)", "yellow"), T(" → ", "gray"), T("$(ncap)", "green"), T(" of each material", "gray"),
  ])),
  `execute store result score #ok ${CALC} run function ${NS}:check/capacity`,
  ...(await costLines("tier2", TIER2_COST)).map((line) => `execute if score @s sack.tier matches 1 run ${line}`),
  ...(await costLines("tier3", TIER3_COST)).map((line) => `execute if score @s sack.tier matches 2.. run ${line}`),
  await addMacro("cap_buy_ready", "actions", button(T("Upgrade to tier $(next)", "green"), 300, runTrigger("sack.buy", BUY_CAPACITY), T("Takes the costs above: the sack first, then your inventory.", "gray"))).then((line) => `execute if score #ok ${CALC} matches 1 run ${line}`),
  await addMacro("cap_buy_short", "actions", button(T("Upgrade to tier $(next): costs missing", "dark_gray"), 300, runTrigger("sack.buy", BUY_CAPACITY), T("Collect the costs shown in red first.", "gray"))).then((line) => `execute if score #ok ${CALC} matches 0 run ${line}`),
  add("actions", BACK("Upgrades", MENU.upgrades, 300)),
  SHOW,
]);

for (const [ui, up] of UPGRADES.entries()) {
  await fn(`view/up/${up.id}`, [
    remember(MENU.detailBase + 1 + ui),
    begin([icon(up.icon), T(` ${up.label}`, "gold")], 1),
    add("body", msg(T(up.description, "white"))),
    `execute if score @s ${owned(up.id)} matches 1 run ${add("body", msg(T("✔ Unlocked", "dark_green")))}`,
    `execute if score @s ${owned(up.id)} matches 1 run ${add("actions", BACK("Upgrades", MENU.upgrades, 300))}`,
    `execute if score @s ${owned(up.id)} matches 1 run return run ${SHOW}`,
    `execute store result score #ok ${CALC} run function ${NS}:check/${up.id}`,
    ...(await costLines(up.id, up.costs)),
    ...buyButton(`Unlock ${up.label}`, buyCode(ui)),
    add("actions", BACK("Upgrades", MENU.upgrades, 300)),
    SHOW,
  ]);
}

// Store everything: drop every keep and bank all that is not in a hand, then reopen.
await fn("deposit", [
  ...sumInto("#before", ALL.map((e) => e.mat)),
  ...ALL.map(({ mat }) => `scoreboard players set @s ${keep(mat.id)} 0`),
  `scoreboard players set #asked ${CALC} 1`,
  ...ALL.map(({ mat }) => `function ${NS}:collect/${mat.id}`),
  `scoreboard players set #asked ${CALC} 0`,
  `scoreboard players set #imported ${CALC} 0`,
  `function ${NS}:bank/inventory`,
  ...sumInto("#after", ALL.map((e) => e.mat)),
  `scoreboard players operation #after ${CALC} += #imported ${CALC}`,
  `scoreboard players operation #after ${CALC} -= #before ${CALC}`,
  `execute if score #after ${CALC} matches 0 run title @s actionbar ${actionbar([T("Nothing to store: what you carry is in your hands or not a sack material.", "gray")])}`,
  `execute if score #after ${CALC} matches 1.. run title @s actionbar ${actionbar([T("Stored ", "green"), score("#after", CALC, "yellow"), T(" items in the sack.", "green")])}`,
  `execute if score #after ${CALC} matches 1.. run playsound minecraft:item.bundle.insert player @s ~ ~ ~ 0.6 1`,
  `execute if score @s sack.last matches ${MENU.vault} run return run function ${NS}:view/vault`,
  `execute if score @s sack.last matches ${MENU.pageBase}.. run return run function ${NS}:reopen`,
  `function ${NS}:view/main`,
]);


// ------------------------------------------------------------------- import --
//
// Empties shulker boxes in the inventory and the ender chest, and banks plain items lying loose
// in the ender chest. A box is copied to the hand of a marker armor stand (Horizon has no
// item-display `contents` slot), its container list is rebuilt without what was banked, and it
// is copied back. An emptied box is banked as a plain box.
const STAND = `@e[type=minecraft:armor_stand,tag=${NS}.box,limit=1]`;
const BOX_CONTAINER = `${STAND} equipment.mainhand.components."minecraft:container"`;
await fn("import/run", [
  `scoreboard players set #imported ${CALC} 0`,
  `scoreboard players set #boxes ${CALC} 0`,
  `kill @e[type=minecraft:armor_stand,tag=${NS}.box]`,
  `execute at @s run summon minecraft:armor_stand ~ ~ ~ {Tags:["${NS}.box"],Invisible:1b,Marker:1b,NoGravity:1b,Silent:1b,Invulnerable:1b}`,
  ...Array.from({ length: 9 }, (_, s) => `execute if items entity @s hotbar.${s} #minecraft:shulker_boxes run function ${NS}:import/box {slot:"hotbar.${s}"}`),
  ...Array.from({ length: 27 }, (_, s) => `execute if items entity @s inventory.${s} #minecraft:shulker_boxes run function ${NS}:import/box {slot:"inventory.${s}"}`),
  ...Array.from({ length: 27 }, (_, s) => [
    `execute if items entity @s enderchest.${s} #minecraft:shulker_boxes run function ${NS}:import/box {slot:"enderchest.${s}"}`,
    `execute if items entity @s enderchest.${s} * unless items entity @s enderchest.${s} #minecraft:shulker_boxes run function ${NS}:import/ender_slot {nbt:${s},slot:"enderchest.${s}"}`,
  ]).flat(),
  `kill @e[type=minecraft:armor_stand,tag=${NS}.box]`,
  `execute if score #imported ${CALC} matches 0 run title @s actionbar ${actionbar([T("Nothing to import: what is left is unique (enchanted, named) or has no room.", "gray")])}`,
  `execute if score #imported ${CALC} matches 1.. run title @s actionbar ${actionbar([T("Imported ", "green"), score("#imported", CALC, "yellow"), T(" items; ", "green"), score("#boxes", CALC, "yellow"), T(" boxes emptied and stored.", "green")])}`,
  `execute if score #imported ${CALC} matches 1.. run playsound minecraft:item.bundle.insert player @s ~ ~ ~ 0.8 0.8`,
  `function ${NS}:view/vault`,
]);
await fn("import/ender_slot", [
  `$data modify storage ${NS}:tmp st set from entity @s EnderItems[{Slot:$(nbt)b}]`,
  `$data modify storage ${NS}:tmp slot set value "$(slot)"`,
  `function ${NS}:bank/stack`,
  `function ${NS}:bank/slot_apply with storage ${NS}:tmp`,
]);
await fn("import/box", [
  `$item replace entity ${STAND} weapon.mainhand from entity @s $(slot)`,
  // Every box becomes a plain shulker box; the contents and a name stay.
  `data modify entity ${STAND} equipment.mainhand.id set value "minecraft:shulker_box"`,
  `$data modify storage ${NS}:tmp box set value "$(slot)"`,
  `data modify storage ${NS}:tmp list set value []`,
  `data modify storage ${NS}:tmp list set from entity ${BOX_CONTAINER}`,
  `data modify storage ${NS}:tmp kept set value []`,
  `function ${NS}:import/entries`,
  `data modify entity ${BOX_CONTAINER} set from storage ${NS}:tmp kept`,
  `execute if data storage ${NS}:tmp kept[0] run return run function ${NS}:import/put_box with storage ${NS}:tmp`,
  // Empty now: bank the box itself as a plain box.
  `data modify storage ${NS}:tmp st set value {count:1}`,
  `data modify storage ${NS}:tmp st.id set from entity ${STAND} equipment.mainhand.id`,
  `function ${NS}:bank/stack`,
  `execute if score #take ${CALC} matches 1 run scoreboard players add #boxes ${CALC} 1`,
  `execute if score #take ${CALC} matches 1 run scoreboard players remove #imported ${CALC} 1`,
  `execute if score #take ${CALC} matches 1 run return run function ${NS}:import/drop_box with storage ${NS}:tmp`,
  `function ${NS}:import/put_box with storage ${NS}:tmp`,
]);
await fn("import/put_box", [`$item replace entity @s $(box) from entity ${STAND} weapon.mainhand`]);
await fn("import/drop_box", [`$item replace entity @s $(box) with minecraft:air`]);
// One container entry per call: bank it, keep what is left.
await fn("import/entries", [
  `execute unless data storage ${NS}:tmp list[0] run return 0`,
  `data modify storage ${NS}:tmp e set from storage ${NS}:tmp list[0]`,
  `data remove storage ${NS}:tmp list[0]`,
  `data modify storage ${NS}:tmp st set from storage ${NS}:tmp e.item`,
  `function ${NS}:bank/stack`,
  `execute if score #left ${CALC} matches 1.. store result storage ${NS}:tmp e.item.count int 1 run scoreboard players get #left ${CALC}`,
  `execute if score #left ${CALC} matches 1.. run data modify storage ${NS}:tmp kept append from storage ${NS}:tmp e`,
  `function ${NS}:import/entries`,
]);

// Import nearby chests: every container block in a box around the player. A stack is banked
// (with data: into Gear); a filled shulker box stays in the chest. At most NEAR.chests per click
// keeps one run inside the command limit.
const NEAR = { across: 8, up: 4, chests: 20 } as const;
await emit(`${NS}/tags/block/containers.json`, json({
  values: ["minecraft:chest", "minecraft:trapped_chest", "minecraft:barrel", "#minecraft:copper_chests"],
}));
await fn("near/run", [
  `scoreboard players set #imported ${CALC} 0`,
  `scoreboard players set #chests ${CALC} 0`,
  `scoreboard players set #partial ${CALC} 0`,
  `scoreboard players set #x ${CALC} 0`,
  `execute at @s positioned ~-${NEAR.across} ~-${NEAR.up} ~-${NEAR.across} run function ${NS}:near/x`,
  `execute if score #chests ${CALC} matches 0 run title @s actionbar ${actionbar([T(`No chest with items within ${NEAR.across} blocks.`, "gray")])}`,
  `execute if score #chests ${CALC} matches 1.. run title @s actionbar ${actionbar([T("Imported ", "green"), score("#imported", CALC, "yellow"), T(" items from ", "green"), score("#chests", CALC, "yellow"), T(" chests.", "green")])}`,
  `execute if score #chests ${CALC} matches ${NEAR.chests}.. run tellraw @s ${snbt(T(`Imported from ${NEAR.chests} chests: click Import nearby chests again for the rest.`, "gold"))}`,
  `execute if score #partial ${CALC} matches 1.. run tellraw @s ${snbt([score("#partial", CALC, "gold"), T(" chests still hold items: filled shulker boxes, or kinds the sack has no room for.", "gold")])}`,
  `execute if score #imported ${CALC} matches 1.. at @s run playsound minecraft:item.bundle.insert player @s ~ ~ ~ 0.8 0.8`,
  `function ${NS}:view/vault`,
]);
await fn("near/x", [
  `scoreboard players set #y ${CALC} 0`,
  `function ${NS}:near/y`,
  `scoreboard players add #x ${CALC} 1`,
  `execute if score #x ${CALC} matches ..${2 * NEAR.across} positioned ~1 ~ ~ run function ${NS}:near/x`,
]);
await fn("near/y", [
  `scoreboard players set #z ${CALC} 0`,
  `function ${NS}:near/z`,
  `scoreboard players add #y ${CALC} 1`,
  `execute if score #y ${CALC} matches ..${2 * NEAR.up} positioned ~ ~1 ~ run function ${NS}:near/y`,
]);
await fn("near/z", [
  `execute if score #chests ${CALC} matches ${NEAR.chests}.. run return 0`,
  `execute if block ~ ~ ~ #${NS}:containers run function ${NS}:near/chest`,
  `scoreboard players add #z ${CALC} 1`,
  `execute if score #z ${CALC} matches ..${2 * NEAR.across} positioned ~ ~ ~1 run function ${NS}:near/z`,
]);
await fn("near/chest", [
  `data modify storage ${NS}:tmp list set value []`,
  `data modify storage ${NS}:tmp list set from block ~ ~ ~ Items`,
  `execute unless data storage ${NS}:tmp list[0] run return 0`,
  `scoreboard players operation #before ${CALC} = #imported ${CALC}`,
  `data modify storage ${NS}:tmp kept set value []`,
  `function ${NS}:near/entries`,
  `data modify block ~ ~ ~ Items set from storage ${NS}:tmp kept`,
  `execute if score #imported ${CALC} > #before ${CALC} run scoreboard players add #chests ${CALC} 1`,
  `execute if data storage ${NS}:tmp kept[0] run scoreboard players add #partial ${CALC} 1`,
]);
await fn("near/entries", [
  `execute unless data storage ${NS}:tmp list[0] run return 0`,
  `data modify storage ${NS}:tmp st set from storage ${NS}:tmp list[0]`,
  `data remove storage ${NS}:tmp list[0]`,
  `function ${NS}:near/entry`,
  `function ${NS}:near/entries`,
]);
await fn("near/entry", [
  `execute if data storage ${NS}:tmp st.components."minecraft:container"[0] run return run data modify storage ${NS}:tmp kept append from storage ${NS}:tmp st`,
  `function ${NS}:bank/stack`,
  `execute if score #left ${CALC} matches 1.. store result storage ${NS}:tmp st.count int 1 run scoreboard players get #left ${CALC}`,
  `execute if score #left ${CALC} matches 1.. run data modify storage ${NS}:tmp kept append from storage ${NS}:tmp st`,
]);

// -------------------------------------------------------------------- vault --

{
  const lines = [
    remember(MENU.vault),
    begin([icon(VAULT_ICON), T(" Vault", "gold")], 2),
    ...sumIds("#tot", VAULT_ENTRIES),
    ...fmtTo("total", "#tot", CALC),
    ...fmtTo("cap", "@s", "sack.cap"),
    await addMacro("vault_status", "body", msg([T("$(total)", "yellow"), T(" items  ·  up to ", "gray"), T("$(cap)", "white"), T(" of each", "gray")])),
    add("body", msg(T("Store everything puts your inventory rows here (the hotbar stays). Import empties your shulker boxes and ender chest.", "gray"))),
  ];
  for (const [gk, g] of VAULT_GROUPS.entries()) {
    lines.push(
      ...sumIds("#pt", groupEntries(gk)),
      ...fmtTo("n", "#pt", CALC),
      argSet("col", "yellow"),
      `execute if score #pt ${CALC} matches 0 run ${argSet("col", "dark_gray")}`,
      await addMacro(`vault_group/${g.id}`, "actions", button(
        [icon(g.icon), T(` ${g.label} `, g.color), T("$(n)", "$(col)")], 150, toMenu(MENU.vaultBase + gk),
        T(`${g.section}`, "gray"),
      )),
    );
  }
  lines.push(
    add("actions", button(T("Import boxes & ender chest", "green"), 150, toMenu(MENU.import),
      T("Empties every shulker box you carry or keep in the ender chest into the sack, then stores the empty boxes. Items with their own data (enchanted, named, damaged) go to Gear.", "gray"))),
    add("actions", button(T("Import nearby chests", "green"), 150, toMenu(MENU.importNear),
      T(`Empties chests, trapped chests, barrels and copper chests within ${NEAR.across} blocks (${NEAR.up} up and down) into the sack, up to ${NEAR.chests} chests per click. Filled shulker boxes stay in the chest.`, "gray"))),
    add("actions", button([icon("spyglass"), T(" Find", "yellow")], 150, toMenu(MENU.find), T("Find a stored item by a letter of its name.", "gray"))),
    add("actions", BACK("Sack", MENU.main)),
    SHOW,
  );
  await fn("view/vault", lines);
}
for (const [gk, g] of VAULT_GROUPS.entries()) {
  const entries = groupEntries(gk);
  await fn(`view/vault_group/${g.id}`, [
    remember(MENU.vaultBase + gk),
    begin([icon(g.icon), T(` ${g.label}`, g.color)], 2),
    ...sumIds("#pt", entries),
    ...fmtTo("total", "#pt", CALC),
    `execute if score #pt ${CALC} matches 0 run ${add("body", msg(T("Nothing stored here yet. Store everything or Import fills it.", "gray")))}`,
    `execute if score #pt ${CALC} matches 1.. run ${await addMacro(`vault_group_status/${g.id}`, "body", msg([T("$(total)", "yellow"), T(" stored", "gray")]))}`,
    ...QUARTERS,
    ...entries.map((e) => `execute if score @s ${store(e.id)} matches 1.. run function ${NS}:ui/row {i:${e.gi}}`),
    add("actions", BACK("Vault", MENU.vault)),
    add("actions", STORE_ALL),
    SHOW,
  ]);
}

// --------------------------------------------------------- old sacks (v1) --

await fn("remove_old_sacks", [
  `clear @s #${NS}:bundles[minecraft:custom_data~{sack:1b}]`,
  ...V1_SACKS.map((id) => `clear @s #${NS}:bundles[minecraft:custom_data~{sack:"${id}"}]`),
  `tag @s add ${NS}.no_v1_items`,
]);


// ----------------------------------------------------------------- loadouts --
//
// Hotbar sets. Switching saves the hotbar into the active set and loads the target set, one slot
// at a time, so an item is always either in a slot or in storage. A slot that holds the sack is
// left alone; a stored item for that slot drops at the player's feet. Items keep all their data:
// they are copied as NBT through the hand of a marker armor stand.
// Storage sacks:loadouts p<pid>: {active: <set>, s<set>: [inventory entries with Slot]}.
const STAND_L = `@e[type=minecraft:armor_stand,tag=${NS}.loadout,limit=1]`;
const LO = `${NS}:loadouts`;
await fn("loadout/switch", [
  `execute store result storage ${NS}:tmp lo.pid int 1 run scoreboard players get @s sack.pid`,
  `execute store result storage ${NS}:tmp lo.t int 1 run scoreboard players get #target ${CALC}`,
  `function ${NS}:loadout/begin with storage ${NS}:tmp lo`,
  `execute if score #same ${CALC} matches 1 run return run function ${NS}:view/loadouts`,
  `kill @e[type=minecraft:armor_stand,tag=${NS}.loadout]`,
  `execute at @s run summon minecraft:armor_stand ~ ~ ~ {Tags:["${NS}.loadout"],Invisible:1b,Marker:1b,NoGravity:1b,Silent:1b,Invulnerable:1b}`,
  `data modify storage ${NS}:tmp cur set value []`,
  ...Array.from({ length: 9 }, (_, n) => `function ${NS}:loadout/slot with storage ${NS}:tmp lo.s${n}`),
  `function ${NS}:loadout/finish with storage ${NS}:tmp lo`,
  `kill @e[type=minecraft:armor_stand,tag=${NS}.loadout]`,
  `playsound minecraft:item.armor.equip_generic player @s ~ ~ ~ 0.8 1.2`,
  `function ${NS}:view/loadouts`,
]);
// lo.a: the active set. lo.s<n>: per-slot arguments for loadout/slot.
await fn("loadout/begin", [
  `$execute unless data storage ${LO} p$(pid).active run data modify storage ${LO} p$(pid).active set value 1`,
  `$data modify storage ${NS}:tmp lo.a set from storage ${LO} p$(pid).active`,
  `$execute store success score #same ${CALC} if data storage ${LO} p$(pid){active:$(t)}`,
  ...Array.from({ length: 9 }, (_, n) =>
    `$data modify storage ${NS}:tmp lo.s${n} set value {n:${n},pid:$(pid),t:$(t)}`),
]);
await fn("loadout/slot", [
  // The sack stays where it is; a stored item for its slot is dropped so it is not lost.
  `$execute if items entity @s hotbar.$(n) #${NS}:bundles[minecraft:custom_data~{sack:"universal"}] run return run function ${NS}:loadout/drop with storage ${NS}:tmp lo.s$(n)`,
  `$execute if data entity @s Inventory[{Slot:$(n)b}] run data modify storage ${NS}:tmp cur append from entity @s Inventory[{Slot:$(n)b}]`,
  `$item replace entity @s hotbar.$(n) with minecraft:air`,
  `$execute unless data storage ${LO} p$(pid).s$(t)[{Slot:$(n)b}] run return 0`,
  `$data modify storage ${NS}:tmp one set from storage ${LO} p$(pid).s$(t)[{Slot:$(n)b}]`,
  `data remove storage ${NS}:tmp one.Slot`,
  `data modify entity ${STAND_L} equipment.mainhand set from storage ${NS}:tmp one`,
  `$item replace entity @s hotbar.$(n) from entity ${STAND_L} weapon.mainhand`,
]);
await fn("loadout/drop", [
  `$execute unless data storage ${LO} p$(pid).s$(t)[{Slot:$(n)b}] run return 0`,
  `$data modify storage ${NS}:tmp one set from storage ${LO} p$(pid).s$(t)[{Slot:$(n)b}]`,
  `data remove storage ${NS}:tmp one.Slot`,
  `execute at @s run summon minecraft:item ~ ~ ~ {Tags:["${NS}.loadout_drop"],PickupDelay:0s,Item:{id:"minecraft:stone"}}`,
  `data modify entity @e[type=minecraft:item,tag=${NS}.loadout_drop,limit=1,sort=nearest] Item set from storage ${NS}:tmp one`,
  `tag @e[type=minecraft:item,tag=${NS}.loadout_drop] remove ${NS}.loadout_drop`,
]);
await fn("loadout/finish", [
  `$data modify storage ${LO} p$(pid).s$(a) set from storage ${NS}:tmp cur`,
  `$data modify storage ${LO} p$(pid).active set value $(t)`,
]);

// The loadouts screen: one row per set with its items as icons; the active set is the hotbar.
await fn("view/loadouts", [
  remember(MENU.loadouts),
  `execute store result storage ${NS}:tmp lo.pid int 1 run scoreboard players get @s sack.pid`,
  `function ${NS}:loadout/init with storage ${NS}:tmp lo`,
  begin([icon("iron_pickaxe"), T(" Hotbar loadouts", "aqua")], 1),
  add("body", msg(T("Pick a set: your hotbar goes into the active set and the set you pick comes out. The sack stays in its slot.", "gray"))),
  ...Array.from({ length: LOADOUTS }, (_, k) => [
    `data modify storage ${NS}:tmp lo.k set value ${k + 1}`,
    `function ${NS}:loadout/row with storage ${NS}:tmp lo`,
  ]).flat(),
  add("actions", BACK("Sack", MENU.main, 300)),
  SHOW,
]);
await fn("loadout/init", [`$execute unless data storage ${LO} p$(pid).active run data modify storage ${LO} p$(pid).active set value 1`]);
await fn("loadout/row", [
  `data modify storage ${NS}:tmp src set value []`,
  `$execute store success score #act ${CALC} if data storage ${LO} p$(pid){active:$(k)}`,
  `execute if score #act ${CALC} matches 1 run function ${NS}:loadout/src_hotbar`,
  `$execute if score #act ${CALC} matches 0 run data modify storage ${NS}:tmp src set from storage ${LO} p$(pid).s$(k)`,
  `data modify storage ${NS}:tmp icons set value [""]`,
  `execute unless data storage ${NS}:tmp src[0] run data modify storage ${NS}:tmp icons append value {text:"empty",color:"dark_gray"}`,
  `function ${NS}:loadout/icons`,
  `data modify storage ${ARG} lo set value {mark:"  ",col:"white",tip:"Click to switch to this set."}`,
  `execute if score #act ${CALC} matches 1 run data modify storage ${ARG} lo set value {mark:"▶ ",col:"green",tip:"Your hotbar now."}`,
  `$data modify storage ${ARG} lo.k set value $(k)`,
  `$data modify storage ${ARG} lo.code set value ${MENU.loadoutBase / 10}$(k)`,
  `data modify storage ${ARG} lo.icons set from storage ${NS}:tmp icons`,
  `function ${NS}:loadout/row_add with storage ${ARG} lo`,
]);
await fn("loadout/src_hotbar", Array.from({ length: 9 }, (_, n) =>
  `execute unless items entity @s hotbar.${n} #${NS}:bundles[minecraft:custom_data~{sack:"universal"}] run data modify storage ${NS}:tmp src append from entity @s Inventory[{Slot:${n}b}]`));
await fn("loadout/icons", [
  `execute unless data storage ${NS}:tmp src[0] run return 0`,
  `data modify storage ${NS}:tmp key set string storage ${NS}:tmp src[0].id 10`,
  `data remove storage ${NS}:tmp src[0]`,
  `execute store result score #found ${CALC} run function ${NS}:bank/find with storage ${NS}:tmp`,
  `execute if score #found ${CALC} matches 1 run function ${NS}:item/load with storage ${NS}:tmp`,
  `execute if score #found ${CALC} matches 1 run data modify storage ${NS}:tmp icons append value {object:"atlas",sprite:""}`,
  `execute if score #found ${CALC} matches 1 run data modify storage ${NS}:tmp icons[-1].sprite set from storage ${ARG} it.sprite`,
  `execute if score #found ${CALC} matches 1 run data modify storage ${NS}:tmp icons append value " "`,
  `function ${NS}:loadout/icons`,
]);
await fn("loadout/row_add", [`$data modify storage ${VIEW} d.actions append value ${snbt(button(
  [T("$(mark)", "$(col)"), T("Set $(k)  ", "$(col)"), RAW("icons")], 300,
  { type: "minecraft:run_command", command: "/trigger sack.menu set $(code)" }, T("$(tip)", "gray"),
))}`]);


// --------------------------------------------------------------------- gear --
//
// Items with their own data (enchanted, named, damaged, filled) cannot become a count. Store
// everything and Import keep them whole in a per-player list, storage sacks:gear p<pid>.
await fn("bank/gear", [
  `execute if data storage ${NS}:tmp st.components."minecraft:custom_data".sack run return 0`,
  `data modify storage ${NS}:tmp g set from storage ${NS}:tmp st`,
  `data remove storage ${NS}:tmp g.Slot`,
  `execute store result storage ${NS}:tmp gp.pid int 1 run scoreboard players get @s sack.pid`,
  `function ${NS}:gear/add with storage ${NS}:tmp gp`,
  `scoreboard players operation #take ${CALC} = #left ${CALC}`,
  `scoreboard players set #left ${CALC} 0`,
  `scoreboard players operation #imported ${CALC} += #take ${CALC}`,
]);
await fn("gear/add", [`$data modify storage ${NS}:gear p$(pid) append from storage ${NS}:tmp g`]);

const GEAR_SHOWN = 60;
await fn("view/gear", [
  remember(MENU.gear),
  `execute store result storage ${NS}:tmp gp.pid int 1 run scoreboard players get @s sack.pid`,
  begin([icon("diamond_pickaxe"), T(" Gear", "dark_aqua")], 2),
  `data modify storage ${NS}:tmp gl set value []`,
  `function ${NS}:gear/load with storage ${NS}:tmp gp`,
  `execute unless data storage ${NS}:tmp gl[0] run ${add("body", msg(T("Nothing here yet. Store everything puts the tools, armour and other items with their own data from your inventory rows here; Import takes them out of shulker boxes.", "gray")))}`,
  `execute if data storage ${NS}:tmp gl[0] run ${add("body", msg(T("Items that keep their own data: enchantments, names, wear. Click one to take it out.", "gray")))}`,
  `scoreboard players set #gi ${CALC} 0`,
  `function ${NS}:gear/rows`,
  `execute if data storage ${NS}:tmp gl[0] run ${add("body", msg(T(`Only the first ${GEAR_SHOWN} are shown: take some out to see the rest.`, "gold")))}`,
  add("actions", BACK("Sack", MENU.main, ROW_WIDTH)),
  add("actions", STORE_ALL_WIDE),
  SHOW,
]);
await fn("gear/load", [`$data modify storage ${NS}:tmp gl set from storage ${NS}:gear p$(pid)`]);
await fn("gear/rows", [
  `execute unless data storage ${NS}:tmp gl[0] run return 0`,
  `execute if score #gi ${CALC} matches ${GEAR_SHOWN}.. run return 0`,
  `data modify storage ${NS}:tmp gs set from storage ${NS}:tmp gl[0]`,
  `data remove storage ${NS}:tmp gl[0]`,
  `scoreboard players add #gi ${CALC} 1`,
  `function ${NS}:gear/label`,
  `scoreboard players operation #code ${CALC} = #gi ${CALC}`,
  `scoreboard players add #code ${CALC} ${MENU.gearBase}`,
  `execute store result storage ${ARG} g.code int 1 run scoreboard players get #code ${CALC}`,
  `function ${NS}:gear/button with storage ${ARG} g`,
  `data modify storage ${VIEW} d.actions[-1].label set from storage ${NS}:tmp lab`,
  `function ${NS}:gear/rows`,
]);
/** tmp lab: icon, name (its custom name if it has one), count, ✦ when enchanted. */
await fn("gear/label", [
  `data modify storage ${NS}:tmp lab set value [""]`,
  `data modify storage ${NS}:tmp key set string storage ${NS}:tmp gs.id 10`,
  `execute store result score #found ${CALC} run function ${NS}:bank/find with storage ${NS}:tmp`,
  `execute if score #found ${CALC} matches 1 run function ${NS}:item/load with storage ${NS}:tmp`,
  `execute if score #found ${CALC} matches 1 run data modify storage ${NS}:tmp lab append value {object:"atlas",sprite:""}`,
  `execute if score #found ${CALC} matches 1 run data modify storage ${NS}:tmp lab[-1].sprite set from storage ${ARG} it.sprite`,
  `data modify storage ${NS}:tmp lab append value " "`,
  `execute if data storage ${NS}:tmp gs.components."minecraft:custom_name" run data modify storage ${NS}:tmp lab append from storage ${NS}:tmp gs.components."minecraft:custom_name"`,
  `execute unless data storage ${NS}:tmp gs.components."minecraft:custom_name" if score #found ${CALC} matches 1 run data modify storage ${NS}:tmp lab append from storage ${ARG} it.label`,
  `execute unless data storage ${NS}:tmp gs.components."minecraft:custom_name" if score #found ${CALC} matches 0 run data modify storage ${NS}:tmp lab append from storage ${NS}:tmp key`,
  `execute if data storage ${NS}:tmp gs.count unless data storage ${NS}:tmp gs{count:1} run function ${NS}:gear/count with storage ${NS}:tmp gs`,
  `execute if data storage ${NS}:tmp gs.components."minecraft:enchantments" run data modify storage ${NS}:tmp lab append value {text:" ✦",color:"light_purple"}`,
  `execute if data storage ${NS}:tmp gs.components."minecraft:stored_enchantments" run data modify storage ${NS}:tmp lab append value {text:" ✦",color:"light_purple"}`,
]);
await fn("gear/count", [`$data modify storage ${NS}:tmp lab append value {text:" ×$(count)",color:"yellow"}`]);
await fn("gear/button", [`$data modify storage ${VIEW} d.actions append value ${snbt(button(
  "", ROW_WIDTH, { type: "minecraft:run_command", command: "/trigger sack.menu set $(code)" },
  T("Click to take it out.", "gray"),
))}`]);
// Take gear item n (1-based): it drops at your feet and is picked up at once.
await fn("gear/take", [
  `execute store result storage ${NS}:tmp gp.pid int 1 run scoreboard players get @s sack.pid`,
  `execute store result storage ${NS}:tmp gp.i int 1 run scoreboard players get #gidx ${CALC}`,
  `function ${NS}:gear/take_at with storage ${NS}:tmp gp`,
  `function ${NS}:view/gear`,
]);
await fn("gear/take_at", [
  `$execute unless data storage ${NS}:gear p$(pid)[$(i)] run return 0`,
  `$data modify storage ${NS}:tmp one set from storage ${NS}:gear p$(pid)[$(i)]`,
  `$data remove storage ${NS}:gear p$(pid)[$(i)]`,
  `execute at @s run summon minecraft:item ~ ~ ~ {Tags:["${NS}.gear_drop"],PickupDelay:0s,Item:{id:"minecraft:stone"}}`,
  `data modify entity @e[type=minecraft:item,tag=${NS}.gear_drop,limit=1,sort=nearest] Item set from storage ${NS}:tmp one`,
  `tag @e[type=minecraft:item,tag=${NS}.gear_drop] remove ${NS}.gear_drop`,
  `playsound minecraft:item.armor.equip_generic player @s ~ ~ ~ 0.6 1.4`,
]);


// --------------------------------------------------------------------- find --
//
// Find by letter: a player cannot send typed text to a datapack (only /trigger numbers, and
// /function needs operator rights), so Find lists the stored items with a word that starts with
// the picked letter.
const LETTERS = "abcdefghijklmnopqrstuvwxyz".split("");
const byLetter = LETTERS.map((l) => [...ENTRIES].sort((a, b) => a.label.localeCompare(b.label)).filter((e) => e.label.toLowerCase().split(/[ ']+/).some((w) => w.startsWith(l))));
{
  const lines = [
    begin([icon("spyglass"), T(" Find", "yellow")], 7),
    add("body", msg(T("Pick the first letter of any word in the name: C finds Concrete, Cobblestone and Copper.", "gray"))),
  ];
  for (const [li, l] of LETTERS.entries()) {
    lines.push(
      `scoreboard players set #n ${CALC} 0`,
      ...byLetter[li].map((e) => `execute if score @s ${store(e.id)} matches 1.. run scoreboard players add #n ${CALC} 1`),
      `execute store result storage ${ARG} n int 1 run scoreboard players get #n ${CALC}`,
      `execute if score #n ${CALC} matches 0 run ${add("actions", button(T(l.toUpperCase(), "dark_gray"), 36, toMenu(MENU.findBase + li + 1), T("Nothing stored", "gray")))}`,
      `execute if score #n ${CALC} matches 1.. run ${await addMacro(`find_letter/${l}`, "actions", button(T(l.toUpperCase(), "yellow"), 36, toMenu(MENU.findBase + li + 1), T("$(n) kinds stored", "gray")))}`,
    );
  }
  lines.push(add("actions", BACK("Sack", MENU.main, 36 * 2)), SHOW);
  await fn("view/find", lines);
}
for (const [li, l] of LETTERS.entries()) {
  await fn(`view/find/${l}`, [
    begin([icon("spyglass"), T(` Find: ${l.toUpperCase()}`, "yellow")], 2),
    ...QUARTERS,
    `scoreboard players set #n ${CALC} 0`,
    ...byLetter[li].flatMap((e) => [
      `execute if score @s ${store(e.id)} matches 1.. run function ${NS}:ui/row {i:${e.gi}}`,
      `execute if score @s ${store(e.id)} matches 1.. run scoreboard players add #n ${CALC} 1`,
    ]),
    `execute if score #n ${CALC} matches 0 run ${add("body", msg(T(`Nothing stored with a word that starts with ${l.toUpperCase()}.`, "gray")))}`,
    add("actions", BACK("Letters", MENU.find, ROW_WIDTH)),
    add("actions", BACK("Sack", MENU.main, ROW_WIDTH)),
    SHOW,
  ]);
}

// Dyed shulker boxes stored before ALIASES existed: count them as plain boxes, once per player.
await fn("merge_boxes", [
  `tag @s add ${NS}.boxes_plain`,
  ...Object.entries(ALIASES).flatMap(([from, to]) => [
    `scoreboard objectives add ${store(from)} dummy`,
    `scoreboard players operation @s ${store(to)} += @s ${store(from)}`,
    `scoreboard players reset @s ${store(from)}`,
  ]),
]);

// --------------------------------------------------------- the sack itself --

await emit(`${NS}/recipe/sack.json`, json({
  type: "minecraft:crafting_shaped",
  category: "equipment",
  key: { "-": mc("string"), C: mc("chest"), "#": mc("leather"), B: mc("bundle") },
  pattern: ["-C-", "#B#", " # "],
  result: { id: SACK_ITEM, components: SACK_COMPONENTS },
}));
await emit(`${NS}/advancement/craft_sack.json`, json({
  criteria: { crafted: { trigger: "minecraft:recipe_crafted", conditions: { recipes: `${NS}:sack` } } },
  rewards: { function: `${NS}:first_sack` },
}));
await fn("first_sack", [
  `execute if score @s sack.tier matches 1.. run return 0`,
  `scoreboard players set @s sack.tier 1`,
  `function ${NS}:set_cap`,
  `tellraw @s [{"text":"Your sack collects raw materials now. ","color":"green"},{"text":"Right-click it to open the menu.","color":"gray"}]`,
]);

await emit(`${NS}/advancement/use_sack.json`, json({
  criteria: { used: { trigger: "minecraft:using_item", conditions: { item: { items: BUNDLES } } } },
  rewards: { function: `${NS}:open` },
}));
await fn("open", [
  `advancement revoke @s only ${NS}:use_sack`,
  // The advancement fires every tick while the button is held: open only on a fresh press.
  `execute if score @s sack.hold matches 1.. run return run scoreboard players set @s sack.hold 4`,
  `scoreboard players set @s sack.hold 4`,
  ...SACK_IDS.flatMap((id) => ["mainhand", "offhand"].map((hand) =>
    `execute if items entity @s weapon.${hand} #${NS}:bundles[minecraft:custom_data~{sack:"${id}"}] run return run function ${NS}:open_menu`)),
]);
// With the Sack UI mod, its server half tags the player sacks.modui and opens its own screen when
// sack.uiopen is set; without the mod, the dialog menu opens.
await fn("open_menu", [
  `execute if entity @s[tag=${NS}.modui] run return run scoreboard players set @s sack.uiopen 1`,
  `function ${NS}:view/main`,
]);
await emit(`${NS}/tags/item/bundles.json`, json({ values: BUNDLES }));

// ---------------------------------------------------- init, migration, tick --

await fn("init", [
  `scoreboard objectives add sack.menu trigger`,
  `scoreboard objectives add sack.withdraw trigger`,
  `scoreboard objectives add sack.buy trigger`,
  `scoreboard objectives add sack.tier dummy`,
  `scoreboard objectives add sack.cap dummy`,
  // The menu code of the last list screen, so Store everything can reopen it.
  `scoreboard objectives add sack.last dummy`,
  `scoreboard objectives add sack.uiopen dummy`,
  // 1: the player switched the magnet off (utility's Settings, the Sack UI mod).
  `scoreboard objectives add sack.magnet_off dummy`,
  // 1: the sack collects nothing on pickup (the same two settings screens).
  `scoreboard objectives add sack.auto_off dummy`,
  // Ticks the pickup line keeps off the actionbar, so another pack's message stays (timber sets it).
  `scoreboard objectives add sack.ab_hold dummy`,
  `scoreboard objectives add ${CALC} dummy`,
  ...UPGRADES.map((up) => `scoreboard objectives add ${owned(up.id)} dummy`),
  ...ALL.flatMap(({ mat }) => [
    `scoreboard objectives add ${store(mat.id)} dummy`,
    `scoreboard objectives add ${keep(mat.id)} dummy`,
  ]),
  `scoreboard players set #reserve ${CALC} ${HELD_RESERVE}`,
  `scoreboard players set #factor ${CALC} ${TIER_FACTOR}`,
  ...[3, 4, 8, 10, 20, 100, 1000].map((n) => `scoreboard players set #${n} ${CALC} ${n}`),
  ...ENTRIES.filter((e) => !e.collect).map((e) => `scoreboard objectives add ${store(e.id)} dummy`),
  `scoreboard objectives add sack.pid dummy`,
  // The entry table for the generic item path, and item id -> entry index for banking.
  `data remove storage ${NS}:items i`,
  ...ENTRIES.map((e) => `data modify storage ${NS}:items i${e.gi} set value ${snbt({
    id: e.id, item: mc(e.item), label: e.label, sprite: SPRITES[e.item], color: e.color,
    back: e.back, backl: e.backLabel, w: wBase(e.gi), t1: wBase(e.gi) + 1, t2: wBase(e.gi) + 2,
    t3: wBase(e.gi) + 3, pb: wBase(e.gi) + PUT_BACK, c: e.collect ? "$BYTE1" : "$BYTE0",
  }).replace('"$BYTE1"', "1b").replace('"$BYTE0"', "0b")}`),
  ...ENTRIES.map((e) => `data modify storage ${NS}:idx m.${e.item} set value ${e.gi}`),
  ...Object.entries(ALIASES).map(([from, to]) =>
    `data modify storage ${NS}:idx m.${from} set value ${ENTRIES.find((e) => e.item === to)!.gi}`),
  `data remove storage ${NS}:search k`,
  `scoreboard objectives add sack.hold dummy`,
  every(`${NS}:hands`, HANDS_TICKS),
  every(`${NS}:players`, 20),
]);

await fn("player_init", [
  `scoreboard players add @s sack.tier 0`,
  ...UPGRADES.map((up) => `scoreboard players add @s ${owned(up.id)} 0`),
  ...ALL.flatMap(({ mat }) => [
    `scoreboard players add @s ${store(mat.id)} 0`,
    `scoreboard players add @s ${keep(mat.id)} 0`,
  ]),
  `execute if entity @s[tag=sacks.ready_2026_08_09] if score @s sack.tier matches ..1 run function ${NS}:migrate_v1`,
  `function ${NS}:set_cap`,
  `tag @s add sacks.v2`,
]);
await fn("migrate_v1", [
  `scoreboard players set @s sack.tier 2`,
  `give @s ${SACK_ITEM}[${Object.entries(SACK_COMPONENTS).map(([k, v]) => `${k}=${JSON.stringify(v)}`).join(",")}]`,
  `tellraw @s [{"text":"Sacks v2: ","color":"gold"},{"text":"your four sacks are now one, at tier 2 (${capAt(2)} of each material). Everything you stored is still there.","color":"green"}]`,
]);

await fn("refill", [
  ...ALL.map(({ mat }) =>
    `execute if items entity @s weapon.mainhand ${mc(mat.item)} run return run function ${NS}:refill/${mat.id}`),
]);
await fn("withdraw", [
  `scoreboard players operation #gi ${CALC} = @s sack.withdraw`,
  `scoreboard players operation #gi ${CALC} /= #10 ${CALC}`,
  `scoreboard players remove #gi ${CALC} 1`,
  `execute unless score #gi ${CALC} matches 0..${ENTRIES.length - 1} run return 0`,
  `scoreboard players operation #off ${CALC} = @s sack.withdraw`,
  `scoreboard players operation #off ${CALC} %= #10 ${CALC}`,
  `execute store result storage ${NS}:tmp i int 1 run scoreboard players get #gi ${CALC}`,
  `function ${NS}:item/load with storage ${NS}:tmp`,
  `execute if score #off ${CALC} matches 0 run return run function ${NS}:view/item`,
  `execute if score #off ${CALC} matches ${PUT_BACK} run return run function ${NS}:item/put_back`,
  ...WITHDRAW_AMOUNTS.map((amount, ai) =>
    `execute if score #off ${CALC} matches ${ai + 1} run scoreboard players set #n ${CALC} ${amount}`),
  `execute if score #off ${CALC} matches 1..${WITHDRAW_AMOUNTS.length} run function ${NS}:item/take`,
]);
await fn("menu", [
  // Not for a sacks.quiet caller: that is the mod itself.
  `execute if score @s sack.menu matches ${MENU.main} if entity @s[tag=!${NS}.quiet] run return run function ${NS}:open_menu`,
  `execute if score @s sack.menu matches ${MENU.upgrades} run return run function ${NS}:view/upgrades`,
  `execute if score @s sack.menu matches ${MENU.deposit} run return run function ${NS}:deposit`,
  ...PAGES.map((p, pi) =>
    `execute if score @s sack.menu matches ${MENU.pageBase + pi} run return run function ${NS}:view/page/${p.id}`),
  `execute if score @s sack.menu matches ${MENU.vault} run return run function ${NS}:view/vault`,
  `execute if score @s sack.menu matches ${MENU.import} run return run function ${NS}:import/run`,
  `execute if score @s sack.menu matches ${MENU.importNear} run return run function ${NS}:near/run`,
  `execute if score @s sack.menu matches ${MENU.loadouts} run return run function ${NS}:view/loadouts`,
  `execute if score @s sack.menu matches ${MENU.gear} run return run function ${NS}:view/gear`,
  `execute if score @s sack.menu matches ${MENU.find} run return run function ${NS}:view/find`,
  ...LETTERS.map((l, li) => `execute if score @s sack.menu matches ${MENU.findBase + li + 1} run return run function ${NS}:view/find/${l}`),
  `execute if score @s sack.menu matches ${MENU.gearBase + 1}.. run scoreboard players operation #gidx ${CALC} = @s sack.menu`,
  `execute if score @s sack.menu matches ${MENU.gearBase + 1}.. run scoreboard players remove #gidx ${CALC} ${MENU.gearBase + 1}`,
  `execute if score @s sack.menu matches ${MENU.gearBase + 1}.. run return run function ${NS}:gear/take`,
  `execute if score @s sack.menu matches ${MENU.loadoutBase + 1}..${MENU.loadoutBase + LOADOUTS} run scoreboard players operation #target ${CALC} = @s sack.menu`,
  `execute if score @s sack.menu matches ${MENU.loadoutBase + 1}..${MENU.loadoutBase + LOADOUTS} run scoreboard players remove #target ${CALC} ${MENU.loadoutBase}`,
  `execute if score @s sack.menu matches ${MENU.loadoutBase + 1}..${MENU.loadoutBase + LOADOUTS} run return run function ${NS}:loadout/switch`,
  ...VAULT_GROUPS.map((g, gk) =>
    `execute if score @s sack.menu matches ${MENU.vaultBase + gk} run return run function ${NS}:view/vault_group/${g.id}`),
  `execute if score @s sack.menu matches ${MENU.detailBase} run return run function ${NS}:view/up/capacity`,
  ...UPGRADES.map((up, ui) =>
    `execute if score @s sack.menu matches ${MENU.detailBase + 1 + ui} run return run function ${NS}:view/up/${up.id}`),
]);
await fn("reopen", [
  ...PAGES.map((p, pi) =>
    `execute if score @s sack.last matches ${MENU.pageBase + pi} run return run function ${NS}:view/page/${p.id}`),
  ...VAULT_GROUPS.map((g, gk) =>
    `execute if score @s sack.last matches ${MENU.vaultBase + gk} run return run function ${NS}:view/vault_group/${g.id}`),
]);
await fn("buy", [
  `execute if score @s sack.buy matches ${BUY_CAPACITY} run function ${NS}:buy/capacity`,
  `execute if score @s sack.buy matches ${BUY_CAPACITY} run return run function ${NS}:view/up/capacity`,
  ...UPGRADES.flatMap((up, ui) => [
    `execute if score @s sack.buy matches ${buyCode(ui)} run function ${NS}:buy/${up.id}`,
    `execute if score @s sack.buy matches ${buyCode(ui)} run return run function ${NS}:view/up/${up.id}`,
  ]),
]);

const NEW_PID = `store result score @s sack.pid run scoreboard players add #next sack.pid 1`;
// A player who triggers before the next players run still needs the setup.
const INIT = [
  `execute if entity @s[tag=!${NS}.v2] run function ${NS}:player_init`,
  `execute unless score @s sack.pid matches 1.. ${NEW_PID}`,
];
// Triggers react within a tick, so they and the per-tick timers are the only tick lines.
await fn("tick", [
  `scoreboard players remove @a[scores={sack.hold=1..}] sack.hold 1`,
  `scoreboard players remove @a[scores={sack.ab_hold=1..}] sack.ab_hold 1`,
  ...["menu", "withdraw", "buy"].map((t) => `execute as @a[scores={sack.${t}=1..}] run function ${NS}:trigger/${t}`),
  // The Sack UI mod tags a player sacks.quiet for the one tick its trigger is handled in.
  `tag @a[tag=${NS}.quiet] remove ${NS}.quiet`,
]);
for (const t of ["menu", "withdraw", "buy"]) {
  await fn(`trigger/${t}`, [...INIT, `function ${NS}:${t}`, `scoreboard players set @s sack.${t} 0`, `scoreboard players enable @s sack.${t}`]);
}
await fn("hands", [
  every(`${NS}:hands`, HANDS_TICKS),
  `execute as @a[scores={sack.tier=1..}] if items entity @s weapon.mainhand #${NS}:materials run function ${NS}:refill`,
  `execute as @a[scores={${owned("magnet")}=1}] unless score @s sack.magnet_off matches 1 at @s as @e[type=minecraft:item,distance=..${MAGNET_RADIUS}] unless data entity @s Thrower run tp @s ~ ~ ~`,
]);
// Setup for a player who joined since the last run.
await fn("players", [
  every(`${NS}:players`, 20),
  `execute as @a[tag=!${NS}.v2] run function ${NS}:player_init`,
  `execute as @a[tag=!${NS}.no_v1_items] run function ${NS}:remove_old_sacks`,
  `execute as @a[tag=!${NS}.boxes_plain] run function ${NS}:merge_boxes`,
  `execute as @a unless score @s sack.pid matches 1.. ${NEW_PID}`,
  `scoreboard players enable @a sack.menu`,
  `scoreboard players enable @a sack.withdraw`,
  `scoreboard players enable @a sack.buy`,
]);

// Safe on every load: it only adds objectives and rewrites tables. Without it a new world has no sack.
await emit("minecraft/tags/function/load.json", json({ values: [`${NS}:init`] }));
await emit("minecraft/tags/function/tick.json", json({ values: [`${NS}:tick`] }));

// The Horizon mod's screen (mods/sack_ui) reads the same entries and groups: one table for both.
const uiGroups = [
  ...PAGES.map((p) => ["Collected", p.label, p.icon]),
  ...VAULT_GROUPS.map((g) => [g.section, g.label, g.icon]),
];
const uiGroupOf = (e: Entry) => (e.vaultGroup === undefined ? PAGES.findIndex((p) => p.label === e.backLabel) : PAGES.length + e.vaultGroup);
const rs = (s: string) => JSON.stringify(s);
await writeFile(join(ROOT, "mod-table.generated.rs"), [
  "// generated by datapacks/packs/sacks/generate.ts - do not edit",
  "/// (section, label, icon item) per sidebar group.",
  `pub const GROUPS: &[(&str, &str, &str)] = &[\n${uiGroups.map(([s, l, i]) => `    (${rs(s)}, ${rs(l)}, ${rs(i)}),`).join("\n")}\n];`,
  "/// (score suffix after `sack.`, item id, label, group index) per entry.",
  `pub const ENTRIES: &[(&str, &str, &str, u8)] = &[\n${ENTRIES.map((e) => `    (${rs(e.id)}, ${rs(e.item)}, ${rs(e.label)}, ${uiGroupOf(e)}),`).join("\n")}\n];`,
  "",
].join("\n"));

console.log(`${written.length} files, ${PAGES.length} pages, ${ALL.length} materials, ${UPGRADES.length} unlocks, tiers 1-${MAX_TIER}`);
