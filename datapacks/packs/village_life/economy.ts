import { BUILDINGS } from './buildings.manifest.ts';
import { LEVELS, PROFESSIONS, TRADES, type Good } from './village_life.manifest.ts';

// Indices are persisted on the bell marker. Append new entries, never reorder them.
export const JOB_BASE = 100, SPEC_BASE = 250, BULK_BASE = 300;
export const SITE = { decor: 17, unmark: 18, storage: 19, exclude: 28 };
export const SPECIALTIES = [
  { label: 'Balanced', jobs: [] },
  { label: 'Farming', jobs: ['farmer', 'shepherd', 'butcher'] },
  { label: 'Mining', jobs: ['toolsmith', 'armorer', 'mason'] },
  { label: 'Trading', jobs: ['cartographer', 'librarian', 'leatherworker'] },
  { label: 'Maritime', jobs: ['fisherman', 'fletcher', 'cleric'] },
];
const boosts: Record<string, string[]> = {
  granary: [], sawmill: ['fletcher'], greenhouse: ['farmer'], foundry: ['armorer', 'toolsmith'],
  quarry: ['mason'], barracks: ['weaponsmith'], alchemist: ['cleric'], harbor: ['fisherman'],
};
export const EXTRA_STORES = 4;
const bonus = (jobs: string[]) => '+1 roll per worker/day: ' + jobs.map(id => PROFESSIONS.find(p => p.id === id)!.label).join(', ');
export const specs = SPECIALTIES.map(s => ({ ...s, effect: s.jobs.length ? bonus(s.jobs) : 'No specialisation' }));
export const benefits = BUILDINGS.map(b => ({
  jobs: boosts[b.id], label: `${b.label}: ${b.id === 'granary' ? `+${EXTRA_STORES} shared containers` : bonus(boosts[b.id])}`,
}));
export const MAX_BATCH = 64;
export const PERMANENT = new Set(['wheat_bone', 'cobble_sand', 'log_charcoal']);
export const OFFERS = TRADES.map(t => ({...t, permanent: PERMANENT.has(t.id)}));
// Keep the staples. Rotate two specials among only the contracts this village can use.
export const rotations = LEVELS.map((_, i) => {
  const ids = OFFERS.flatMap((t, j) => !t.permanent && t.minLevel <= i+1 ? [j] : []);
  return ids.length ? ids.map((_, j) => [...ids.slice(j), ...ids.slice(0, j)].slice(0, 2)) : [[]];
});

// No existing item is taken away. A new good is appended so existing focus indices stay valid.
const premium: Record<string, [string, number]> = {
  farmer: ['golden_carrot', 3], fisherman: ['heart_of_the_sea', 6], shepherd: ['honeycomb', 3],
  butcher: ['rabbit_stew', 3], leatherworker: ['rabbit_foot', 4], toolsmith: ['amethyst_shard', 3],
  armorer: ['golden_apple', 5], weaponsmith: ['breeze_rod', 5], fletcher: ['spectral_arrow', 3],
  cleric: ['ender_eye', 5], librarian: ['name_tag', 4], cartographer: ['echo_shard', 6], mason: ['sea_lantern', 4],
};
const rare = new Set(['nautilus_shell','diamond','phantom_membrane','ender_pearl','blaze_rod','ghast_tear','compass']);
function goods(id: string, base: Good[], level: number): Good[] {
  const [item, unlock] = premium[id];
  // Use integer weights. Improve rare odds without making every high-tier roll a rare.
  return [...base.map(g => {
    const scale = (n: number) => g.max === 1 ? n : Math.min(16, n + Math.floor((level - 1) * n / 5));
    const weight = g.weight * (5 + (rare.has(g.item) || g.modifier ? level - 1 : 0));
    return { ...g, min: scale(g.min), max: scale(g.max), weight };
  }), { item, min: 1, max: 1, weight: level < unlock ? 0 : level - unlock + 1 }];
}
export const yields = LEVELS.map((_, l) => PROFESSIONS.map(p => goods(p.id, p.goods, l+1)));
export const fields = ['villagers','workers','days','spec','bld_mask','refresh',
  ...PROFESSIONS.flatMap((_,i) => [`n${i}`,`l${i}`,`f${i}`,`r${i}`]), ...OFFERS.map((_,i) => `t${i}`)];
