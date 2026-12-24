execute store result score #have vl run clear @s minecraft:copper_ingot 0
execute if score @s sack.copper_ingot matches 1.. run scoreboard players operation #stock vl += @s sack.copper_ingot
