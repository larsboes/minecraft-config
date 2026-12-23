execute if score #sky seasons matches ..11999 run return 0
particle minecraft:firefly ~ ~1 ~ 4 1 4 0 6 normal @s
execute store result score #roll seasons run random value 1..16
execute if score #roll seasons matches 1 run playsound minecraft:block.firefly_bush.idle ambient @s ~ ~ ~ 0.18 0.9
