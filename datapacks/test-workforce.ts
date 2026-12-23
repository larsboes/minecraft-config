#!/usr/bin/env bun
// Run the generated commands, not a second quota algorithm. This models only their command subset,
// not Horizon's brain tick, pathfinding, command parser or the parent pack's terrain check.
import assert from "node:assert/strict";
import { workforce, workstations } from "./packs/village_life/workforce.ts";
import { GUARD_TAGS, MIN_RADIUS, PROFESSIONS } from "./packs/village_life/village_life.manifest.ts";

const functions = workforce();
const calls = new Map<string, number>();
const dimension = "minecraft:overworld";
const origin = [0, 64, 0];
const job = "minecraft:job_site", potential = "minecraft:potential_job_site";
const fisherman = PROFESSIONS.findIndex(p => p.id === "fisherman");
const limit = (i: number) => `vl.l${i}`;
type Compound = Record<string, any>;
type Entity = { type: string; pos: number[]; scores: Record<string, number>; data: Compound };
const memory = (pos: number[], dim = dimension) => ({ value: { pos, dimension: dim } });
const path = (key: string) => key.replaceAll('"', '').replace(/\[(\d+)\]/g, '.$1').split('.');
function read(o: Compound, key: string): any {
  const [base, field] = key.split("[].");
  const value = path(base).reduce((v, k) => v?.[k], o);
  return field ? value?.map((row: Compound) => read(row, field)).find((v: unknown) => v !== undefined) : value;
}
function write(o: Compound, key: string, value?: unknown) {
  const keys = path(key), last = keys.pop()!;
  for (const k of keys) o = o[k] ??= {};
  if (value === undefined) delete o[last];
  else o[last] = structuredClone(value);
}
const snbt = (s: string) => JSON.parse(s.replaceAll("[I;", "[").replace(/([,{])(\w+):/g, '$1"$2":').replace(/(\d)[Lb]\b/g, '$1'));
function matches(actual: any, pattern: any): boolean {
  if (Array.isArray(pattern)) return pattern.every(v => actual?.includes(v));
  if (typeof pattern !== "object") return actual === pattern;
  return Object.entries(pattern).every(([k, v]) => k === "pos" ? JSON.stringify(actual?.pos) === JSON.stringify(v) : matches(actual?.[k], v));
}
function inRange(value: number, range: string) {
  if (value === undefined) return false;
  if (!range.includes("..")) return value === Number(range);
  const [lo, hi] = range.split("..");
  return (!lo || value >= +lo) && (!hi || value <= +hi);
}
const coord = (a: string, base: number) => a.startsWith("~") ? base + Number(a.slice(1)) : Number(a);
const stop = Symbol("return");

class World {
  entities: Entity[] = [];
  blocks = new Map<string, string>();
  store: Compound = {};
  fake: Record<string, number> = {};
  messages: string[] = [];
  particles: number[][] = [];
  bell = this.entity("marker", origin, ["vl.village", "vl.managed"]);
  player = this.entity("player", origin);
  constructor() {
    this.bell.scores["vl.radius"] = MIN_RADIUS;
    this.call("jobs/load");
  }
  entity(type: string, pos: number[], tags: string[] = []): Entity {
    const e = { type: `minecraft:${type}`, pos, scores: {}, data: { Tags: tags } };
    this.entities.push(e);
    return e;
  }
  worker(pos: number[], site: number[], id = "fisherman", key = job) {
    const e = this.entity("villager", pos);
    Object.assign(e.data, { Age: 0, Xp: 0, VillagerData: { profession: `minecraft:${id}`, level: 1 }, Brain: { memories: { [key]: memory(site) } } });
    return e.data;
  }
  select(expr: string, self: Entity, pos: number[]) {
    const distance = (e: Entity) => Math.hypot(...pos.map((a, i) => a - e.pos[i]));
    let list = expr.startsWith("@s") ? [self] : this.entities.filter(e => !expr.startsWith("@a") || e.type === "minecraft:player");
    if (expr.length === 2) return list;
    for (const opt of expr.slice(3, -1).split(/,(?=\w+=)/)) {
      const [, key, not, arg] = opt.match(/^(\w+)=(!?)(.*)$/)!;
      if (key === "limit") list = list.slice(0, +arg);
      else if (key === "sort") list.sort((a, b) => (distance(a) - distance(b)) * (arg === "nearest" ? 1 : -1));
      else list = list.filter(e => {
        switch (key) {
          case "type": return e.type === arg;
          case "tag": return e.data.Tags.includes(arg) !== !!not;
          case "nbt": return matches(e.data, snbt(arg)) !== !!not;
          case "distance": return inRange(distance(e), arg);
          case "scores": { const [k, r] = arg.slice(1, -1).split("="); return inRange(e.scores[k], r); }
          default: throw Error(opt);
        }
      });
    }
    return list;
  }
  call(name = "jobs/enforce", self = this.bell, pos = this.bell.pos, args: Compound = {}) {
    calls.set(name, (calls.get(name) ?? 0) + 1);
    if (name === "buried") return;
    assert(functions[name], name);
    for (const line of functions[name]) {
      const command = line.startsWith("$") ? line.slice(1).replace(/\$\((\w+)\)/g, (_, key) => {
        assert(Object.hasOwn(args, key), `${name} needs ${key}`);
        return String(args[key]);
      }) : line;
      if (this.run(command, self, pos) === stop) return;
    }
  }
  run(command: string, self: Entity, pos: number[]): number | typeof stop {
    const t = command.split(" ");
    const score = (who: string, obj: string) => who === "@s" ? self.scores[obj] : this.fake[`${who} ${obj}`];
    const set = (who: string, obj: string, n: number) => who === "@s" ? self.scores[obj] = n : this.fake[`${who} ${obj}`] = n;
    const data = (kind: string, key: string) => {
      assert(["entity @s", "storage village_life:jobs"].includes(`${kind} ${key}`));
      return kind === "entity" ? self.data : this.store;
    };
    const tail = (i: number) => t.slice(i).join(" ");
    switch (t[0]) {
      case "function": {
        const arg = t[2] === "with" ? structuredClone(t[5] ? this.store[t[5]] : this.store) : t[2] ? snbt(t[2]) : {};
        this.call(t[1].replace(/^village_life:/, ""), self, pos, arg);
        return 1;
      }
      case "return": if (t[1] === "run") this.run(tail(2), self, pos); return stop;
      case "tag":
        for (const e of this.select(t[1], self, pos)) {
          const tags = new Set(e.data.Tags);
          if (t[2] === "add") tags.add(t[3]); else tags.delete(t[3]);
          e.data.Tags = [...tags];
        }
        return 1;
      case "scoreboard": {
        if (t[1] === "objectives") { assert.equal(command, "scoreboard objectives add vl.jpage dummy"); return 1; }
        const n = score(t[3], t[4]) ?? 0;
        switch (t[2]) {
          case "get": return n;
          case "reset": delete this.fake[tail(3)]; return 1;
          case "set": return set(t[3], t[4], +t[5]);
          case "add": case "remove": assert(+t[5] >= 0); return set(t[3], t[4], n + (t[2] === "add" ? 1 : -1) * +t[5]);
          case "operation": return set(t[3], t[4], n + (t[5] === "+=" ? 1 : -1) * score(t[6], t[7]));
        }
        break;
      }
      case "data": {
        const target = data(t[2], t[3]);
        if (t[1] === "get") return Number(read(target, t[4]));
        if (t[1] === "remove") write(target, t[4]);
        else write(target, t[4], t[6] === "from" ? read(data(t[7], t[8]), t[9]) : snbt(tail(7)));
        return 1;
      }
      case "tellraw": case "particle":
        assert.deepEqual(this.select(t[0] === "tellraw" ? t[1] : t.at(-1)!, self, pos), [this.player]);
        if (t[0] === "tellraw") this.messages.push(JSON.parse(tail(2)).text);
        else this.particles.push(pos);
        return 1;
      case "execute": {
        let i = 1;
        const next = () => t[i++];
        while (i < t.length) {
          const op = next();
          if (op === "run") return this.run(tail(i), self, pos);
          if (op === "as" || op === "at") {
            for (const e of this.select(next(), self, pos)) this.run(`execute ${tail(i)}`, op === "as" ? e : self, op === "at" ? e.pos : pos);
            return 1;
          }
          if (op === "positioned") { pos = pos.map(v => coord(next(), v)); continue; }
          if (op === "align") { assert.equal(next(), "xyz"); pos = pos.map(Math.floor); continue; }
          if (op === "store") {
            assert.equal(next(), "result");
            const kind = next(), target = next(), key = next();
            if (kind === "storage") { assert.equal(next(), "int"); assert.equal(next(), "1"); }
            const n = this.run(`execute ${tail(i)}`, self, pos);
            assert(typeof n === "number" && Number.isFinite(n), command);
            if (kind === "score") set(target, key, n); else write(data(kind, target), key, n);
            return n;
          }
          assert(op === "if" || op === "unless", command);
          let result: number | boolean;
          switch (next()) {
            case "dimension": result = next() === dimension; break;
            case "data": result = read(data(next(), next()), next()) !== undefined; break;
            case "entity": result = this.select(next(), self, pos).length; break;
            case "score": { const n = score(next(), next()); assert.equal(next(), "matches"); result = inRange(n, next()); break; }
            case "block": case "loaded": {
              const loaded = t[i - 1] === "loaded";
              assert.equal([next(), next(), next()].join(" "), "~ ~ ~");
              result = loaded || (this.blocks.get(String(pos)) ?? "minecraft:air") === next();
              break;
            }
            default: throw Error(command);
          }
          if (Boolean(result) !== (op === "if")) return 0;
          if (i === t.length) return Number(result);
        }
      }
    }
    throw Error(command);
  }
}

const at = (x: number) => [x, 64, 0];
const unemployed = (d: Compound) => d.VillagerData.profession === "minecraft:none" && !(job in d.Brain.memories);
const locate = (w: World, i: number) => {
  w.bell.data.Tags.push("vl.here");
  w.call(`jobs/locate_${i}`, w.player);
};
assert.equal(new Set(workstations).size, workstations.length);
for (const [i, { id }] of PROFESSIONS.entries()) {
  const w = new World();
  const workers = [1, 2, 3].map(x => w.worker(at(x), at(x), id));
  w.bell.scores[limit(i)] = 2;
  w.call();
  assert.deepEqual(workers.map(unemployed), [false, true, true], id);
  w.bell.scores[limit(i)] = 1;
  w.call();
  assert(workers.every(unemployed), id);
  for (const automatic of [0, undefined]) {
    if (automatic === undefined) delete w.bell.scores[limit(i)]; else w.bell.scores[limit(i)] = automatic;
    const auto = w.worker(at(4), at(4), id);
    w.call();
    assert(!unemployed(auto));
  }
}
{
  const w = new World();
  w.bell.data.Tags = ["vl.village"];
  w.call();
  assert(!calls.has("jobs/show"));
  assert.deepEqual(w.store, {});
}
{
  const w = new World();
  const site = at(-3);
  w.bell.scores[limit(fisherman)] = 1;
  w.entity("marker", site, ["vl.decor"]);
  const protectedWorkers = [
    { Xp: 1 }, { Age: -1 }, { NoAI: 1 }, { CustomName: { text: "Keeper" } },
    { Offers: { Recipes: [{ uses: 1 }] } }, { Offers: { Recipes: [{}, { uses: 3, sell: { id: "custom:trade" } }] } },
    { VillagerData: { profession: "minecraft:fisherman", level: 2 } },
    { VillagerData: { profession: "custom:fisherman", level: 1 } }, { Tags: ["vl.buried"] },
    ...GUARD_TAGS.map(tag => ({ Tags: [tag] })),
  ].flatMap(extra => [job, potential].map(key => Object.assign(w.worker(at(1), site, key === job ? "fisherman" : "none", key), extra)));
  protectedWorkers.push(w.worker(at(MIN_RADIUS + 1), site), w.worker(at(1), at(MIN_RADIUS + 1)));
  protectedWorkers.push(w.worker(at(1), site));
  protectedWorkers.at(-1)!.Brain.memories[job] = memory(site, "minecraft:the_nether");
  const before = structuredClone(protectedWorkers);
  w.call();
  assert.deepEqual(protectedWorkers, before);
}
{
  const w = new World();
  w.bell.scores[limit(fisherman)] = 2;
  const protectedWorker = w.worker(at(4), at(5));
  protectedWorker.Xp = 10;
  const novice = w.worker(at(1), at(2));
  w.call();
  assert(unemployed(novice) && !unemployed(protectedWorker));
}
{
  const w = new World();
  const site = at(-3), valid = at(-4);
  w.bell.scores[limit(fisherman)] = 2;
  w.entity("marker", site, ["vl.decor"]);
  w.entity("marker", at(100), ["vl.here", "vl.village"]);
  for (const pos of [site, valid]) w.blocks.set(String(pos), "minecraft:barrel");
  const novice = w.worker(at(-2), site);
  novice.Brain.memories["minecraft:home"] = memory(at(8));
  w.call();
  assert(unemployed(novice));
  assert.deepEqual(novice.Brain.memories[potential].value, memory(valid).value);
  assert.deepEqual(novice.Brain.memories["minecraft:home"], memory(at(8)));
  w.call();
  assert.deepEqual(novice.Brain.memories[potential].value, memory(valid).value);
}
{
  const w = new World();
  w.bell.scores[limit(fisherman)] = 2;
  w.entity("marker", at(1), ["vl.decor"]);
  const decorWorker = w.worker(at(1), at(1));
  const valid = w.worker(at(6), at(5));
  const pendingWorker = w.worker(at(3), at(4), "none", potential);
  for (const x of [1, 4, 5]) w.blocks.set(String(at(x)), "minecraft:barrel");
  w.call();
  assert(unemployed(decorWorker) && !unemployed(valid));
  assert(!pendingWorker.Brain.memories[potential]);
  locate(w, fisherman);
  assert.deepEqual(w.particles, [at(5)]);
  assert.match(w.messages[0], /5 64 0/);
  locate(w, PROFESSIONS.findIndex(p => p.id === "farmer"));
  assert.match(w.messages[1], /No Farmer/);
}
{
  const w = new World();
  w.bell.scores[limit(fisherman)] = 1;
  const seeker = w.worker(at(0), at(1), "none", potential);
  w.worker(at(2), at(2), "farmer");
  w.worker(at(3), [1, 64, 1], "none", potential);
  w.entity("marker", at(0), ["vl.decor"]);
  w.blocks.set(String(at(1)), "minecraft:barrel");
  for (const pos of [at(0), at(2), [1, 64, 1], at(3)]) w.blocks.set(String(pos), "minecraft:composter");
  w.call();
  assert(!seeker.Brain.memories[potential]);
  seeker.Brain.memories[potential] = memory(at(1));
  w.call();
  assert.deepEqual(seeker.Brain.memories[potential].value, memory(at(3)).value);
}
// Earlier rejections must not postpone a newly available adjacent site until the cursor wraps.
for (const page of [0, 8]) {
  const w = new World();
  const site = [3, 131, 3], valid = [4, 131, 3];
  w.bell.pos = [0, 131, 0];
  w.bell.scores[limit(fisherman)] = 2;
  w.bell.scores["vl.jpage"] = page;
  w.entity("marker", site, ["vl.decor"]);
  for (const pos of [site, valid]) w.blocks.set(String(pos), "minecraft:barrel");
  const seeker = w.worker([3, 131, 2], site);
  const offers = { Recipes: [{ sell: { id: "minecraft:cod" } }] };
  seeker.Offers = structuredClone(offers);
  w.call();
  assert.deepEqual(seeker.Offers, offers);
  assert.deepEqual(seeker.Brain.memories[potential]?.value, memory(valid).value, `adjacent barrel, page ${page}`);
}
console.log(`Modeled passes: ${calls.get("jobs/pass")}, releases: ${calls.get("jobs/release")}, cancellations: ${calls.get("jobs/cancel")}, candidate checks: ${calls.get("jobs/offer")}, located claims: ${calls.get("jobs/show")}.`);
