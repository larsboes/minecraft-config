execute as @e[type=minecraft:villager,distance=..48] at @s run function village_life:buried
tag @e[type=minecraft:villager,tag=!vl.buried,nbt=!{Tags:["guard_villagers:guard"]},distance=..48,nbt={Brain:{memories:{"minecraft:home":{}}}}] add vl.homed
execute as @e[tag=vl.homed] store result score @s vl.hx run data get entity @s Brain.memories."minecraft:home".value.pos[0]
execute as @e[tag=vl.homed] store result score @s vl.hy run data get entity @s Brain.memories."minecraft:home".value.pos[1]
execute as @e[tag=vl.homed] store result score @s vl.hz run data get entity @s Brain.memories."minecraft:home".value.pos[2]
tag @e[tag=vl.homed,sort=nearest,limit=1] add vl.seed
scoreboard players operation #sx vl = @e[tag=vl.seed,limit=1] vl.hx
scoreboard players operation #sz vl = @e[tag=vl.seed,limit=1] vl.hz
scoreboard players operation #cy vl = @e[tag=vl.seed,limit=1] vl.hy
execute as @e[tag=vl.homed] run function village_life:plan/offset
tag @e[tag=vl.homed,scores={vl.dx=-48..48,vl.dz=-48..48}] add vl.member
execute store result score #count vl if entity @e[tag=vl.member]
execute if score #count vl matches 3.. run function village_life:plan/bounds
execute if score #count vl matches ..2 if score #at_bell vl matches 1 run title @s actionbar [{"text":"Only ","color":"gray"},{"score":{"name":"#count","objective":"vl"},"color":"yellow"},{"text":" villagers have a home near this bell. A village needs 3: give them beds.","color":"gray"}]
tag @e[tag=vl.homed] remove vl.member
tag @e[tag=vl.homed] remove vl.seed
tag @e[tag=vl.homed] remove vl.meet
tag @e[tag=vl.homed] remove vl.homed
