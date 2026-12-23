scoreboard players operation #gap vl = #today vl
scoreboard players operation #gap vl -= @s vl.golem
execute if score #gap vl matches ..0 run return 0
$execute if entity @e[type=minecraft:iron_golem,distance=..$(r)] run return 0
summon minecraft:iron_golem ~ ~ ~-2
scoreboard players operation @s vl.golem = #today vl
tellraw @a[distance=..48] {"text":"An iron golem has come to guard the village.","color":"aqua"}
