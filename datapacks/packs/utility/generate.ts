#!/usr/bin/env bun
/**
 * Emits the utility pack: the quick menu every other pack's menu hangs off.
 *
 * Run: bun generate.ts
 *
 * The menu is tagged `minecraft:quick_actions`, so the Quick Actions key (G by default)
 * opens it, and `minecraft:pause_screen_additions`, so the pause menu links to it.
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta, every } from "../../lib/datapack.ts";

// Travel is opt-in. The names also enter a command macro, so accept only plain labels.
type Place = { name: string; x: number; z: number };
const BACK = 99;
const file = process.env.HORIZON_TRAVEL_FILE;
const PLACES: Place[] = file ? await Bun.file(file).json() : [];
if (!Array.isArray(PLACES) || PLACES.length >= BACK || PLACES.some(place =>
  typeof place?.name !== "string" || !/^[\p{L}\p{N} ():.\-]{1,48}$/u.test(place.name) ||
  !place.name.trim() || [place.x, place.z].some(n => !Number.isInteger(n) || Math.abs(n) > 29_999_980)
)) throw new Error("Expected up to 98 Travel destinations with plain names and integer x and z inside the world.");

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);

const meta = createPackMeta("Quick menu — press G (Quick Actions) for the sack, settings, cookbook and relic books.");
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");
await clean();

const run = (command: string) => ({ type: "minecraft:run_command", command });

// ---------------------------------------------------------------- settings --
//
// Per-player settings that other packs read: timber.mode (timber), sack.magnet_off and sack.auto_off (sacks),
// and vl.to_sack (village_life: 0 = direct to Sack when owned, 1 = storehouse only).
// A player changes them with the trigger below; the Sack UI mod sets the same scores.
const PREFS = "utility.prefs";
const PREF = { timber: 1, magnet: 2, vl_sack: 3, auto: 4, show: 9 } as const;
const TIMBER_MODES = ["Always (sneak for one log)", "Only while sneaking", "Off"];
const open = (dialog: string) => ({ type: "minecraft:show_dialog", dialog });

await emit("utility/dialog/quick.json", {
  type: "minecraft:multi_action",
  title: { text: "Quick menu", color: "gold" },
  external_title: { text: "Quick menu (G)" },
  columns: 2,
  can_close_with_escape: true,
  pause: false,
  actions: [
    { label: { text: "Sack", color: "gold" }, width: 150, action: run("/trigger sack.menu set 1") },
    { label: { text: "Store everything", color: "aqua" }, width: 150, action: run("/trigger sack.menu set 3") },
    { label: { text: "Hotbar loadouts", color: "aqua" }, width: 150, action: run("/trigger sack.menu set 6") },
    { label: { text: "Sack upgrades", color: "yellow" }, width: 150, action: run("/trigger sack.menu set 2") },
    { label: { text: "Quest Book", color: "green" }, width: 150, action: run("/trigger quests set 1") },
    { label: { text: "Cookbook", color: "yellow" }, width: 150, action: open("cooking:cookbook") },
    { label: { text: "Relic books", color: "light_purple" }, width: 150, action: open("blessings:menu") },
    ...(PLACES.length ? [{ label: { text: "Travel", color: "green" }, width: 150, action: open("utility:travel") }] : []),
    { label: { text: "Settings", color: "white" }, width: 150, action: run(`/trigger ${PREFS} set ${PREF.show}`) },
  ],
});
await emit("minecraft/tags/dialog/quick_actions.json", { values: ["utility:quick"] });
await emit("minecraft/tags/dialog/pause_screen_additions.json", { values: ["utility:quick"] });

const NS = "utility";
await emit("minecraft/tags/function/load.json", { values: [`${NS}:load`] });
await emit("minecraft/tags/function/tick.json", { values: [`${NS}:tick`] });
await emit(`${NS}/function/load.mcfunction`, [
  `scoreboard objectives add ${PREFS} trigger`,
  "scoreboard objectives add timber.mode dummy",
  "scoreboard objectives add sack.magnet_off dummy",
  "scoreboard objectives add sack.auto_off dummy",
  "scoreboard objectives add vl.to_sack dummy",
  `function ${NS}:travel/load`,
  every(`${NS}:enable`, 20),
].join("\n"));
// A player who joined since the last run can use the triggers. Each handler enables its own again.
await emit(`${NS}/function/enable.mcfunction`, [
  every(`${NS}:enable`, 20),
  `scoreboard players enable @a ${PREFS}`,
  ...(PLACES.length ? ["scoreboard players enable @a utility.travel"] : []),
].join("\n"));
// Triggers react within a tick, so they stay in the tick function: two lines.
await emit(`${NS}/function/tick.mcfunction`, [
  `execute as @a[scores={${PREFS}=1..}] run function ${NS}:prefs_trigger`,
  ...(PLACES.length ? ["execute as @a[scores={utility.travel=1..}] at @s run function utility:travel/trigger"] : []),
].join("\n"));
await emit(`${NS}/function/prefs_trigger.mcfunction`, [
  `function ${NS}:prefs`,
  `scoreboard players set @s ${PREFS} 0`,
  `scoreboard players enable @s ${PREFS}`,
].join("\n"));
await emit(`${NS}/function/travel/trigger.mcfunction`, [
  `function ${NS}:travel/run`,
  "scoreboard players set @s utility.travel 0",
  "scoreboard players enable @s utility.travel",
].join("\n"));
await emit(`${NS}/function/prefs.mcfunction`, [
  `execute if score @s ${PREFS} matches ${PREF.timber} run scoreboard players add @s timber.mode 1`,
  `execute if score @s ${PREFS} matches ${PREF.timber} if score @s timber.mode matches ${TIMBER_MODES.length}.. run scoreboard players set @s timber.mode 0`,
  `execute if score @s ${PREFS} matches ${PREF.magnet} store success score @s sack.magnet_off unless score @s sack.magnet_off matches 1`,
  `execute if score @s ${PREFS} matches ${PREF.auto} store success score @s sack.auto_off unless score @s sack.auto_off matches 1`,
  `execute if score @s ${PREFS} matches ${PREF.vl_sack} store success score @s vl.to_sack unless score @s vl.to_sack matches 1`,
  `function ${NS}:settings`,
].join("\n"));
// The settings dialog, with each setting's current value in its button.
await emit(`${NS}/function/settings.mcfunction`, [
  ...TIMBER_MODES.map((label, mode) =>
    mode === 0
      ? `data modify storage ${NS}:settings timber set value "${label}"`
      : `execute if score @s timber.mode matches ${mode} run data modify storage ${NS}:settings timber set value "${label}"`),
  `data modify storage ${NS}:settings magnet set value "Not bought"`,
  `execute if score @s sack.u_magnet matches 1 run data modify storage ${NS}:settings magnet set value "On"`,
  `execute if score @s sack.u_magnet matches 1 if score @s sack.magnet_off matches 1 run data modify storage ${NS}:settings magnet set value "Off"`,
  `data modify storage ${NS}:settings auto set value "On"`,
  `execute if score @s sack.auto_off matches 1 run data modify storage ${NS}:settings auto set value "Off"`,
  `data modify storage ${NS}:settings vl_sack set value "On (when Sack owned)"`,
  `execute if score @s vl.to_sack matches 1 run data modify storage ${NS}:settings vl_sack set value "Off (storehouse only)"`,
  `function ${NS}:settings_show with storage ${NS}:settings`,
].join("\n"));
const settingsDialog = {
  type: "minecraft:multi_action",
  title: { text: "Settings", color: "white" },
  columns: 1,
  can_close_with_escape: true,
  pause: false,
  body: [{ type: "minecraft:plain_message", contents: { text: "Click a setting to change it. Only you are affected.", color: "gray" }, width: 300 }],
  actions: [
    { label: [{ text: "Timber: ", color: "gray" }, { text: "$(timber)", color: "white" }], width: 300, action: run(`/trigger ${PREFS} set ${PREF.timber}`) },
    { label: [{ text: "Sack auto-store: ", color: "gray" }, { text: "$(auto)", color: "white" }], width: 300, action: run(`/trigger ${PREFS} set ${PREF.auto}`) },
    { label: [{ text: "Sack magnet: ", color: "gray" }, { text: "$(magnet)", color: "white" }], width: 300, action: run(`/trigger ${PREFS} set ${PREF.magnet}`) },
    { label: [{ text: "Village collect to Sack: ", color: "gray" }, { text: "$(vl_sack)", color: "white" }], width: 300, action: run(`/trigger ${PREFS} set ${PREF.vl_sack}`) },
  ],
  exit_action: { label: { text: "Back" }, width: 300, action: open("utility:quick") },
};
await emit(`${NS}/function/settings_show.mcfunction`, `$dialog show @s ${JSON.stringify(settingsDialog)}`);

// ------------------------------------------------------------------ travel --
//
// Back returns to the previous position in any dimension.
const TRAVEL = "utility.travel";
const DIMS = ["minecraft:overworld", "minecraft:the_nether", "minecraft:the_end"];

await emit(`${NS}/dialog/travel.json`, {
  type: "minecraft:multi_action",
  title: { text: "Travel", color: "green" },
  columns: 1,
  can_close_with_escape: true,
  pause: false,
  body: [{ type: "minecraft:plain_message", contents: { text: "Choose a destination. Back returns to where you were before the last trip.", color: "gray" }, width: 300 }],
  actions: [
    ...PLACES.map((place, i) => ({
      label: [{ text: place.name, color: "white" }, { text: `  ${place.x}, ${place.z}`, color: "dark_gray" }],
      width: 300,
      action: run(`/trigger ${TRAVEL} set ${i + 1}`),
    })),
    { label: { text: "Back", color: "yellow" }, width: 300, action: run(`/trigger ${TRAVEL} set ${BACK}`) },
  ],
  exit_action: { label: { text: "Menu" }, width: 300, action: open("utility:quick") },
});

const SCORE = (axis: string) => `utility.back_${axis}`;
await emit(`${NS}/function/travel/load.mcfunction`, [
  `scoreboard objectives add ${TRAVEL} trigger`,
  ...["x", "y", "z", "dim", "set"].map((axis) => `scoreboard objectives add ${SCORE(axis)} dummy`),
].join("\n"));
await emit(`${NS}/function/travel/run.mcfunction`, [
  `execute if score @s ${TRAVEL} matches ${BACK} run return run function ${NS}:travel/back`,
  ...PLACES.map((place, i) =>
    `execute if score @s ${TRAVEL} matches ${i + 1} run return run function ${NS}:travel/go {x: ${place.x}, z: ${place.z}, name: "${place.name}"}`),
].join("\n"));
// Remembers where the player stands, in thousandths of a block, and a dimension index. Whole
// blocks are not enough: Horizon rounds `data get` where vanilla floors, which can land Back in a wall.
const SCALE = 1000;
await emit(`${NS}/function/travel/remember.mcfunction`, [
  ...["x", "y", "z"].map((axis, i) => `execute store result score @s ${SCORE(axis)} run data get entity @s Pos[${i}] ${SCALE}`),
  ...DIMS.map((dim, i) => `execute if dimension ${dim} run scoreboard players set @s ${SCORE("dim")} ${i}`),
  `scoreboard players set @s ${SCORE("set")} 1`,
].join("\n"));
await emit(`${NS}/function/travel/go.mcfunction`, [
  `function ${NS}:travel/remember`,
  `$execute store success score #ok ${TRAVEL} in minecraft:overworld run spreadplayers $(x) $(z) 0 1 false @s`,
  // No safe block in range (water or lava): drop in from the sky with slow falling.
  `$execute if score #ok ${TRAVEL} matches 0 in minecraft:overworld run tp @s $(x) 320 $(z)`,
  `execute if score #ok ${TRAVEL} matches 0 run effect give @s minecraft:slow_falling 30 0 true`,
  `$tellraw @s [{"text":"Travelled to ","color":"gray"},{"text":"$(name)","color":"green"},{"text":". Back is in the Travel menu.","color":"gray"}]`,
].join("\n"));
await emit(`${NS}/function/travel/back.mcfunction`, [
  `execute unless score @s ${SCORE("set")} matches 1 run return run tellraw @s {"text":"No trip to go back from yet.","color":"red"}`,
  ...["x", "y", "z"].map((axis) => `execute store result storage ${NS}:travel back.${axis} double ${1 / SCALE} run scoreboard players get @s ${SCORE(axis)}`),
  ...DIMS.map((dim, i) => `execute if score @s ${SCORE("dim")} matches ${i} run data modify storage ${NS}:travel back.dim set value "${dim}"`),
  // Remember the current spot first, so a second Back returns here.
  `function ${NS}:travel/remember`,
  `function ${NS}:travel/back_to with storage ${NS}:travel back`,
  `tellraw @s {"text":"Back where you were.","color":"gray"}`,
].join("\n"));
await emit(`${NS}/function/travel/back_to.mcfunction`, `$execute in $(dim) run tp @s $(x) $(y) $(z)`);

console.log("Generated the quick menu, its two dialog tags, the settings and travel.");
