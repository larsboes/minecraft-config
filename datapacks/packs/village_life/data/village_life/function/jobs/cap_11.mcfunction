$execute store result score #job_11 vl if entity @e[type=minecraft:villager,tag=!vl.buried,nbt=!{Tags:["guard_villagers:guard"]},distance=..$(r),nbt={VillagerData:{profession:"minecraft:cartographer"}}]
scoreboard players operation #job_11 vl -= @s vl.l11
scoreboard players add #job_11 vl 1
$execute if score #job_11 vl matches 1.. as @e[type=minecraft:villager,tag=!vl.buried,nbt=!{Tags:["guard_villagers:guard"]},nbt={Xp:0,VillagerData:{level:1}},nbt=!{NoAI:1b},distance=..$(r),nbt={VillagerData:{profession:"minecraft:cartographer"}},sort=furthest] if data entity @s Brain.memories."minecraft:job_site" run function village_life:jobs/trim_11
