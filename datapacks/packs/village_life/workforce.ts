import { GUARD_TAGS, MAX_RADIUS, PROFESSIONS } from "./village_life.manifest.ts";

// Horizon's vanilla_poi. Only these professions and blocks participate in reassignment.
const stations: Record<string, string[]> = {
  armorer: ["blast_furnace"], butcher: ["smoker"], cartographer: ["cartography_table"], cleric: ["brewing_stand"],
  farmer: ["composter"], fisherman: ["barrel"], fletcher: ["fletching_table"],
  leatherworker: ["cauldron", "water_cauldron", "lava_cauldron", "powder_snow_cauldron"],
  librarian: ["lectern"], mason: ["stonecutter"], shepherd: ["loom"], toolsmith: ["smithing_table"], weaponsmith: ["grindstone"],
};
const blocks = PROFESSIONS.flatMap(({ id }, i) => stations[id].map(block => ({ block: `minecraft:${block}`, i })));
export const workstations: string[] = blocks.map(b => b.block);
const storage = "village_life:jobs";
const call = (path: string) => `function village_life:jobs/${path}`;
const args = (path: string, key = "") => `${call(path)} with storage ${storage}${key && ` ${key}`}`;
const villager = "type=minecraft:villager";
const resident = [villager, "tag=!vl.buried", ...GUARD_TAGS.map(t => `nbt=!{Tags:[${JSON.stringify(t)}]}`)].join(",");
const profession = (id: string) => `nbt={VillagerData:{profession:"minecraft:${id}"}}`;
const novice = `${resident},nbt={Xp:0,VillagerData:{level:1}},nbt=!{NoAI:1b}`;
const owner = "@e[type=minecraft:marker,tag=vl.j_owner,distance=..$(r),limit=1]";
const decor = "@e[type=minecraft:marker,tag=vl.decor,distance=..0.01,limit=1]";
const held = 'Brain.memories."minecraft:job_site"';
const pending = 'Brain.memories."minecraft:potential_job_site"';
const axes = ["x", "y", "z"];
const excess = (i: number) => `#job_${i} vl`;
const radius = (bell: string) => `execute store result storage ${storage} r int 1 run scoreboard players get ${bell} vl.radius`;

// Probe the eight neighbours and at most one farther page for one rejected claim per pass.
const offsets: number[][] = [];
for (const y of [0, 1, -1]) for (let x = -4; x <= 4; x++) for (let z = -4; z <= 4; z++) {
  if (x || y || z) offsets.push([x, y, z]);
}
const distance = ([x, y, z]: number[]) => x * x + 3 * y * y + z * z;
offsets.sort((a, b) => distance(a) - distance(b));
const pageSize = 8;

/** Called synchronously by the scheduled village pass and by management actions. */
export function workforce(): Record<string, string[]> {
  const out: Record<string, string[]> = {};
  const fn = (name: string, commands: string[]) => { out[`jobs/${name}`] = commands; };
  fn("load", ["scoreboard objectives add vl.jpage dummy"]);
  fn("enforce", [
    `execute unless entity @s[type=minecraft:marker,tag=vl.village,tag=vl.managed,scores={vl.radius=1..${MAX_RADIUS}}] run return 0`,
    radius("@s"),
    `tag @s add vl.j_owner`,
    args("pass"),
    `tag @s remove vl.j_owner`,
  ]);
  fn("pass", [
    `scoreboard players set #job_seek vl 0`,
    `$tag @e[${villager},tag=vl.j_seek,distance=..$(r)] remove vl.j_seek`,
    `$execute as @e[${villager},distance=..$(r)] at @s run function village_life:buried`,
    // Remove decorative claims before counting. A nearer decorative barrel must not displace a valid one.
    `$execute if entity @e[type=minecraft:marker,tag=vl.decor,distance=..$(r)] run ${args("decor")}`,
    ...PROFESSIONS.flatMap((_, i) => [
      `scoreboard players reset ${excess(i)}`,
      `execute if score @s vl.l${i} matches 1.. run ${args(`cap_${i}`)}`,
    ]),
    `$execute as @e[${novice},distance=..$(r),${profession("none")},sort=nearest] unless data entity @s ${held} if data entity @s ${pending} run ${call("check")} {memory:"potential_job_site",action:"pending"}`,
    `execute if score #job_seek vl matches 1 run ${call("redirect")}`,
  ]);
  fn("decor", PROFESSIONS.flatMap(({ id }) => [
    `$execute as @e[${novice},distance=..$(r),${profession(id)}] if data entity @s ${held} run ${call("check")} {memory:"job_site",action:"decor_held"}`,
    `$execute as @e[${novice},distance=..$(r),${profession(id)}] if data entity @s ${pending} run ${call("check")} {memory:"potential_job_site",action:"decor_pending"}`,
  ]));
  fn("decor_held", [`execute if entity ${decor} run ${call("release")}`]);
  fn("decor_pending", [`execute if entity ${decor} run ${call("cancel")}`]);

  // Restocking can populate Offers before the first trade. Horizon's offers_to_nbt omits zero uses.
  fn("check", [
    `execute if data entity @s Offers.Recipes[].uses run return 0`,
    `execute if data entity @s CustomName run return 0`,
    `execute unless data entity @s Age run return 0`,
    `execute store result score #job_age vl run data get entity @s Age`,
    `execute unless score #job_age vl matches 0.. run return 0`,
    `$${call("read")} {memory:"$(memory)",action:"$(action)"}`,
  ]);
  fn("read", [
    `$execute unless data entity @s Brain.memories."minecraft:$(memory)".value.pos[2] run return 0`,
    `$data modify storage ${storage} site set from entity @s Brain.memories."minecraft:$(memory)".value`,
    `$data modify storage ${storage} site.action set value "$(action)"`,
    `data modify storage ${storage} site.r set from storage ${storage} r`,
    ...axes.map((a, i) => `execute store result storage ${storage} site.${a} int 1 run data get storage ${storage} site.pos[${i}]`),
    args("at_site", "site"),
  ]);
  fn("at_site", [
    `$execute if dimension $(dimension) positioned $(x) $(y) $(z) align xyz if entity ${owner} run ${call("$(action)")}`,
  ]);

  for (const [i, { id, label }] of PROFESSIONS.entries()) {
    // Missing score = automatic, negative = vacancies, zero = full. Count protected workers first by
    // including everybody, then release only eligible surplus claims, furthest from the bell first.
    fn(`cap_${i}`, [
      `$execute store result score ${excess(i)} if entity @e[${resident},distance=..$(r),${profession(id)}]`,
      `scoreboard players operation ${excess(i)} -= @s vl.l${i}`,
      `scoreboard players add ${excess(i)} 1`,
      `$execute if score ${excess(i)} matches 1.. as @e[${novice},distance=..$(r),${profession(id)},sort=furthest] if data entity @s ${held} run ${call(`trim_${i}`)}`,
    ]);
    fn(`trim_${i}`, [
      `execute unless score ${excess(i)} matches 1.. run return 0`,
      `${call("check")} {memory:"job_site",action:"release"}`,
      `execute if entity @s[${profession("none")}] run scoreboard players remove ${excess(i)} 1`,
    ]);
    fn(`pending_${i}`, [
      `execute if score ${excess(i)} matches 0.. run return run ${call("cancel")}`,
      `execute if score ${excess(i)} matches ..-1 run scoreboard players add ${excess(i)} 1`,
    ]);
    fn(`locate_${i}`, [
      `scoreboard players set #job_found vl 0`,
      `tag @s add vl.j_viewer`,
      `execute as @e[type=minecraft:marker,tag=vl.village,tag=vl.here,limit=1] run ${call(`list_${i}`)}`,
      `tag @s remove vl.j_viewer`,
      `execute if score #job_found vl matches 0 run tellraw @s ${JSON.stringify({ text: `No ${label} workstations claimed here.`, color: "gray" })}`,
    ]);
    fn(`list_${i}`, [
      radius("@s"),
      `tag @s add vl.j_owner`,
      args(`find_${i}`),
      `tag @s remove vl.j_owner`,
    ]);
    fn(`find_${i}`, [
      `$execute as @e[${resident},distance=..$(r),${profession(id)}] if data entity @s ${held} run ${call("read")} {memory:"job_site",action:"show_${i}"}`,
    ]);
    fn(`show_${i}`, stations[id].map(block => `execute if block ~ ~ ~ minecraft:${block} run ${args("show", "site")}`));
  }
  fn("show", [
    `scoreboard players add #job_found vl 1`,
    `$tellraw @a[tag=vl.j_viewer] {"text":"Claimed workstation: $(x) $(y) $(z)","color":"yellow"}`,
    `particle minecraft:end_rod ~0.5 ~1.3 ~0.5 0.3 0.5 0.3 0.02 24 force @a[tag=vl.j_viewer]`,
  ]);
  fn("pending", [
    `execute if entity ${decor} run return run ${call("cancel")}`,
    ...blocks.map(({ block, i }) => `execute if block ~ ~ ~ ${block} run return run ${call(`pending_${i}`)}`),
  ]);
  fn("release", [
    `data remove entity @s ${held}`,
    `execute if data entity @s ${held} run return 0`,
    // Apply the novice reset before this pass counts workers and offers a new potential site.
    `data modify entity @s VillagerData.profession set value "minecraft:none"`,
    call("queue"),
  ]);
  fn("cancel", [`data remove entity @s ${pending}`, call("queue")]);
  fn("queue", [
    `execute if score #job_seek vl matches 1 run return 0`,
    `execute unless entity @s[${profession("none")}] run return 0`,
    `execute if data entity @s ${held} run return 0`,
    `execute if data entity @s ${pending} run return 0`,
    `tag @s add vl.j_seek`,
    `data modify storage ${storage} origin set from storage ${storage} site`,
    `scoreboard players set #job_seek vl 1`,
  ]);

  // A marker takes no POI ticket. Without a replacement the AI can keep picking the same barrel.
  // Offer a potential site only. Horizon still has to walk there and assign the profession.
  fn("redirect", [
    `scoreboard players add @s vl.jpage 0`,
    `execute unless score @s vl.jpage matches 0..${Math.ceil(offsets.length / pageSize) - 1} run scoreboard players set @s vl.jpage 0`,
    `execute store result storage ${storage} origin.page int 1 run scoreboard players get @s vl.jpage`,
    `scoreboard players add @s vl.jpage 1`,
    args("search", "origin"),
  ]);
  fn("search", [
    ...axes.map(a => `$scoreboard players set #job_${a} vl $(${a})`),
    `data modify storage ${storage} site.dimension set from storage ${storage} origin.dimension`,
    `$execute as @e[${novice},tag=vl.j_seek,distance=..$(r),limit=1] positioned $(x) $(y) $(z) align xyz run ${args("nearby", "origin")}`,
    `$tag @e[${villager},tag=vl.j_seek,distance=..$(r)] remove vl.j_seek`,
  ]);
  fn("nearby", [
    args("page_0", "origin"),
    `execute if score #job_seek vl matches 0 run return 0`,
    `execute if entity @e[type=minecraft:marker,tag=vl.j_owner,scores={vl.jpage=1}] run return 0`,
    `$${args("page_$(page)", "origin")}`,
  ]);
  for (let p = 0; p < offsets.length; p += pageSize) {
    fn(`page_${p / pageSize}`, offsets.slice(p, p + pageSize).map(([x, y, z]) =>
      `$execute if score #job_seek vl matches 1 positioned ~${x} ~${y} ~${z} if loaded ~ ~ ~ unless block ~ ~ ~ minecraft:air if entity @s[distance=..48] if entity ${owner} unless entity ${decor} run ${call("probe")} {x:${x},y:${y},z:${z}}`));
  }
  fn("probe", blocks.map(({ block, i }) =>
    `$execute unless score ${excess(i)} matches 0.. if block ~ ~ ~ ${block} run return run ${call("candidate")} {x:$(x),y:$(y),z:$(z)}`));
  fn("candidate", [
    ...axes.flatMap(a => [
      `$scoreboard players set #job_coord vl $(${a})`,
      `execute store result storage ${storage} site.${a} int 1 run scoreboard players operation #job_coord vl += #job_${a} vl`,
    ]),
    args("offer", "site"),
  ]);
  const pos = "[I;$(x),$(y),$(z)]";
  fn("offer", [
    ...["job_site", "potential_job_site"].map(memory =>
      `$execute if entity @e[${villager},nbt={Brain:{memories:{"minecraft:${memory}":{value:{pos:${pos}}}}}},limit=1] run return 0`),
    `$data modify entity @s ${pending} set value {value:{dimension:"$(dimension)",pos:${pos}},ttl:1200L}`,
    `scoreboard players set #job_seek vl 0`,
  ]);
  return out;
}
