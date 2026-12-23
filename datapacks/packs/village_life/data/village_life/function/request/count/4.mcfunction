execute store result score #have vl run clear @s minecraft:iron_ingot 0
execute if score @s sack.iron_ingot matches 1.. run scoreboard players operation #stock vl += @s sack.iron_ingot
