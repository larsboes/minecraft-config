scoreboard players set #job_seek vl 0
$tag @e[type=minecraft:villager,tag=vl.j_seek,distance=..$(r)] remove vl.j_seek
$execute as @e[type=minecraft:villager,distance=..$(r)] at @s run function village_life:buried
$execute if entity @e[type=minecraft:marker,tag=vl.decor,distance=..$(r)] run function village_life:jobs/decor with storage village_life:jobs
scoreboard players reset #job_0 vl
execute if score @s vl.l0 matches 1.. run function village_life:jobs/cap_0 with storage village_life:jobs
scoreboard players reset #job_1 vl
execute if score @s vl.l1 matches 1.. run function village_life:jobs/cap_1 with storage village_life:jobs
scoreboard players reset #job_2 vl
execute if score @s vl.l2 matches 1.. run function village_life:jobs/cap_2 with storage village_life:jobs
scoreboard players reset #job_3 vl
execute if score @s vl.l3 matches 1.. run function village_life:jobs/cap_3 with storage village_life:jobs
scoreboard players reset #job_4 vl
execute if score @s vl.l4 matches 1.. run function village_life:jobs/cap_4 with storage village_life:jobs
scoreboard players reset #job_5 vl
execute if score @s vl.l5 matches 1.. run function village_life:jobs/cap_5 with storage village_life:jobs
scoreboard players reset #job_6 vl
execute if score @s vl.l6 matches 1.. run function village_life:jobs/cap_6 with storage village_life:jobs
scoreboard players reset #job_7 vl
execute if score @s vl.l7 matches 1.. run function village_life:jobs/cap_7 with storage village_life:jobs
scoreboard players reset #job_8 vl
execute if score @s vl.l8 matches 1.. run function village_life:jobs/cap_8 with storage village_life:jobs
scoreboard players reset #job_9 vl
execute if score @s vl.l9 matches 1.. run function village_life:jobs/cap_9 with storage village_life:jobs
scoreboard players reset #job_10 vl
execute if score @s vl.l10 matches 1.. run function village_life:jobs/cap_10 with storage village_life:jobs
scoreboard players reset #job_11 vl
execute if score @s vl.l11 matches 1.. run function village_life:jobs/cap_11 with storage village_life:jobs
scoreboard players reset #job_12 vl
execute if score @s vl.l12 matches 1.. run function village_life:jobs/cap_12 with storage village_life:jobs
$execute as @e[type=minecraft:villager,tag=!vl.buried,nbt=!{Tags:["guard_villagers:guard"]},nbt={Xp:0,VillagerData:{level:1}},nbt=!{NoAI:1b},distance=..$(r),nbt={VillagerData:{profession:"minecraft:none"}},sort=nearest] unless data entity @s Brain.memories."minecraft:job_site" if data entity @s Brain.memories."minecraft:potential_job_site" run function village_life:jobs/check {memory:"potential_job_site",action:"pending"}
execute if score #job_seek vl matches 1 run function village_life:jobs/redirect
