execute store result score #t4 vl run clear @s minecraft:copper_ingot 0
execute if score @s sack.copper_ingot matches 1.. run scoreboard players operation #t4 vl += @s sack.copper_ingot
