particle minecraft:cherry_leaves ~ ~4 ~ 4 1 4 0 4 normal @s
execute store result score #roll seasons run random value 1..16
execute if score #roll seasons matches 1 run playsound minecraft:block.beehive.work ambient @s ~ ~ ~ 0.18 0.9
