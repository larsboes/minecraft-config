$execute store result score #job_5 vl if entity @e[type=minecraft:villager,tag=!vl.buried,nbt=!{Tags:["guard_villagers:guard"]},distance=..$(r),nbt={VillagerData:{profession:"minecraft:toolsmith"}}]
scoreboard players operation #job_5 vl -= @s vl.l5
scoreboard players add #job_5 vl 1
$execute if score #job_5 vl matches 1.. as @e[type=minecraft:villager,tag=!vl.buried,nbt=!{Tags:["guard_villagers:guard"]},nbt={Xp:0,VillagerData:{level:1}},nbt=!{NoAI:1b},distance=..$(r),nbt={VillagerData:{profession:"minecraft:toolsmith"}},sort=furthest] if data entity @s Brain.memories."minecraft:job_site" run function village_life:jobs/trim_5
