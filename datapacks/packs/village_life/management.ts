import { benefits, BULK_BASE, EXTRA_STORES, JOB_BASE, MAX_BATCH, OFFERS, rotations, SITE, specs, SPEC_BASE, yields } from './economy.ts';
import { PROFESSIONS, STOREHOUSE_MAX_CONTAINERS, TRADE_REFRESH_DAYS } from './village_life.manifest.ts';

const bell = '@e[type=minecraft:marker,tag=vl.here,limit=1]';
const ns = 'village_life';
const arg = `${ns}:arg`;
const call = (path: string) => `function ${ns}:${path}`;
const op = (expr: string) => `scoreboard players operation ${expr}`;
const set = (key: string, value: number) => `scoreboard players set ${key} vl ${value}`;
const copy = (key: string, source: string) => `execute store result storage ${arg} ${key} int 1 run scoreboard players get ${source}`;
const pos = ['x', 'y', 'z'];
const jobs = PROFESSIONS.map((_, i) => i);
// Sample just below the soles: chests and stonecutters are shorter than a block.
export const atFeet = 'positioned ~ ~-0.01 ~ align xyz';
const here = (tag: string) => `@e[type=minecraft:marker,tag=vl.${tag},distance=..0.1]`;
const invalid = `return run ${set('#msg', 5)}`;
export const objectives = ['spec', 'villagers', 'workers', ...jobs.flatMap(i => [`n${i}`,`l${i}`,`f${i}`,`r${i}`,...pos.map(a => `r${i}${a}`)]), ...OFFERS.map((_, i) => `q${i}`)];

// A flat trigger space keeps the same actions available to dialogs and both companions.
export function management(single: number) {
  const files: Record<string,string[]> = {};
  const actions: string[] = [];
  function action(code: number, run: string) {
    actions.push(`execute if score #act vl matches ${code} run return run ${run}`);
  }
  files['manage/settings'] = [
    `scoreboard players add ${bell} vl.spec 0`,
    op(`#spec vl = ${bell} vl.spec`), op(`#mask vl = ${bell} vl.bld_mask`),
    set('#stores',STOREHOUSE_MAX_CONTAINERS),
    ...benefits.flatMap((_,i) => [
      op(`#earned${i} vl = #mask vl`), ...(i ? [set('#bit',1<<i),op(`#earned${i} vl /= #bit vl`)] : []),
      op(`#earned${i} vl %= #2 vl`),
    ]),
    `execute if score #earned0 vl matches 1 run scoreboard players add #stores vl ${EXTRA_STORES}`,
    ...PROFESSIONS.flatMap(({id},i) => [
      ...['l','f','r'].flatMap(a => [`scoreboard players add ${bell} vl.${a}${i} 0`,op(`#${a}${i} vl = ${bell} vl.${a}${i}`)]),
      set(`#b${i}`,0),
      ...specs.flatMap((spec,s) => spec.jobs.includes(id) ? [`execute if score #spec vl matches ${s} run scoreboard players add #b${i} vl 1`] : []),
      ...benefits.flatMap((b,k) => b.jobs.includes(id) ? [`execute if score #earned${k} vl matches 1 run scoreboard players add #b${i} vl 1`] : []),
    ]),
  ];
  files['manage/snapshot'] = [
    ...['villagers','workers'].map(k => op(`${bell} vl.${k} = #${k} vl`)),
    ...PROFESSIONS.map(({id},i) => op(`${bell} vl.n${i} = #c_${id} vl`)),
  ];
  files['manage/apply'] = [call('village/refresh'),set('#msg',4),call('manage/dispatch'),
    `execute if score #msg vl matches 4 as ${bell} at @s if entity @s[tag=vl.managed] run ${call('jobs/enforce')}`,
    `execute if score #msg vl matches 5 run tellraw @s {"text":"Stand on an eligible block in this village.","color":"gold"}`,
    call('panel/open')];
  const manage = (code: number, cmd: string) => {
    action(code,call('manage/apply'));
    files['manage/dispatch'].push(`execute if score #act vl matches ${code} run return run ${cmd}`);
  };
  files['manage/dispatch'] = [];
  for(const [s] of specs.entries()) manage(SPEC_BASE+s,`scoreboard players set ${bell} vl.spec ${s}`);
  for (const [i,p] of PROFESSIONS.entries()) {
    const code = JOB_BASE+i*10;
    const limit = `${bell} vl.l${i}`, focus = `${bell} vl.f${i}`;
    for (let k=0;k<4;k++) manage(code+k,call(`manage/limit_${i}`));
    files[`manage/limit_${i}`] = [
      `tag ${bell} add vl.managed`,
      `scoreboard players set ${bell} vl.jpage 0`,
      // When leaving automatic mode, +/- starts at the current staff count.
      `execute if score ${limit} matches 0 run ${op(`${limit} = #c_${p.id} vl`)}`,
      `execute if score #l${i} vl matches 0 run scoreboard players add ${limit} 1`,
      `execute if score #act vl matches ${code} run scoreboard players set ${limit} 0`,
      `execute if score #act vl matches ${code+1} run scoreboard players set ${limit} 1`,
      `execute if score #act vl matches ${code+2} if score ${limit} matches 2.. run scoreboard players remove ${limit} 1`,
      `execute if score #act vl matches ${code+3} if score ${limit} matches ..999 run scoreboard players add ${limit} 1`,
    ];
    action(code+4,`execute at ${bell} run ${call(`jobs/locate_${i}`)}`);
    manage(code+5,call(`manage/focus_${i}`));
    files[`manage/focus_${i}`] = [`scoreboard players add ${focus} 1`,
      ...yields.map((tier,l) => `execute if score #level vl matches ${l+1} if score ${focus} matches ${tier[i].filter(g=>g.weight).length+1}.. run scoreboard players set ${focus} 0`)];
    manage(code+6,`execute ${atFeet} run ${call(`manage/route_${i}`)}`);
    manage(code+7,`scoreboard players set ${bell} vl.r${i} 0`);
    files[`manage/route_${i}`] = [
      `execute unless block ~ ~ ~ #${ns}:storehouse run ${invalid}`,
      `execute if entity ${here('private')} run ${invalid}`,
      `execute summon minecraft:marker run ${call(`manage/coordinates_${i}`)}`,
    ];
    files[`manage/coordinates_${i}`] = [
      ...pos.map((a,j)=>`execute store result score ${bell} vl.r${i}${a} run data get entity @s Pos[${j}]`),
      'kill @s',
      `scoreboard players set ${bell} vl.r${i} 1`,
    ];
  }
  for(const [id, code] of Object.entries(SITE)) manage(code, `execute ${atFeet} run ${call(`manage/${id}`)}`);
  files['manage/decor'] = [
    `execute unless block ~ ~ ~ #${ns}:workstations run ${invalid}`,
    `execute unless entity ${here('decor')} run summon minecraft:marker ~ ~ ~ {Tags:["vl.decor"]}`,
    `tag ${bell} add vl.managed`,
    `scoreboard players set ${bell} vl.jpage 0`,
  ];
  files['manage/unmark'] = [`execute unless entity ${here('decor')} run ${invalid}`,`kill ${here('decor')}`];
  files['manage/exclude'] = [
    `execute unless block ~ ~ ~ #${ns}:storehouse run ${invalid}`,
    `kill ${here('shared')}`,`execute unless entity ${here('private')} run summon minecraft:marker ~ ~ ~ {Tags:["vl.private"]}`,
  ];
  files['manage/storage'] = [
    `execute unless block ~ ~ ~ #${ns}:storehouse run ${invalid}`,
    `kill ${here('private')}`,`execute unless entity ${here('shared')} run summon minecraft:marker ~ ~ ~ {Tags:["vl.shared"]}`,
  ];
  files['store/route'] = [
    `$execute positioned $(x) $(y) $(z) align xyz if loaded ~ ~ ~ if block ~ ~ ~ #${ns}:storehouse run ${call('store/route_check')}`,
  ];
  files['store/route_check'] = [
    `execute if entity ${here('private')} run return 0`,
    `execute unless entity ${here('store')} run summon minecraft:marker ~ ~ ~ {Tags:["vl.route"]}`,
    `tag ${here('store')} add vl.route`,
  ];
  files['store/reset_route'] = [
    'kill @e[type=minecraft:marker,tag=vl.route,tag=!vl.store]',
    'tag @e[type=minecraft:marker,tag=vl.route] remove vl.route',
  ];
  files['store/shared'] = [
    `$execute at ${bell} as @e[type=minecraft:marker,tag=vl.shared,distance=..$(r)] at @s if block ~ ~ ~ #${ns}:storehouse run ${call('store/mark')}`,
  ];

  // Derive the rotation from the clock, not the number of times someone opened the panel.
  files['trades/stock'] = [set('#period',TRADE_REFRESH_DAYS),op('#period_n vl = #today vl'),op('#period_n vl /= #period vl'),
    op('#rem vl = #today vl'),op('#rem vl %= #period vl'),op('#refresh vl = #period vl'),op('#refresh vl -= #rem vl'),
    ...rotations.map((r,l)=>`execute if score #level vl matches ${l+1} run ${set('#cycle',r.length)}`),
    op('#period_n vl %= #cycle vl'),
    ...OFFERS.flatMap((t,i)=>[
      set(`#t${i}`,-1),
      ...t.permanent ? [`execute if score #level vl matches ${t.minLevel}.. run ${call(`trades/count_${i}`)}`] :
        rotations.flatMap((r,l)=>r.flatMap((ids,k)=>ids.includes(i)?[`execute if score #level vl matches ${l+1} if score #period_n vl matches ${k} run ${call(`trades/count_${i}`)}`]:[])),
    ]),
  ];
  for(const [i,t] of OFFERS.entries()) {
    files[`trades/count_${i}`] = [
      `execute store result score #t${i} vl run clear @s minecraft:${t.giveItem} 0`,
      `execute if score @s sack.${t.giveItem} matches 1.. run ${op(`#t${i} vl += @s sack.${t.giveItem}`)}`,
    ];
    for(const base of [single,BULK_BASE,BULK_BASE+100]) action(base+i,call(`trades/buy_${i}`));
    files[`trades/buy_${i}`] = [call('village/refresh'),call('trades/stock'),set('#msg',2),
      `execute if score #t${i} vl matches 0.. run ${call(`trades/pay_${i}`)}`,
      `execute if score #msg vl matches 2 run tellraw @s {"text":"That offer changed. Check the board again.","color":"gold"}`,
      `execute if score #msg vl matches 3 run tellraw @s {"text":"Not enough ${t.giveItem.replaceAll('_',' ')} for this trade.","color":"gold"}`,
      `execute if entity @s[tag=vl.modui] run return run ${call('panel/open')}`,call('trades/open')];
    files[`trades/pay_${i}`] = [
      set('#cost',t.giveCount), op(`#qty vl = #t${i} vl`), op('#qty vl /= #cost vl'),
      `execute if score #qty vl matches ${MAX_BATCH+1}.. run ${set('#qty',MAX_BATCH)}`,
      `execute if score #act vl matches ${BULK_BASE+100+i} unless score #atlas vl matches 1 unless score @s vl.q${i} = #t${i} vl run return 0`,
      `execute if score #act vl matches ${single+i} run ${set('#qty',1)}`,
      `execute if score #act vl matches ${BULK_BASE+i} run ${set('#qty',5)}`,
      set('#msg',3), 'execute unless score #qty vl matches 1.. run return 0',op('#cost vl *= #qty vl'),
      `execute if score #cost vl > #t${i} vl run return 0`,
      set('#left',0),`execute if score @s sack.${t.giveItem} matches 1.. run ${op(`#left vl = @s sack.${t.giveItem}`)}`,
      op('#left vl < #cost vl'),op('#need vl = #cost vl'),op('#need vl -= #left vl'),copy('payment.count','#need vl'),
      `data modify storage ${arg} payment.item set value "minecraft:${t.giveItem}"`,set('#paid',0),
      `execute if score #need vl matches 1.. run ${call('request/clear')} with storage ${arg} payment`,
      'execute unless score #paid vl = #need vl run return 0',
      `execute if score #left vl matches 1.. run ${call('request/take')} {id:"${t.giveItem}"}`,
      'execute unless score #left vl matches 0 run return 0',
      set('#out',t.getCount),op('#out vl *= #qty vl'),copy('payment.count','#out vl'),
      `data modify storage ${arg} payment.item set value "minecraft:${t.getItem}"`,
      `${call('trades/give')} with storage ${arg} payment`,op('#purchases vl = #qty vl'),set('#msg',1),
      'playsound minecraft:entity.villager.trade master @s ~ ~ ~ 1 1',
      `tellraw @s [{"text":"Traded for "},{"score":{"name":"#out","objective":"vl"}},{"text":" ${t.getItem.replaceAll('_',' ')}.","color":"green"}]`,
    ];
  }
  files['trades/give'] = ['$give @s $(item) $(count)'];
  return {files, actions};
}
