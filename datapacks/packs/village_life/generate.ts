#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and the data/ tree for the village_life pack.
 *
 * Villagers who have homes (claimed beds) near a player form a village. The pack finds the
 * middle of their homes, picks the best open spot near it, shows a glowing bell post there and
 * asks. Once built, the bell opens the village panel: collect the work its villagers did since
 * your last visit, deliver optional requests, and watch the village grow.
 *
 * How: a marker at the bell holds the village state as scores; its radius follows the homes.
 * Work is computed from the in-game days since the last visit, so nothing runs while nobody is
 * there. No predicates and no dialog ids in functions: Horizon fails both (datapacks/README.md,
 * Horizon differences). Dialogs are built inline in storage and shown through a macro.
 *
 * Run: bun generate.ts
 */

import { createHash } from "node:crypto";
import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta, every } from "../../lib/datapack.ts";
import { ITEM_TABLE, SPRITES } from "../../lib/items.generated.ts";
import {
  CLEAR, CLUSTER, CROWD_PENALTY, DETECT_EVERY, DISTANCE_PENALTY, GOLEM_GAP_DAYS, GROUND, GUARD_TAGS, KEEP_APART,
  BORDER_PILLARS, BORDER_SECONDS, BURIED, LEVELS, MARGIN, MAX_RADIUS, MAX_ROLLS_PER_PROFESSION, MIN_RADIUS, MIN_VILLAGERS, NAMES, PATHS, PATH_BONUS,
  POST_STYLES, PROFESSIONS, PROPOSAL_PASSES, RADIUS_STEP, REQUESTS, REQUEST_GAP_DAYS, SCAN_RADIUS, SIGN_HEIGHT,
  SITE_SEARCH, SNOOZE_DAYS, STOREHOUSE_AT, STOREHOUSE_BLOCKS, STOREHOUSE_REACH, STOREHOUSE_SLOTS, STYLE_SAMPLE,
  TRADE_REFRESH_DAYS, TRADER_GAP_DAYS, WATER_PENALTY, type Good, type Perk, type PostBlock,
} from "./village_life.manifest.ts";
import { BUILDING_PALETTES, BUILDINGS, type BuildBlock, type PaletteSlot } from "./buildings.manifest.ts";

import { benefits, BULK_BASE, fields, JOB_BASE, MAX_BATCH, OFFERS, SITE, specs, SPEC_BASE, yields } from "./economy.ts";
import { management, objectives } from "./management.ts";
import { workforce, workstations } from "./workforce.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);
const NS = "village_life";
const T = "vl"; // temporary scores on fake players
const VIEW = `${NS}:view`;
const ARG = `${NS}:arg`;
const DATA = `${NS}:data`;

const HERE = `@e[type=minecraft:marker,tag=vl.here,limit=1]`;
const MINE = `@e[type=minecraft:marker,tag=vl.mine,limit=1]`;
const STORE = `@e[type=minecraft:marker,tag=vl.store_open,limit=1]`;
const VILLAGER = "type=minecraft:villager";
/** Everyone above ground, guards too: a village reaches as far as they live. */
const INHABITANT = `${VILLAGER},tag=!vl.buried`;
/** The places of a villager that belong to the village: the claimed bed and the workstation. */
const PLACES = ["home", "job_site"] as const;
const remembers = (place: (typeof PLACES)[number]) => `nbt={Brain:{memories:{"minecraft:${place}":{}}}}`;
const HOMED = remembers("home");
/** Villagers who live here: guards (GUARD_TAGS) are counted apart, and `buried` tags the underground ones. */
const RESIDENT = [VILLAGER, "tag=!vl.buried", ...GUARD_TAGS.map((t) => `nbt=!{Tags:[${JSON.stringify(t)}]}`)].join(",");
/**
 * Village state, one score each on the village marker. style: the post's style index + 1, or 0
 * for an adopted bell. golem: the day the golem perk last sent a golem.
 */
const STATE = [
  "day", "level", "done", "req", "reqday", "trader", "radius", "name", "style", "golem",
  "bld_active", "bld_stage", "bld_day", "bld_x", "bld_y", "bld_z", "bld_mask",
] as const;

/** Player actions, sent by dialog buttons through /trigger vl.act, or set by the Village UI mod. */
const ACT = {
  collect: 1, deliver: 2, build: 3, another: 4, stand: 5, later: 6, adopt: 7, panel: 8, close: 9,
  ...SITE, buildings: 10, trades: 11, bld_confirm: 12, bld_cancel: 13, bld_supply: 14, border: 15,
} as const;
const BLD_PICK_BASE = 20;
const another = 16;
const TRADE_BASE = 40;
// Index-based buttons must fail closed even when two catalogs have the same size.
const table = createHash("sha256").update(JSON.stringify([
  ACT, BLD_PICK_BASE, another, TRADE_BASE, BULK_BASE, JOB_BASE, SPEC_BASE, MAX_BATCH, fields,
  PROFESSIONS, LEVELS, yields, specs, benefits, BUILDINGS, OFFERS, REQUESTS,
])).digest().readUInt32BE() >>> 1;

/**
 * The Village UI mod (mods/village_ui) tags its players vl.modui. For them the panel and the
 * offer write a view into storage village_life:ui p<vl.pid> instead of a dialog, and leave a
 * code in vl.uiopen that the mod polls: a view, "done" (an action that shows nothing), or a note.
 */
const UI = { panel: 1, proposal: 2, done: 3 } as const;
const UI_STORE = `${NS}:ui`;
/** Notes for failed actions: the message everyone gets, and the vl.uiopen code the mod shows it by. */
const NOTES = [
  { slug: "expired", code: 4, text: "That offer has expired. Walk among the houses again.", color: "gray", tell: false },
  { slug: "noroom", code: 5, text: "No room here: the bell post needs 3×3 flat ground and 5 blocks of air.", color: "red", tell: false },
  { slug: "away", code: 6, text: "Walk back into the village first.", color: "gray", tell: false },
  { slug: "bellgone", code: 7, text: "That bell is gone.", color: "red", tell: true },
] as const;
const note = (slug: (typeof NOTES)[number]["slug"]) => call(`note/${slug}`);

const fn = (path: string, lines: string[]) => emit(`${NS}/function/${path}.mcfunction`, lines.filter(Boolean).join("\n"));
const call = (path: string) => `function ${NS}:${path}`;
const json = (v: unknown) => JSON.stringify(v);
/** JSON is valid SNBT; dialogs and text go into storage and entities as SNBT. */
const snbt = json;
const text = (t: string, color = "white", extra: object = {}) => ({ text: t, color, ...extra });
const score = (name: string, color = "yellow") => ({ score: { name, objective: T }, color });
const icon = (item: string) => {
  const sprite = SPRITES[item];
  if (!sprite) throw new Error(`No sprite for ${item}: run bun tools/item-table.ts`);
  return { object: "atlas", sprite };
};
const itemId = (item: string) => (item.startsWith("#") ? item : `minecraft:${item}`);
const toArg = (key: string, holder: string) => `execute store result storage ${ARG} ${key} int 1 run scoreboard players get ${holder} ${T}`;
const blockState = (b: PostBlock) =>
  `minecraft:${b.id}${b.properties ? `[${Object.entries(b.properties).map(([k, v]) => `${k}=${v}`).join(",")}]` : ""}`;

// -------------------------------------------------------------- checks on data --

for (let i = 1; i < LEVELS.length; i++) {
  const [a, b] = [LEVELS[i - 1], LEVELS[i]];
  if (b.villagers < a.villagers || b.requests < a.requests) throw new Error(`Level ${i + 1} needs less than level ${i}`);
}
if (MIN_RADIUS % RADIUS_STEP || MAX_RADIUS % RADIUS_STEP) throw new Error("MIN_RADIUS and MAX_RADIUS must be multiples of RADIUS_STEP");
const BUCKETS = Array.from({ length: (MAX_RADIUS - MIN_RADIUS) / RADIUS_STEP + 1 }, (_, i) => MIN_RADIUS + i * RADIUS_STEP);

// The footprint is the box the bell post spans. Its ground must hold, its air must be clear.
// Every style has the same shape, so the first one gives the footprint for all.
const BELL_POST = POST_STYLES[0].blocks;
const shape = (blocks: PostBlock[]) => blocks.map((b) => b.at.join(",")).sort().join(" ");
for (const s of POST_STYLES) if (shape(s.blocks) !== shape(BELL_POST)) throw new Error(`Post style ${s.id} has another shape`);
if (!BELL_POST.some((b) => b.at.join() === STOREHOUSE_AT.join() && STOREHOUSE_BLOCKS.includes(b.id))) throw new Error("The post needs a storehouse block at STOREHOUSE_AT");
const xs = BELL_POST.map((b) => b.at[0]), ys = BELL_POST.map((b) => b.at[1]), zs = BELL_POST.map((b) => b.at[2]);
const [x0, x1, y1, z0, z1] = [Math.min(...xs), Math.max(...xs), Math.max(...ys), Math.min(...zs), Math.max(...zs)];
const footprint: [number, number][] = [];
for (let x = x0; x <= x1; x++) for (let z = z0; z <= z1; z++) footprint.push([x, z]);
const ring: [number, number][] = [];
for (let x = x0 - 1; x <= x1 + 1; x++) for (let z = z0 - 1; z <= z1 + 1; z++) {
  if (x < x0 || x > x1 || z < z0 || z > z1) ring.push([x, z]);
}
const postBases = BELL_POST.filter((b) => b.at[1] === 0 && b.id !== "bell");
const bell = BELL_POST.find((b) => b.id === "bell");
if (!bell) throw new Error("BELL_POST needs a bell");

/** Each perk kind starts at the first level that lists it (0: no level does). */
const perkLevel = (kind: Perk["kind"]) => LEVELS.findIndex((l) => l.perks.some((p) => p.kind === kind)) + 1;
const traderLevel = perkLevel("trader");
const effectPerks = LEVELS.flatMap((l, i) => l.perks.flatMap((p) => (p.kind === "effect" ? [{ ...p, level: i + 1 }] : [])));

/** Sample points of the style vote, around the spot. */
const stylePoints: [number, number, number][] = [];
for (let x = -STYLE_SAMPLE.reach; x <= STYLE_SAMPLE.reach; x += STYLE_SAMPLE.step)
  for (let z = -STYLE_SAMPLE.reach; z <= STYLE_SAMPLE.reach; z += STYLE_SAMPLE.step)
    for (let y = STYLE_SAMPLE.below; y <= STYLE_SAMPLE.above; y += STYLE_SAMPLE.step) stylePoints.push([x, y, z]);

/** Where a storehouse can stand around the village marker, nearest first. */
const storeSpots: [number, number, number][] = [];
for (let x = -STOREHOUSE_REACH; x <= STOREHOUSE_REACH; x++) for (let y = -1; y <= 3; y++) for (let z = -STOREHOUSE_REACH; z <= STOREHOUSE_REACH; z++) storeSpots.push([x, y, z]);
// Squared distances use only + and *, which every JavaScript engine rounds the same; Math.hypot does not.
const sq = (x: number, y: number, z: number) => x * x + y * y + z * z;
storeSpots.sort((a, b) => sq(...a) - sq(...b) || a[0] - b[0] || a[1] - b[1] || a[2] - b[2]);

/** Candidate spots around the middle of the homes, nearest first. */
const candidates: { dx: number; dz: number; pen: number }[] = [];
for (let dx = -SITE_SEARCH; dx <= SITE_SEARCH; dx++) for (let dz = -SITE_SEARCH; dz <= SITE_SEARCH; dz++) {
  candidates.push({ dx, dz, pen: -Math.round(Math.sqrt(dx * dx + dz * dz) * DISTANCE_PENALTY) });
}
candidates.sort((a, b) => b.pen - a.pen || a.dx - b.dx || a.dz - b.dz);

/** Offsets within reach of a player, nearest first: where a rung bell can be. */
const reach: [number, number, number][] = [];
for (let x = -5; x <= 5; x++) for (let y = -3; y <= 4; y++) for (let z = -5; z <= 5; z++) {
  if (sq(x, y - 1.6, z) <= 5.5 * 5.5) reach.push([x, y, z]);
}
// Ties break on x, y, z so every JavaScript engine writes the same order.
reach.sort((a, b) => sq(a[0], a[1] - 1.6, a[2]) - sq(b[0], b[1] - 1.6, b[2]) || a[0] - b[0] || a[1] - b[1] || a[2] - b[2]);

// ------------------------------------------------------------------- the pack --

const meta = createPackMeta("Village Life — villages form around your villagers' homes, work for you and grow");
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");
await clean();

await emit("minecraft/tags/function/load.json", { values: [`${NS}:load`] });
await emit("minecraft/tags/function/tick.json", { values: [`${NS}:tick`] });
await emit(`${NS}/tags/block/ground.json`, { values: [...GROUND, ...PATHS].map(itemId) });
await emit(`${NS}/tags/block/path.json`, { values: PATHS.map(itemId) });
await emit(`${NS}/tags/block/clear.json`, { values: CLEAR.map(itemId) });
await emit(`${NS}/tags/block/storehouse.json`, { values: STOREHOUSE_BLOCKS.map(itemId) });
for (const st of POST_STYLES) await emit(`${NS}/tags/block/style/${st.id}.json`, { values: st.match.map(itemId) });

const admin = management(TRADE_BASE);
for (const [path, lines] of Object.entries({...admin.files, ...workforce()})) await fn(path, lines);
await emit(`${NS}/tags/block/workstations.json`, { values: workstations });
await fn("load", [
  `scoreboard objectives add ${T} dummy`,
  `scoreboard objectives add vl.ring minecraft.custom:minecraft.bell_ring`,
  `scoreboard objectives add vl.act trigger`,
  `scoreboard objectives add vl.pid dummy`,
  `scoreboard objectives add vl.market dummy`,
  `scoreboard objectives add vl.uiopen dummy`,
  // Buildings a player saw finished. The Quest Book reads it.
  `scoreboard objectives add vl.built dummy`,
  // Detection passes until the border pillars of this player's village go.
  `scoreboard objectives add vl.border dummy`,
  ...[...STATE, ...objectives].map((s) => `scoreboard objectives add vl.${s} dummy`),
  call("jobs/load"),
  // On a proposal marker: time left, kind, middle of the homes, homed villager count.
  ...["ttl", "kind", "cx", "cy", "cz", "count"].map((s) => `scoreboard objectives add vl.${s} dummy`),
  // On villagers while a pass runs: home position and offsets.
  ...["hx", "hy", "hz", "dx", "dz"].map((s) => `scoreboard objectives add vl.${s} dummy`),
  // `time query time` is the overworld clock in ticks; sleeping advances it. In 26.3,
  // `time query day` is the tick inside the day timeline, not a day count.
  `scoreboard players set #ticks_per_day ${T} 24000`,
  `scoreboard players set #2 ${T} 2`,
  `scoreboard players set #10 ${T} 10`,
  `scoreboard players set #step ${T} ${RADIUS_STEP}`,
  `scoreboard players set #-1 ${T} -1`,
  `scoreboard players set #founding ${T} 0`,
  `data modify storage ${DATA} names set value ${snbt(NAMES)}`,
  every(`${NS}:pass`, DETECT_EVERY),
  every(`${NS}:players`, 20),
]);

// A bell ring and a village action react within a tick: the only tick lines.
await fn("tick", [
  `execute as @a[scores={vl.ring=1..}] at @s run ${call("ring_trigger")}`,
  `execute as @a[scores={vl.act=1..}] at @s run ${call("act_trigger")}`,
]);
const NEEDS_PID = `execute unless score @s vl.pid matches 1.. run ${call("pid")}`;
await fn("ring_trigger", [NEEDS_PID, call("ring")]);
await fn("act_trigger", [NEEDS_PID, call("act"), `scoreboard players enable @s vl.act`]);
// A player who joined since the last run gets an id and can use the trigger.
await fn("players", [
  every(`${NS}:players`, 20),
  `scoreboard players enable @a vl.act`,
  `execute as @a run ${NEEDS_PID}`,
]);

await fn("pid", [`scoreboard players add #pids ${T} 1`, `scoreboard players operation @s vl.pid = #pids ${T}`]);

await fn("time", [
  `execute store result score #today ${T} run time query time`,
  `scoreboard players operation #today ${T} /= #ticks_per_day ${T}`,
]);

/** Tags the village whose radius covers the player as vl.here. */
await fn("find", [
  `tag @e[type=minecraft:marker,tag=vl.here] remove vl.here`,
  ...BUCKETS.map((r) => `tag @e[type=minecraft:marker,tag=vl.village,scores={vl.radius=${r}},distance=..${r}] add vl.near`),
  `tag @e[type=minecraft:marker,tag=vl.near,sort=nearest,limit=1] add vl.here`,
  `tag @e[type=minecraft:marker,tag=vl.near] remove vl.near`,
]);

/** #near is 1 when the player stands within KEEP_APART of a village's edge. */
await fn("near_village", [
  `scoreboard players set #near ${T} 0`,
  ...BUCKETS.map((r) => `execute if entity @e[type=minecraft:marker,tag=vl.village,scores={vl.radius=${r}},distance=..${r + KEEP_APART}] run scoreboard players set #near ${T} 1`),
]);

// ------------------------------------------------------------- the slow pass --

await fn("pass", [
  every(`${NS}:pass`, DETECT_EVERY),
  call("time"),
  `execute as @e[type=minecraft:marker,tag=vl.snooze] if score @s vl.day <= #today ${T} run kill @s`,
  `execute store result score #hour ${T} run time query day`,
  `execute as @e[type=minecraft:marker,tag=vl.village] at @s if entity @a[distance=..64] run ${call("market/check")}`,
  `execute as @e[type=minecraft:marker,tag=vl.village,scores={vl.bld_active=1..,vl.bld_stage=0..3}] at @s if entity @a[distance=..64] run ${call("build/tick")}`,
  `execute as @e[type=minecraft:marker,tag=vl.village,tag=vl.managed] at @s if entity @a[distance=..${MAX_RADIUS}] run ${call("jobs/enforce")}`,
  `scoreboard players remove @e[type=minecraft:marker,tag=vl.proposal] vl.ttl 1`,
  `execute as @e[type=minecraft:marker,tag=vl.proposal,scores={vl.ttl=..0}] at @s run ${call("proposal/snooze")}`,
  `execute as @e[type=minecraft:marker,tag=vl.proposal,scores={vl.kind=1..2}] at @s run particle minecraft:end_rod ~ ~2.5 ~ 0.7 1.2 0.7 0.01 6`,
  `scoreboard players remove @a[scores={vl.border=1..}] vl.border 1`,
  `execute unless entity @a[scores={vl.border=1..}] run kill @e[type=minecraft:block_display,tag=vl.pillar]`,
  `execute as @a[gamemode=!spectator] at @s run ${call("detect/check")}`,
  effectPerks.length ? `execute as @a[gamemode=!spectator] at @s run ${call("perk/inside")}` : "",
]);

// Anchor every display at the marker. Unloading the stall's far edge cannot split the set.
const market = "@e[type=minecraft:block_display,tag=vl.market,distance=..0.1]";
const stall = (id: string, x: number, y: number, z: number, w: number, h: number, d: number) =>
  `summon minecraft:block_display ~ ~ ~ {Tags:["vl.market"],block_state:{id:"minecraft:${id}"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[${x}f,${y}f,${z}f],scale:[${w}f,${h}f,${d}f]}}`;
const stallSpace = [-1, 0, 1].flatMap(x => [
  `if block ~${x} ~-1 ~-4 #${NS}:ground`,
  ...[0, 1, 2].map(y => `if block ~${x} ~${y} ~-4 minecraft:air`),
]).join(" ");
await fn("market/check", [
  // Adopted bells have no fixed ground height. Leave their surroundings alone.
  `execute if score @s vl.kind matches 1 if score @s vl.level matches 2.. if score #hour ${T} matches 0..11999 if block ~ ~2 ~ minecraft:bell ${stallSpace} run return run ${call("market/open")}`,
  `execute if entity ${market} run kill ${market}`,
]);
await fn("market/open", [
  `execute if entity ${market} if score @s vl.market = @s vl.level run return 0`,
  `execute if entity ${market} run kill ${market}`,
  "scoreboard players operation @s vl.market = @s vl.level",
  stall("spruce_planks", -1.15, 0, -4.4, 2.3, 0.8, 0.8),
  stall("melon", -0.75, 0.8, -4.25, 0.5, 0.5, 0.5),
  stall("pumpkin", 0.05, 0.8, -4.25, 0.5, 0.5, 0.5),
  "execute unless score @s vl.level matches 3.. run return 0",
  ...[-1.3, 1.15].map(x => stall("spruce_log", x, 0, -4.1, 0.15, 2.25, 0.2)),
  ...Array.from({ length: 5 }, (_, i) =>
    stall(i % 2 ? "white_wool" : "red_wool", Number((-1.5 + i * 0.6).toFixed(1)), 2.25, -4.5, 0.6, 0.22, 1)),
  "execute unless score @s vl.level matches 4.. run return 0",
  ...[-1.05, 0.75].map(x => stall("shroomlight", x, 1.95, -4.15, 0.3, 0.3, 0.3)),
]);

await fn("detect/check", [
  `execute if entity @e[type=minecraft:marker,tag=vl.proposal,distance=..96] run return 0`,
  `execute if entity @e[type=minecraft:marker,tag=vl.snooze,distance=..64] run return 0`,
  call("near_village"),
  `execute if score #near ${T} matches 1 run return 0`,
  `execute store result score #homes ${T} if entity @e[${RESIDENT},distance=..${SCAN_RADIUS},${HOMED}]`,
  `execute if score #homes ${T} matches ..${MIN_VILLAGERS - 1} run return 0`,
  `execute as @e[${VILLAGER},distance=..${SCAN_RADIUS}] at @s run ${call("buried")}`,
  `execute store result score #homes ${T} if entity @e[${RESIDENT},distance=..${SCAN_RADIUS},${HOMED}]`,
  `execute if score #homes ${T} matches ..${MIN_VILLAGERS - 1} run return 0`,
  `scoreboard players set #at_bell ${T} 0`,
  call("plan/start"),
]);

/** As a villager: tags it vl.buried when it is underground (BURIED), and clears the tag when it is not. */
await fn("buried", [
  `tag @s remove vl.buried`,
  ...[[0, 0], [1, 0], [-1, 0], [0, 1], [0, -1]].map(([x, z]) => {
    const box = BURIED.around + 2;
    return `execute positioned ~${x * BURIED.around} ~ ~${z * BURIED.around} positioned over motion_blocking_no_leaves ` +
      `positioned ~-${box} ~-${BURIED.depth} ~-${box} if entity @s[dx=${2 * box},dy=512,dz=${2 * box}] run return 0`;
  }),
  `tag @s add vl.buried`,
]);

// ----------------------------------------------------------------- planning --
// As the player. Finds the homes that belong together, their middle and their spread, and
// leaves a proposal marker at the best spot for a bell post (kind 1), at a bell the villagers
// already use (kind 2), or at the middle when no spot fits (kind 3).

await fn("plan/start", [
  `execute as @e[${VILLAGER},distance=..${SCAN_RADIUS}] at @s run ${call("buried")}`,
  `tag @e[${RESIDENT},distance=..${SCAN_RADIUS},${HOMED}] add vl.homed`,
  `execute as @e[tag=vl.homed] store result score @s vl.hx run data get entity @s Brain.memories."minecraft:home".value.pos[0]`,
  `execute as @e[tag=vl.homed] store result score @s vl.hy run data get entity @s Brain.memories."minecraft:home".value.pos[1]`,
  `execute as @e[tag=vl.homed] store result score @s vl.hz run data get entity @s Brain.memories."minecraft:home".value.pos[2]`,
  `tag @e[tag=vl.homed,sort=nearest,limit=1] add vl.seed`,
  `scoreboard players operation #sx ${T} = @e[tag=vl.seed,limit=1] vl.hx`,
  `scoreboard players operation #sz ${T} = @e[tag=vl.seed,limit=1] vl.hz`,
  `scoreboard players operation #cy ${T} = @e[tag=vl.seed,limit=1] vl.hy`,
  `execute as @e[tag=vl.homed] run ${call("plan/offset")}`,
  `tag @e[tag=vl.homed,scores={vl.dx=-${CLUSTER}..${CLUSTER},vl.dz=-${CLUSTER}..${CLUSTER}}] add vl.member`,
  `execute store result score #count ${T} if entity @e[tag=vl.member]`,
  `execute if score #count ${T} matches ${MIN_VILLAGERS}.. run ${call("plan/bounds")}`,
  `execute if score #count ${T} matches ..${MIN_VILLAGERS - 1} if score #at_bell ${T} matches 1 run title @s actionbar ${snbt([text("Only ", "gray"), score("#count"), text(` villagers have a home near this bell. A village needs ${MIN_VILLAGERS}: give them beds.`, "gray")])}`,
  `tag @e[tag=vl.homed] remove vl.member`,
  `tag @e[tag=vl.homed] remove vl.seed`,
  `tag @e[tag=vl.homed] remove vl.meet`,
  `tag @e[tag=vl.homed] remove vl.homed`,
]);

await fn("plan/offset", [
  `scoreboard players operation @s vl.dx = @s vl.hx`,
  `scoreboard players operation @s vl.dx -= #sx ${T}`,
  `scoreboard players operation @s vl.dz = @s vl.hz`,
  `scoreboard players operation @s vl.dz -= #sz ${T}`,
]);

/** #r = half the larger spread + MARGIN, clamped and rounded up to RADIUS_STEP. */
const radiusFromSpread = (spread: string) => [
  `scoreboard players operation #r ${T} = ${spread} ${T}`,
  `scoreboard players add #r ${T} ${MARGIN + RADIUS_STEP - 1}`,
  `scoreboard players operation #r ${T} /= #step ${T}`,
  `scoreboard players operation #r ${T} *= #step ${T}`,
  `execute if score #r ${T} matches ..${MIN_RADIUS - 1} run scoreboard players set #r ${T} ${MIN_RADIUS}`,
  `execute if score #r ${T} matches ${MAX_RADIUS + 1}.. run scoreboard players set #r ${T} ${MAX_RADIUS}`,
];

await fn("plan/bounds", [
  `scoreboard players set #minx ${T} 2147483647`,
  `scoreboard players set #minz ${T} 2147483647`,
  `scoreboard players set #maxx ${T} -2147483647`,
  `scoreboard players set #maxz ${T} -2147483647`,
  `scoreboard players operation #minx ${T} < @e[tag=vl.member] vl.hx`,
  `scoreboard players operation #maxx ${T} > @e[tag=vl.member] vl.hx`,
  `scoreboard players operation #minz ${T} < @e[tag=vl.member] vl.hz`,
  `scoreboard players operation #maxz ${T} > @e[tag=vl.member] vl.hz`,
  `scoreboard players operation #cx ${T} = #minx ${T}`,
  `scoreboard players operation #cx ${T} += #maxx ${T}`,
  `scoreboard players operation #cx ${T} /= #2 ${T}`,
  `scoreboard players operation #cz ${T} = #minz ${T}`,
  `scoreboard players operation #cz ${T} += #maxz ${T}`,
  `scoreboard players operation #cz ${T} /= #2 ${T}`,
  `scoreboard players operation #spread ${T} = #maxx ${T}`,
  `scoreboard players operation #spread ${T} -= #minx ${T}`,
  `scoreboard players operation #sz2 ${T} = #maxz ${T}`,
  `scoreboard players operation #sz2 ${T} -= #minz ${T}`,
  `scoreboard players operation #spread ${T} > #sz2 ${T}`,
  `scoreboard players operation #spread ${T} /= #2 ${T}`,
  ...radiusFromSpread("#spread"),
  `summon minecraft:marker ~ ~ ~ {Tags:["vl.proposal","vl.new"]}`,
  `scoreboard players operation @e[tag=vl.new] vl.pid = @s vl.pid`,
  `scoreboard players operation @e[tag=vl.new] vl.cx = #cx ${T}`,
  `scoreboard players operation @e[tag=vl.new] vl.cy = #cy ${T}`,
  `scoreboard players operation @e[tag=vl.new] vl.cz = #cz ${T}`,
  `scoreboard players operation @e[tag=vl.new] vl.radius = #r ${T}`,
  `scoreboard players operation @e[tag=vl.new] vl.count = #count ${T}`,
  `scoreboard players set @e[tag=vl.new] vl.ttl ${PROPOSAL_PASSES}`,
  `scoreboard players set @e[tag=vl.new] vl.kind 1`,
  // A bell rung by the player: propose that bell.
  `execute if score #at_bell ${T} matches 1 run tp @e[tag=vl.new,limit=1] @e[type=minecraft:marker,tag=vl.rung,limit=1]`,
  `execute if score #at_bell ${T} matches 1 run scoreboard players set @e[tag=vl.new] vl.kind 2`,
  // A bell the villagers already gather at, if it still stands.
  `execute if score #at_bell ${T} matches 0 run tag @e[tag=vl.member,nbt={Brain:{memories:{"minecraft:meeting_point":{}}}},limit=1] add vl.meet`,
  `execute if score #at_bell ${T} matches 0 if entity @e[tag=vl.meet] run ${call("plan/meeting_point")}`,
  // Otherwise the best spot near the middle of the homes.
  `execute as @e[tag=vl.new,scores={vl.kind=1}] run ${call("proposal/to_middle")}`,
  `execute as @e[tag=vl.new,scores={vl.kind=1}] at @s run ${call("site/search")}`,
  `execute as @e[tag=vl.new] at @s run ${call("proposal/preview")}`,
  `tag @e[tag=vl.new] remove vl.new`,
  call("proposal/dialog"),
]);

await fn("plan/meeting_point", [
  `execute store result storage ${ARG} x int 1 run data get entity @e[tag=vl.meet,limit=1] Brain.memories."minecraft:meeting_point".value.pos[0]`,
  `execute store result storage ${ARG} y int 1 run data get entity @e[tag=vl.meet,limit=1] Brain.memories."minecraft:meeting_point".value.pos[1]`,
  `execute store result storage ${ARG} z int 1 run data get entity @e[tag=vl.meet,limit=1] Brain.memories."minecraft:meeting_point".value.pos[2]`,
  `function ${NS}:plan/meeting_bell with storage ${ARG}`,
]);
// The memory outlives a removed bell: check the block.
await fn("plan/meeting_bell", [
  `$execute if block $(x) $(y) $(z) minecraft:bell run tp @e[tag=vl.new,limit=1] $(x) $(y) $(z)`,
  `$execute if block $(x) $(y) $(z) minecraft:bell run scoreboard players set @e[tag=vl.new] vl.kind 2`,
]);

await fn("proposal/to_middle", [
  `execute store result storage ${ARG} x int 1 run scoreboard players get @s vl.cx`,
  `execute store result storage ${ARG} y int 1 run scoreboard players get @s vl.cy`,
  `execute store result storage ${ARG} z int 1 run scoreboard players get @s vl.cz`,
  `function ${NS}:proposal/tp with storage ${ARG}`,
]);
await fn("proposal/tp", [`$tp @s $(x) $(y) $(z)`]);

// ------------------------------------------------------------- site search --
// As the proposal marker at the middle of the homes. Scores each candidate column and moves
// the marker to the best one, or marks the proposal kind 3 when none fits.

await fn("site/search", [
  `scoreboard players set #best ${T} -1000000`,
  `summon minecraft:marker ~ ~ ~ {Tags:["vl.best"]}`,
  ...candidates.flatMap(({ dx, dz, pen }) => [
    `scoreboard players set #pen ${T} ${pen}`,
    `execute positioned ~${dx} ~ ~${dz} positioned over motion_blocking_no_leaves run ${call("site/eval")}`,
  ]),
  `execute if score #best ${T} matches -999999.. run tp @s @e[type=minecraft:marker,tag=vl.best,limit=1]`,
  `execute if score #best ${T} matches -999999.. at @s run ${call("style/pick")}`,
  `execute if score #best ${T} matches ..-1000000 run scoreboard players set @s vl.kind 3`,
  `kill @e[type=minecraft:marker,tag=vl.best]`,
]);

/** #ok is 1 when the bell post fits here: flat solid ground, clear air, not on a roof. */
await fn("site/fits", [
  `scoreboard players set #ok ${T} 0`,
  ...footprint.map(([x, z]) => `execute unless block ~${x} ~-1 ~${z} #${NS}:ground run return 0`),
  ...footprint.flatMap(([x, z]) => Array.from({ length: y1 + 1 }, (_, y) => `execute unless block ~${x} ~${y} ~${z} #${NS}:clear run return 0`)),
  // A roof has a room under it; the ground does not.
  `execute if block ~ ~-2 ~ #minecraft:air run return 0`,
  `execute if block ~ ~-3 ~ #minecraft:air run return 0`,
  `scoreboard players set #ok ${T} 1`,
]);

await fn("site/eval", [
  call("site/fits"),
  `execute if score #ok ${T} matches 0 run return 0`,
  `execute if entity @e[type=minecraft:marker,tag=vl.reject,distance=..4] run return 0`,
  `scoreboard players operation #s ${T} = #pen ${T}`,
  ...ring.flatMap(([x, z]) => [
    `execute if block ~${x} ~-1 ~${z} #${NS}:path run scoreboard players add #s ${T} ${PATH_BONUS}`,
    `execute if block ~${x} ~-1 ~${z} minecraft:water run scoreboard players remove #s ${T} ${WATER_PENALTY}`,
    `execute unless block ~${x} ~ ~${z} #${NS}:clear run scoreboard players remove #s ${T} ${CROWD_PENALTY}`,
    `execute unless block ~${x} ~1 ~${z} #${NS}:clear run scoreboard players remove #s ${T} ${CROWD_PENALTY}`,
  ]),
  // A post on a path would block it.
  ...postBases.map((b) => `execute if block ~${b.at[0]} ~-1 ~${b.at[2]} #${NS}:path run scoreboard players remove #s ${T} ${PATH_BONUS * 2}`),
  `execute if score #s ${T} > #best ${T} run ${call("site/take")}`,
]);

await fn("site/take", [
  `scoreboard players operation #best ${T} = #s ${T}`,
  `tp @e[type=minecraft:marker,tag=vl.best,limit=1] ~ ~ ~`,
]);

// ---------------------------------------------------------------- proposals --

const GLOW = 16766287; // warm gold outline

await fn("proposal/preview", [
  `execute if score @s vl.kind matches 1 run ${call("proposal/ghost_post")}`,
  `execute if score @s vl.kind matches 2 run summon minecraft:block_display ~ ~ ~ {Tags:["vl.ghost"],Glowing:1b,glow_color_override:${GLOW},block_state:{id:"minecraft:bell",properties:{attachment:"floor"}},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.05f,-0.05f,-0.05f],scale:[1.1f,1.1f,1.1f]}}`,
  `execute if score @s vl.kind matches 1 run summon minecraft:text_display ~0.5 ~${SIGN_HEIGHT} ~0.5 {Tags:["vl.ghost"],billboard:"center",see_through:1b,text:${snbt([text("Village bell?", "gold", { bold: true }), text("\nanswer in the dialog", "gray")])}}`,
  `execute if score @s vl.kind matches 2 run summon minecraft:text_display ~0.5 ~1.6 ~0.5 {Tags:["vl.ghost"],billboard:"center",see_through:1b,text:${snbt([text("Village bell?", "gold", { bold: true })])}}`,
  `playsound minecraft:block.amethyst_block.chime master @a ~ ~ ~ 1 1.2`,
]);

await fn("proposal/ghost_post", POST_STYLES.map((st, i) => `execute if score @s vl.style matches ${i + 1} run ${call(`proposal/ghost_${st.id}`)}`));
for (const st of POST_STYLES) {
  await fn(`proposal/ghost_${st.id}`, st.blocks.map((b) =>
    `summon minecraft:block_display ~${b.at[0]} ~${b.at[1]} ~${b.at[2]} {Tags:["vl.ghost"],Glowing:1b,glow_color_override:${GLOW},block_state:{id:"minecraft:${b.id}"${b.properties ? `,properties:${snbt(b.properties)}` : ""}}}`));
}

// ------------------------------------------------------------------- styles --
// As the proposal marker at its spot: the style whose blocks are most common around it wins;
// the first style wins a tie and an empty count.

await fn("style/pick", [
  ...POST_STYLES.map((st) => `scoreboard players set #st_${st.id} ${T} 0`),
  ...stylePoints.flatMap(([x, y, z]) => POST_STYLES.map((st) =>
    `execute if block ~${x} ~${y} ~${z} #${NS}:style/${st.id} run scoreboard players add #st_${st.id} ${T} 1`)),
  `scoreboard players set @s vl.style 1`,
  `scoreboard players operation #st_best ${T} = #st_${POST_STYLES[0].id} ${T}`,
  ...POST_STYLES.slice(1).flatMap((st, i) => [
    `execute if score #st_${st.id} ${T} > #st_best ${T} run scoreboard players set @s vl.style ${i + 2}`,
    `execute if score #st_${st.id} ${T} > #st_best ${T} run scoreboard players operation #st_best ${T} = #st_${st.id} ${T}`,
  ]),
]);

/** As a village marker without a style score (founded before styles): the style of the post it stands in, or 0. */
await fn("style/detect", [
  `scoreboard players set @s vl.style 0`,
  ...POST_STYLES.map((st, i) => {
    const b = st.blocks[0];
    return `execute if block ~${b.at[0]} ~${b.at[1]} ~${b.at[2]} minecraft:${b.id} run scoreboard players set @s vl.style ${i + 1}`;
  }),
]);

/** As the village marker at its spot: the style's decor, only into clear air. Adopted bells (style 0) get none. */
await fn("post/decor", POST_STYLES.map((st, i) => `execute if score @s vl.style matches ${i + 1} run ${call(`post/decor_${st.id}`)}`));
for (const st of POST_STYLES) {
  await fn(`post/decor_${st.id}`, st.decor.map((b) => `execute if block ~${b.at[0]} ~${b.at[1]} ~${b.at[2]} #${NS}:clear run setblock ~${b.at[0]} ~${b.at[1]} ~${b.at[2]} ${blockState(b)}`));
}

/** As the proposal marker: removes its preview and the spots the player turned down. */
await fn("proposal/clear", [
  `kill @e[tag=vl.ghost,distance=..10]`,
  `kill @e[type=minecraft:marker,tag=vl.reject,distance=..48]`,
]);

/** As the proposal marker: "Not now", or no answer in time. Quiet here for SNOOZE_DAYS. */
await fn("proposal/snooze", [
  call("proposal/clear"),
  `execute store result score @s vl.day run scoreboard players get #today ${T}`,
  `scoreboard players add @s vl.day ${SNOOZE_DAYS}`,
  `tag @s remove vl.proposal`,
  `tag @s add vl.snooze`,
]);

/** As the player: the direction and distance to the vl.mine proposal, into storage arg. */
await fn("proposal/where", [
  `execute store result score #px ${T} run data get entity @s Pos[0]`,
  `execute store result score #pz ${T} run data get entity @s Pos[2]`,
  `execute store result score #dx ${T} run data get entity ${MINE} Pos[0]`,
  `execute store result score #dz ${T} run data get entity ${MINE} Pos[2]`,
  `execute store result storage ${ARG} x int 1 run scoreboard players get #dx ${T}`,
  `execute store result storage ${ARG} y int 1 run data get entity ${MINE} Pos[1]`,
  `execute store result storage ${ARG} z int 1 run scoreboard players get #dz ${T}`,
  `scoreboard players operation #dx ${T} -= #px ${T}`,
  `scoreboard players operation #dz ${T} -= #pz ${T}`,
  `scoreboard players operation #ax ${T} = #dx ${T}`,
  `execute if score #ax ${T} matches ..-1 run scoreboard players operation #ax ${T} *= #-1 ${T}`,
  `scoreboard players operation #az ${T} = #dz ${T}`,
  `execute if score #az ${T} matches ..-1 run scoreboard players operation #az ${T} *= #-1 ${T}`,
  `scoreboard players operation #dist ${T} = #ax ${T}`,
  `scoreboard players operation #dist ${T} > #az ${T}`,
  toArg("dist", "#dist"),
  // Mostly along one axis when one offset is more than twice the other.
  `scoreboard players operation #ax2 ${T} = #ax ${T}`,
  `scoreboard players operation #ax2 ${T} *= #2 ${T}`,
  `scoreboard players operation #az2 ${T} = #az ${T}`,
  `scoreboard players operation #az2 ${T} *= #2 ${T}`,
  `data modify storage ${ARG} dir set value ""`,
  `execute if score #az ${T} > #ax2 ${T} if score #dz ${T} matches ..-1 run data modify storage ${ARG} dir set value "north"`,
  `execute if score #az ${T} > #ax2 ${T} if score #dz ${T} matches 1.. run data modify storage ${ARG} dir set value "south"`,
  `execute if score #ax ${T} > #az2 ${T} if score #dx ${T} matches 1.. run data modify storage ${ARG} dir set value "east"`,
  `execute if score #ax ${T} > #az2 ${T} if score #dx ${T} matches ..-1 run data modify storage ${ARG} dir set value "west"`,
  `execute if data storage ${ARG} {dir:""} if score #dz ${T} matches ..-1 if score #dx ${T} matches 0.. run data modify storage ${ARG} dir set value "north-east"`,
  `execute if data storage ${ARG} {dir:""} if score #dz ${T} matches ..-1 if score #dx ${T} matches ..-1 run data modify storage ${ARG} dir set value "north-west"`,
  `execute if data storage ${ARG} {dir:""} if score #dz ${T} matches 0.. if score #dx ${T} matches 0.. run data modify storage ${ARG} dir set value "south-east"`,
  `execute if data storage ${ARG} {dir:""} if score #dz ${T} matches 0.. if score #dx ${T} matches ..-1 run data modify storage ${ARG} dir set value "south-west"`,
]);

// ------------------------------------------------------------------- dialogs --

const msg = (contents: unknown, width = 300) => ({ type: "minecraft:plain_message", contents, width });
const button = (label: unknown, code: number, tooltip?: unknown, width = 150) => ({
  label, width, action: { type: "minecraft:run_command", command: `/trigger vl.act set ${code}` }, ...(tooltip ? { tooltip } : {}),
});
const begin = (title: unknown, columns = 2) =>
  `data modify storage ${VIEW} d set value ${snbt({ type: "minecraft:multi_action", title, columns, pause: false, can_close_with_escape: true, body: [], actions: [] })}`;
const add = (list: "body" | "actions", part: unknown) => `data modify storage ${VIEW} d.${list} append value ${snbt(part)}`;
/** A part with $(arg) placeholders: emits ui/part/<name> and returns the line that calls it. */
async function addMacro(name: string, list: "body" | "actions", part: unknown) {
  await fn(`ui/part/${name}`, [`$data modify storage ${VIEW} d.${list} append value ${snbt(part)}`]);
  return `function ${NS}:ui/part/${name} with storage ${ARG}`;
}
const browser = `execute if score #atlas ${T} matches 1 run return 0`;
await fn("ui/show", [browser, `$dialog show @s $(d)`]);
const SHOW = `function ${NS}:ui/show with storage ${VIEW}`;

const BELL_TITLE = (t: unknown) => ["", icon("bell"), " ", t];

await fn("proposal/dialog", [
  browser,
  `tag @e[type=minecraft:marker,tag=vl.mine] remove vl.mine`,
  `scoreboard players operation #pid ${T} = @s vl.pid`,
  `execute as @e[type=minecraft:marker,tag=vl.proposal] if score @s vl.pid = #pid ${T} run tag @s add vl.mine`,
  `execute unless entity ${MINE} run return 0`,
  call("proposal/where"),
  `execute store result storage ${ARG} n int 1 run scoreboard players get ${MINE} vl.count`,
  `execute store result storage ${ARG} r int 1 run scoreboard players get ${MINE} vl.radius`,
  `data modify storage ${ARG} style set value ${snbt(POST_STYLES[0].label)}`,
  ...POST_STYLES.map((st, i) => `execute if score ${MINE} vl.style matches ${i + 1} run data modify storage ${ARG} style set value ${snbt(st.label)}`),
  `execute if entity @s[tag=vl.modui] run return run ${call("proposal/mod")}`,
  begin(BELL_TITLE(text("A village is forming", "gold"))),
  await addMacro("proposal_intro", "body", msg([
    text("$(n) villagers", "yellow"), text(" have made their homes in the houses here. A ", "white"),
    text("village bell", "gold"), text(" lets them work for you: ring it to collect what they make, and help the village grow. The village reaches ", "white"),
    text("$(r) blocks", "yellow"), text(" around the bell and grows with your houses.", "white"),
  ])),
  `execute if score ${MINE} vl.kind matches 1 run ${await addMacro("proposal_spot", "body", msg([
    text("The glowing bell post", "gold"), text(" marks the best spot: flat, open, beside a path, near the middle of the homes. It is ", "gray"),
    text("$(dist) blocks $(dir)", "yellow"), text(" of you, at $(x) $(y) $(z): $(style), matched to the houses around it. Its barrel is the village storehouse.", "gray"),
  ]))}`,
  `execute if score ${MINE} vl.kind matches 2 run ${await addMacro("proposal_bell", "body", msg([
    text("They already gather at the ", "gray"), text("glowing bell", "gold"), text(", ", "gray"), text("$(dist) blocks $(dir)", "yellow"), text(" of you.", "gray"),
  ]))}`,
  `execute if score ${MINE} vl.kind matches 3 run ${add("body", msg([text("There is no flat, open spot near the middle of the homes. Stand where the bell post should go and choose ", "gray"), text("Build it where I stand", "white"), text(".", "gray")]))}`,
  `execute if score ${MINE} vl.kind matches 1 run ${await addMacro("build_button", "actions", button(text("Build the bell post", "green"), ACT.build, text("Builds $(style) at the glowing spot.", "gray")))}`,
  `execute if score ${MINE} vl.kind matches 1 run ${add("actions", button(text("Show another spot", "aqua"), ACT.another, text("Rules out this spot and shows the next best one.", "gray")))}`,
  `execute if score ${MINE} vl.kind matches 2 run ${add("actions", button(text("Make it the village bell", "green"), ACT.adopt))}`,
  `execute if score ${MINE} vl.kind matches 1 run ${add("actions", button(text("Build it where I stand", "white"), ACT.stand, text("Needs 3×3 flat ground and 5 blocks of air where you stand.", "gray")))}`,
  `execute if score ${MINE} vl.kind matches 3 run ${add("actions", button(text("Build it where I stand", "green"), ACT.stand, text("Needs 3×3 flat ground and 5 blocks of air where you stand.", "gray")))}`,
  add("actions", button(text("Not now", "gray"), ACT.later, text(`Asks again in ${SNOOZE_DAYS} day(s).`, "gray"))),
  SHOW,
]);

// ------------------------------------------------------------------- actions --

await fn("act", [
  `scoreboard players operation #act ${T} = @s vl.act`,
  `scoreboard players set #stored ${T} 0`,
  `scoreboard players set #dropped ${T} 0`,
  `scoreboard players set #msg ${T} 0`,
  `scoreboard players set #purchases ${T} 0`,
  `scoreboard players set @s vl.act 0`,
  `execute unless score #atlas ${T} matches 1 run scoreboard players set @s[tag=vl.modui] vl.uiopen ${UI.done}`,
  call("time"),
  `tag @e[type=minecraft:marker,tag=vl.mine] remove vl.mine`,
  `scoreboard players operation #pid ${T} = @s vl.pid`,
  `execute as @e[type=minecraft:marker,tag=vl.proposal] if score @s vl.pid = #pid ${T} run tag @s add vl.mine`,
  `execute if score #act ${T} matches ${ACT.build} run return run ${call("proposal/build")}`,
  `execute if score #act ${T} matches ${ACT.another} run return run ${call("proposal/another")}`,
  `execute if score #act ${T} matches ${ACT.stand} run return run ${call("proposal/stand")}`,
  `execute if score #act ${T} matches ${ACT.adopt} run return run ${call("proposal/adopt")}`,
  `execute if score #act ${T} matches ${ACT.later} as ${MINE} at @s run return run ${call("proposal/snooze")}`,
  `execute if score #act ${T} matches ${ACT.close} run return 0`,
  call("find"),
  // Outside every village, the mod's key opens the player's open offer instead.
  `execute if score #act ${T} matches ${ACT.panel} unless entity ${HERE} if entity ${MINE} run return run ${call("proposal/dialog")}`,
  `execute unless entity ${HERE} run return run ${note("away")}`,
  `execute if score #act ${T} matches ${ACT.collect} run return run ${call("village/collect")}`,
  `execute if score #act ${T} matches ${ACT.deliver} run return run ${call("village/deliver")}`,
  `execute if score #act ${T} matches ${ACT.buildings} run return run ${call("buildings/open")}`,
  `execute if score #act ${T} matches ${ACT.border} run return run ${call("border/show")}`,
  `execute if score #act ${T} matches ${ACT.trades} run return run ${call("trades/open")}`,
  `execute if score #act ${T} matches ${another} run return run ${call("build/another")}`,
  `execute if score #act ${T} matches ${ACT.bld_confirm} run return run ${call("build/confirm")}`,
  `execute if score #act ${T} matches ${ACT.bld_cancel} run return run ${call("build/cancel")}`,
  `execute if score #act ${T} matches ${ACT.bld_supply} run return run ${call("build/supply")}`,
  ...BUILDINGS.map((_, i) => `execute if score #act ${T} matches ${BLD_PICK_BASE + i} run return run ${call(`build/pick_${i + 1}`)}`),
  ...admin.actions,
  `execute if score #act ${T} matches ${ACT.panel} run return run ${call("panel/open")}`,
]);

// ------------------------------------------------------------------ border --
// Glowing pillars on the ground at the radius. They are display entities: nobody bumps into them.
// The slow pass removes them, also in a part of the village that was unloaded when they expired.

const PILLARS = "@e[type=minecraft:block_display,tag=vl.pillar]";
await fn("border/show", [
  `scoreboard players set @s vl.border ${Math.round((BORDER_SECONDS * 20) / DETECT_EVERY)}`,
  `kill ${PILLARS}`,
  `execute store result storage ${ARG} r int 1 run scoreboard players get ${HERE} vl.radius`,
  `execute at ${HERE} run function ${NS}:border/ring with storage ${ARG}`,
  `function ${NS}:border/tell with storage ${ARG}`,
]);
await fn("border/tell", [
  `$title @s actionbar ${snbt([text("The village reaches ", "gold"), text("$(r)", "yellow"), text(" blocks around its bell.", "gold")])}`,
]);
await fn("border/ring", Array.from({ length: BORDER_PILLARS }, (_, i) =>
  `$execute rotated ${(i * 360) / BORDER_PILLARS} 0 positioned ^ ^ ^$(r) if loaded ~ ~ ~ positioned over motion_blocking_no_leaves run ` +
  `summon minecraft:block_display ~ ~ ~ {Tags:["vl.pillar"],Glowing:1b,glow_color_override:16755200,view_range:8f,brightness:{sky:15,block:15},` +
  `block_state:{id:"minecraft:yellow_stained_glass"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.2f,-2f,-0.2f],scale:[0.4f,26f,0.4f]}}`));

const GONE = `execute unless entity ${MINE} run return run ${note("expired")}`;

await fn("proposal/build", [
  GONE,
  `execute as ${MINE} at @s run ${call("site/fits")}`,
  `execute if score #ok ${T} matches 0 run tellraw @s ${snbt(text("Something now stands in the way. Here is the next best spot.", "gold"))}`,
  `execute if score #ok ${T} matches 0 run return run ${call("proposal/another")}`,
  `execute as ${MINE} at @s run ${call("post/build")}`,
  `execute as ${MINE} at @s run ${call("village/found")}`,
  call("founded"),
]);

await fn("proposal/another", [
  GONE,
  `execute as ${MINE} at @s run summon minecraft:marker ~ ~ ~ {Tags:["vl.reject"]}`,
  `execute as ${MINE} at @s run kill @e[tag=vl.ghost,distance=..10]`,
  `scoreboard players set ${MINE} vl.kind 1`,
  `scoreboard players set ${MINE} vl.ttl ${PROPOSAL_PASSES}`,
  `execute as ${MINE} run ${call("proposal/to_middle")}`,
  `execute as ${MINE} at @s run ${call("site/search")}`,
  `execute as ${MINE} at @s run ${call("proposal/preview")}`,
  call("proposal/dialog"),
]);

await fn("proposal/stand", [
  GONE,
  `execute align xyz run summon minecraft:marker ~ ~ ~ {Tags:["vl.try"]}`,
  `execute as @e[type=minecraft:marker,tag=vl.try,limit=1] at @s run ${call("site/fits")}`,
  `execute if score #ok ${T} matches 0 run kill @e[type=minecraft:marker,tag=vl.try]`,
  `execute if score #ok ${T} matches 0 run return run ${note("noroom")}`,
  `execute as ${MINE} at @s run kill @e[tag=vl.ghost,distance=..10]`,
  `tp ${MINE} @e[type=minecraft:marker,tag=vl.try,limit=1]`,
  `kill @e[type=minecraft:marker,tag=vl.try]`,
  `execute as ${MINE} at @s run ${call("style/pick")}`,
  `execute as ${MINE} at @s run ${call("post/build")}`,
  `execute as ${MINE} at @s run ${call("village/found")}`,
  call("founded"),
]);

await fn("proposal/adopt", [
  GONE,
  `scoreboard players set #ok ${T} 1`,
  `execute at ${MINE} unless block ~ ~ ~ minecraft:bell run scoreboard players set #ok ${T} 0`,
  `execute if score #ok ${T} matches 0 run return run ${note("bellgone")}`,
  `execute as ${MINE} at @s run summon minecraft:text_display ~0.5 ~1.6 ~0.5 {Tags:["vl.sign"],billboard:"center",see_through:0b}`,
  `scoreboard players set ${MINE} vl.style 0`,
  `execute as ${MINE} at @s run ${call("village/found")}`,
  call("founded"),
]);

await fn("post/build", [
  `kill @e[tag=vl.ghost,distance=..10]`,
  ...POST_STYLES.map((st, i) => `execute if score @s vl.style matches ${i + 1} run ${call(`post/build_${st.id}`)}`),
  `summon minecraft:text_display ~0.5 ~${SIGN_HEIGHT} ~0.5 {Tags:["vl.sign"],billboard:"center",see_through:0b}`,
  `particle minecraft:happy_villager ~0.5 ~2 ~0.5 1.2 1.5 1.2 0 40`,
  `particle minecraft:cloud ~0.5 ~0.2 ~0.5 1 0.1 1 0.02 20`,
  `playsound minecraft:block.wood.place master @a ~ ~ ~ 1 0.8`,
  `playsound minecraft:block.bell.use master @a ~ ~ ~ 1 1`,
]);

for (const st of POST_STYLES) await fn(`post/build_${st.id}`, st.blocks.map((b) => `setblock ~${b.at[0]} ~${b.at[1]} ~${b.at[2]} ${blockState(b)}`));

/** As the proposal marker at the bell: it becomes the village. */
await fn("village/found", [
  call("proposal/clear"),
  `tag @s remove vl.proposal`,
  `tag @s add vl.village`,
  `execute store result score @s vl.name run random value 1..${NAMES.length}`,
  `scoreboard players operation @s vl.day = #today ${T}`,
  `scoreboard players set @s vl.level 1`,
  `scoreboard players set @s vl.done 0`,
  `scoreboard players set @s vl.req 0`,
  `scoreboard players operation @s vl.reqday = #today ${T}`,
  `scoreboard players operation @s vl.trader = #today ${T}`,
  `scoreboard players set @s vl.golem 0`,
]);

/** As the player who founded it. */
await fn("founded", [
  `tag @e[type=minecraft:marker,tag=vl.here] remove vl.here`,
  `tag ${MINE} add vl.here`,
  `scoreboard players set #founding ${T} 1`,
  call("village/refresh"),
  `scoreboard players set #founding ${T} 0`,
  `title @s times 10 60 20`,
  `function ${NS}:name/title with storage ${ARG}`,
  `title @s subtitle ${snbt(text("A new village", "yellow"))}`,
  `tellraw @s ${snbt([text("A new village joins your realm. ", "green"), text("Ring its bell to open the village panel.", "gray")])}`,
  `playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1`,
  `execute as @e[${VILLAGER},distance=..48] at @s run particle minecraft:happy_villager ~ ~2 ~ 0.3 0.3 0.3 0 4`,
  // The mod's screen moves on from the offer to the new village.
  `execute if entity @s[tag=vl.modui] run ${call("panel/open")}`,
]);
await fn("name/title", [`$title @s title ${snbt(text("$(name)", "gold", { bold: true }))}`]);
await fn("name/get", [`$data modify storage ${ARG} name set from storage ${DATA} names[$(i)]`]);

// ------------------------------------------------------------------ the bell --

await fn("ring", [
  `scoreboard players reset @s vl.ring`,
  `scoreboard players set #stored ${T} 0`,
  `scoreboard players set #dropped ${T} 0`,
  call("time"),
  call("find"),
  `execute if entity ${HERE} run return run ${call("panel/open")}`,
  // A bell outside every village: offer it as the village bell.
  `execute if entity @e[type=minecraft:marker,tag=vl.proposal,distance=..96] run return run ${call("proposal/dialog")}`,
  `kill @e[type=minecraft:marker,tag=vl.rung]`,
  ...reach.map(([x, y, z]) => `execute if block ~${x} ~${y} ~${z} minecraft:bell positioned ~${x} ~${y} ~${z} align xyz run return run ${call("ring_found")}`),
]);
await fn("ring_found", [
  `summon minecraft:marker ~ ~ ~ {Tags:["vl.rung"]}`,
  `scoreboard players set #at_bell ${T} 1`,
  // Still as the player, positioned at the bell: the homes are counted around the bell.
  call("plan/start"),
  `kill @e[type=minecraft:marker,tag=vl.rung]`,
]);

// ------------------------------------------------------------ village state --

await fn("load_state", STATE.map((s) => `scoreboard players operation #${s} ${T} = ${HERE} vl.${s}`));
await fn("save", STATE.map((s) => `scoreboard players operation ${HERE} vl.${s} = #${s} ${T}`));

/**
 * As the player, with vl.here set: counts the village, grows its radius with new homes, rolls a
 * request when one is due and updates the level and the sign. Leaves the numbers in scores.
 */
await fn("village/refresh", [
  // Villages founded before styles and the golem perk have neither score yet.
  `execute as ${HERE} at @s unless score @s vl.style matches 0.. run ${call("style/detect")}`,
  `execute as ${HERE} unless score @s vl.golem matches 0.. run scoreboard players set @s vl.golem 0`,
  ...STATE.filter(k => k.startsWith("bld_")).map(k => `scoreboard players add ${HERE} vl.${k} 0`),
  call("load_state"),
  `execute at ${HERE} as @e[${VILLAGER},distance=..${MAX_RADIUS}] at @s run ${call("buried")}`,
  `scoreboard players operation #before ${T} = #radius ${T}`,
  call("village/reach"),
  `execute if score #radius ${T} > #before ${T} if score #founding ${T} matches 0 run tellraw @s ${snbt([text("The village has grown: it now reaches ", "green"), score("#radius"), text(" blocks around the bell.", "green")])}`,
  toArg("r", "#radius"),
  `execute at ${HERE} run function ${NS}:village/count with storage ${ARG}`,
  `scoreboard players operation #days ${T} = #today ${T}`,
  `scoreboard players operation #days ${T} -= #day ${T}`,
  ...LEVELS.map((l, i) => `execute if score #level ${T} matches ${i + 1} if score #days ${T} matches ${l.maxDays}.. run scoreboard players set #days ${T} ${l.maxDays}`),
  `execute if score #req ${T} matches 0 run ${call("request/roll")}`,
  call("level/update"),
  traderLevel > 0 ? `execute if score #level ${T} matches ${traderLevel}.. at ${HERE} run ${call("trader")}` : "",
  perkLevel("golem") > 0 ? `execute if score #level ${T} matches ${perkLevel("golem")}.. as ${HERE} at @s run function ${NS}:perk/golem with storage ${ARG}` : "",
  call("manage/settings"),
  call("manage/snapshot"),
  call("store/find"),
  call("save"),
  `scoreboard players remove #name ${T} 1`,
  toArg("i", "#name"),
  `scoreboard players add #name ${T} 1`,
  `function ${NS}:name/get with storage ${ARG}`,
  call("sign/update"),
]);

await fn("village/count", [
  `$execute store result score #villagers ${T} if entity @e[${RESIDENT},distance=..$(r)]`,
  `$execute store result score #workers ${T} if entity @e[${RESIDENT},distance=..$(r),nbt=!{VillagerData:{profession:"minecraft:none"}},nbt=!{VillagerData:{profession:"minecraft:nitwit"}}]`,
  `$execute store result score #homeless ${T} if entity @e[${RESIDENT},distance=..$(r),nbt=!{Brain:{memories:{"minecraft:home":{}}}}]`,
  ...PROFESSIONS.map((p) => `$execute store result score #c_${p.id} ${T} if entity @e[${RESIDENT},distance=..$(r),nbt={VillagerData:{profession:"minecraft:${p.id}"}}]`),
  `scoreboard players set #guards ${T} 0`,
  ...GUARD_TAGS.flatMap((t) => [
    `$execute store result score #g ${T} if entity @e[${VILLAGER},distance=..$(r),nbt={Tags:[${JSON.stringify(t)}]}]`,
    `scoreboard players operation #guards ${T} += #g ${T}`,
  ]),
]);

/**
 * Grows until no further home or workstation is within KEEP_APART of the edge. No other village
 * can start there, so its villagers would belong to none. Each step grows, so MAX_RADIUS ends it.
 */
await fn("village/reach", [
  `scoreboard players operation #r2 ${T} = #radius ${T}`,
  `scoreboard players add #r2 ${T} ${KEEP_APART}`,
  toArg("r2", "#r2"),
  `scoreboard players operation #step0 ${T} = #radius ${T}`,
  `execute at ${HERE} run function ${NS}:village/grow with storage ${ARG}`,
  `execute if score #radius ${T} > #step0 ${T} run ${call("village/reach")}`,
]);
/**
 * At the village marker: the radius follows the outermost home or workstation, and villagers
 * without a bed where they stand. It only grows.
 */
await fn("village/grow", [
  `execute store result score #bx ${T} run data get entity ${HERE} Pos[0]`,
  `execute store result score #bz ${T} run data get entity ${HERE} Pos[2]`,
  `scoreboard players set #far ${T} 0`,
  ...PLACES.flatMap((place) => [
    `$tag @e[${INHABITANT},distance=..$(r2),${remembers(place)}] add vl.homed`,
    `execute as @e[tag=vl.homed] run ${call(`village/reach_${place}`)}`,
    `scoreboard players operation #far ${T} > @e[tag=vl.homed] vl.dx`,
    `tag @e[tag=vl.homed] remove vl.homed`,
  ]),
  `$tag @e[${INHABITANT},distance=..$(r2),${HOMED.replace("nbt=", "nbt=!")}] add vl.homed`,
  `execute as @e[tag=vl.homed] run ${call("village/reach_here")}`,
  `scoreboard players operation #far ${T} > @e[tag=vl.homed] vl.dx`,
  `tag @e[tag=vl.homed] remove vl.homed`,
  // The reach is a radius already; radiusFromSpread adds the margin.
  ...radiusFromSpread("#far"),
  `execute if score #r ${T} > #radius ${T} run scoreboard players operation #radius ${T} = #r ${T}`,
]);
/** As a villager: vl.dx = how far the place is from the bell, along x or z, whichever is more. */
const reaches = [["here", "Pos"], ...PLACES.map((p) => [p, `Brain.memories."minecraft:${p}".value.pos`])];
for (const [name, path] of reaches) await fn(`village/reach_${name}`, [
  `execute store result score @s vl.dx run data get entity @s ${path}[0]`,
  `execute store result score @s vl.dz run data get entity @s ${path}[2]`,
  `scoreboard players operation @s vl.dx -= #bx ${T}`,
  `scoreboard players operation @s vl.dz -= #bz ${T}`,
  `execute if score @s vl.dx matches ..-1 run scoreboard players operation @s vl.dx *= #-1 ${T}`,
  `execute if score @s vl.dz matches ..-1 run scoreboard players operation @s vl.dz *= #-1 ${T}`,
  `scoreboard players operation @s vl.dx > @s vl.dz`,
]);

await fn("sign/update", [
  ...LEVELS.map((l, i) => `execute if score #level ${T} matches ${i + 1} run data modify storage ${ARG} label set value ${snbt(l.label)}`),
  toArg("villagers", "#villagers"),
  toArg("workers", "#workers"),
  `execute at ${HERE} run function ${NS}:sign/set with storage ${ARG}`,
]);
await fn("sign/set", [
  `$data modify entity @e[type=minecraft:text_display,tag=vl.sign,distance=..8,sort=nearest,limit=1] text set value ${snbt([
    text("$(name)", "gold", { bold: true }), text("\n$(label)", "yellow", { bold: false }), text("  ·  $(villagers) villagers, $(workers) at work", "gray", { bold: false }),
  ])}`,
]);

// --------------------------------------------------------------------- work --

await fn("village/collect", [
  call("village/refresh"),
  `execute if score #days ${T} matches ..0 run return run ${call("panel/open")}`,
  `execute if score #workers ${T} matches 0 run tellraw @s ${snbt(text("Nobody here has a job yet. Put workstations near the beds.", "gray"))}`,
  `scoreboard players set #working ${T} 0`,
  ...LEVELS.map((l, i) => `execute if score #level ${T} matches ${i + 1} run scoreboard players set #per ${T} ${l.perDay}`),
  ...PROFESSIONS.flatMap((p,i) => [
    `scoreboard players operation #n ${T} = #c_${p.id} ${T}`,
    `execute if score #l${i} ${T} matches 1.. run scoreboard players remove #l${i} ${T} 1`,
    `execute if score ${HERE} vl.l${i} matches 1.. run scoreboard players operation #n ${T} < #l${i} ${T}`,
    `scoreboard players operation #working ${T} += #n ${T}`,
    `scoreboard players operation #rate ${T} = #per ${T}`,
    `scoreboard players operation #rate ${T} += #b${i} ${T}`,
    `scoreboard players operation #n ${T} *= #days ${T}`,
    `scoreboard players operation #n ${T} *= #rate ${T}`,
    `execute if score #n ${T} matches ${MAX_ROLLS_PER_PROFESSION}.. run scoreboard players set #n ${T} ${MAX_ROLLS_PER_PROFESSION}`,
    `execute if score #n ${T} matches 1.. run ${call(`work/${p.id}`)}`,
  ]),
  call("store/reset_route"),
  `execute if score #working vl matches 0 if score #workers vl matches 1.. run tellraw @s ${snbt(text("All workers are above their job limits. No days spent.", "gold"))}`,
  `execute if score #working vl matches 0 run return run ${call("panel/open")}`,
  `execute if score #workers ${T} matches 1.. run tellraw @s ${snbt(["", text("Your villagers bring ", "green"), score("#days"), text(" day(s) of work.", "green")])}`,
  `execute if score #stored ${T} matches 1.. run tellraw @s ${snbt(["", score("#stored"), text(" stack(s) went into the storehouse.", "gray")])}`,
  `execute if score #stored ${T} matches 1.. if score #dropped ${T} matches 1.. run tellraw @s ${snbt(["", text("The storehouse is full: ", "gold"), score("#dropped"), text(" stack(s) dropped at your feet.", "gold")])}`,
  `execute if score #workers ${T} matches 1.. at ${HERE} run function ${NS}:village/cheer with storage ${ARG}`,
  `playsound minecraft:entity.villager.yes master @s ~ ~ ~ 1 1`,
  `scoreboard players operation #day ${T} = #today ${T}`,
  `scoreboard players set #days ${T} 0`,
  call("save"),
  call("panel/open"),
]);
await fn("village/cheer", [`$execute as @e[${VILLAGER},distance=..$(r)] at @s run particle minecraft:happy_villager ~ ~2 ~ 0.3 0.3 0.3 0 4`]);

const lootEntry = (good: Good) => {
  const modifier: Record<string, unknown>[] = [];
  if (good.min !== 1 || good.max !== 1) {
    modifier.push({
      type: "minecraft:set_count",
      count: good.min === good.max ? good.min : { type: "minecraft:uniform", min: good.min, max: good.max },
    });
  }
  if (good.modifier) modifier.push(good.modifier);
  return { type: "minecraft:item", name: `minecraft:${good.item}`, weight: good.weight, ...(modifier.length ? { modifier } : {}) };
};

// One roll produces one stack. Pick a static table once per profession so each
// draw is a native weighted roll, not a chain of score predicates per item.
for (const [i,p] of PROFESSIONS.entries()) {
  const valid: string[] = [];
  for (const [l, tier] of yields.entries()) {
    const goods = tier[i].filter(g => g.weight);
    valid.push(`execute if score #level vl matches ${l+1} if score #f${i} vl matches ${goods.length+1}.. run scoreboard players set #f${i} vl 0`);
    for (let focus = 0; focus <= goods.length; focus++) {
      const entries = goods.map((g,j) => lootEntry({...g, weight:g.weight * (focus === j+1 ? 2 : 1)}));
      await emit(`${NS}/loot_table/work/${p.id}/${l+1}_${focus}.json`, { type: "minecraft:chest", pools: [{ rolls: 1, entries }] });
    }
  }
  await fn(`work/${p.id}`, [
    call("store/reset_route"),
    ...["x","y","z"].map(a=>`execute if score #r${i} vl matches 1 store result storage ${ARG} route.${a} int 1 run scoreboard players get ${HERE} vl.r${i}${a}`),
    `execute if score #r${i} vl matches 1 run function ${NS}:store/route with storage ${ARG} route`,
    "scoreboard players set #tosack vl 0",
    "execute if score @s sack.cap matches 1.. unless score @s vl.to_sack matches 1 run scoreboard players set #tosack vl 1",
    ...valid, toArg("tier","#level"), toArg("focus",`#f${i}`),
    `data modify storage ${ARG} job set value "${p.id}"`,
    `function ${NS}:work/roll with storage ${ARG}`,
  ]);
}
await fn("work/roll", [
  call("store/room"),
  `$execute if score #room vl matches 1 at ${STORE} run loot insert ~ ~ ~ loot village_life:work/$(job)/$(tier)_$(focus)`,
  "execute if score #room vl matches 1 run scoreboard players add #stored vl 1",
  "$execute if score #room vl matches 0 run loot spawn ~ ~ ~ loot village_life:work/$(job)/$(tier)_$(focus)",
  "execute if score #room vl matches 0 run scoreboard players add #dropped vl 1",
  "scoreboard players remove #n vl 1",
  `execute if score #n vl matches 1.. run function ${NS}:work/roll with storage ${ARG}`,
]);

// --------------------------------------------------------------- storehouse --

/** Mark explicit shared containers before automatic ones, up to the current village capacity. */
await fn("store/find", [
  `kill @e[type=minecraft:marker,tag=vl.store]`,
  `scoreboard players set #store_n ${T} 0`,
  `function ${NS}:store/shared with storage ${ARG}`,
  `execute at ${HERE} run ${call("store/search")}`,
  `execute store result score #store_c ${T} if entity @e[type=minecraft:marker,tag=vl.store]`,
  `scoreboard players set #store ${T} 0`,
  `execute if score #store_c ${T} matches 1.. run scoreboard players set #store ${T} 1`,
  `scoreboard players operation #cap ${T} = #store_c ${T}`,
  `scoreboard players set #slot_size ${T} ${STOREHOUSE_SLOTS}`,
  `scoreboard players operation #cap ${T} *= #slot_size ${T}`,
  `scoreboard players set #used ${T} 0`,
  `execute if score #store ${T} matches 1 as @e[type=minecraft:marker,tag=vl.store] at @s run ${call("store/count_one")}`,
]);
await fn("store/count_one", [
  `execute store result score #one ${T} run data get block ~ ~ ~ Items`,
  `scoreboard players operation #used ${T} += #one ${T}`,
]);
await fn("store/search", storeSpots.map(([x, y, z]) =>
  `execute if score #store_n ${T} < #stores ${T} positioned ~${x} ~${y} ~${z} if block ~ ~ ~ #${NS}:storehouse align xyz run ${call("store/mark")}`));
await fn("store/mark", [
  "execute if score #store_n vl >= #stores vl run return 0",
  "execute if entity @e[type=minecraft:marker,tag=vl.private,distance=..0.1] run return 0",
  "execute if entity @e[type=minecraft:marker,tag=vl.store,distance=..0.1] run return 0",
  `summon minecraft:marker ~ ~ ~ {Tags:["vl.store"]}`,
  `scoreboard players add #store_n ${T} 1`,
]);
/** #room is 1 when at least one marked storehouse container has a free slot. Sets vl.store_open on it. */
await fn("store/room", [
  `scoreboard players set #room ${T} 0`,
  "tag @e[type=minecraft:marker,tag=vl.store_open] remove vl.store_open",
  `execute as @e[type=minecraft:marker,tag=vl.route] at @s if block ~ ~ ~ #${NS}:storehouse run ${call("store/check_one")}`,
  "execute if score #room vl matches 1 run return 0",
  "execute if score #tosack vl matches 1 run return 0",
  "execute unless score #store vl matches 1 run return 0",
  `execute as @e[type=minecraft:marker,tag=vl.store] at @s if block ~ ~ ~ #${NS}:storehouse run ${call("store/check_one")}`,
  `execute if entity @e[type=minecraft:marker,tag=vl.store_open,limit=1] run scoreboard players set #room ${T} 1`,
]);
await fn("store/check_one", [
  `execute if score #room ${T} matches 1 run return 0`,
  `execute store result score #one ${T} run data get block ~ ~ ~ Items`,
  `execute if score #one ${T} matches ..${STOREHOUSE_SLOTS - 1} run tag @s add vl.store_open`,
  `execute if score #one ${T} matches ..${STOREHOUSE_SLOTS - 1} run scoreboard players set #room ${T} 1`,
]);

// -------------------------------------------------------------------- perks --

/**
 * As and at the village marker, with storage arg r: an iron golem comes to the bell when none is
 * within the village, at most once in GOLEM_GAP_DAYS. The marker's vl.golem holds the day it came.
 */
await fn("perk/golem", [
  `scoreboard players operation #gap ${T} = #today ${T}`,
  `scoreboard players operation #gap ${T} -= @s vl.golem`,
  `execute if score #gap ${T} matches ..${GOLEM_GAP_DAYS - 1} run return 0`,
  `$execute if entity @e[type=minecraft:iron_golem,distance=..$(r)] run return 0`,
  // In front of the post, outside its footprint. Village markers stand at a block's centre.
  `summon minecraft:iron_golem ~ ~ ~${z0 - 1}`,
  `scoreboard players operation @s vl.golem = #today ${T}`,
  `tellraw @a[distance=..48] ${snbt(text("An iron golem has come to guard the village.", "aqua"))}`,
]);

/** As a player, every detection pass: the effect perks of the village the player stands in. */
await fn("perk/inside", [
  call("find"),
  `execute unless entity ${HERE} run return 0`,
  `scoreboard players operation #lv ${T} = ${HERE} vl.level`,
  ...effectPerks.map((e) => `execute if score #lv ${T} matches ${e.level}.. run effect give @s minecraft:${e.effect} ${Math.ceil((DETECT_EVERY * 2.5) / 20)} ${e.amplifier} true`),
]);

// ----------------------------------------------------------------- requests --

await fn("request/roll", [
  `scoreboard players operation #gap ${T} = #today ${T}`,
  `scoreboard players operation #gap ${T} -= #reqday ${T}`,
  `execute if score #gap ${T} matches ..${REQUEST_GAP_DAYS - 1} run return 0`,
  `execute store result score #req ${T} run random value 1..${REQUESTS.length}`,
  `playsound minecraft:entity.villager.ambient master @s ~ ~ ~ 1 1`,
]);

// The same item list drives both the displayed total and the debit. Tags can span
// multiple sack entries, such as beds of different colours. Gear is not plain stock.
const stock = REQUESTS.map(({ item }) => {
  const ids = ITEM_TABLE.filter(([id, , , tags]) => item === id || tags.some(tag => item === `#minecraft:${tag}`))
    .map(([id]) => id);
  if (!ids.length) throw new Error(`No sack items match ${item}`);
  return ids;
});

await fn("request/have", [
  `scoreboard players set #have ${T} 0`,
  `scoreboard players set #stock ${T} 0`,
  ...REQUESTS.map((_, i) => `execute if score #req ${T} matches ${i + 1} run ${call(`request/count/${i + 1}`)}`),
  `scoreboard players operation #have ${T} += #stock ${T}`,
]);

await fn("request/take", [
  `$scoreboard players operation #take ${T} = @s sack.$(id)`,
  `scoreboard players operation #take ${T} < #left ${T}`,
  `$scoreboard players operation @s sack.$(id) -= #take ${T}`,
  `scoreboard players operation #left ${T} -= #take ${T}`,
]);
await fn("request/clear", [
  `$execute store result score #paid ${T} run clear @s $(item) $(count)`,
]);

await fn("village/deliver", [
  call("village/refresh"),
  call("request/have"),
  ...REQUESTS.map((r, i) => `execute if score #req ${T} matches ${i + 1} if score #have ${T} matches ${r.count}.. run ${call(`request/deliver/${i + 1}`)}`),
  call("save"),
  call("level/update"),
  call("save"),
  call("sign/update"),
  call("panel/open"),
]);

for (const [i, r] of REQUESTS.entries()) {
  await fn(`request/count/${i + 1}`, [
    `execute store result score #have ${T} run clear @s ${itemId(r.item)} 0`,
    ...stock[i].map(id => `execute if score @s sack.${id} matches 1.. run scoreboard players operation #stock ${T} += @s sack.${id}`),
  ]);
  await fn(`request/deliver/${i + 1}`, [
    // Verify the inventory shortfall before touching any sack score.
    `scoreboard players set #left ${T} ${r.count}`,
    `scoreboard players operation #left ${T} < #stock ${T}`,
    `scoreboard players set #need ${T} ${r.count}`,
    `scoreboard players operation #need ${T} -= #left ${T}`,
    `execute store result storage ${ARG} payment.count int 1 run scoreboard players get #need ${T}`,
    `data modify storage ${ARG} payment.item set value "${itemId(r.item)}"`,
    `scoreboard players set #paid ${T} 0`,
    `execute if score #need ${T} matches 1.. run ${call("request/clear")} with storage ${ARG} payment`,
    `execute unless score #paid ${T} = #need ${T} run return 0`,
    ...stock[i].map(id => `execute if score #left ${T} matches 1.. if score @s sack.${id} matches 1.. run ${call("request/take")} {id:"${id}"}`),
    `execute unless score #left ${T} matches 0 run return 0`,
    `give @s minecraft:emerald ${r.emeralds}`,
    `xp add @s ${r.emeralds * 5} points`,
    `scoreboard players add #done ${T} 1`,
    `scoreboard players set #req ${T} 0`,
    `scoreboard players operation #reqday ${T} = #today ${T}`,
    `tellraw @s ${snbt([text("Delivered ", "green"), text(r.label, "yellow"), text(`. The village thanks you: ${r.emeralds} emeralds.`, "green")])}`,
    `playsound minecraft:entity.villager.celebrate master @s ~ ~ ~ 1 1`,
  ]);
}

// ------------------------------------------------------------------- levels --

await fn("level/update", [
  `scoreboard players set #new ${T} 1`,
  ...LEVELS.slice(1).map((l, i) => `execute if score #villagers ${T} matches ${l.villagers}.. if score #done ${T} matches ${l.requests}.. run scoreboard players set #new ${T} ${i + 2}`),
  `execute if score #new ${T} > #level ${T} run ${call("level/up")}`,
  `scoreboard players operation #level ${T} = #new ${T}`,
]);

const FIREWORK = snbt({
  LifeTime: 30,
  FireworksItem: { id: "minecraft:firework_rocket", count: 1, components: { "minecraft:fireworks": { flight_duration: 1, explosions: [
    { shape: "large_ball", colors: [GLOW, 0x55ff55], fade_colors: [0xffffff], has_twinkle: true, has_trail: true },
  ] } } },
});

await fn("level/up", [
  ...LEVELS.map((l, i) => `execute if score #new ${T} matches ${i + 1} run tellraw @s ${snbt([text(`The village grows into a ${l.label}! `, "gold"), text([l.unlock, ...l.perks.map((p) => p.text)].join(" "), "green")])}`),
  `playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1`,
  `execute at ${HERE} run particle minecraft:totem_of_undying ~0.5 ~3 ~0.5 0.6 1 0.6 0.3 60`,
  ...[[-2, -2], [2, -2], [0, 2]].map(([x, z]) => `execute at ${HERE} run summon minecraft:firework_rocket ~${x} ~1 ~${z} ${FIREWORK}`),
  perkLevel("decor") > 0 ? `execute if score #new ${T} matches ${perkLevel("decor")}.. as ${HERE} at @s run ${call("post/decor")}` : "",
]);

await fn("trader", [
  `scoreboard players operation #gap ${T} = #today ${T}`,
  `scoreboard players operation #gap ${T} -= #trader ${T}`,
  `execute if score #gap ${T} matches ..${TRADER_GAP_DAYS - 1} run return 0`,
  `execute if entity @e[type=minecraft:wandering_trader,distance=..48] run return 0`,
  `summon minecraft:wandering_trader ~0.5 ~ ~1.5`,
  `scoreboard players operation #trader ${T} = #today ${T}`,
  `tellraw @a[distance=..48] ${snbt(text("A wandering trader heard of this town and came to the bell.", "aqua"))}`,
]);

// ---------------------------------------------------------------- the panel --

/** Ten-step bars: storage arg <key>_on and <key>_off for a value out of a target. */
async function barFunction(name: string) {
  await fn(`panel/bar_${name}`, [
    `scoreboard players operation #fill ${T} = #bar_v ${T}`,
    `scoreboard players operation #fill ${T} *= #10 ${T}`,
    `scoreboard players operation #fill ${T} /= #bar_t ${T}`,
    `execute if score #fill ${T} matches 10.. run scoreboard players set #fill ${T} 10`,
    ...Array.from({ length: 11 }, (_, k) => `execute if score #fill ${T} matches ${k} run data modify storage ${ARG} ${name}_on set value ${snbt("■".repeat(k))}`),
    ...Array.from({ length: 11 }, (_, k) => `execute if score #fill ${T} matches ${k} run data modify storage ${ARG} ${name}_off set value ${snbt("■".repeat(10 - k))}`),
  ]);
}
await barFunction("v");
await barFunction("q");

await fn("panel/open", [
  browser,
  call("village/refresh"),
  call("request/have"),
  `execute if entity @s[tag=vl.modui] run return run ${call("panel/mod")}`,
  `function ${NS}:panel/begin with storage ${ARG}`,
  // Level and progress to the next level.
  ...LEVELS.map((l, i) => {
    const next = LEVELS[i + 1];
    const head = [text(l.label, "yellow", { bold: true }), text(`  level ${i + 1} of ${LEVELS.length}`, "gray")];
    if (!next) return `execute if score #level ${T} matches ${i + 1} run ${add("body", msg([...head, text("\nThe highest level. Your villagers give their best.", "gray")]))}`;
    return `execute if score #level ${T} matches ${i + 1} run ${call(`panel/next_${i + 1}`)}`;
  }),
  toArg("villagers", "#villagers"),
  toArg("workers", "#workers"),
  toArg("homeless", "#homeless"),
  toArg("guards", "#guards"),
  toArg("r", "#radius"),
  await addMacro("people", "body", msg([
    text("$(villagers)", "yellow"), text(" villagers  ·  ", "gray"), text("$(workers)", "yellow"), text(" at work  ·  ", "gray"),
    text("$(homeless)", "yellow"), text(" without a bed  ·  ", "gray"), text("$(guards)", "yellow"), text(" guards  ·  reach ", "gray"),
    text("$(r)", "yellow"), text(" blocks", "gray"),
  ])),
  `data modify storage ${VIEW} jobs set value [""]`,
  ...PROFESSIONS.map((p) => `execute if score #c_${p.id} ${T} matches 1.. run ${call(`panel/job_${p.id}`)}`),
  `execute if score #workers ${T} matches 1.. run ${add("body", msg(""))}`,
  `execute if score #workers ${T} matches 1.. run data modify storage ${VIEW} d.body[-1].contents set from storage ${VIEW} jobs`,
  `execute if score #workers ${T} matches 0 run ${add("body", msg(text("Nobody works yet. Put workstations (composter, barrel, smithing table…) near the beds.", "gray")))}`,
  // Work waiting.
  toArg("days", "#days"),
  `execute if score #days ${T} matches 1.. run ${await addMacro("work_ready", "body", msg([icon("barrel"), text(" $(days) day(s) of work", "green"), text(" are ready for you.", "gray")]))}`,
  ...LEVELS.map((l, i) => `execute if score #days ${T} matches 0 if score #level ${T} matches ${i + 1} run ${add("body", msg([icon("clock"), text(` Work piles up each day, up to ${l.maxDays} days. Come back tomorrow.`, "gray")]))}`),
  // The storehouse.
  toArg("used", "#used"),
  toArg("cap", "#cap"),
  `execute if score #store ${T} matches 1 run ${await addMacro("store", "body", msg([icon("barrel"), text(" Storehouse: ", "gray"), text("$(used)/$(cap)", "yellow"), text(" slots full.", "gray")]))}`,
  `execute if score #store ${T} matches 0 run ${add("body", msg([icon("chest"), text(` No storehouse: put a chest or barrel within ${STOREHOUSE_REACH} blocks of the bell, and collected work goes into it.`, "gray")]))}`,
  // The request.
  toArg("have", "#have"),
  ...REQUESTS.map((r, i) => `execute if score #req ${T} matches ${i + 1} run ${call(`panel/request_${i + 1}`)}`),
  `execute if score #req ${T} matches 0 run ${add("body", msg([icon("emerald"), text(" No request right now. The village asks for help now and then.", "gray")]))}`,
  // Buttons.
  `execute if score #days ${T} matches 1.. if score #store ${T} matches 1 run ${await addMacro("collect_store", "actions", button(text("Collect $(days) day(s) of work", "green"), ACT.collect, text("The goods go into the storehouse.", "gray")))}`,
  `execute if score #days ${T} matches 1.. if score #store ${T} matches 0 run ${await addMacro("collect", "actions", button(text("Collect $(days) day(s) of work", "green"), ACT.collect, text("The goods drop at your feet.", "gray")))}`,
  `execute if score #days ${T} matches 0 run ${add("actions", button(text("Nothing to collect yet", "dark_gray"), ACT.close))}`,
  ...REQUESTS.map((r, i) => `execute if score #req ${T} matches ${i + 1} if score #have ${T} matches ${r.count}.. run ${add("actions", button(text(`Deliver ${r.label}`, "green"), ACT.deliver, text(`Uses the sack first, then inventory. Reward: ${r.emeralds} emeralds and XP.`, "gray")))}`),
  ...REQUESTS.map((r, i) => `execute if score #req ${T} matches ${i + 1} if score #have ${T} matches ..${r.count - 1} run ${add("actions", button(text(`Bring ${r.label}`, "dark_gray"), ACT.close))}`),
  add("actions", button(text("Buildings", "aqua"), ACT.buildings, text("Self-building village structures (preview + confirm).", "gray"), 140)),
  add("actions", button(text("Trade Board", "yellow"), ACT.trades, text("Rotating extra barter contracts.", "gray"), 140)),
  add("actions", button(text("Show border", "light_purple"), ACT.border, text(`Marks the village's edge for ${BORDER_SECONDS} seconds.`, "gray"), 140)),
  add("actions", button(text("Close", "gray"), ACT.close, undefined, 100)),
  SHOW,
]);

await fn("panel/begin", [`$${begin(BELL_TITLE(text("$(name)", "gold", { bold: true })))}`]);

for (const [i, l] of LEVELS.entries()) {
  const next = LEVELS[i + 1];
  if (!next) continue;
  await fn(`panel/next_${i + 1}`, [
    `scoreboard players operation #bar_v ${T} = #villagers ${T}`,
    `scoreboard players set #bar_t ${T} ${next.villagers}`,
    call("panel/bar_v"),
    `scoreboard players operation #bar_v ${T} = #done ${T}`,
    `scoreboard players set #bar_t ${T} ${Math.max(1, next.requests)}`,
    call("panel/bar_q"),
    toArg("villagers", "#villagers"),
    toArg("done", "#done"),
    `function ${NS}:ui/part/next_${i + 1} with storage ${ARG}`,
  ]);
  await fn(`ui/part/next_${i + 1}`, [`$data modify storage ${VIEW} d.body append value ${snbt(msg([
    text(l.label, "yellow", { bold: true }), text(`  level ${i + 1} of ${LEVELS.length}`, "gray"),
    text(`\nTo ${next.label}:  `, "gray"),
    text("villagers ", "gray"), text("$(v_on)", "green"), text("$(v_off)", "dark_gray"), text(` $(villagers)/${next.villagers}`, "white"),
    text("   requests ", "gray"), text("$(q_on)", "green"), text("$(q_off)", "dark_gray"), text(` $(done)/${next.requests}`, "white"),
    ...(next.perks.length ? [text(`\nThen: ${next.perks.map((p) => p.short).join(", ")}`, "dark_gray", { hover_event: { action: "show_text", value: text(next.perks.map((p) => p.text).join("\n"), "gray") } })] : []),
  ]))}`]);
}

for (const p of PROFESSIONS) {
  await fn(`panel/job_${p.id}`, [
    toArg("n", `#c_${p.id}`),
    `function ${NS}:ui/part/job_${p.id} with storage ${ARG}`,
  ]);
  await fn(`ui/part/job_${p.id}`, [
    `data modify storage ${VIEW} jobs append value ${snbt(icon(p.icon))}`,
    `$data modify storage ${VIEW} jobs append value ${snbt(text(" $(n) ", "yellow", {
      hover_event: { action: "show_text", value: [text(p.label, "gold"), text(`\n${p.work}: ${[...new Set(p.goods.map((g) => g.item.replaceAll("_", " ")))].slice(0, 4).join(", ")}`, "gray")] },
    }))}`,
    `data modify storage ${VIEW} jobs append value ${snbt(text(`${p.label}   `, "gray"))}`,
  ]);
}

for (const [i, r] of REQUESTS.entries()) {
  await fn(`panel/request_${i + 1}`, [`function ${NS}:ui/part/request_${i + 1} with storage ${ARG}`]);
  await fn(`ui/part/request_${i + 1}`, [`$data modify storage ${VIEW} d.body append value ${snbt(msg([
    icon(r.icon), text(" The village asks for ", "gray"), text(r.label, "yellow"), text(` ${r.why}.`, "gray"),
    text(`\nSack + inventory: $(have)/${r.count}.  Reward: ${r.emeralds} emeralds and XP.  Optional.`, "dark_gray"),
  ]))}`]);
}

// ------------------------------------------------------------- the mod's view --
// One flat compound per player, small enough for one `data get` line (Horizon keeps 4096
// bytes of a line). Labels, goods and requirements are in the mod's table below, by index.

const uiInt = (field: string, cmd: string) => `execute store result storage ${ARG} ui.${field} int 1 run ${cmd}`;
await fn("ui/put", [`$data modify storage ${UI_STORE} p$(pid) set from storage ${ARG} ui`]);
const PUT = [
  `execute store result storage ${ARG} pid int 1 run scoreboard players get @s vl.pid`,
  `function ${NS}:ui/put with storage ${ARG}`,
];

/** As the player, after village/refresh and request/have. */
await fn("panel/mod", [
  `data modify storage ${ARG} ui set value {table:${table}}`,
  `data modify storage ${ARG} ui.name set from storage ${ARG} name`,
  ...([["level", "#level"], ["villagers", "#villagers"], ["workers", "#workers"], ["homeless", "#homeless"], ["r", "#radius"],
    ["days", "#days"], ["req", "#req"], ["have", "#have"], ["done", "#done"], ["g", "#guards"], ["st", "#store"], ["su", "#used"],
    ["cs", "#stored"], ["cd", "#dropped"]] as const)
    .map(([field, holder]) => uiInt(field, `scoreboard players get ${holder} ${T}`)),
  // Days since the last wandering trader.
  `scoreboard players operation #trd ${T} = #today ${T}`,
  `scoreboard players operation #trd ${T} -= #trader ${T}`,
  uiInt("tr", `scoreboard players get #trd ${T}`),
  ...[0, 1, 2].map((i) => uiInt("xyz"[i], `data get entity ${HERE} Pos[${i}]`)),
  call("trades/stock"),
  ...["cap","spec","mask","refresh","msg"].map(k=>uiInt(k,`scoreboard players get #${k} vl`)),
  uiInt("paid","scoreboard players get #purchases vl"),
  ...PROFESSIONS.flatMap((p,i) => [
    uiInt(`c.${p.id}`, `scoreboard players get #c_${p.id} vl`),
    ...["l","f","b","route"].map(k=>uiInt(`${k}.${p.id}`,`scoreboard players get #${k[0]}${i} vl`)),
  ]),
  ...OFFERS.flatMap((_,i) => [
    `scoreboard players operation @s vl.q${i} = #t${i} vl`,
    uiInt(`t.t${i}`, `scoreboard players get #t${i} vl`),
  ]),
  ...PUT,
  `scoreboard players set @s vl.uiopen ${UI.panel}`,
]);

/** As the player, after proposal/where: the offer of the vl.mine marker. */
await fn("proposal/mod", [
  `data modify storage ${ARG} ui set value {}`,
  uiInt("kind", `scoreboard players get ${MINE} vl.kind`),
  ...["n", "r", "dist", "dir", "x", "y", "z"].map((field) => `data modify storage ${ARG} ui.${field} set from storage ${ARG} ${field}`),
  uiInt("style", `scoreboard players get ${MINE} vl.style`),
  ...PUT,
  `scoreboard players set @s vl.uiopen ${UI.proposal}`,
]);

for (const n of NOTES) {
  await fn(`note/${n.slug}`, [
    `${n.tell ? "tellraw @s" : "title @s actionbar"} ${snbt(text(n.text, n.color))}`,
    `scoreboard players set @s[tag=vl.modui] vl.uiopen ${n.code}`,
  ]);
}

// Atlas uses the same actions as the game. horizon-ctl returns chat, not scores.
// Emit one status line only when something changes, or when the companion reconnects.
const atlas = "village_life:atlas";
const atlasActions = {
  another, confirm: ACT.bld_confirm, cancel: ACT.bld_cancel, supply: ACT.bld_supply,
  deliver: ACT.deliver, collect: ACT.collect, border: ACT.border, found: ACT.build,
  adopt: ACT.adopt, next: ACT.another, later: ACT.later, ...SITE,
};
await writeFile(join(ROOT, "atlas.generated.json"), JSON.stringify({
  table, names: NAMES, actions: atlasActions, requests: REQUESTS.map(r => r.label),
  fields, specs, benefits, yields, trades: OFFERS, maxBatch: MAX_BATCH, maxRolls: MAX_ROLLS_PER_PROFESSION,
  codes: {job: JOB_BASE, specialty: SPEC_BASE, trade: TRADE_BASE, bulk: BULK_BASE},
  jobs: PROFESSIONS.map(({id,label})=>({id,label})),
  levels: LEVELS.map(({perDay,maxDays,villagers,requests})=>({perDay,maxDays,villagers,requests})),
  buildings: BUILDINGS.map(({id, label, minLevel, supply, effect}, i) =>
    ({id, label, minLevel, supply:supply.label, effect:effect + " " + benefits[i].label, code:BLD_PICK_BASE+i})),
}, null, 2) + "\n");

const summary = ["name", "level", "radius", "req", "bld_active", "bld_stage", "bld_x", "bld_y", "bld_z"];
const readNumber = (key: string, cmd: string) =>
  `execute store result storage ${atlas} now.${key} int 1 run ${cmd}`;
await fn("atlas/read", [
  `data remove storage ${atlas} last`,
  call("atlas/status"),
]);
await fn("atlas/economy", [
  call("time"),
  `scoreboard players operation #level vl = ${HERE} vl.level`,
  `execute store result storage ${ARG} r int 1 run scoreboard players get ${HERE} vl.radius`,
  `execute at ${HERE} run function ${NS}:village/count with storage ${ARG}`,
  "scoreboard players operation #days vl = #today vl",
  `scoreboard players operation #days vl -= ${HERE} vl.day`,
  call("trades/stock"),
  ...["villagers","workers","days","refresh"].map(k=>readNumber(k,`scoreboard players get #${k} vl`)),
  ...["spec","bld_mask"].map(k=>readNumber(k,`scoreboard players get ${HERE} vl.${k}`)),
  ...PROFESSIONS.flatMap(({id},i)=>[
    readNumber(`n${i}`,`scoreboard players get #c_${id} vl`),
    ...["l","f","r"].map(k=>readNumber(k+i,`scoreboard players get ${HERE} vl.${k}${i}`)),
  ]),
  ...OFFERS.map((_,i)=>readNumber(`t${i}`,`scoreboard players get #t${i} vl`)),
]);
await fn("atlas/status", [
  call("find"),
  `tag @e[type=minecraft:marker,tag=vl.mine] remove vl.mine`,
  `scoreboard players operation #pid ${T} = @s vl.pid`,
  `execute as @e[type=minecraft:marker,tag=vl.proposal] if score @s vl.pid = #pid ${T} run tag @s add vl.mine`,
  `data modify storage ${atlas} now set value ${snbt({ ...Object.fromEntries(fields.map(k=>[k,0])), table })}`,
  ...["x","y","z"].map((a,i)=>readNumber("foot"+a, `data get entity @s Pos[${i}] 100`)),
  `execute if entity ${HERE} run ${call("atlas/economy")}`,
  ...summary.map(k => readNumber(k, `scoreboard players get ${HERE} vl.${k}`)),
  readNumber("offer", `scoreboard players get ${MINE} vl.kind`),
  ...["x","y","z"].flatMap((a,i) => [
    readNumber(a, `data get entity ${HERE} Pos[${i}]`),
    readNumber("p"+a, `data get entity ${MINE} Pos[${i}]`),
  ]),
  `execute store success score #changed ${T} run data modify storage ${atlas} last set from storage ${atlas} now`,
  `execute if score #changed ${T} matches 1 run function ${NS}:atlas/report with storage ${atlas} now`,
]);
await fn("atlas/report", [
  `$tellraw @s ${snbt(text("Atlas | Village $(name) at $(x) $(y) $(z) | Level $(level) | Radius $(radius) | Request $(req) | Project $(bld_active) stage $(bld_stage) at $(bld_x) $(bld_y) $(bld_z) | Offer $(offer) at $(px) $(py) $(pz) | " + fields.map(k=>`$(${k})`).join(" ") + " $(table) $(footx) $(footy) $(footz)", "gray"))}`,
]);
await fn("atlas/run", [
  `execute if score @s vl.act matches 1.. run return 0`,
  call("atlas/status"),
  `$execute unless data storage ${atlas} {now:$(expected)} run return run tellraw @s ${snbt(text("Atlas: Village changed. Action not run.", "gold"))}`,
  `data remove storage ${atlas} target`,
  `$data modify storage ${atlas} choice set value {manual:$(manual),x:$(x),z:$(z)}`,
  `execute if data storage ${atlas} {choice:{manual:1}} run data modify storage ${atlas} target set from storage ${atlas} choice`,
  `scoreboard players set #atlas ${T} 1`,
  `$scoreboard players set @s vl.act $(code)`,
  call("act_trigger"),
  `scoreboard players set #atlas ${T} 0`,
  `data remove storage ${atlas} target`,
  `execute if score #msg vl matches 5 run tellraw @s ${snbt(text("Atlas: Invalid site.", "gold"))}`,
  `execute if score #msg vl matches 4 run tellraw @s ${snbt(text("Village settings updated.", "green"))}`,
  call("atlas/read"),
]);

// ----------------------------------------------------------------- buildings --

const resolveBlock = (b: BuildBlock, styleIdx: number): string => {
  const pal = BUILDING_PALETTES[styleIdx] ?? BUILDING_PALETTES[0];
  const id = (b.id in pal ? pal[b.id as PaletteSlot] : b.id);
  const props = b.properties
    ? `[${Object.entries(b.properties).map(([k, v]) => `${k}=${v}`).join(",")}]`
    : "";
  return `minecraft:${id}${props}`;
};

// All current blueprints share a foundation and clearance envelope. Validate the
// template instead of silently checking too small a plot for a new building.
const [width, depth] = BUILDINGS[0].footprint;
const halfX = Math.floor(width / 2), halfZ = Math.floor(depth / 2);
const height = 1 + Math.max(...BUILDINGS.flatMap(b => b.stages.flat().map(p => p.at[1])));
const plot = Array.from({length: width * depth}, (_, i) => [i % width - halfX, Math.floor(i / width) - halfZ]);
for (const b of BUILDINGS) {
  const blocks = b.stages.flat();
  if (b.footprint[0] !== width || b.footprint[1] !== depth ||
      blocks.some(({at: [x,y,z]}) => Math.abs(x) > halfX || Math.abs(z) > halfZ || y < -1) ||
      new Set(blocks.map(p => p.at.join())).size !== blocks.length ||
      b.stages[0].length !== plot.length || b.stages[0].some(p => p.at[1] !== -1)) {
    throw new Error(`Invalid building envelope: ${b.id}`);
  }
}

const ghost = "@e[type=minecraft:block_display,tag=vl.bld_ghost,distance=..4]";
const best = "@e[type=minecraft:marker,tag=vl.plot,limit=1]";
const blocked = `execute unless score #ok ${T} matches 1 run return run tellraw @s ${snbt(text("The plot is blocked. Clear the site or cancel construction.", "gold"))}`;
const occupied = [
  ...[-halfX, halfX].flatMap(x => [-halfZ, halfZ].map(z =>
    `execute unless loaded ~${x} ~ ~${z} run return 0`)),
  `execute unless loaded ~ ~ ~-${halfZ + 1} run return 0`,
  `execute if entity @a[distance=..5] run return 0`,
  `execute if entity @e[type=minecraft:villager,distance=..4] run return 0`,
  `execute if entity @e[type=minecraft:armor_stand,distance=..4] run return 0`,
];
await fn("build/fits", [
  `scoreboard players set #ok ${T} 0`,
  ...occupied,
  // Foundations may replace natural ground, never paths, roofs over air or water.
  ...plot.flatMap(([x,z]) => [
    `execute unless block ~${x} ~-1 ~${z} #${NS}:ground run return 0`,
    `execute if block ~${x} ~-1 ~${z} #${NS}:path run return 0`,
    `execute unless block ~${x} ~-2 ~${z} #${NS}:ground run return 0`,
  ]),
  ...Array.from({ length: height }, (_, y) => plot.map(([x,z]) =>
    `execute unless block ~${x} ~${y} ~${z} #${NS}:clear run return 0`)).flat(),
  // An unobstructed entrance on the north side.
  `execute unless block ~ ~-1 ~-${halfZ + 1} #${NS}:ground unless block ~ ~-1 ~-${halfZ + 1} #${NS}:path run return 0`,
  `execute unless block ~ ~ ~-${halfZ + 1} #${NS}:clear run return 0`,
  `execute unless block ~ ~1 ~-${halfZ + 1} #${NS}:clear run return 0`,
  `scoreboard players set #ok ${T} 1`,
]);

// Sample rings around the bell. Stop after four viable plots to bound the number
// of full checks. "Another plot" excludes the current preview until a new one fits.
const rings = Array.from({length: Math.floor((MAX_RADIUS - 4) / 8)}, (_, i) => (i + 1) * 8);
const lots = rings.flatMap(r =>
  Array.from({length: r < 24 ? 16 : 32}, (_, k) => {
    const angle = Math.PI * k / (r < 24 ? 8 : 16);
    const x = Math.round(r * Math.cos(angle)), z = Math.round(r * Math.sin(angle));
    return { x, z, radius: Math.ceil(Math.hypot(x, z) + Math.hypot(halfX + 1, halfZ + 1)) };
  }));
await fn("build/search", [
  `scoreboard players set #hits ${T} 0`,
  `scoreboard players set #best ${T} -1`,
  'summon minecraft:marker ~ ~ ~ {Tags:["vl.plot"]}',
  `execute if score #atlas ${T} matches 1 if data storage ${atlas} target run return run function ${NS}:build/manual with storage ${atlas} target`,
  ...lots.map(({x,z,radius}) =>
    `execute if score #hits ${T} matches ..3 if score #radius ${T} matches ${radius}.. positioned ~${x} ~ ~${z} if loaded ~ ~ ~ positioned over motion_blocking_no_leaves align xyz positioned ~0.5 ~ ~0.5 run ${call("build/eval")}`),
  `execute if score #hits ${T} matches 1.. at ${best} run ${call("build/reserve")}`,
  `kill ${best}`,
]);
await fn("build/manual", [
  `$execute positioned $(x) ~ $(z) if loaded ~ ~ ~ positioned over motion_blocking_no_leaves align xyz positioned ~0.5 ~ ~0.5 run ${call("build/eval")}`,
  `execute if score #hits ${T} matches 1.. at ${best} run ${call("build/reserve")}`,
  `kill ${best}`,
]);
// The site may be above or below the bell. Check the same 3D territory as find.
const insidePlot = BUCKETS.map(r =>
  `execute if score #radius ${T} matches ${r} unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..${r - 5}] run return 0`);
await fn("build/eval", [
  `execute if entity @e[tag=vl.bld_ghost,distance=..6] run return 0`,
  call("build/fits"),
  `execute if score #ok ${T} matches 0 run return 0`,
  ...insidePlot,
  `scoreboard players add #hits ${T} 1`,
  `scoreboard players set #s ${T} 0`,
  ...[-1,0,1].map(x => `execute if block ~${x} ~-1 ~-${halfZ + 1} #${NS}:path run scoreboard players add #s ${T} ${PATH_BONUS}`),
  `execute if score #s ${T} > #best ${T} run tp ${best} ~ ~ ~`,
  `scoreboard players operation #best ${T} > #s ${T}`,
]);
const coordinates = ["x","y","z"].map(axis =>
  `execute store result storage ${ARG} b${axis} int 1 run scoreboard players get @s vl.bld_${axis}`);
await fn("build/unmark", [
  `$execute positioned $(bx) $(by) $(bz) run kill ${ghost}`,
]);
const unmark = [...coordinates, `function ${NS}:build/unmark with storage ${ARG}`];
await fn("build/clear_preview", unmark);
await fn("build/reserve", [
  `execute if score ${HERE} vl.bld_stage matches -1 as ${HERE} run ${call("build/clear_preview")}`,
  ...["x","y","z"].map((axis,i) => `execute store result score ${HERE} vl.bld_${axis} run data get entity ${best} Pos[${i}]`),
  `scoreboard players operation ${HERE} vl.bld_active = #bld_pick ${T}`,
  `scoreboard players set ${HERE} vl.bld_stage -1`,
  `summon minecraft:block_display ~ ~ ~ {Tags:["vl.bld_ghost"],Glowing:1b,block_state:{id:"minecraft:light_blue_stained_glass"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-${halfX + 0.5}f,0f,-${halfZ + 0.5}f],scale:[${width}f,${height}f,${depth}f]}}`,
  `tellraw @s ${snbt([text("Proposed plot: ", "aqua"), ...["x","y","z"].flatMap(a => [{score:{name:HERE,objective:"vl.bld_"+a}}, " "])])}`,
]);
await fn("build/another", [
  call("load_state"),
  `execute unless score #bld_stage ${T} matches -1 run return 0`,
  `scoreboard players operation #bld_pick ${T} = #bld_active ${T}`,
  `execute at ${HERE} run ${call("build/search")}`,
  `execute if score #hits ${T} matches 0 run tellraw @s ${snbt(text("No other clear plot found. Kept the previous preview.", "gold"))}`,
  call("buildings/open"),
]);

// Every route to a stage checks the saved plot before writing or charging.
// Previously completed stages occupy their own cells, never the next stage's.
await fn("build/validate", [
  `scoreboard players set #ok ${T} 0`,
  ...coordinates,
  `function ${NS}:build/check with storage ${ARG}`,
]);
await fn("build/check", [
  `$execute positioned $(bx) $(by) $(bz) if loaded ~ ~ ~ run ${call("build/check_stage")}`,
]);
await fn("build/check_stage", [
  // Validate pending previews, including ones saved before automatic siting.
  ...BUCKETS.map(r => `execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches ${r} unless entity @s[distance=6..${r - 5}] run return 0`),
  ...occupied,
  `execute if score @s vl.bld_stage matches -1..0 run return run ${call("build/fits")}`,
  ...BUILDINGS.map((_,i) => `execute if score @s vl.bld_active matches ${i+1} run ${call(`build/clear_${i+1}`)}`),
]);

for (const [bi, bld] of BUILDINGS.entries()) {
  await fn(`build/clear_${bi+1}`, [
    ...bld.stages.flatMap((stage, i) => i === 0 ? [] : stage.map(({at:[x,y,z]}) =>
      `execute if score @s vl.bld_stage matches ..${i} unless block ~${x} ~${y} ~${z} #${NS}:clear run return 0`)),
    `scoreboard players set #ok ${T} 1`,
  ]);
  for (let s = 0; s < 4; s++) {
    for (let pi = 0; pi < BUILDING_PALETTES.length; pi++) {
      const cmds = bld.stages[s].map((blk) =>
        `setblock ~${blk.at[0]} ~${blk.at[1]} ~${blk.at[2]} ${resolveBlock(blk, pi)} replace`);
      await fn(`build/place_${bi + 1}_s${s + 1}_p${pi}`, cmds);
    }
  }
  await fn(`build/pick_${bi + 1}`, [
    call("load_state"),
    `execute if score #level ${T} matches ..${bld.minLevel - 1} run return run tellraw @s ${snbt(text(`${bld.label} unlocks at village level ${bld.minLevel}.`, "red"))}`,
    `execute if score #bld_active ${T} matches 1.. run return run tellraw @s ${snbt(text("A building is already under construction. Supply it or cancel first.", "gold"))}`,
    `scoreboard players set #bld_pick ${T} ${bi + 1}`,
    `execute at ${HERE} run ${call("build/search")}`,
    `execute if score #hits ${T} matches 0 run return run tellraw @s ${snbt(text("No clear plot found. Leave flat ground and an open entrance near the bell.", "gold"))}`,
    `data modify storage ${VIEW} d set value ${snbt({
      type: "minecraft:multi_action",
      title: text(`Preview: ${bld.label}`, "aqua", { bold: true }),
      columns: 1,
      can_close_with_escape: true,
      pause: false,
      body: [msg([
        icon(bld.icon),
        text(` ${bld.effect}\n`, "white"),
        text(`Builds passively (1 stage every ${bld.passiveDaysPerStage} days) or supply ${bld.supply.label} per stage.`, "gray"),
      ])],
      actions: [
        button(text("Build on this plot", "green"), ACT.bld_confirm, text("Starts the foundation on the highlighted plot.", "gray")),
        button(text("Another plot", "aqua"), another),
        button(text("Cancel", "red"), ACT.bld_cancel),
      ],
    })}`,
    SHOW,
  ]);
}

// Run one stage at the anchored marker (vl.bld_x/y/z). Uses village style palette.
await fn("build/place_stage", [
  `scoreboard players operation #bld_id ${T} = @s vl.bld_active`,
  `scoreboard players operation #bs ${T} = @s vl.bld_stage`,
  `scoreboard players operation #st ${T} = @s vl.style`,
  `execute if score #st ${T} matches ..0 run scoreboard players set #st ${T} 1`,
  `scoreboard players remove #st ${T} 1`,
  ...coordinates,
  `function ${NS}:build/dispatch with storage ${ARG}`,
]);
await fn("build/dispatch", [
  ...BUILDINGS.flatMap((_, bi) =>
    [0, 1, 2, 3].flatMap((s) =>
      BUILDING_PALETTES.map((_, pi) =>
        `$execute if score #bld_id ${T} matches ${bi + 1} if score #bs ${T} matches ${s} if score #st ${T} matches ${pi} positioned $(bx) $(by) $(bz) run ${call(`build/place_${bi + 1}_s${s + 1}_p${pi}`)}`))),
  `scoreboard players add @s vl.bld_stage 1`,
  `scoreboard players operation @s vl.bld_day = #today ${T}`,
  `execute if score @s vl.bld_stage matches 1..3 run tellraw @a[distance=..48] ${snbt(text("Village construction advanced one stage.", "aqua"))}`,
  `execute if score @s vl.bld_stage matches 4.. run ${call("build/finish")}`,
]);
await fn("build/finish", [
  // Permanent, non-stacking village upgrades. Only a completed fourth stage earns one.
  "scoreboard players add @s vl.bld_mask 0",
  ...BUILDINGS.flatMap((_,i) => [
    `execute if score @s vl.bld_active matches ${i+1} run scoreboard players set #bit vl ${1<<i}`,
  ]),
  "scoreboard players operation #was vl = @s vl.bld_mask",
  "scoreboard players operation #was vl /= #bit vl",
  "scoreboard players operation #was vl %= #2 vl",
  "execute if score #was vl matches 0 run scoreboard players operation @s vl.bld_mask += #bit vl",
  "scoreboard players set @s vl.bld_active 0",
  "scoreboard players set @s vl.bld_stage 0",
  `scoreboard players add @a[distance=..48] vl.built 1`,
  `tellraw @a[distance=..48] ${snbt(text("A village building is complete!", "green", { bold: true }))}`,
  `particle minecraft:happy_villager ~ ~3 ~ 1.5 1 1.5 0.05 24`,
  `playsound minecraft:ui.toast.challenge_complete master @a[distance=..48] ~ ~ ~ 0.6 1.1`,
]);
await fn("build/confirm", [
  call("village/refresh"),
  `execute unless score #bld_active ${T} matches 1.. run return run ${call("buildings/open")}`,
  `execute unless score #bld_stage ${T} matches -1 run return 0`,
  `execute as ${HERE} at @s run ${call("build/validate")}`,
  blocked,
  `execute as ${HERE} run ${call("build/clear_preview")}`,
  `scoreboard players set ${HERE} vl.bld_stage 0`,
  `execute as ${HERE} at @s run ${call("build/place_stage")}`,
  `tellraw @s ${snbt(text("Construction started! Stages advance passively or via Supply materials.", "green"))}`,
  call("buildings/open"),
]);
await fn("build/cancel", [
  call("load_state"),
  `execute if score #bld_stage ${T} matches -1 as ${HERE} run ${call("build/clear_preview")}`,
  `scoreboard players set ${HERE} vl.bld_active 0`,
  `scoreboard players set ${HERE} vl.bld_stage 0`,
  `tellraw @s ${snbt(text("Construction cancelled.", "gray"))}`,
  call("buildings/open"),
]);
await fn("build/supply", [
  call("village/refresh"),
  `execute unless score #bld_active ${T} matches 1.. run return run ${call("buildings/open")}`,
  `scoreboard players operation #bld_stage ${T} = ${HERE} vl.bld_stage`,
  `execute unless score #bld_stage ${T} matches 0..3 run return run tellraw @s ${snbt(text("Confirm the building preview first.", "gold"))}`,
  `execute as ${HERE} at @s run ${call("build/validate")}`,
  blocked,
  ...BUILDINGS.map((b, bi) =>
    `execute if score #bld_active ${T} matches ${bi + 1} store result score #have ${T} run clear @s minecraft:${b.supply.item} 0`),
  ...BUILDINGS.flatMap((b, bi) => [
    `execute if score #bld_active ${T} matches ${bi + 1} if score #have ${T} matches ${b.supply.count}.. run clear @s minecraft:${b.supply.item} ${b.supply.count}`,
    `execute if score #bld_active ${T} matches ${bi + 1} if score #have ${T} matches ${b.supply.count}.. as ${HERE} at @s run ${call("build/place_stage")}`,
    `execute if score #bld_active ${T} matches ${bi + 1} if score #have ${T} matches ..${b.supply.count - 1} run tellraw @s ${snbt(text(`Need ${b.supply.label} to boost ${b.label}.`, "red"))}`,
  ]),
  call("buildings/open"),
]);
await fn("build/tick", [
  `scoreboard players operation #gap ${T} = #today ${T}`,
  `scoreboard players operation #gap ${T} -= @s vl.bld_day`,
  ...BUILDINGS.map((b, bi) =>
    `execute if score @s vl.bld_active matches ${bi + 1} if score #gap ${T} matches ${b.passiveDaysPerStage}.. run ${call("build/advance")}`),
]);
await fn("build/advance", [
  call("build/validate"),
  `execute if score #ok ${T} matches 1 run ${call("build/place_stage")}`,
]);

await fn("buildings/open", [
  browser,
  call("village/refresh"),
  `scoreboard players operation #bld_active ${T} = ${HERE} vl.bld_active`,
  `scoreboard players operation #bld_stage ${T} = ${HERE} vl.bld_stage`,
  `data modify storage ${VIEW} d set value ${snbt({
    type: "minecraft:multi_action",
    title: text("Village Buildings", "aqua", { bold: true }),
    columns: 2,
    can_close_with_escape: true,
    pause: false,
    body: [msg(text("Choose a building to preview an open plot around the bell. Confirm the site or try another.", "gray"))],
    actions: [],
  })}`,
  `execute if score #bld_active ${T} matches 1.. if score #bld_stage ${T} matches 0..3 run ${add("body", msg(text("Active construction: supply materials below to advance a stage immediately, or wait for villagers to build it passively.", "aqua")))}`,
  `execute if score #bld_active ${T} matches 1.. if score #bld_stage ${T} matches -1 run ${add("body", msg(text("Preview pending: confirm placement before construction starts.", "yellow")))}`,
  ...BUILDINGS.map((b, bi) =>
    `execute if score #bld_active ${T} matches ${bi + 1} if score #bld_stage ${T} matches -1 run ${add("actions", button(text(`Confirm ${b.label} preview`, "green"), ACT.bld_confirm, text("Starts stage 1 (foundation).", "gray")))}`),
  `execute if score #bld_active ${T} matches 1.. if score #bld_stage ${T} matches -1 run ${add("actions", button(text("Another plot", "aqua"), another))}`,
  ...BUILDINGS.map((b, bi) =>
    `execute if score #bld_active ${T} matches ${bi + 1} if score #bld_stage ${T} matches 0..3 run ${add("actions", button(text(`Supply ${b.label} (${b.supply.label})`, "green"), ACT.bld_supply, text("Advances 1 construction stage immediately.", "gray")))}`),
  `execute if score #bld_active ${T} matches 1.. run ${add("actions", button(text("Cancel active build", "red"), ACT.bld_cancel))}`,
  ...BUILDINGS.flatMap((b, bi) => [
    `execute if score #bld_active ${T} matches 0 if score #level ${T} matches ${b.minLevel}.. run ${add("actions", button(text(`${b.label} (Lv ${b.minLevel}+)`, "white"), BLD_PICK_BASE + bi, text(b.effect, "gray")))}`,
    `execute if score #bld_active ${T} matches 0 if score #level ${T} matches ..${b.minLevel - 1} run ${add("actions", button(text(`${b.label} (unlocks Lv ${b.minLevel})`, "dark_gray"), ACT.close, text(b.effect, "gray")))}`,
  ]),
  add("actions", button(text("Back to village", "gray"), ACT.panel, undefined, 120)),
  SHOW,
]);

// --------------------------------------------------------------- trade board --

await fn("trades/open", [
  browser,
  call("village/refresh"),
  call("trades/stock"),
  `data modify storage ${VIEW} d set value ${snbt({
    type: "minecraft:multi_action", title: text("Village Trade Board", "yellow", {bold:true}),
    columns: 2, can_close_with_escape: true, pause: false,
    body: [msg(text(`Staples stay. Specials change every ${TRADE_REFRESH_DAYS} days. Payment uses your sack first.`, "gray"))],
    actions: [],
  })}`,
  ...OFFERS.flatMap((tr,ti) => [
    `execute if score #t${ti} vl matches 0.. run ${add("actions",button(text(`${tr.giveLabel} → ${tr.getLabel}`,tr.permanent ? "white":"gold"),TRADE_BASE+ti,text(tr.permanent?"Staple":"Rotating special","gray")))}`,
  ]),
  add("actions",button(text("Back to village","gray"),ACT.panel,undefined,120)), SHOW,
]);

// The mod's table: the same levels, jobs, requests and codes as the pack, so both read one list.
const rs = (s: string) => JSON.stringify(s);
const rb = (b: boolean) => (b ? "true" : "false");
const goodsOf = (p: {goods:Good[]}) => {
  const total = p.goods.reduce((sum, good) => sum + good.weight, 0);
  return p.goods
    .map((good) => `Good { item: ${rs(good.item)}, min: ${good.min}, max: ${good.max}, percent: ${Math.round((100 * good.weight) / total)}, weight: ${good.weight}, enchanted: ${rb(!!good.modifier)} }`)
    .join(", ");
};
await writeFile(join(ROOT, "mod-table.generated.rs"), [
  "// generated by datapacks/packs/village_life/generate.ts - do not edit",
  "/// A perk holds from the level that lists it on: (short name, sentence).",
  "pub struct Level { pub label: &'static str, pub villagers: i32, pub requests: i32, pub per_day: i32, pub max_days: i32, pub perks: &'static [(&'static str, &'static str)], pub unlock: &'static str }",
  "/// `percent` is the chance of one roll.",
  "pub struct Good { pub item: &'static str, pub min: i32, pub max: i32, pub percent: i32, pub weight: i32, pub enchanted: bool }",
  "pub struct Job { pub id: &'static str, pub label: &'static str, pub icon: &'static str, pub work: &'static str, pub goods: &'static [Good] }",
  "pub struct Request { pub label: &'static str, pub why: &'static str, pub icon: &'static str, pub count: i32, pub emeralds: i32 }",
  "/// Index + 1 is the level.",
  `pub const LEVELS: &[Level] = &[\n${LEVELS.map((l) => `    Level { label: ${rs(l.label)}, villagers: ${l.villagers}, requests: ${l.requests}, per_day: ${l.perDay}, max_days: ${l.maxDays}, perks: &[${l.perks.map((p) => `(${rs(p.short)}, ${rs(p.text)})`).join(", ")}], unlock: ${rs(l.unlock)} },`).join("\n")}\n];`,
  "/// The first level with traders (0: none).",
  `pub const TRADER_LEVEL: i32 = ${traderLevel};`,
  "/// The offer view's `style` is index + 1 (0: an adopted bell).",
  `pub const STYLES: &[&str] = &[${POST_STYLES.map((st) => rs(st.label)).join(", ")}];`,
  `pub const STOREHOUSE_SLOTS: i32 = ${STOREHOUSE_SLOTS};`,
  `pub const STOREHOUSE_REACH: i32 = ${STOREHOUSE_REACH};`,
  "/// The view's `c` compound holds one count per job id.",
  `pub const JOBS: &[Job] = &[\n${PROFESSIONS.map((p) => `    Job { id: ${rs(p.id)}, label: ${rs(p.label)}, icon: ${rs(p.icon)}, work: ${rs(p.work)}, goods: &[${goodsOf(p)}] },`).join("\n")}\n];`,
  "pub struct Trade { pub give: &'static str, pub cost: i32, pub get: &'static str, pub amount: i32, pub level: i32, pub permanent: bool }",
  `pub const TRADES: &[Trade] = &[\n${OFFERS.map(t=>`    Trade { give: ${rs(t.giveItem)}, cost: ${t.giveCount}, get: ${rs(t.getItem)}, amount: ${t.getCount}, level: ${t.minLevel}, permanent: ${t.permanent} },`).join("\n")}\n];`,
  `pub const SPECIALTIES: &[&str] = &${snbt(specs.map(s=>s.label))};`,
  `pub const BENEFITS: &[&str] = &${snbt(specs.map(s=>s.effect))};`,
  `pub const BUILD_BONUSES: &[&str] = &${snbt(benefits.map(b=>b.label))};`,
  `pub const YIELDS: &[&[&[Good]]] = &[\n${yields.map(tier=>`    &[\n${tier.map(goods=>`        &[${goodsOf({goods})}],`).join("\n")}\n    ],`).join("\n")}\n];`,
  ...Object.entries({JOB_BASE,SPEC_BASE,BULK_BASE}).map(([k,v])=>`pub const ${k}: i32 = ${v};`),
  "/// The view's `req` is index + 1; 0 is no request.",
  `pub const REQUESTS: &[Request] = &[\n${REQUESTS.map((r) => `    Request { label: ${rs(r.label)}, why: ${rs(r.why)}, icon: ${rs(r.icon)}, count: ${r.count}, emeralds: ${r.emeralds} },`).join("\n")}\n];`,
  "/// vl.act codes.",
  ...Object.entries(ACT).map(([name, v]) => `pub const ACT_${name.toUpperCase()}: i32 = ${v};`),
  "/// vl.uiopen codes: a view, an action that shows nothing, or a note (code, text).",
  ...Object.entries(UI).map(([name, v]) => `pub const UI_${name.toUpperCase()}: i32 = ${v};`),
  `pub const NOTES: &[(i32, &str)] = &[${NOTES.map((n) => `(${n.code}, ${rs(n.text)})`).join(", ")}];`,
  `pub const UI_STORAGE: &str = ${rs(UI_STORE)};`,
  `pub const MAX_ROLLS_PER_JOB: i32 = ${MAX_ROLLS_PER_PROFESSION};`,
  `pub const REQUEST_GAP_DAYS: i32 = ${REQUEST_GAP_DAYS};`,
  `pub const TRADER_GAP_DAYS: i32 = ${TRADER_GAP_DAYS};`,
  `pub const SNOOZE_DAYS: i32 = ${SNOOZE_DAYS};`,
  `pub const MIN_VILLAGERS: i32 = ${MIN_VILLAGERS};`,
  `pub const BLD_PICK_BASE: i32 = ${BLD_PICK_BASE};`,
  `pub const TABLE: i32 = ${table};`,
  `pub const TRADE_BASE: i32 = ${TRADE_BASE};`,
  `pub const TRADE_REFRESH_DAYS: i32 = ${TRADE_REFRESH_DAYS};`,
  "",
].join("\n"));

console.log("Generated village_life pack files successfully.");
