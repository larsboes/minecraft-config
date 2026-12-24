$scoreboard players set #job_x vl $(x)
$scoreboard players set #job_y vl $(y)
$scoreboard players set #job_z vl $(z)
data modify storage village_life:jobs site.dimension set from storage village_life:jobs origin.dimension
$execute as @e[type=minecraft:villager,tag=!vl.buried,nbt=!{Tags:["guard_villagers:guard"]},nbt={Xp:0,VillagerData:{level:1}},nbt=!{NoAI:1b},tag=vl.j_seek,distance=..$(r),limit=1] positioned $(x) $(y) $(z) align xyz run function village_life:jobs/nearby with storage village_life:jobs origin
$tag @e[type=minecraft:villager,tag=vl.j_seek,distance=..$(r)] remove vl.j_seek
