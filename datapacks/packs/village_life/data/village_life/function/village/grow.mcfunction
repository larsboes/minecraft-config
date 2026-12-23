execute store result score #bx vl run data get entity @e[type=minecraft:marker,tag=vl.here,limit=1] Pos[0]
execute store result score #bz vl run data get entity @e[type=minecraft:marker,tag=vl.here,limit=1] Pos[2]
scoreboard players set #far vl 0
$tag @e[type=minecraft:villager,tag=!vl.buried,distance=..$(r2),nbt={Brain:{memories:{"minecraft:home":{}}}}] add vl.homed
execute as @e[tag=vl.homed] run function village_life:village/reach_home
scoreboard players operation #far vl > @e[tag=vl.homed] vl.dx
tag @e[tag=vl.homed] remove vl.homed
$tag @e[type=minecraft:villager,tag=!vl.buried,distance=..$(r2),nbt={Brain:{memories:{"minecraft:job_site":{}}}}] add vl.homed
execute as @e[tag=vl.homed] run function village_life:village/reach_job_site
scoreboard players operation #far vl > @e[tag=vl.homed] vl.dx
tag @e[tag=vl.homed] remove vl.homed
$tag @e[type=minecraft:villager,tag=!vl.buried,distance=..$(r2),nbt=!{Brain:{memories:{"minecraft:home":{}}}}] add vl.homed
execute as @e[tag=vl.homed] run function village_life:village/reach_here
scoreboard players operation #far vl > @e[tag=vl.homed] vl.dx
tag @e[tag=vl.homed] remove vl.homed
scoreboard players operation #r vl = #far vl
scoreboard players add #r vl 19
scoreboard players operation #r vl /= #step vl
scoreboard players operation #r vl *= #step vl
execute if score #r vl matches ..23 run scoreboard players set #r vl 24
execute if score #r vl matches 129.. run scoreboard players set #r vl 128
execute if score #r vl > #radius vl run scoreboard players operation #radius vl = #r vl
