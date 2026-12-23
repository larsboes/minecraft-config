execute store result score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r11x run data get entity @s Pos[0]
execute store result score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r11y run data get entity @s Pos[1]
execute store result score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r11z run data get entity @s Pos[2]
kill @s
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r11 1
