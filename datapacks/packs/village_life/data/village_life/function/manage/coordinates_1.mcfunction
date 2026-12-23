execute store result score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r1x run data get entity @s Pos[0]
execute store result score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r1y run data get entity @s Pos[1]
execute store result score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r1z run data get entity @s Pos[2]
kill @s
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r1 1
