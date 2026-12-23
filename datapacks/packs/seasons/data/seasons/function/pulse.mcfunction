schedule function seasons:pulse 40t replace
execute unless entity @a run return 0
execute store result score #season seasons run time query time
scoreboard players operation #season seasons /= #length seasons
scoreboard players operation #season seasons %= #cycle seasons
execute store result score #sky seasons run time query day
execute as @a[tag=!seasons.off,gamemode=!spectator] at @s if dimension minecraft:overworld positioned over motion_blocking_no_leaves if entity @s[distance=..1.5] at @s run function seasons:biome
