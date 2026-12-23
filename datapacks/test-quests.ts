#!/usr/bin/env bun
/**
 * Plays the generated Quest Book functions against a small model of scores, storage and
 * advancements: migration, one payout per quest, the claims and the dialogs.
 * The model knows only the commands this pack uses and throws on any other. It does not replace a
 * test in the game.
 */
import { readFileSync, readdirSync } from "node:fs";
import { join } from "node:path";
import { CHAPTERS, QUESTS } from "./packs/forever_guide/quests.manifest.ts";

const DATA = join(import.meta.dir, "packs/forever_guide/data/forever_guide");
/** Released advancement ids. Players have progress on them: add to this list, never remove. */
const RELEASED = [
  "archaeology", "blaze", "blessings", "cooking", "diamonds", "elytra", "farm_free_greens", "fishing", "foundry_metals",
  "granary", "nether", "netherite", "replant", "root", "sacks", "seasons", "timber", "village_life", "waystones",
];

function check(ok: unknown, what: string): asserts ok {
  if (!ok) throw new Error(`Quest Book: ${what}`);
}
const same = (a: unknown, b: unknown, what: string) =>
  check(JSON.stringify(a) === JSON.stringify(b), `${what}: ${JSON.stringify(a)} is not ${JSON.stringify(b)}`);

type Dialog = { body: { contents: unknown }[]; actions: { label: unknown; action: { command: string } }[] };
class Player {
  scores = new Map<string, number>();
  done = new Set<string>();
  spectator = false;
  /** The level of the village the player stands in. */
  village = 0;
  xp = 0;
  items: Record<string, number> = {};
  dialogs: Dialog[] = [];
}

class Returned { constructor(readonly value: number) {} }

class World {
  objectives = new Set<string>();
  fake = new Map<string, number>();
  storage: Record<string, any> = {};
  constructor(readonly players: Player[]) { this.call("load", players[0]); }

  call(name: string, me: Player, args?: Record<string, unknown>) {
    for (const raw of readFileSync(join(DATA, `function/${name}.mcfunction`), "utf8").split("\n")) {
      if (!raw || raw.startsWith("#")) continue;
      const line = raw.startsWith("$")
        ? raw.slice(1).replace(/\$\((\w+)\)/g, (_, key) => {
          check(args && key in args, `${name} needs the argument ${key}`);
          const value = args[key];
          return typeof value === "string" ? value : JSON.stringify(value);
        })
        : raw;
      const result = this.run(line, me);
      if (result instanceof Returned) return;
    }
  }
  score(holder: string, objective: string, me: Player): number | undefined {
    check(this.objectives.has(objective), `unknown objective ${objective}`);
    return holder === "@s" ? me.scores.get(objective) : this.fake.get(`${holder} ${objective}`);
  }
  set(holder: string, objective: string, value: number, me: Player) {
    check(this.objectives.has(objective), `unknown objective ${objective}`);
    if (holder === "@s") me.scores.set(objective, value);
    else this.fake.set(`${holder} ${objective}`, value);
  }
  within(value: number | undefined, range: string) {
    if (value === undefined) return false;
    const [low, high] = range.includes("..") ? range.split("..") : [range, range];
    return (low === "" || value >= +low) && (high === "" || value <= +high);
  }
  matches(p: Player, filter = "") {
    let rest = filter;
    const take = (re: RegExp) => { const m = rest.match(re); if (m) rest = rest.replace(m[0], ""); return m; };
    const advancement = take(/advancements=\{forever_guide:(\w+)=(true|false)\}/);
    const score = take(/scores=\{([\w.]+)=([\d.]+)\}/);
    const mode = take(/gamemode=(!?)spectator/);
    check(/^,*$/.test(rest), `selector [${filter}]`);
    return (!advancement || p.done.has(advancement[1]) === (advancement[2] === "true"))
      && (!score || this.within(this.score("@s", score[1], p), score[2]))
      && (!mode || p.spectator === (mode[1] === ""));
  }
  complete(p: Player, id: string) {
    if (p.done.has(id)) return;
    p.done.add(id);
    const fn = JSON.parse(readFileSync(join(DATA, `advancement/${id}.json`), "utf8")).rewards.function;
    this.call(fn.replace("forever_guide:", ""), p);
  }
  run(line: string, me: Player): unknown {
    let m: RegExpMatchArray | null;
    if ((m = line.match(/^execute (.*)$/))) return this.execute(m[1], me);
    if ((m = line.match(/^return run (.*)$/))) { this.run(m[1], me); return new Returned(1); }
    if (line === "return 0") return new Returned(0);
    if ((m = line.match(/^function forever_guide:([\w/]+)(?: with storage forever_guide:(\w+))?$/)))
      return this.call(m[1], me, m[2] ? this.storage[m[2]] : undefined);
    if ((m = line.match(/^scoreboard objectives add ([\w.]+) \S+$/))) return this.objectives.add(m[1]);
    if ((m = line.match(/^scoreboard players enable (@[as]) quests$/))) return;
    if ((m = line.match(/^scoreboard players set (\S+) (\S+) (\d+)$/))) return this.set(m[1], m[2], +m[3], me);
    if ((m = line.match(/^scoreboard players add (\S+) (\S+) (\d+)$/)))
      return this.set(m[1], m[2], (this.score(m[1], m[2], me) ?? 0) + +m[3], me);
    if ((m = line.match(/^scoreboard players operation (\S+) (\S+) \+= (\S+) (\S+)$/)))
      return this.set(m[1], m[2], (this.score(m[1], m[2], me) ?? 0) + (this.score(m[3], m[4], me) ?? 0), me);
    if ((m = line.match(/^scoreboard players get (\S+) (\S+)$/))) return this.score(m[1], m[2], me);
    if ((m = line.match(/^data modify storage forever_guide:(\w+) ([\w.]+) (set|append) value (.*)$/))) {
      const path = m[2].split(".");
      const last = path.pop()!;
      const at = path.reduce((o, k) => o[k], (this.storage[m[1]] ??= {}));
      if (m[3] === "set") at[last] = JSON.parse(m[4]);
      else at[last].push(JSON.parse(m[4]));
      return;
    }
    if ((m = line.match(/^dialog show @s (.*)$/))) return me.dialogs.push(JSON.parse(m[1]));
    if ((m = line.match(/^give @s minecraft:(\w+) (\d+)$/))) { me.items[m[1]] = (me.items[m[1]] ?? 0) + +m[2]; return; }
    if ((m = line.match(/^experience add @s (\d+) points$/))) { me.xp += +m[1]; return; }
    if ((m = line.match(/^advancement grant @s only forever_guide:(\w+)$/))) return this.complete(me, m[1]);
    if ((m = line.match(/^(?:tellraw @s|title @s actionbar) (.*)$/))) return JSON.parse(m[1]);
    if (/^(schedule function|playsound) /.test(line)) return;
    throw new Error(`The model does not know: ${line}`);
  }
  execute(rest: string, me: Player): unknown {
    let m: RegExpMatchArray | null;
    if ((m = rest.match(/^run (.*)$/))) return this.run(m[1], me);
    if ((m = rest.match(/^as @a(?:\[(.*?)\])? (.*)$/))) {
      const [, filter, then] = m;
      for (const p of this.players.filter((p) => this.matches(p, filter))) this.execute(then, p);
      return;
    }
    if ((m = rest.match(/^at @s (.*)$/))) return this.execute(m[1], me);
    if ((m = rest.match(/^(if|unless) score (\S+) (\S+) matches (\S+) (.*)$/)))
      return this.within(this.score(m[2], m[3], me), m[4]) === (m[1] === "if") ? this.execute(m[5], me) : undefined;
    if ((m = rest.match(/^if entity @s\[(.*?)\] (.*)$/))) return this.matches(me, m[1]) ? this.execute(m[2], me) : undefined;
    if ((m = rest.match(/^if entity @e\[type=minecraft:marker,tag=vl\.village,scores=\{vl\.level=(\d+)\.\.\},distance=\.\.\d+\] (.*)$/)))
      return me.village >= +m[1] ? this.execute(m[2], me) : undefined;
    if ((m = rest.match(/^store result storage forever_guide:(\w+) (\w+) int 1 run (.*)$/))) {
      (this.storage[m[1]] ??= {})[m[2]] = this.run(m[3], me) ?? 0;
      return;
    }
    throw new Error(`The model does not know: execute ${rest}`);
  }
  second() { this.call("players", this.players[0]); }
  ask(p: Player, value: number) {
    p.scores.set("quests", value);
    this.call("asked", p);
    check(p.scores.get("quests") === 0, "the trigger was not reset");
  }
}

const paid = (ids: string[]) => {
  const total = { xp: 0, items: {} as Record<string, number> };
  for (const q of QUESTS.filter((q) => ids.includes(q.id))) {
    total.xp += q.reward.xp;
    for (const [item, n] of q.reward.items ?? []) total.items[item] = (total.items[item] ?? 0) + n;
  }
  return total;
};
const got = (p: Player) => ({ xp: p.xp, items: p.items });
const words = (v: unknown): string =>
  Array.isArray(v) ? v.map(words).join("") : typeof v === "string" ? v : ((v as { text?: string }).text ?? "");
const text = (p: Player) => { const d = p.dialogs.at(-1)!; return [...d.body.map((b) => words(b.contents)), ...d.actions.map((a) => words(a.label))].join("\n"); };
const claims = (p: Player) => p.dialogs.at(-1)!.actions.filter((a) => words(a.label).startsWith("Claim: ")).map((a) => +a.action.command.split(" ").at(-1)!);
const ids = QUESTS.map((q) => q.id);

// Released ids and the criterion name are what keeps a player's progress.
same(readdirSync(join(DATA, "advancement")).map((f) => f.replace(".json", "")).filter((id) => RELEASED.includes(id)).sort(), RELEASED, "released advancements");
for (const id of ids) {
  const a = JSON.parse(readFileSync(join(DATA, `advancement/${id}.json`), "utf8"));
  same(Object.keys(a.criteria), ["completed"], `criteria of ${id}`);
  same(Object.keys(a.rewards), ["function"], `the advancement ${id} pays only through the claim`);
  check(a.display.description.text.includes("Reward: "), `${id} shows its reward in the tab`);
}

// A player the old pack paid for five quests: nothing is paid again, the rest is still open.
{
  const p = new Player();
  const old = ["sacks", "timber", "seasons", "granary", "diamonds"];
  for (const id of old) p.done.add(id);
  const w = new World([p]);
  w.second();
  w.ask(p, 2);
  same(got(p), paid([]), "an old player was paid again");
  check(text(p).includes(`5 of ${ids.length} quests done`), "old quests stay done");
  w.complete(p, "nether");
  p.scores.set("timber.trees", 3);
  p.village = 1;
  w.second();
  w.second();
  same(got(p), paid([]), "a finished quest waits for the claim");
  w.ask(p, 2);
  w.ask(p, 2);
  same(got(p), paid(["nether", "village_life"]), "new quests pay once, old ones never");
}

// A quest finished before the first migration run stays claimable.
{
  const p = new Player();
  const w = new World([p]);
  w.complete(p, "diamonds");
  w.second();
  w.ask(p, 2);
  same(got(p), paid(["diamonds"]), "a new player lost a reward to the migration");
}

// Every quest completes, and every single claim pays its reward once. A second player gets nothing.
{
  const p = new Player(), other = new Player();
  const w = new World([p, other]);
  for (const [i, c] of CHAPTERS.entries()) {
    w.ask(p, 10 + i);
    for (const q of c.quests) {
      check(text(p).includes(q.title) && text(p).includes(q.how), `${q.id} is not in its chapter`);
      for (const [, n] of q.reward.items ?? []) check(text(p).includes(`${n} × `), `${q.id} hides its reward`);
    }
    same(claims(p), [], "an open quest can be claimed");
  }
  p.village = 3;
  for (const q of QUESTS) {
    if ("trigger" in q.done) w.complete(p, q.id);
    else if ("objective" in q.done) p.scores.set(q.done.objective, 1);
  }
  w.second();
  same([...p.done].sort(), [...ids].sort(), "quests that never complete");
  p.spectator = true;
  w.ask(p, 1);
  check(text(p).includes(`Claim all rewards (${ids.length})`), "Spectator cannot read the book");
  w.ask(p, 2);
  w.ask(p, 100);
  same(got(p), paid([]), "Spectator can claim");
  p.spectator = false;
  const seen: string[] = [];
  for (const [i, c] of CHAPTERS.entries()) {
    w.ask(p, 10 + i);
    for (const code of claims(p)) {
      seen.push(ids[code - 100]);
      w.ask(p, code);
      w.ask(p, code);
      same(got(p), paid(seen), `claim ${code}`);
    }
    same(claims(p), [], `claims left in ${c.id}`);
  }
  w.ask(p, 1);
  same(got(p), paid(ids), "all rewards");
  check(text(p).includes("You finished every quest") && !text(p).includes("Claim"), "the finished book");
  same(got(other), paid([]), "another player was paid");
  w.ask(other, 1);
  check(text(other).includes("0 of ") && text(other).includes(`Next:  ${QUESTS[0].title}`), "the next step");
}

console.log(`Quest Book: ${ids.length} quests complete, pay once and keep old progress.`);
