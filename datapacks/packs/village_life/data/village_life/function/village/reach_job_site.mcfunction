execute store result score @s vl.dx run data get entity @s Brain.memories."minecraft:job_site".value.pos[0]
execute store result score @s vl.dz run data get entity @s Brain.memories."minecraft:job_site".value.pos[2]
scoreboard players operation @s vl.dx -= #bx vl
scoreboard players operation @s vl.dz -= #bz vl
execute if score @s vl.dx matches ..-1 run scoreboard players operation @s vl.dx *= #-1 vl
execute if score @s vl.dz matches ..-1 run scoreboard players operation @s vl.dz *= #-1 vl
scoreboard players operation @s vl.dx > @s vl.dz
