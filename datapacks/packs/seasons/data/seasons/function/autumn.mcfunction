particle minecraft:pale_oak_leaves ~ ~5 ~ 4 1 4 0 6 normal @s
execute store result score #roll seasons run random value 1..16
execute if score #roll seasons matches 1 run playsound minecraft:block.leaf_litter.step ambient @s ~ ~ ~ 0.18 0.9
