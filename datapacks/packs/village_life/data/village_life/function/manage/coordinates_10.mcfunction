execute store result score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r10x run data get entity @s Pos[0]
execute store result score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r10y run data get entity @s Pos[1]
execute store result score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r10z run data get entity @s Pos[2]
kill @s
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r10 1
