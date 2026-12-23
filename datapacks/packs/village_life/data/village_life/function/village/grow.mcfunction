$tag @e[type=minecraft:villager,nbt=!{Tags:["guard_villagers:guard"]},distance=..$(r2),nbt={Brain:{memories:{"minecraft:home":{}}}}] add vl.homed
execute store result score #bx vl run data get entity @e[type=minecraft:marker,tag=vl.here,limit=1] Pos[0]
execute store result score #bz vl run data get entity @e[type=minecraft:marker,tag=vl.here,limit=1] Pos[2]
execute as @e[tag=vl.homed] run function village_life:village/home_reach
scoreboard players set #far vl 0
scoreboard players operation #far vl > @e[tag=vl.homed] vl.dx
tag @e[tag=vl.homed] remove vl.homed
scoreboard players operation #r vl = #far vl
scoreboard players add #r vl 19
scoreboard players operation #r vl /= #step vl
scoreboard players operation #r vl *= #step vl
execute if score #r vl matches ..23 run scoreboard players set #r vl 24
execute if score #r vl matches 97.. run scoreboard players set #r vl 96
execute if score #r vl > #radius vl if score #founding vl matches 0 run tellraw @s [{"text":"The village has grown: it now reaches ","color":"green"},{"score":{"name":"#r","objective":"vl"},"color":"yellow"},{"text":" blocks around the bell.","color":"green"}]
execute if score #r vl > #radius vl run scoreboard players operation #radius vl = #r vl
